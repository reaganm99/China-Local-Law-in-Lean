import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第五十九条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
核对同一事项的多项行动记录
-/
def check_f499fe853f4c_59 : Rule :=
  ⟨"提出地方性法规案，应当", ["同时提出地方性法规草案文本及其说明", "并提供必要的参阅资料"]⟩
theorem rule_f499fe853f4c_59 (e : Evidence) :
    (review check_f499fe853f4c_59 e = .supported ↔
      check_f499fe853f4c_59.actions ≠ [] ∧ e.scope check_f499fe853f4c_59.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f499fe853f4c_59.actions, e.action s = .yes) ∧
    (review check_f499fe853f4c_59 e = .gap ↔
      check_f499fe853f4c_59.actions ≠ [] ∧ e.scope check_f499fe853f4c_59.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f499fe853f4c_59.actions, e.action s = .no) :=
  outcomes check_f499fe853f4c_59 e
example : tests check_f499fe853f4c_59 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
