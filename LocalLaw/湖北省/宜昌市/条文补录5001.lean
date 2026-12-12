import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《宜昌市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08e9669c1d10
原文节选
第二条（节选）　本市行政区域内住宅小区的物业管理及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_e2d60c21cc54_2 : Rule := ⟨"本市行政区域内", "住宅小区的物业管理", (some "及其监督管理活动")⟩
theorem rule_e2d60c21cc54_2 (e : Evidence) :
    matched (review check_e2d60c21cc54_2 e) ↔ (e check_e2d60c21cc54_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e2d60c21cc54_2).excluded = .no ∧
      ((e check_e2d60c21cc54_2).primary "住宅小区的物业管理" = .yes ∨ extensionFact check_e2d60c21cc54_2 (e check_e2d60c21cc54_2) = .yes) :=
  review_iff check_e2d60c21cc54_2 e
example : tests check_e2d60c21cc54_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《宜昌市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032c950582a3f
原文节选
第二条（节选）　本条例适用于本市行政区域内沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动。
地域与主事项核对
-/
def check_5322ac292f95_2 : Rule := ⟨"本市行政区域内", "沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动", none⟩
theorem rule_5322ac292f95_2 (e : Evidence) :
    matched (review check_5322ac292f95_2 e) ↔ (e check_5322ac292f95_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5322ac292f95_2).excluded = .no ∧
      ((e check_5322ac292f95_2).primary "沮漳河流域水资源保护、水安全保障、水污染防治、水生态修复等活动" = .yes ∨ extensionFact check_5322ac292f95_2 (e check_5322ac292f95_2) = .yes) :=
  review_iff check_5322ac292f95_2 e
example : tests check_5322ac292f95_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
