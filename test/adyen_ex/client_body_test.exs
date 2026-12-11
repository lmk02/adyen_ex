defmodule AdyenEx.ClientBodyTest do
  # Not async because Req default options are global
  use ExUnit.Case, async: false

  defmodule Adapter do
    @moduledoc false
    def run(request) do
      send(self(), {:sent_body, IO.iodata_to_binary(request.body)})
      send(self(), {:sent_headers, request.headers})
      {request, Req.Response.new(status: 200, body: "{}")}
    end
  end

  setup do
    original = Req.default_options()

    env = Application.get_all_env(:adyen_ex)
    Application.delete_env(:adyen_ex, :api_key)

    Req.default_options(adapter: Adapter)

    on_exit(fn ->
      Req.default_options(original)
      Application.delete_env(:adyen_ex, :api_key)
      Enum.each(env, fn {k, v} -> Application.put_env(:adyen_ex, k, v) end)
    end)
  end

  defp sent_json(body) do
    AdyenEx.Client.request(%{method: :post, url: "/sessions", body: body, opts: [api_key: "key"]})
    assert_received {:sent_body, json}
    Poison.decode!(json)
  end

  test "sends a Date field as an ISO 8601 date" do
    assert sent_json(%{dateOfBirth: ~D[1990-01-31]}) == %{"dateOfBirth" => "1990-01-31"}
  end

  test "sends a DateTime field as an ISO 8601 timestamp" do
    assert sent_json(%{deliverAt: ~U[2026-01-01 10:00:00Z]}) == %{"deliverAt" => "2026-01-01T10:00:00Z"}
  end

  defp request_with(opts), do: AdyenEx.Client.request(%{method: :post, url: "/sessions", body: %{}, opts: opts})

  test "a header-supplied x-api-key works without a configured key" do
    assert {:ok, _} = request_with(headers: [{"X-API-Key", "header-key"}])
    assert_received {:sent_headers, headers}
    assert headers["x-api-key"] == ["header-key"]
  end

  test "an authorization header works without a configured key and sends no x-api-key" do
    assert {:ok, _} = request_with(headers: [{"authorization", "Basic abc"}])
    assert_received {:sent_headers, headers}
    refute Map.has_key?(headers, "x-api-key")
    assert headers["authorization"] == ["Basic abc"]
  end

  test "raises without any key or auth header" do
    assert_raise ArgumentError, ~r/No Adyen API key/, fn -> request_with([]) end
  end
end
