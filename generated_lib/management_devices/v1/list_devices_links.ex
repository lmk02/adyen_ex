defmodule AdyenEx.ManagementDevices.V1.ListDevicesLinks do
  @moduledoc """
  Provides struct and type for a ListDevicesLinks
  """

  @type t :: %__MODULE__{
          first: AdyenEx.ManagementDevices.V1.ListDevicesLinksElement.t(),
          next: AdyenEx.ManagementDevices.V1.ListDevicesLinksElement.t() | nil,
          self: AdyenEx.ManagementDevices.V1.ListDevicesLinksElement.t()
        }

  defstruct [:first, :next, :self]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      first: {AdyenEx.ManagementDevices.V1.ListDevicesLinksElement, :t},
      next: {AdyenEx.ManagementDevices.V1.ListDevicesLinksElement, :t},
      self: {AdyenEx.ManagementDevices.V1.ListDevicesLinksElement, :t}
    ]
  end
end
