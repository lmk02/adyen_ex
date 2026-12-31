defmodule AdyenEx.Management.V1.Payment do
  @moduledoc """
  Provides struct and type for a Payment
  """

  @type t :: %__MODULE__{
          contactlessCurrency: String.t() | nil,
          hideMinorUnitsInCurrencies: [String.t()] | nil,
          manualKeyEntry: AdyenEx.Management.V1.ManualKeyEntry.t() | nil,
          preAuthorization: AdyenEx.Management.V1.PreAuthorization.t() | nil,
          preferredAlternativePaymentMethod: String.t() | nil,
          skipShopperAidSelection: boolean | nil,
          transactionLimits: AdyenEx.Management.V1.TransactionLimits.t() | nil
        }

  defstruct [
    :contactlessCurrency,
    :hideMinorUnitsInCurrencies,
    :manualKeyEntry,
    :preAuthorization,
    :preferredAlternativePaymentMethod,
    :skipShopperAidSelection,
    :transactionLimits
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      contactlessCurrency: :string,
      hideMinorUnitsInCurrencies: [:string],
      manualKeyEntry: {AdyenEx.Management.V1.ManualKeyEntry, :t},
      preAuthorization: {AdyenEx.Management.V1.PreAuthorization, :t},
      preferredAlternativePaymentMethod: :string,
      skipShopperAidSelection: :boolean,
      transactionLimits: {AdyenEx.Management.V1.TransactionLimits, :t}
    ]
  end
end
