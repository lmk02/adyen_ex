defmodule AdyenEx.ManagementDevices.V1.DeviceIntegration do
  @moduledoc """
  Provides struct and type for a DeviceIntegration
  """

  @type t :: %__MODULE__{
          expiresAt: DateTime.t() | nil,
          status: String.t() | nil,
          type: String.t() | nil,
          version: String.t() | nil
        }

  defstruct [:expiresAt, :status, :type, :version]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      expiresAt: {:string, "date-time"},
      status: :string,
      type: {:enum, ["merchantApp", "adyenPaymentsApp"]},
      version: :string
    ]
  end
end
