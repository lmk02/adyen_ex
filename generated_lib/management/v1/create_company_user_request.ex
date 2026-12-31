defmodule AdyenEx.Management.V1.CreateCompanyUserRequest do
  @moduledoc """
  Provides struct and type for a CreateCompanyUserRequest
  """

  @type t :: %__MODULE__{
          accountAccess: AdyenEx.Management.V1.AccountAccess.t() | nil,
          accountGroups: [String.t()] | nil,
          associatedMerchantAccounts: [String.t()] | nil,
          email: String.t(),
          loginMethod: String.t() | nil,
          name: AdyenEx.Management.V1.Name.t(),
          roles: [String.t()] | nil,
          timeZoneCode: String.t() | nil,
          username: String.t()
        }

  defstruct [
    :accountAccess,
    :accountGroups,
    :associatedMerchantAccounts,
    :email,
    :loginMethod,
    :name,
    :roles,
    :timeZoneCode,
    :username
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      accountAccess: {AdyenEx.Management.V1.AccountAccess, :t},
      accountGroups: [:string],
      associatedMerchantAccounts: [:string],
      email: :string,
      loginMethod: :string,
      name: {AdyenEx.Management.V1.Name, :t},
      roles: [:string],
      timeZoneCode: :string,
      username: :string
    ]
  end
end
