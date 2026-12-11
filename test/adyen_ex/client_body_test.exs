defmodule AdyenEx.ClientBodyTest do
  # Not async because Req default options are global
  use ExUnit.Case, async: false

  defmodule Adapter do
    @moduledoc false
    def run(request) do
      send(self(), {:sent_body, IO.iodata_to_binary(request.body)})
      {request, Req.Response.new(status: 200, body: "{}")}
    end
  end

  setup do
    original = Req.default_options()

    Req.default_options(adapter: Adapter)
    on_exit(fn -> Req.default_options(original) end)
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
end
