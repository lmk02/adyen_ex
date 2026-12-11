defmodule AdyenEx.Checkout.V72.SessionPatchSplit do
  @moduledoc """
  Provides struct and type for a SessionPatchSplit
  """

  @type t :: %__MODULE__{
          account: String.t() | nil,
          amount: AdyenEx.Checkout.V72.SessionPatchSplitAmount.t() | nil,
          description: String.t() | nil,
          reference: String.t() | nil,
          type: String.t()
        }

  defstruct [:account, :amount, :description, :reference, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      account: :string,
      amount: {AdyenEx.Checkout.V72.SessionPatchSplitAmount, :t},
      description: :string,
      reference: :string,
      type:
        {:enum,
         [
           "Default",
           "PaymentFee",
           "VAT",
           "Commission",
           "MarketPlace",
           "Verification",
           "BalanceAccount",
           "Remainder",
           "Surcharge",
           "Tip",
           "TopUp",
           "AcquiringFees",
           "Interchange",
           "SchemeFee",
           "AdyenFees",
           "AdyenCommission",
           "AdyenMarkup"
         ]}
    ]
  end
end
