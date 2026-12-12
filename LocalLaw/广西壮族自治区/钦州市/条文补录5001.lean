import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第二条（节选）　本条例适用于本市行政区域内市、县（区）人民政府所在地的城市建成区以及其他实行城市化管理的区域。
地域与主事项核对
-/
def check_b837ab368e97_2 : Rule := ⟨"本市行政区域内", "市、县（区）人民政府所在地的城市建成区以及其他实行城市化管理的区域", none⟩
theorem rule_b837ab368e97_2 (e : Evidence) :
    matched (review check_b837ab368e97_2 e) ↔ (e check_b837ab368e97_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b837ab368e97_2).excluded = .no ∧
      ((e check_b837ab368e97_2).primary "市、县（区）人民政府所在地的城市建成区以及其他实行城市化管理的区域" = .yes ∨ extensionFact check_b837ab368e97_2 (e check_b837ab368e97_2) = .yes) :=
  review_iff check_b837ab368e97_2 e
example : tests check_b837ab368e97_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
