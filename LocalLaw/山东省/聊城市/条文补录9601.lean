import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第四条（节选）　文明行为促进工作应当构建政府组织实施、各方分工负责、全社会共同参与的工作机制，保障本市文明行为促进工作持续、有效开展。
核对同一事项的多项行动记录
-/
def check_fe26c23acc48_4 : Rule :=
  ⟨"文明行为促进工作应当", ["构建政府组织实施、各方分工负责、全社会共同参与的工作机制", "保障本市文明行为促进工作持续、有效开展"]⟩
theorem rule_fe26c23acc48_4 (e : Evidence) :
    (review check_fe26c23acc48_4 e = .supported ↔
      check_fe26c23acc48_4.actions ≠ [] ∧ e.scope check_fe26c23acc48_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fe26c23acc48_4.actions, e.action s = .yes) ∧
    (review check_fe26c23acc48_4 e = .gap ↔
      check_fe26c23acc48_4.actions ≠ [] ∧ e.scope check_fe26c23acc48_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fe26c23acc48_4.actions, e.action s = .no) :=
  outcomes check_fe26c23acc48_4 e
example : tests check_fe26c23acc48_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
