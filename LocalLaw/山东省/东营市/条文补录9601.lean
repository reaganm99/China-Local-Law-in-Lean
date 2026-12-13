import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
原文节选
第十七条（节选）　起草地方性法规草案应当深入调查研究，广泛听取有关机关、组织、人民代表大会代表和社会公众的意见。
核对同一事项的多项行动记录
-/
def check_797c8ad1598d_17 : Rule :=
  ⟨"起草地方性法规草案应当", ["深入调查研究", "广泛听取有关机关、组织、人民代表大会代表和社会公众的意见"]⟩
theorem rule_797c8ad1598d_17 (e : Evidence) :
    (review check_797c8ad1598d_17 e = .supported ↔
      check_797c8ad1598d_17.actions ≠ [] ∧ e.scope check_797c8ad1598d_17.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_797c8ad1598d_17.actions, e.action s = .yes) ∧
    (review check_797c8ad1598d_17 e = .gap ↔
      check_797c8ad1598d_17.actions ≠ [] ∧ e.scope check_797c8ad1598d_17.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_797c8ad1598d_17.actions, e.action s = .no) :=
  outcomes check_797c8ad1598d_17 e
example : tests check_797c8ad1598d_17 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
