defmodule AdyenEx.ConfigTest do
  # Not async because we modifying app env
  use ExUnit.Case, async: false

  alias AdyenEx.Config

  setup do
    original_config = Application.get_all_env(:adyen_ex)

    on_exit(fn ->
      for {k, _} <- Application.get_all_env(:adyen_ex), do: Application.delete_env(:adyen_ex, k)
      Application.put_all_env(adyen_ex: original_config)
    end)

    :ok
  end

  test "resolves service-specific api key from opts primarily" do
    opts = [api_key: "OPTS_KEY"]
    assert Config.api_key("CheckoutService", opts) == "OPTS_KEY"
  end

  test "resolves service-specific api key from config" do
    Application.put_env(:adyen_ex, :CheckoutService, api_key: "CONFIG_CHECKOUT")
    Application.put_env(:adyen_ex, :api_key, "CONFIG_GENERIC")

    assert Config.api_key("CheckoutService") == "CONFIG_CHECKOUT"
    assert Config.api_key("TransferService") == "CONFIG_GENERIC"
  end

  test "resolves generic api key as fallback" do
    Application.put_env(:adyen_ex, :api_key, "GENERIC_ONLY")
    assert Config.api_key("BalancePlatformService") == "GENERIC_ONLY"
  end

  test "raises a clear error when no API key is configured" do
    assert_raise ArgumentError, ~r/No Adyen API key.*CheckoutService/s, fn ->
      Config.api_key("CheckoutService")
    end
  end

  test "treats an empty API key as missing" do
    Application.put_env(:adyen_ex, :api_key, "")
    assert_raise ArgumentError, ~r/No Adyen API key/, fn -> Config.api_key("CheckoutService") end
  end

  test "fetches base URL properly built from JSON specs" do
    assert Config.base_url("CheckoutService", "v71") == "https://checkout-test.adyen.com/v71"
  end

  test "fetches latest version properly" do
    assert Config.latest_version("CheckoutService")
  end

  test "the calling module's version wins over a configured version" do
    Application.put_env(:adyen_ex, :CheckoutService, version: "v71")
    assert Config.version("CheckoutService", "v68") == "v68"
  end

  test "without a module version, a configured version is ignored" do
    Application.put_env(:adyen_ex, :CheckoutService, version: "v1")
    assert Config.version("CheckoutService") == Config.latest_version("CheckoutService")
  end

  test "an empty service key falls back to the global key" do
    Application.put_env(:adyen_ex, :CheckoutService, api_key: "")
    Application.put_env(:adyen_ex, :api_key, "GLOBAL")
    assert Config.api_key("CheckoutService") == "GLOBAL"
  end

  @prefix "1797a841fbb37ca7-AdyenDemo"
  @live [environment: :live, live_prefix: @prefix]

  # Expected URLs come from Adyen's live-endpoints docs and the specs' own server lists.
  for {service, version, opts, url} <- [
        {"TransactionService", "v4", [], "https://balanceplatform-api-test.adyen.com/btl/api/v4"},
        {"PaymentsAppService", "v1", [], "https://management-test.adyen.com/v1"},
        {"SessionAuthenticationService", "v1", @live, "https://authe-live.adyen.com/authe/api/v1"},
        {"PaymentService", "v68", @live, "https://#{@prefix}-pal-live.adyenpayments.com/pal/servlet/Payment/v68"},
        {"SessionService", "v68", @live, "https://#{@prefix}-checkout-live.adyenpayments.com/checkout/possdk/v68"},
        {"CheckoutService", "v71", @live, "https://#{@prefix}-checkout-live.adyenpayments.com/checkout/v71"},
        {"BalancePlatformService", "v2", @live, "https://balanceplatform-api-live.adyen.com/bcl/v2"}
      ] do
    test "#{service} #{version} #{Keyword.get(opts, :environment, :test)} base URL" do
      assert Config.base_url(unquote(service), unquote(version), unquote(opts)) == unquote(url)
    end
  end

  test "live classic pal calls require a live_prefix" do
    assert_raise ArgumentError, ~r/live_prefix/, fn ->
      Config.base_url("PaymentService", "v68", environment: :live)
    end
  end
end
