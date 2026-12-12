import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第二条（节选）　本市行政区域内的古黄河、马陵河、西民便河的干流、支流等地表水体的水环境保护以及与其相关的水污染防治适用本条例。
地域与主事项核对
-/
def check_5dc8c9ed18b2_2 : Rule := ⟨"本市行政区域内", "的古黄河、马陵河、西民便河的干流、支流等地表水体的水环境保护以及与其相关的水污染防治", none⟩
theorem rule_5dc8c9ed18b2_2 (e : Evidence) :
    matched (review check_5dc8c9ed18b2_2 e) ↔ (e check_5dc8c9ed18b2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5dc8c9ed18b2_2).excluded = .no ∧
      ((e check_5dc8c9ed18b2_2).primary "的古黄河、马陵河、西民便河的干流、支流等地表水体的水环境保护以及与其相关的水污染防治" = .yes ∨ extensionFact check_5dc8c9ed18b2_2 (e check_5dc8c9ed18b2_2) = .yes) :=
  review_iff check_5dc8c9ed18b2_2 e
example : tests check_5dc8c9ed18b2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二条（节选）　本市行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。
地域与主事项核对
-/
def check_f98c956b8467_2 : Rule := ⟨"本市行政区域内", "的火灾预防、扑救和相关应急救援工作", none⟩
theorem rule_f98c956b8467_2 (e : Evidence) :
    matched (review check_f98c956b8467_2 e) ↔ (e check_f98c956b8467_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f98c956b8467_2).excluded = .no ∧
      ((e check_f98c956b8467_2).primary "的火灾预防、扑救和相关应急救援工作" = .yes ∨ extensionFact check_f98c956b8467_2 (e check_f98c956b8467_2) = .yes) :=
  review_iff check_f98c956b8467_2 e
example : tests check_f98c956b8467_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
