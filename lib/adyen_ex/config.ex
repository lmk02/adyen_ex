defmodule AdyenEx.Config do
  @moduledoc """
  Configuration handling for the Adyen library.
  """

  @spec_dir Path.expand("../../priv/specs/json", __DIR__)

  # Track all existing JSON specs as external resources to trigger recompilation on changes
  for path <- Path.wildcard(Path.join(@spec_dir, "*.json")) do
    @external_resource path
  end

  # Track the directory to detect new files (mtime changes on directory additions)
  @external_resource @spec_dir

  specs_map =
    @spec_dir
    |> Path.join("*.json")
    |> Path.wildcard()
    |> Enum.reduce(%{}, fn path, acc ->
      filename = Path.basename(path, ".json")

      case String.split(filename, "-") do
        [service, version_str] ->
          json = File.read!(path)

          urls =
            case Regex.run(~r/"servers"\s*:\s*\[(.*?)\]/s, json) do
              [_, servers] -> ~r/"url"\s*:\s*"([^"]+)"/ |> Regex.scan(servers, capture: :all_but_first) |> List.flatten()
              _ -> []
            end

          # Some specs list their live server first, so pick each environment's by name.
          url = Enum.find(urls, List.first(urls), &(&1 =~ ~r/\btest\b/))
          live_url = Enum.find(urls, &String.contains?(&1, "-live."))

          version_num =
            case Regex.run(~r/v(\d+)/, version_str) do
              [_, num] -> String.to_integer(num)
              _ -> 0
            end

          service_map = Map.get(acc, service, %{})
          service_map = Map.put(service_map, version_str, %{url: url, live_url: live_url, num: version_num})
          Map.put(acc, service, service_map)

        _ ->
          acc
      end
    end)

  @specs specs_map

  if Enum.empty?(@specs) do
    raise "No OpenAPI specs found in #{inspect(@spec_dir)}. " <>
            "Run: git clone https://github.com/Adyen/adyen-openapi /tmp/adyen-openapi && " <>
            "rsync -a --exclude='.git' /tmp/adyen-openapi/ priv/specs/"
  end

  @latest_versions Map.new(@specs, fn {service, versions} ->
                     {latest_ver_str, _} = Enum.max_by(versions, fn {_ver, %{num: num}} -> num end)
                     {service, latest_ver_str}
                   end)

  @valid_services Map.keys(@specs)

  for {service, versions} <- @specs do
    for {version, info} <- versions do
      defp spec_urls(unquote(service), unquote(version)), do: unquote({info.url, info.live_url})
    end
  end

  defp spec_urls(_, _), do: nil

  @doc """
  Get the latest version available in the OpenAPI specs for a given service.
  """
  @spec latest_version(String.t()) :: String.t()
  for {service, latest_ver} <- @latest_versions do
    def latest_version(unquote(service)), do: unquote(latest_ver)
  end

  def latest_version(_), do: "v1"

  @doc """
  Get the list of valid services.
  """
  @spec valid_services() :: list(String.t())
  def valid_services, do: unquote(@valid_services)

  @doc """
  Resolve a service name to its canonical form.
  """
  @spec resolve_service_name(String.t()) :: String.t()
  def resolve_service_name(name) do
    cond do
      name in valid_services() -> name
      (name <> "Service") in valid_services() -> name <> "Service"
      true -> "CheckoutService"
    end
  end

  @doc """
  Get the exact version configured for a service, or its latest available.
  """
  @spec version(String.t(), String.t() | nil) :: String.t()
  def version(service_name, fallback_version \\ nil) do
    service_config = config_for(service_name)

    Keyword.get(service_config, :version) ||
      fallback_version ||
      latest_version(resolve_service_name(service_name))
  end

  @doc """
  Get the API key for a specific service.
  """
  @spec api_key(String.t(), keyword()) :: String.t()
  def api_key(service_name, opts \\ []) do
    service_config = config_for(service_name)

    key =
      Keyword.get(opts, :api_key) ||
        Keyword.get(service_config, :api_key) ||
        Application.get_env(:adyen_ex, :api_key)

    case key do
      k when is_binary(k) and k != "" ->
        k

      k when k in [nil, ""] ->
        raise ArgumentError,
              "No Adyen API key for #{service_name}. Set `config :adyen_ex, api_key: ...`, " <>
                "`config :adyen_ex, #{service_name}: [api_key: ...]`, or pass `api_key:` in the request opts."

      _ ->
        raise ArgumentError,
              "Adyen API key must be a string. Got: #{inspect(key)}"
    end
  end

  @doc """
  Get the current environment (:test or :live).
  """
  @spec environment(String.t(), keyword()) :: :test | :live
  def environment(service_name, opts \\ []) do
    service_config = config_for(service_name)

    env =
      Keyword.get(opts, :environment) ||
        Keyword.get(service_config, :environment) ||
        Application.get_env(:adyen_ex, :environment)

    case env do
      :live -> :live
      "live" -> :live
      _ -> :test
    end
  end

  @doc """
  Get the base URL for API requests mapped directly from the JSON.
  """
  @spec base_url(String.t(), String.t(), keyword()) :: String.t()
  def base_url(service_name, version, opts \\ []) do
    env = environment(service_name, opts)
    resolved_name = resolve_service_name(service_name)
    service_config = config_for(service_name)

    prefix =
      Keyword.get(opts, :live_prefix) ||
        Keyword.get(service_config, :live_prefix) ||
        Application.get_env(:adyen_ex, :live_prefix)

    case {spec_urls(resolved_name, version), env} do
      {nil, _} -> raise ArgumentError, "No base URL found for #{resolved_name} version #{version}"
      {{test_url, _}, :test} -> test_url
      {{_, live_url}, :live} when is_binary(live_url) -> live_url
      {{test_url, nil}, :live} -> live_url(test_url, resolved_name, prefix)
    end
  end

  # Adyen documents these live hosts only with the account's URL prefix.
  defp live_url("https://pal-test.adyen.com" <> path, service, prefix),
    do: "https://#{require_prefix!(prefix, service)}-pal-live.adyenpayments.com" <> path

  defp live_url("https://checkout-test.adyen.com" <> path, service, prefix),
    do:
      "https://#{require_prefix!(prefix, service)}-checkout-live.adyenpayments.com/checkout" <>
        String.replace_prefix(path, "/checkout", "")

  defp live_url(test_url, _service, _prefix), do: String.replace(test_url, "test", "live")

  defp require_prefix!(nil, service) do
    raise ArgumentError,
          "live_prefix is required for live #{service} calls. " <>
            "Get this from your Adyen Customer Area under Developers > API URLs."
  end

  defp require_prefix!(prefix, _service), do: prefix

  defp config_for(service_name) do
    atom_name = String.to_existing_atom(service_name)
    Application.get_env(:adyen_ex, atom_name, [])
  rescue
    ArgumentError -> []
  end
end
