defmodule AdyenEx.GeneratorTest do
  use ExUnit.Case, async: true

  alias AdyenEx.Generator

  @tag :tmp_dir
  test "lists generated folders whose spec is gone", %{tmp_dir: dir} do
    for path <- ["checkout/v71", "checkout/v999", "gone/v1"], do: File.mkdir_p!(Path.join(dir, path))

    assert Generator.stale_locations(dir) == [
             Path.join(dir, "checkout/v999"),
             Path.join(dir, "gone/v1")
           ]
  end

  test "returns nothing when the output path doesn't exist" do
    assert Generator.stale_locations("does/not/exist") == []
  end
end
