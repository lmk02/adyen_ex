defmodule AdyenEx.Checkout.V72.StoredPaymentMethodResource do
  @moduledoc """
  Provides struct and type for a StoredPaymentMethodResource
  """

  @type t :: %__MODULE__{
          alias: String.t() | nil,
          aliasType: String.t() | nil,
          billingAddress: AdyenEx.Checkout.V72.Address.t() | nil,
          brand: String.t() | nil,
          cardBin: String.t() | nil,
          createdAt: DateTime.t() | nil,
          expiryMonth: String.t() | nil,
          expiryYear: String.t() | nil,
          externalResponseCode: String.t() | nil,
          externalTokenReference: String.t() | nil,
          firstPspReference: String.t() | nil,
          holderName: String.t() | nil,
          iban: String.t() | nil,
          id: String.t() | nil,
          issuerName: String.t() | nil,
          lastFour: String.t() | nil,
          mandate: AdyenEx.Checkout.V72.TokenMandate.t() | nil,
          name: String.t() | nil,
          networkTxReference: String.t() | nil,
          opi: AdyenEx.Checkout.V72.OpiResponse.t() | nil,
          ownerName: String.t() | nil,
          shopperEmail: String.t() | nil,
          shopperReference: String.t() | nil,
          supportedRecurringProcessingModels: [String.t()] | nil,
          transactionLinkId: String.t() | nil,
          type: String.t() | nil
        }

  defstruct [
    :alias,
    :aliasType,
    :billingAddress,
    :brand,
    :cardBin,
    :createdAt,
    :expiryMonth,
    :expiryYear,
    :externalResponseCode,
    :externalTokenReference,
    :firstPspReference,
    :holderName,
    :iban,
    :id,
    :issuerName,
    :lastFour,
    :mandate,
    :name,
    :networkTxReference,
    :opi,
    :ownerName,
    :shopperEmail,
    :shopperReference,
    :supportedRecurringProcessingModels,
    :transactionLinkId,
    :type
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      alias: :string,
      aliasType: :string,
      billingAddress: {AdyenEx.Checkout.V72.Address, :t},
      brand: :string,
      cardBin: :string,
      createdAt: {:string, "date-time"},
      expiryMonth: :string,
      expiryYear: :string,
      externalResponseCode: :string,
      externalTokenReference: :string,
      firstPspReference: :string,
      holderName: :string,
      iban: :string,
      id: :string,
      issuerName: :string,
      lastFour: :string,
      mandate: {AdyenEx.Checkout.V72.TokenMandate, :t},
      name: :string,
      networkTxReference: :string,
      opi: {AdyenEx.Checkout.V72.OpiResponse, :t},
      ownerName: :string,
      shopperEmail: :string,
      shopperReference: :string,
      supportedRecurringProcessingModels: [:string],
      transactionLinkId: :string,
      type: :string
    ]
  end
end
