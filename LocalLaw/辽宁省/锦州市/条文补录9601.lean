import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第二十一条（节选）　起草地方性法规应当深入调查研究，总结实践经验，广泛听取有关机关、组织、市人民代表大会代表和社会公众的意见。
核对同一事项的多项行动记录
-/
def check_66e50e816a9c_21 : Rule :=
  ⟨"起草地方性法规应当", ["深入调查研究", "总结实践经验", "广泛听取有关机关、组织、市人民代表大会代表和社会公众的意见"]⟩
theorem rule_66e50e816a9c_21 (e : Evidence) :
    (review check_66e50e816a9c_21 e = .supported ↔
      check_66e50e816a9c_21.actions ≠ [] ∧ e.scope check_66e50e816a9c_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_66e50e816a9c_21.actions, e.action s = .yes) ∧
    (review check_66e50e816a9c_21 e = .gap ↔
      check_66e50e816a9c_21.actions ≠ [] ∧ e.scope check_66e50e816a9c_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_66e50e816a9c_21.actions, e.action s = .no) :=
  outcomes check_66e50e816a9c_21 e
example : tests check_66e50e816a9c_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
