defmodule AdyenEx.Management.V1.PreAuthorization do
  @moduledoc """
  Provides struct and type for a PreAuthorization
  """

  @type t :: %__MODULE__{enabled: boolean | nil, excludedFundingSources: [String.t()] | nil}

  defstruct [:enabled, :excludedFundingSources]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [enabled: :boolean, excludedFundingSources: [enum: ["debit", "prepaid"]]]
  end
end
