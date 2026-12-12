import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
原文节选
第二条（节选）　本市行政区域内的大气污染防治及其监督管理活动,适用本条例。
地域与主事项核对
-/
def check_d3d6930a6fa9_2 : Rule := ⟨"本市行政区域内", "的大气污染防治及其监督管理活动,", none⟩
theorem rule_d3d6930a6fa9_2 (e : Evidence) :
    matched (review check_d3d6930a6fa9_2 e) ↔ (e check_d3d6930a6fa9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d3d6930a6fa9_2).excluded = .no ∧
      ((e check_d3d6930a6fa9_2).primary "的大气污染防治及其监督管理活动," = .yes ∨ extensionFact check_d3d6930a6fa9_2 (e check_d3d6930a6fa9_2) = .yes) :=
  review_iff check_d3d6930a6fa9_2 e
example : tests check_d3d6930a6fa9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
原文节选
第二条（节选）　本市行政区域内智慧城市规划、建设和相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_5c48229f8231_2 : Rule := ⟨"本市行政区域内", "智慧城市规划、建设", (some "和相关管理活动")⟩
theorem rule_5c48229f8231_2 (e : Evidence) :
    matched (review check_5c48229f8231_2 e) ↔ (e check_5c48229f8231_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5c48229f8231_2).excluded = .no ∧
      ((e check_5c48229f8231_2).primary "智慧城市规划、建设" = .yes ∨ extensionFact check_5c48229f8231_2 (e check_5c48229f8231_2) = .yes) :=
  review_iff check_5c48229f8231_2 e
example : tests check_5c48229f8231_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
原文节选
第二条（节选）　本市行政区域内开展石油工业遗产保护、利用及其相关管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_14f25fe57614_2 : Rule := ⟨"本市行政区域内", "开展石油工业遗产保护、利用", (some "及其相关管理活动")⟩
theorem rule_14f25fe57614_2 (e : Evidence) :
    matched (review check_14f25fe57614_2 e) ↔ (e check_14f25fe57614_2).withinArea "本市行政区域内" = .yes ∧
      (e check_14f25fe57614_2).excluded = .no ∧
      ((e check_14f25fe57614_2).primary "开展石油工业遗产保护、利用" = .yes ∨ extensionFact check_14f25fe57614_2 (e check_14f25fe57614_2) = .yes) :=
  review_iff check_14f25fe57614_2 e
example : tests check_14f25fe57614_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
