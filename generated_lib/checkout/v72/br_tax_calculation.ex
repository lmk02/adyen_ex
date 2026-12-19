defmodule AdyenEx.Checkout.V72.BrTaxCalculation do
  @moduledoc """
  Provides struct and type for a BrTaxCalculation
  """

  @type t :: %__MODULE__{
          fiscalDocument: AdyenEx.Checkout.V72.FiscalDocument.t() | nil,
          taxAmounts: [AdyenEx.Checkout.V72.TaxAmountEntry.t()],
          taxCountryCode: String.t()
        }

  defstruct [:fiscalDocument, :taxAmounts, :taxCountryCode]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      fiscalDocument: {AdyenEx.Checkout.V72.FiscalDocument, :t},
      taxAmounts: [{AdyenEx.Checkout.V72.TaxAmountEntry, :t}],
      taxCountryCode: {:const, "BR"}
    ]
  end
end
