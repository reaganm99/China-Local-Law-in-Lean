import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《孝感市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936a885247a75
原文节选
第二条（节选）　本条例适用于本市行政区域内既有住宅加装电梯工作及其相关活动。
地域与主事项核对
-/
def check_20238084f8b0_2 : Rule := ⟨"本市行政区域内", "既有住宅加装电梯工作及其相关活动", none⟩
theorem rule_20238084f8b0_2 (e : Evidence) :
    matched (review check_20238084f8b0_2 e) ↔ (e check_20238084f8b0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_20238084f8b0_2).excluded = .no ∧
      ((e check_20238084f8b0_2).primary "既有住宅加装电梯工作及其相关活动" = .yes ∨ extensionFact check_20238084f8b0_2 (e check_20238084f8b0_2) = .yes) :=
  review_iff check_20238084f8b0_2 e
example : tests check_20238084f8b0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第二条（节选）　本条例适用于本市行政区域内孝感麻糖米酒的工艺保护、文化传承、品牌建设、产业发展及其相关监督管理等活动。
地域与主事项核对
-/
def check_7a7881f19f3e_2 : Rule := ⟨"本市行政区域内", "孝感麻糖米酒的工艺保护、文化传承、品牌建设、产业发展及其相关监督管理等活动", none⟩
theorem rule_7a7881f19f3e_2 (e : Evidence) :
    matched (review check_7a7881f19f3e_2 e) ↔ (e check_7a7881f19f3e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7a7881f19f3e_2).excluded = .no ∧
      ((e check_7a7881f19f3e_2).primary "孝感麻糖米酒的工艺保护、文化传承、品牌建设、产业发展及其相关监督管理等活动" = .yes ∨ extensionFact check_7a7881f19f3e_2 (e check_7a7881f19f3e_2) = .yes) :=
  review_iff check_7a7881f19f3e_2 e
example : tests check_7a7881f19f3e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
