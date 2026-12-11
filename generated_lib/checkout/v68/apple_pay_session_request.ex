defmodule AdyenEx.Checkout.V68.ApplePaySessionRequest do
  @moduledoc """
  Provides struct and type for a ApplePaySessionRequest
  """

  @type t :: %__MODULE__{
          displayName: String.t(),
          domainName: String.t(),
          merchantIdentifier: String.t(),
          validationURL: String.t() | nil
        }

  defstruct [:displayName, :domainName, :merchantIdentifier, :validationURL]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      displayName: :string,
      domainName: :string,
      merchantIdentifier: :string,
      validationURL: :string
    ]
  end
end
