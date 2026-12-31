defmodule AdyenEx.Management.V3.ManualKeyEntry do
  @moduledoc """
  Provides struct and type for a ManualKeyEntry
  """

  @type t :: %__MODULE__{maxAmount: integer | nil}

  defstruct [:maxAmount]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [maxAmount: {:integer, "int32"}]
  end
end
