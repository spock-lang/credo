defmodule Credo.Execution.TimingSpanCtxDstTest do
  use ExUnit.Case, async: true
  alias Credo.Execution
  alias Credo.Execution.{ExecutionTiming, Timing}

  test "record_event/3 works on default span context and record_span/4 restores parent context after exception" do
    Process.delete(:credo_span_ctx)
    exec = Execution.build() |> ExecutionTiming.start_server()

    exec = Timing.record_event(exec, :before_span, %{k: :v})
    assert length(Timing.get_span_ctx().events) == 1

    before_ctx = Timing.get_span_ctx()
    assert_raise RuntimeError, "boom", fn ->
      Timing.record_span(exec, :failing_span, [], fn -> raise "boom" end)
    end

    assert Timing.get_span_ctx().span_id == before_ctx.span_id
  end
end
