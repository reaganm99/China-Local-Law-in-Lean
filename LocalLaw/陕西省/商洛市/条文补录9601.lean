import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《商洛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feae26cc81ac9
原文节选
第二十二条（节选）　单位存放煤炭、煤矸石、煤渣、煤灰等物料，应当采取防燃措施，防止大气污染。
核对同一事项的多项行动记录
-/
def check_b5e6b62656eb_22 : Rule :=
  ⟨"单位存放煤炭、煤矸石、煤渣、煤灰等物料，应当", ["采取防燃措施", "防止大气污染"]⟩
theorem rule_b5e6b62656eb_22 (e : Evidence) :
    (review check_b5e6b62656eb_22 e = .supported ↔
      check_b5e6b62656eb_22.actions ≠ [] ∧ e.scope check_b5e6b62656eb_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b5e6b62656eb_22.actions, e.action s = .yes) ∧
    (review check_b5e6b62656eb_22 e = .gap ↔
      check_b5e6b62656eb_22.actions ≠ [] ∧ e.scope check_b5e6b62656eb_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b5e6b62656eb_22.actions, e.action s = .no) :=
  outcomes check_b5e6b62656eb_22 e
example : tests check_b5e6b62656eb_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
