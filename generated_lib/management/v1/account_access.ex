defmodule AdyenEx.Management.V1.AccountAccess do
  @moduledoc """
  Provides struct and type for a AccountAccess
  """

  @type t :: %__MODULE__{
          accountGroups: [String.t()],
          company: boolean,
          merchantAccounts: [String.t()]
        }

  defstruct [:accountGroups, :company, :merchantAccounts]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [accountGroups: [:string], company: :boolean, merchantAccounts: [:string]]
  end
end
