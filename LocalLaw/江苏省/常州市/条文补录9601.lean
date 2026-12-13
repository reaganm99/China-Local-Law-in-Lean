import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十二条（节选）　常务委员会会议审议地方性法规案，应当安排必要的时间，保证常务委员会组成人员充分发表意见。
核对同一事项的多项行动记录
-/
def check_35f278c2ae71_42 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", ["安排必要的时间", "保证常务委员会组成人员充分发表意见"]⟩
theorem rule_35f278c2ae71_42 (e : Evidence) :
    (review check_35f278c2ae71_42 e = .supported ↔
      check_35f278c2ae71_42.actions ≠ [] ∧ e.scope check_35f278c2ae71_42.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_35f278c2ae71_42.actions, e.action s = .yes) ∧
    (review check_35f278c2ae71_42 e = .gap ↔
      check_35f278c2ae71_42.actions ≠ [] ∧ e.scope check_35f278c2ae71_42.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_35f278c2ae71_42.actions, e.action s = .no) :=
  outcomes check_35f278c2ae71_42 e
example : tests check_35f278c2ae71_42 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
