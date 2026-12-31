defmodule AdyenEx.Management.V3.Volume do
  @moduledoc """
  Provides struct and type for a Volume
  """

  @type t :: %__MODULE__{contactless: integer | nil, error: integer | nil, normal: integer | nil}

  defstruct [:contactless, :error, :normal]

  @doc false
  @spec __fields__(atom) :: keyword
  def __fields__(type \\ :t)

  def __fields__(:t) do
    [contactless: {:integer, "int32"}, error: {:integer, "int32"}, normal: {:integer, "int32"}]
  end
end
