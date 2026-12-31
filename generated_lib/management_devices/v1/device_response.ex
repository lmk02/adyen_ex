defmodule AdyenEx.ManagementDevices.V1.DeviceResponse do
  @moduledoc """
  Provides struct and type for a DeviceResponse
  """

  @type t :: %__MODULE__{
          applicationFirmwareVersion: String.t() | nil,
          assignment: AdyenEx.ManagementDevices.V1.DeviceAssignment.t() | nil,
          bluetoothFirmwareVersion: String.t() | nil,
          connectivity: AdyenEx.ManagementDevices.V1.DeviceConnectivity.t() | nil,
          firmwareVersion: String.t() | nil,
          id: String.t(),
          integration: AdyenEx.ManagementDevices.V1.DeviceIntegration.t() | nil,
          model: String.t() | nil,
          osStatus: String.t() | nil,
          osVersion: String.t() | nil,
          platform: String.t() | nil,
          serialNumber: String.t() | nil,
          type: String.t()
        }

  defstruct [
    :applicationFirmwareVersion,
    :assignment,
    :bluetoothFirmwareVersion,
    :connectivity,
    :firmwareVersion,
    :id,
    :integration,
    :model,
    :osStatus,
    :osVersion,
    :platform,
    :serialNumber,
    :type
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      applicationFirmwareVersion: :string,
      assignment: {AdyenEx.ManagementDevices.V1.DeviceAssignment, :t},
      bluetoothFirmwareVersion: :string,
      connectivity: {AdyenEx.ManagementDevices.V1.DeviceConnectivity, :t},
      firmwareVersion: :string,
      id: :string,
      integration: {AdyenEx.ManagementDevices.V1.DeviceIntegration, :t},
      model: :string,
      osStatus: :string,
      osVersion: :string,
      platform: :string,
      serialNumber: :string,
      type: :string
    ]
  end
end
