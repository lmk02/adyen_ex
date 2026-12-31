defmodule AdyenEx.Management.V1.TransactionLimits do
  @moduledoc """
  Provides struct and type for a TransactionLimits
  """

  @type t :: %__MODULE__{maxAmount: integer | nil, minAmount: integer | nil}

  defstruct [:maxAmount, :minAmount]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [maxAmount: {:integer, "int64"}, minAmount: {:integer, "int64"}]
  end
end
