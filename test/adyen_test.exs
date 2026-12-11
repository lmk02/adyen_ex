defmodule AdyenExTest do
  use ExUnit.Case

  doctest AdyenEx

  test "version returns the library version" do
    assert AdyenEx.version() == Mix.Project.config()[:version]
  end
end
