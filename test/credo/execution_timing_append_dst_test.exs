defmodule Credo.Execution.ExecutionTimingAppendDstTest do
  use ExUnit.Case, async: true
  alias Credo.Execution
  alias Credo.Execution.ExecutionTiming

  test "append/4 and append/3 timings can be queried with all/1, by_tag/2, and grouped_by_tag/2 without crashing" do
    exec = Execution.build() |> ExecutionTiming.start_server()
    ExecutionTiming.append(exec, [task: :a], 100, 50)
    ExecutionTiming.append({200, 30, :ok}, exec, [task: :a])

    assert ExecutionTiming.all(exec) == [{[task: :a], 100, 50}, {[task: :a], 200, 30}]
    assert length(ExecutionTiming.by_tag(exec, :task)) == 2
    assert ExecutionTiming.grouped_by_tag(exec, :task) == [{[task: :a, accumulated: true], nil, 80}]
  end
end
