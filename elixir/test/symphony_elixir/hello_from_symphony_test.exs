defmodule SymphonyElixir.HelloFromSymphonyTest do
  use SymphonyElixir.TestSupport

  test "orchestrator starts and returns an empty snapshot" do
    name = Module.concat(__MODULE__, :HelloOrchestrator)
    {:ok, pid} = Orchestrator.start_link(name: name)

    on_exit(fn ->
      if Process.alive?(pid), do: Process.exit(pid, :normal)
    end)

    snapshot = Orchestrator.snapshot(name, 5_000)
    assert %{running: [], retrying: [], polling: %{poll_interval_ms: 30_000}} = snapshot
  end
end
