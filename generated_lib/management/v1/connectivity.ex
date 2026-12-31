defmodule AdyenEx.Management.V1.Connectivity do
  @moduledoc """
  Provides struct and type for a Connectivity
  """

  @type t :: %__MODULE__{
          sim2Apn: String.t() | nil,
          simcardStatus: String.t() | nil,
          terminalIPAddressURL: AdyenEx.Management.V1.EventUrl.t() | nil
        }

  defstruct [:sim2Apn, :simcardStatus, :terminalIPAddressURL]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      sim2Apn: :string,
      simcardStatus: {:enum, ["ACTIVATED", "INVENTORY"]},
      terminalIPAddressURL: {AdyenEx.Management.V1.EventUrl, :t}
    ]
  end
end
