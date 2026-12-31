defmodule AdyenEx.BalancePlatform.V2.CloseSalesDayResponse do
  @moduledoc """
  Provides struct and type for a CloseSalesDayResponse
  """

  @type t :: %__MODULE__{closedSalesDay: Date.t()}

  defstruct [:closedSalesDay]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [closedSalesDay: {:string, "date"}]
  end
end
