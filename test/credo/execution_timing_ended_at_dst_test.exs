defmodule Credo.Execution.ExecutionTimingEndedAtDstTest do
  use ExUnit.Case, async: true
  alias Credo.Execution
  alias Credo.Execution.ExecutionTiming

  test "ended_at/1 returns the latest timestamp plus duration across all recorded spans" do
    exec = Execution.build() |> ExecutionTiming.start_server()
    ExecutionTiming.append(exec, %{span_id: <<1>>, parent_span_id: nil, events: []}, :s1, [], 100, 10)
    ExecutionTiming.append(exec, %{span_id: <<2>>, parent_span_id: <<1>>, events: []}, :s2, [], 200, 50)
    ExecutionTiming.append(exec, %{span_id: <<3>>, parent_span_id: <<1>>, events: []}, :s3, [], 210, 5)

    assert ExecutionTiming.started_at(exec) == 100
    assert ExecutionTiming.ended_at(exec) == 250
  end
end
