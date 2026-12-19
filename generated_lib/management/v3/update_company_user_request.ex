defmodule AdyenEx.Management.V3.UpdateCompanyUserRequest do
  @moduledoc """
  Provides struct and type for a UpdateCompanyUserRequest
  """

  @type t :: %__MODULE__{
          accountAccess: AdyenEx.Management.V3.AccountAccess.t() | nil,
          accountGroups: [String.t()] | nil,
          active: boolean | nil,
          associatedMerchantAccounts: [String.t()] | nil,
          email: String.t() | nil,
          loginMethod: String.t() | nil,
          name: AdyenEx.Management.V3.Name2.t() | nil,
          roles: [String.t()] | nil,
          timeZoneCode: String.t() | nil
        }

  defstruct [
    :accountAccess,
    :accountGroups,
    :active,
    :associatedMerchantAccounts,
    :email,
    :loginMethod,
    :name,
    :roles,
    :timeZoneCode
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      accountAccess: {AdyenEx.Management.V3.AccountAccess, :t},
      accountGroups: [:string],
      active: :boolean,
      associatedMerchantAccounts: [:string],
      email: :string,
      loginMethod: :string,
      name: {AdyenEx.Management.V3.Name2, :t},
      roles: [:string],
      timeZoneCode: :string
    ]
  end
end
