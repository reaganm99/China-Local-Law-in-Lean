import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第九条（节选）　公益性公墓应当保持公益属性，鼓励社会力量捐资、捐建。
核对同一事项的多项行动记录
-/
def check_dad7e0fe9aa0_9 : Rule :=
  ⟨"公益性公墓应当", ["保持公益属性", "鼓励社会力量捐资、捐建"]⟩
theorem rule_dad7e0fe9aa0_9 (e : Evidence) :
    (review check_dad7e0fe9aa0_9 e = .supported ↔
      check_dad7e0fe9aa0_9.actions ≠ [] ∧ e.scope check_dad7e0fe9aa0_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dad7e0fe9aa0_9.actions, e.action s = .yes) ∧
    (review check_dad7e0fe9aa0_9 e = .gap ↔
      check_dad7e0fe9aa0_9.actions ≠ [] ∧ e.scope check_dad7e0fe9aa0_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dad7e0fe9aa0_9.actions, e.action s = .no) :=
  outcomes check_dad7e0fe9aa0_9 e
example : tests check_dad7e0fe9aa0_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
