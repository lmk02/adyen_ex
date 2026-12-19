defmodule AdyenEx.Management.V1.Hardware do
  @moduledoc """
  Provides struct and type for a Hardware
  """

  @type t :: %__MODULE__{
          accessibility: AdyenEx.Management.V1.Accessibility.t() | nil,
          displayMaximumBackLight: integer | nil,
          maintenanceInterval: integer | nil,
          resetTotalsHour: integer | nil,
          restartHour: integer | nil,
          volume: AdyenEx.Management.V1.Volume.t() | nil
        }

  defstruct [
    :accessibility,
    :displayMaximumBackLight,
    :maintenanceInterval,
    :resetTotalsHour,
    :restartHour,
    :volume
  ]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [
      accessibility: {AdyenEx.Management.V1.Accessibility, :t},
      displayMaximumBackLight: {:integer, "int32"},
      maintenanceInterval: {:integer, "int32"},
      resetTotalsHour: {:integer, "int32"},
      restartHour: {:integer, "int32"},
      volume: {AdyenEx.Management.V1.Volume, :t}
    ]
  end
end
