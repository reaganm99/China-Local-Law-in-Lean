import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第二条（节选）　本市行政区域内的住宅小区物业管理活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_0c0536d35958_2 : Rule := ⟨"本市行政区域内", "的住宅小区物业管理活动", (some "及其监督管理")⟩
theorem rule_0c0536d35958_2 (e : Evidence) :
    matched (review check_0c0536d35958_2 e) ↔ (e check_0c0536d35958_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0c0536d35958_2).excluded = .no ∧
      ((e check_0c0536d35958_2).primary "的住宅小区物业管理活动" = .yes ∨ extensionFact check_0c0536d35958_2 (e check_0c0536d35958_2) = .yes) :=
  review_iff check_0c0536d35958_2 e
example : tests check_0c0536d35958_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《东莞市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e18bf806e42
原文节选
第二条（节选）　本条例适用于本市行政区域内饮用水源水质的保护。
地域与主事项核对
-/
def check_9e981f3d65a4_2 : Rule := ⟨"本市行政区域内", "饮用水源水质的保护", none⟩
theorem rule_9e981f3d65a4_2 (e : Evidence) :
    matched (review check_9e981f3d65a4_2 e) ↔ (e check_9e981f3d65a4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_9e981f3d65a4_2).excluded = .no ∧
      ((e check_9e981f3d65a4_2).primary "饮用水源水质的保护" = .yes ∨ extensionFact check_9e981f3d65a4_2 (e check_9e981f3d65a4_2) = .yes) :=
  review_iff check_9e981f3d65a4_2 e
example : tests check_9e981f3d65a4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
