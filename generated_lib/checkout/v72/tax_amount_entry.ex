defmodule AdyenEx.Checkout.V72.TaxAmountEntry do
  @moduledoc """
  Provides struct and type for a TaxAmountEntry
  """

  @type t :: %__MODULE__{taxAmount: AdyenEx.Checkout.V72.Amount.t(), type: String.t()}

  defstruct [:taxAmount, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [taxAmount: {AdyenEx.Checkout.V72.Amount, :t}, type: {:enum, ["brCbs", "brIbs"]}]
  end
end
