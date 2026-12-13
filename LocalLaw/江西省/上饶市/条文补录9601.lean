import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第四条（节选）　弋阳腔保护传承应当践行社会主义核心价值观，遵循政府主导、社会参与、保护为主、融合创新的原则。
核对同一事项的多项行动记录
-/
def check_40f0c8934f18_4 : Rule :=
  ⟨"弋阳腔保护传承应当", ["践行社会主义核心价值观", "遵循政府主导、社会参与、保护为主、融合创新的原则"]⟩
theorem rule_40f0c8934f18_4 (e : Evidence) :
    (review check_40f0c8934f18_4 e = .supported ↔
      check_40f0c8934f18_4.actions ≠ [] ∧ e.scope check_40f0c8934f18_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_40f0c8934f18_4.actions, e.action s = .yes) ∧
    (review check_40f0c8934f18_4 e = .gap ↔
      check_40f0c8934f18_4.actions ≠ [] ∧ e.scope check_40f0c8934f18_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_40f0c8934f18_4.actions, e.action s = .no) :=
  outcomes check_40f0c8934f18_4 e
example : tests check_40f0c8934f18_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
