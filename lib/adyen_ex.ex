defmodule AdyenEx do
  @moduledoc """
  Elixir client library for the Adyen API.

  This library provides a modern, idiomatic Elixir interface to Adyen's payment
  and financial services APIs.

  ## Configuration

  Configure the services you want to use in your `config/config.exs`.
  Note that only services listed in `:services` will be compiled into your application.

      config :adyen_ex,
        services: ["CheckoutService:v71", "PayoutService:v68"],
        api_key: System.get_env("ADYEN_API_KEY")

  ## Static Generation

  This library uses pre-generated modules for Adyen APIs. To keep the library lean,
  only the configured services are compiled.
  """

  # mix.exs selects the generated services to compile from this key, but Mix only
  # recompiles a Hex dependency when a key it read through compile_env changes.
  Application.compile_env(:adyen_ex, :services)

  @version Mix.Project.config()[:version]

  @doc """
  Returns the library version.
  """
  @spec version() :: String.t()
  def version, do: @version
end
