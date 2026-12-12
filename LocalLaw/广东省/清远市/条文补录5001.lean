import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《清远市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed36e7e612304
原文节选
第二条（节选）　本市行政区域内暴雨灾害预警、响应及其相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_c983fd148268_2 : Rule := ⟨"本市行政区域内", "暴雨灾害预警、响应", (some "及其相关管理活动")⟩
theorem rule_c983fd148268_2 (e : Evidence) :
    matched (review check_c983fd148268_2 e) ↔ (e check_c983fd148268_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c983fd148268_2).excluded = .no ∧
      ((e check_c983fd148268_2).primary "暴雨灾害预警、响应" = .yes ∨ extensionFact check_c983fd148268_2 (e check_c983fd148268_2) = .yes) :=
  review_iff check_c983fd148268_2 e
example : tests check_c983fd148268_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第二条（节选）　本市行政区域内饮用水源保护范围的划定、饮用水源水质保护、监督管理适用本条例。
地域与主事项核对
-/
def check_7cddae4f5473_2 : Rule := ⟨"本市行政区域内", "饮用水源保护范围的划定、饮用水源水质保护、监督管理", none⟩
theorem rule_7cddae4f5473_2 (e : Evidence) :
    matched (review check_7cddae4f5473_2 e) ↔ (e check_7cddae4f5473_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7cddae4f5473_2).excluded = .no ∧
      ((e check_7cddae4f5473_2).primary "饮用水源保护范围的划定、饮用水源水质保护、监督管理" = .yes ∨ extensionFact check_7cddae4f5473_2 (e check_7cddae4f5473_2) = .yes) :=
  review_iff check_7cddae4f5473_2 e
example : tests check_7cddae4f5473_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
