import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第二条（节选）　本条例适用于本市行政区域内北流河流域的生态环境保护。
地域与主事项核对
-/
def check_2494185dbe1c_2 : Rule := ⟨"本市行政区域内", "北流河流域的生态环境保护", none⟩
theorem rule_2494185dbe1c_2 (e : Evidence) :
    matched (review check_2494185dbe1c_2 e) ↔ (e check_2494185dbe1c_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2494185dbe1c_2).excluded = .no ∧
      ((e check_2494185dbe1c_2).primary "北流河流域的生态环境保护" = .yes ∨ extensionFact check_2494185dbe1c_2 (e check_2494185dbe1c_2) = .yes) :=
  review_iff check_2494185dbe1c_2 e
example : tests check_2494185dbe1c_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《玉林市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce10ed44196
原文节选
第二条（节选）　本市行政区域内法治乡村建设促进及其相关活动，适用本条例。
地域与主事项核对
-/
def check_64aa5dbb1016_2 : Rule := ⟨"本市行政区域内", "法治乡村建设促进及其相关活动", none⟩
theorem rule_64aa5dbb1016_2 (e : Evidence) :
    matched (review check_64aa5dbb1016_2 e) ↔ (e check_64aa5dbb1016_2).withinArea "本市行政区域内" = .yes ∧
      (e check_64aa5dbb1016_2).excluded = .no ∧
      ((e check_64aa5dbb1016_2).primary "法治乡村建设促进及其相关活动" = .yes ∨ extensionFact check_64aa5dbb1016_2 (e check_64aa5dbb1016_2) = .yes) :=
  review_iff check_64aa5dbb1016_2 e
example : tests check_64aa5dbb1016_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
