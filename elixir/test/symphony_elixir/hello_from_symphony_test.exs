defmodule SymphonyElixir.HelloFromSymphonyTest do
  use ExUnit.Case, async: true

  test "SymphonyElixir module is available and exports start_link" do
    {:module, _} = Code.ensure_loaded(SymphonyElixir)
    assert function_exported?(SymphonyElixir, :start_link, 0)
    assert function_exported?(SymphonyElixir, :start_link, 1)
  end

  test "SymphonyElixir module has documentation" do
    {:docs_v1, _, _, _, module_doc, _, _} = Code.fetch_docs(SymphonyElixir)
    assert module_doc != :hidden
    assert module_doc != :none
  end
end
