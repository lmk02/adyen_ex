defmodule AdyenEx.Management.V3.Accessibility do
  @moduledoc """
  Provides struct and type for a Accessibility
  """

  @type t :: %__MODULE__{
          showAccessibilityButton: boolean | nil,
          supportAccessibility: boolean | nil
        }

  defstruct [:showAccessibilityButton, :supportAccessibility]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [showAccessibilityButton: :boolean, supportAccessibility: :boolean]
  end
end
