import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第四条（节选）　忻城土司文化遗产保护应当坚持政府主导、社会参与、保护为主、科学规划、加强管理、合理利用的原则，正确处理经济社会发展与历史文化遗产保护的关系。
核对同一事项的多项行动记录
-/
def check_d6eb366b492e_4 : Rule :=
  ⟨"忻城土司文化遗产保护应当", ["坚持政府主导、社会参与、保护为主、科学规划、加强管理、合理利用的原则", "正确处理经济社会发展与历史文化遗产保护的关系"]⟩
theorem rule_d6eb366b492e_4 (e : Evidence) :
    (review check_d6eb366b492e_4 e = .supported ↔
      check_d6eb366b492e_4.actions ≠ [] ∧ e.scope check_d6eb366b492e_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d6eb366b492e_4.actions, e.action s = .yes) ∧
    (review check_d6eb366b492e_4 e = .gap ↔
      check_d6eb366b492e_4.actions ≠ [] ∧ e.scope check_d6eb366b492e_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d6eb366b492e_4.actions, e.action s = .no) :=
  outcomes check_d6eb366b492e_4 e
example : tests check_d6eb366b492e_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
