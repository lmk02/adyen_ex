defmodule AdyenEx.ManagementDevices.V1.ListDevicesResponse do
  @moduledoc """
  Provides struct and type for a ListDevicesResponse
  """

  @type t :: %__MODULE__{
          _links: AdyenEx.ManagementDevices.V1.ListDevicesLinks.t() | nil,
          devices: [AdyenEx.ManagementDevices.V1.DeviceResponse.t()] | nil
        }

  defstruct [:_links, :devices]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      _links: {AdyenEx.ManagementDevices.V1.ListDevicesLinks, :t},
      devices: [{AdyenEx.ManagementDevices.V1.DeviceResponse, :t}]
    ]
  end
end
