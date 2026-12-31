defmodule AdyenEx.ManagementDevices.V1.DeviceAssignment do
  @moduledoc """
  Provides struct and type for a DeviceAssignment
  """

  @type t :: %__MODULE__{
          companyId: String.t() | nil,
          merchantId: String.t() | nil,
          status: String.t() | nil,
          storeId: String.t() | nil
        }

  defstruct [:companyId, :merchantId, :status, :storeId]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [companyId: :string, merchantId: :string, status: :string, storeId: :string]
  end
end
