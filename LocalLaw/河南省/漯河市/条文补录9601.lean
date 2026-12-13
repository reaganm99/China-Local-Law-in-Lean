import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第三条（节选）　中小学校、幼儿园的规划建设，应当坚持政府主导、社会参与，科学规划、合理布局，依法管理、统筹建设的原则，保障中小学校、幼儿园规划建设与经济社会发展、人口变化相适应。
核对同一事项的多项行动记录
-/
def check_582952536ed1_3 : Rule :=
  ⟨"中小学校、幼儿园的规划建设，应当", ["坚持政府主导、社会参与", "科学规划、合理布局", "依法管理、统筹建设的原则", "保障中小学校、幼儿园规划建设与经济社会发展、人口变化相适应"]⟩
theorem rule_582952536ed1_3 (e : Evidence) :
    (review check_582952536ed1_3 e = .supported ↔
      check_582952536ed1_3.actions ≠ [] ∧ e.scope check_582952536ed1_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_582952536ed1_3.actions, e.action s = .yes) ∧
    (review check_582952536ed1_3 e = .gap ↔
      check_582952536ed1_3.actions ≠ [] ∧ e.scope check_582952536ed1_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_582952536ed1_3.actions, e.action s = .no) :=
  outcomes check_582952536ed1_3 e
example : tests check_582952536ed1_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第十三条（节选）　经批准的中小学校、幼儿园布局专项规划应当纳入城市、镇控制性详细规划予以落实，纳入乡规划、村庄规划统筹实施。
核对同一事项的多项行动记录
-/
def check_582952536ed1_13 : Rule :=
  ⟨"经批准的中小学校、幼儿园布局专项规划应当", ["纳入城市、镇控制性详细规划予以落实", "纳入乡规划、村庄规划统筹实施"]⟩
theorem rule_582952536ed1_13 (e : Evidence) :
    (review check_582952536ed1_13 e = .supported ↔
      check_582952536ed1_13.actions ≠ [] ∧ e.scope check_582952536ed1_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_582952536ed1_13.actions, e.action s = .yes) ∧
    (review check_582952536ed1_13 e = .gap ↔
      check_582952536ed1_13.actions ≠ [] ∧ e.scope check_582952536ed1_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_582952536ed1_13.actions, e.action s = .no) :=
  outcomes check_582952536ed1_13 e
example : tests check_582952536ed1_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《漯河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f985fa1a2c7c
原文节选
第十条（节选）　城市绿化应当注重层次、色彩和景观效果，注重植物生态习性、种植形式和植物群落的合理性、多样性，推广海绵绿地建设，加强城市生态修复和保护。
核对同一事项的多项行动记录
-/
def check_669c880f94e6_10 : Rule :=
  ⟨"城市绿化应当", ["注重层次、色彩和景观效果", "注重植物生态习性、种植形式和植物群落的合理性、多样性", "推广海绵绿地建设", "加强城市生态修复和保护"]⟩
theorem rule_669c880f94e6_10 (e : Evidence) :
    (review check_669c880f94e6_10 e = .supported ↔
      check_669c880f94e6_10.actions ≠ [] ∧ e.scope check_669c880f94e6_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_669c880f94e6_10.actions, e.action s = .yes) ∧
    (review check_669c880f94e6_10 e = .gap ↔
      check_669c880f94e6_10.actions ≠ [] ∧ e.scope check_669c880f94e6_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_669c880f94e6_10.actions, e.action s = .no) :=
  outcomes check_669c880f94e6_10 e
example : tests check_669c880f94e6_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
