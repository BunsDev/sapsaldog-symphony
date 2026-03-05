defmodule SymphonyElixir.HelloTest do
  use ExUnit.Case

  test "hello/0 returns greeting" do
    assert SymphonyElixir.hello() == "Hello from Symphony!"
  end
end
