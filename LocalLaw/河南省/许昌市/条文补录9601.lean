import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第三十二条（节选）　政务服务部门应当加强对各自领域内行政审批中介服务机构的监管，建立信用监管与惩戒退出相结合的工作机制。
核对同一事项的多项行动记录
-/
def check_c8ebe208d210_32 : Rule :=
  ⟨"政务服务部门应当", ["加强对各自领域内行政审批中介服务机构的监管", "建立信用监管与惩戒退出相结合的工作机制"]⟩
theorem rule_c8ebe208d210_32 (e : Evidence) :
    (review check_c8ebe208d210_32 e = .supported ↔
      check_c8ebe208d210_32.actions ≠ [] ∧ e.scope check_c8ebe208d210_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c8ebe208d210_32.actions, e.action s = .yes) ∧
    (review check_c8ebe208d210_32 e = .gap ↔
      check_c8ebe208d210_32.actions ≠ [] ∧ e.scope check_c8ebe208d210_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c8ebe208d210_32.actions, e.action s = .no) :=
  outcomes check_c8ebe208d210_32 e
example : tests check_c8ebe208d210_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
