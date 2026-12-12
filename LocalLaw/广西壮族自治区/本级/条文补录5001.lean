import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第二条（节选）　本条例适用于本自治区行政区域内的江河、湖泊、运河、渠道、水库、坑塘等地表水体和地下水体的污染防治。
地域与主事项核对
-/
def check_3d2ad24e5d8b_2 : Rule := ⟨"本自治区行政区域内", "的江河、湖泊、运河、渠道、水库、坑塘等地表水体和地下水体的污染防治", none⟩
theorem rule_3d2ad24e5d8b_2 (e : Evidence) :
    matched (review check_3d2ad24e5d8b_2 e) ↔ (e check_3d2ad24e5d8b_2).withinArea "本自治区行政区域内" = .yes ∧
      (e check_3d2ad24e5d8b_2).excluded = .no ∧
      ((e check_3d2ad24e5d8b_2).primary "的江河、湖泊、运河、渠道、水库、坑塘等地表水体和地下水体的污染防治" = .yes ∨ extensionFact check_3d2ad24e5d8b_2 (e check_3d2ad24e5d8b_2) = .yes) :=
  review_iff check_3d2ad24e5d8b_2 e
example : tests check_3d2ad24e5d8b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
