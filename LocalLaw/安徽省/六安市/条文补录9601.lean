import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《六安市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4556873f7e18
原文节选
第三条（节选）　矛盾纠纷预防化解工作应当坚持党委领导、政府主导、综治协调、多方参与、司法推动、法治保障，坚持属地管理、分级负责，坚持预防为主、预防与化解相结合。
核对同一事项的多项行动记录
-/
def check_9f4c4a6d8c16_3 : Rule :=
  ⟨"矛盾纠纷预防化解工作应当", ["坚持党委领导、政府主导、综治协调、多方参与、司法推动、法治保障", "坚持属地管理、分级负责", "坚持预防为主、预防与化解相结合"]⟩
theorem rule_9f4c4a6d8c16_3 (e : Evidence) :
    (review check_9f4c4a6d8c16_3 e = .supported ↔
      check_9f4c4a6d8c16_3.actions ≠ [] ∧ e.scope check_9f4c4a6d8c16_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9f4c4a6d8c16_3.actions, e.action s = .yes) ∧
    (review check_9f4c4a6d8c16_3 e = .gap ↔
      check_9f4c4a6d8c16_3.actions ≠ [] ∧ e.scope check_9f4c4a6d8c16_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9f4c4a6d8c16_3.actions, e.action s = .no) :=
  outcomes check_9f4c4a6d8c16_3 e
example : tests check_9f4c4a6d8c16_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
