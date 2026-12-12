import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第二条（节选）　本市行政区域内与优化营商环境相关的活动，适用本条例。
地域与主事项核对
-/
def check_8fb5e13079f6_2 : Rule := ⟨"本市行政区域内", "与优化营商环境相关的活动", none⟩
theorem rule_8fb5e13079f6_2 (e : Evidence) :
    matched (review check_8fb5e13079f6_2 e) ↔ (e check_8fb5e13079f6_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8fb5e13079f6_2).excluded = .no ∧
      ((e check_8fb5e13079f6_2).primary "与优化营商环境相关的活动" = .yes ∨ extensionFact check_8fb5e13079f6_2 (e check_8fb5e13079f6_2) = .yes) :=
  review_iff check_8fb5e13079f6_2 e
example : tests check_8fb5e13079f6_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第二条（节选）　本市行政区域内促进数字经济发展的相关活动适用本条例。
地域与主事项核对
-/
def check_2e22afbcfe0a_2 : Rule := ⟨"本市行政区域内", "促进数字经济发展的相关活动", none⟩
theorem rule_2e22afbcfe0a_2 (e : Evidence) :
    matched (review check_2e22afbcfe0a_2 e) ↔ (e check_2e22afbcfe0a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_2e22afbcfe0a_2).excluded = .no ∧
      ((e check_2e22afbcfe0a_2).primary "促进数字经济发展的相关活动" = .yes ∨ extensionFact check_2e22afbcfe0a_2 (e check_2e22afbcfe0a_2) = .yes) :=
  review_iff check_2e22afbcfe0a_2 e
example : tests check_2e22afbcfe0a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第二条（节选）　本条例适用于本市行政区域内饮用水水源的保护及相关管理活动。
地域和管理活动扩展核对
-/
def check_d9ce413369ea_2 : Rule := ⟨"本市行政区域内", "饮用水水源的保护", (some "及相关管理活动")⟩
theorem rule_d9ce413369ea_2 (e : Evidence) :
    matched (review check_d9ce413369ea_2 e) ↔ (e check_d9ce413369ea_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d9ce413369ea_2).excluded = .no ∧
      ((e check_d9ce413369ea_2).primary "饮用水水源的保护" = .yes ∨ extensionFact check_d9ce413369ea_2 (e check_d9ce413369ea_2) = .yes) :=
  review_iff check_d9ce413369ea_2 e
example : tests check_d9ce413369ea_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
