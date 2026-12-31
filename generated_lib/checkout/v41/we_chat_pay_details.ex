defmodule AdyenEx.Checkout.V41.WeChatPayDetails do
  @moduledoc """
  Provides struct and type for a WeChatPayDetails
  """

  @type t :: %__MODULE__{
          checkoutAttemptId: String.t() | nil,
          recurringDetailReference: String.t() | nil,
          type: String.t() | nil
        }

  defstruct [:checkoutAttemptId, :recurringDetailReference, :type]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      checkoutAttemptId: :string,
      recurringDetailReference: :string,
      type: {:enum, ["wechatpay", "wechatpay_pos"]}
    ]
  end
end
