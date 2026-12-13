import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《龙岩市客家文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852a0668da6cfa
原文节选
第四条（节选）　客家文化的保护应当坚持政府主导、群众主体、社会参与、保护优先、合理利用、创新发展的原则，尊重客家风俗、信仰和习惯，保持客家文化的真实性和完整性。
核对同一事项的多项行动记录
-/
def check_c731c0733e39_4 : Rule :=
  ⟨"客家文化的保护应当", ["坚持政府主导、群众主体、社会参与、保护优先、合理利用、创新发展的原则", "尊重客家风俗、信仰和习惯", "保持客家文化的真实性和完整性"]⟩
theorem rule_c731c0733e39_4 (e : Evidence) :
    (review check_c731c0733e39_4 e = .supported ↔
      check_c731c0733e39_4.actions ≠ [] ∧ e.scope check_c731c0733e39_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c731c0733e39_4.actions, e.action s = .yes) ∧
    (review check_c731c0733e39_4 e = .gap ↔
      check_c731c0733e39_4.actions ≠ [] ∧ e.scope check_c731c0733e39_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c731c0733e39_4.actions, e.action s = .no) :=
  outcomes check_c731c0733e39_4 e
example : tests check_c731c0733e39_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第四条（节选）　长汀水土流失区的生态文明建设应当坚持绿水青山就是金山银山的理念，坚持生态惠民、生态利民、生态为民，坚持党政主导、群众主体、社会参与、多策并举、以人为本、持之以恒的长汀经验，遵循依法促进、统筹规划、保护优先、预防为主、综合治理、全民参与、损害担责的原则。
核对同一事项的多项行动记录
-/
def check_02ca895d971c_4 : Rule :=
  ⟨"长汀水土流失区的生态文明建设应当", ["坚持绿水青山就是金山银山的理念", "坚持生态惠民、生态利民、生态为民", "坚持党政主导、群众主体、社会参与、多策并举、以人为本、持之以恒的长汀经验", "遵循依法促进、统筹规划、保护优先、预防为主、综合治理、全民参与、损害担责的原则"]⟩
theorem rule_02ca895d971c_4 (e : Evidence) :
    (review check_02ca895d971c_4 e = .supported ↔
      check_02ca895d971c_4.actions ≠ [] ∧ e.scope check_02ca895d971c_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_02ca895d971c_4.actions, e.action s = .yes) ∧
    (review check_02ca895d971c_4 e = .gap ↔
      check_02ca895d971c_4.actions ≠ [] ∧ e.scope check_02ca895d971c_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_02ca895d971c_4.actions, e.action s = .no) :=
  outcomes check_02ca895d971c_4 e
example : tests check_02ca895d971c_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
