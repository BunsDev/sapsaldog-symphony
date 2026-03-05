defmodule SymphonyElixir.HelloTest do
  use ExUnit.Case, async: true

  test "hello/0 returns greeting" do
    assert SymphonyElixir.hello() == "Hello from Symphony!"
  end
end
