defmodule AdyenEx.Management.V3.Payment do
  @moduledoc """
  Provides struct and type for a Payment
  """

  @type t :: %__MODULE__{
          contactlessCurrency: String.t() | nil,
          hideMinorUnitsInCurrencies: [String.t()] | nil,
          preferredAlternativePaymentMethod: String.t() | nil
        }

  defstruct [
    :contactlessCurrency,
    :hideMinorUnitsInCurrencies,
    :preferredAlternativePaymentMethod
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      contactlessCurrency: :string,
      hideMinorUnitsInCurrencies: [:string],
      preferredAlternativePaymentMethod: :string
    ]
  end
end
