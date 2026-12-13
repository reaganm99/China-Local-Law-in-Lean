import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《贵港市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2a821d7208f
原文节选
第四条（节选）　停车管理应当坚持统筹规划、建管并重、社会共治、便民利民的原则，建立以建设项目配建停车设施为主、路外公共停车设施为辅、路内停车泊位为补充的停车供给体系。
核对同一事项的多项行动记录
-/
def check_7701f799edc0_4 : Rule :=
  ⟨"停车管理应当", ["坚持统筹规划、建管并重、社会共治、便民利民的原则", "建立以建设项目配建停车设施为主、路外公共停车设施为辅、路内停车泊位为补充的停车供给体系"]⟩
theorem rule_7701f799edc0_4 (e : Evidence) :
    (review check_7701f799edc0_4 e = .supported ↔
      check_7701f799edc0_4.actions ≠ [] ∧ e.scope check_7701f799edc0_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7701f799edc0_4.actions, e.action s = .yes) ∧
    (review check_7701f799edc0_4 e = .gap ↔
      check_7701f799edc0_4.actions ≠ [] ∧ e.scope check_7701f799edc0_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7701f799edc0_4.actions, e.action s = .no) :=
  outcomes check_7701f799edc0_4 e
example : tests check_7701f799edc0_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
