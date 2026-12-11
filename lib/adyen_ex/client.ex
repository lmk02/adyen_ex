defmodule AdyenEx.Client do
  @moduledoc """
  HTTP client for Adyen API requests using Req.

  This module implements the `request/1` callback expected by `oapi_generator`.
  All generated API operations call this module to execute HTTP requests through `Req`.

  ## Per-request headers

  `oapi_generator` drops OpenAPI parameters declared with `"in": "header"`, so headers
  such as Adyen's `Idempotency-Key` never appear in the generated function signatures.
  Pass them via the `:headers` option instead, which every generated operation forwards
  here untouched:

      CheckoutV71.Payments.post_payments(request,
        headers: [{"idempotency-key", "37ca9c97-d1d1-4c62-89e8-706891a563ed"}]
      )

  Header names are case-insensitive and override the defaults set below.

  ## Retries

  Transient failures (timeouts, 408, 429, 5xx) are retried for GET and HEAD only. A retried
  POST can execute twice on Adyen's side, e.g. charge a shopper twice, unless it carries an
  idempotency key. When it does, opt in with `retry: :transient`.

  ## Errors

  Error statuses that an operation's spec documents are decoded into that API version's
  generated error struct, e.g. `AdyenEx.Checkout.V71.ServiceError`. Other statuses, bodies
  that can't be decoded, and transport failures such as timeouts return `AdyenEx.Error`.
  """

  @doc """
  Execute an HTTP request to the Adyen API.
  """
  @spec request(map()) :: {:ok, any()} | {:error, AdyenEx.Error.t() | struct()}
  def request(%{method: method, url: url, opts: opts} = req) do
    body = Map.get(req, :body)
    query = Map.get(req, :query, [])
    response_mappings = Map.get(req, :response, [])

    {service_name, expected_version} = detect_context(req)

    version = AdyenEx.Config.version(service_name, expected_version)
    api_key = api_key_unless_overridden(service_name, opts)
    base_url = AdyenEx.Config.base_url(service_name, version, opts)

    request =
      Req.new(
        base_url: base_url,
        headers: build_headers(api_key, opts),
        retry: Keyword.get(opts, :retry, :safe_transient),
        max_retries: 3,
        decode_body: false
      )

    request_opts =
      [method: method, url: url]
      |> add_body_opts(body)
      |> maybe_add_query(query)

    case Req.request(request, request_opts) do
      {:ok, %Req.Response{status: status, body: body}} ->
        handle_response(status, body, response_mappings)

      {:error, exception} ->
        {:error, AdyenEx.Error.from_exception(exception)}
    end
  end

  @doc false
  @spec build_headers(String.t() | nil, keyword()) :: map()
  def build_headers(api_key, opts) do
    defaults = %{"content-type" => "application/json"}
    defaults = if api_key, do: Map.put(defaults, "x-api-key", api_key), else: defaults

    Map.merge(defaults, header_overrides(opts))
  end

  defp header_overrides(opts) do
    opts
    |> Keyword.get(:headers, [])
    |> Map.new(fn {k, v} -> {k |> to_string() |> String.downcase(), v} end)
  end

  # A caller authenticating through their own header needs no configured key.
  defp api_key_unless_overridden(service_name, opts) do
    overrides = header_overrides(opts)

    if Map.has_key?(overrides, "x-api-key") or Map.has_key?(overrides, "authorization") do
      Keyword.get(opts, :api_key)
    else
      AdyenEx.Config.api_key(service_name, opts)
    end
  end

  defp detect_context(%{call: {module, _func}}) do
    case Module.split(module) do
      ["AdyenEx", service_str, version_str | _] ->
        service = AdyenEx.Config.resolve_service_name(service_str)
        version = String.downcase(version_str)
        {service, version}

      _ ->
        {"CheckoutService", nil}
    end
  end

  defp detect_context(_req), do: {"CheckoutService", nil}

  defp handle_response(status, body, response_mappings) do
    is_success = status in 200..299

    case find_response_type(status, response_mappings) do
      {module, :t} ->
        case Poison.decode(body, as: prototype_for(module)) do
          {:ok, decoded_struct} -> format_result(is_success, decoded_struct)
          {:error, _} -> format_fallback(is_success, status, body)
        end

      _ ->
        format_fallback(is_success, status, body)
    end
  end

  defp format_result(true, data), do: {:ok, data}
  defp format_result(false, data), do: {:error, data}

  defp format_fallback(true, _status, body), do: {:ok, decode_json(body)}
  defp format_fallback(false, status, body), do: {:error, AdyenEx.Error.from_response(status, decode_json(body))}

  defp decode_json(body) do
    case Poison.decode(body) do
      {:ok, map} -> map
      _ -> body
    end
  end

  defp prototype_for(module) do
    if Code.ensure_loaded?(module) and function_exported?(module, :__fields__, 1) do
      proto_fields =
        for {name, type} <- module.__fields__(:t),
            val = resolve_type(type),
            not is_nil(val),
            do: {name, val}

      struct(module, proto_fields)
    else
      struct(module)
    end
  end

  defp resolve_type({module, :t}), do: prototype_for(module)
  defp resolve_type([{module, :t}]), do: [prototype_for(module)]
  defp resolve_type(_), do: nil

  defp find_response_type(status, response_mappings) do
    Enum.find_value(response_mappings, fn
      {^status, type} -> type
      _ -> nil
    end)
  end

  defp add_body_opts(opts, nil), do: opts

  defp add_body_opts(opts, body) do
    {:ok, json} = body |> drop_nils() |> Poison.encode()
    Keyword.put(opts, :body, json)
  end

  # Poison encodes these as ISO 8601; taking them apart like other structs would not.
  defp drop_nils(%mod{} = value) when mod in [Date, DateTime, NaiveDateTime, Time], do: value

  defp drop_nils(%_{} = struct) do
    struct
    |> Map.from_struct()
    |> Enum.reject(fn {_k, v} -> is_nil(v) end)
    |> Map.new(fn {k, v} -> {k, drop_nils(v)} end)
  end

  defp drop_nils(list) when is_list(list), do: Enum.map(list, &drop_nils/1)
  defp drop_nils(map) when is_map(map), do: Map.new(map, fn {k, v} -> {k, drop_nils(v)} end)
  defp drop_nils(val), do: val

  defp maybe_add_query(opts, []), do: opts
  defp maybe_add_query(opts, query), do: Keyword.put(opts, :params, query)
end
