import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第七条（节选）　市、芝罘区人民政府应当科学规划岛上建筑风格、园林绿化、景观照明、街道界面、户外广告等，优化人居环境，保持岛上风貌，维护生态平衡。
核对同一事项的多项行动记录
-/
def check_80597f13aeed_7 : Rule :=
  ⟨"市、芝罘区人民政府应当", ["科学规划岛上建筑风格、园林绿化、景观照明、街道界面、户外广告等", "优化人居环境", "保持岛上风貌", "维护生态平衡"]⟩
theorem rule_80597f13aeed_7 (e : Evidence) :
    (review check_80597f13aeed_7 e = .supported ↔
      check_80597f13aeed_7.actions ≠ [] ∧ e.scope check_80597f13aeed_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_80597f13aeed_7.actions, e.action s = .yes) ∧
    (review check_80597f13aeed_7 e = .gap ↔
      check_80597f13aeed_7.actions ≠ [] ∧ e.scope check_80597f13aeed_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_80597f13aeed_7.actions, e.action s = .no) :=
  outcomes check_80597f13aeed_7 e
example : tests check_80597f13aeed_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
