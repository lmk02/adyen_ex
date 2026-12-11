defmodule Mix.Tasks.Adyen.GenTest do
  # Not async because the Mix shell is global
  use ExUnit.Case, async: false

  setup do
    original = Mix.shell()
    Mix.shell(Mix.Shell.Process)
    on_exit(fn -> Mix.shell(original) end)
  end

  test "fails when a requested service has no spec" do
    assert_raise Mix.Error, fn -> Mix.Tasks.Adyen.Gen.run(["NoSuchService:v1"]) end
  end
end
