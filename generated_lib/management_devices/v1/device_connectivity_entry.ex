defmodule AdyenEx.ManagementDevices.V1.DeviceConnectivityEntry do
  @moduledoc """
  Provides struct and type for a DeviceConnectivityEntry
  """

  @type t :: %__MODULE__{
          iccid: String.t() | nil,
          ipAddress: String.t() | nil,
          macAddress: String.t() | nil
        }

  defstruct [:iccid, :ipAddress, :macAddress]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [iccid: :string, ipAddress: :string, macAddress: :string]
  end
end
