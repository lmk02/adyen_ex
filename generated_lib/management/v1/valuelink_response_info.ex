defmodule AdyenEx.Management.V1.ValuelinkResponseInfo do
  @moduledoc """
  Provides struct and type for a ValuelinkResponseInfo
  """

  @type t :: %__MODULE__{
          alternateMerchantNumber: String.t() | nil,
          authorisationMid: String.t() | nil,
          pinSupport: String.t() | nil
        }

  defstruct [:alternateMerchantNumber, :authorisationMid, :pinSupport]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      alternateMerchantNumber: :string,
      authorisationMid: :string,
      pinSupport: {:enum, ["PIN", "NO PIN"]}
    ]
  end
end
