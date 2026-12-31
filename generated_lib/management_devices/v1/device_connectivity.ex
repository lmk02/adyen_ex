defmodule AdyenEx.ManagementDevices.V1.DeviceConnectivity do
  @moduledoc """
  Provides struct and type for a DeviceConnectivity
  """

  @type t :: %__MODULE__{cellular: AdyenEx.ManagementDevices.V1.DeviceConnectivityEntry.t() | nil}

  defstruct [:cellular]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [cellular: {AdyenEx.ManagementDevices.V1.DeviceConnectivityEntry, :t}]
  end
end
