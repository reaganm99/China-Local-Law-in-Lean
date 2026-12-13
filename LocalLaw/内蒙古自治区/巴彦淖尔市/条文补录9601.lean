import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《巴彦淖尔市乌梁素海流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572b02523bc1
原文节选
第十二条（节选）　市、旗县区人民政府应当坚持山水林田湖草沙一体化保护和系统治理，引导社会资金参与流域生态环境保护与修复，建立健全流域生态保护与修复长效机制，提高流域生态环境承载能力。
核对同一事项的多项行动记录
-/
def check_48e279dddc45_12 : Rule :=
  ⟨"市、旗县区人民政府应当", ["坚持山水林田湖草沙一体化保护和系统治理", "引导社会资金参与流域生态环境保护与修复", "建立健全流域生态保护与修复长效机制", "提高流域生态环境承载能力"]⟩
theorem rule_48e279dddc45_12 (e : Evidence) :
    (review check_48e279dddc45_12 e = .supported ↔
      check_48e279dddc45_12.actions ≠ [] ∧ e.scope check_48e279dddc45_12.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_48e279dddc45_12.actions, e.action s = .yes) ∧
    (review check_48e279dddc45_12 e = .gap ↔
      check_48e279dddc45_12.actions ≠ [] ∧ e.scope check_48e279dddc45_12.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_48e279dddc45_12.actions, e.action s = .no) :=
  outcomes check_48e279dddc45_12 e
example : tests check_48e279dddc45_12 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
