defmodule AdyenEx.Checkout.V72.CheckoutSessionPatchSessionRequest do
  @moduledoc """
  Provides struct and type for a CheckoutSessionPatchSessionRequest
  """

  @type t :: %__MODULE__{
          amount: AdyenEx.Checkout.V72.SessionAmountUpdate.t() | nil,
          lineItems: [AdyenEx.Checkout.V72.SessionPatchLineItem.t()] | nil,
          payable: boolean | nil,
          returnUrl: String.t() | nil,
          sessionData: String.t(),
          splits: [AdyenEx.Checkout.V72.SessionPatchSplit.t()] | nil
        }

  defstruct [:amount, :lineItems, :payable, :returnUrl, :sessionData, :splits]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      amount: {AdyenEx.Checkout.V72.SessionAmountUpdate, :t},
      lineItems: [{AdyenEx.Checkout.V72.SessionPatchLineItem, :t}],
      payable: :boolean,
      returnUrl: :string,
      sessionData: :string,
      splits: [{AdyenEx.Checkout.V72.SessionPatchSplit, :t}]
    ]
  end
end
