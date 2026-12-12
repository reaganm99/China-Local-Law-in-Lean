import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《辽源市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fbc6db54e4
原文节选
第二条（节选）　本市行政区域内实施生活垃圾分类管理区域的生活垃圾的分类投放、分类收集、分类运输、分类处理及其管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_1b2583f55ed4_2 : Rule := ⟨"本市行政区域内", "实施生活垃圾分类管理区域的生活垃圾的分类投放、分类收集、分类运输、分类处理", (some "及其管理活动")⟩
theorem rule_1b2583f55ed4_2 (e : Evidence) :
    matched (review check_1b2583f55ed4_2 e) ↔ (e check_1b2583f55ed4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1b2583f55ed4_2).excluded = .no ∧
      ((e check_1b2583f55ed4_2).primary "实施生活垃圾分类管理区域的生活垃圾的分类投放、分类收集、分类运输、分类处理" = .yes ∨ extensionFact check_1b2583f55ed4_2 (e check_1b2583f55ed4_2) = .yes) :=
  review_iff check_1b2583f55ed4_2 e
example : tests check_1b2583f55ed4_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽源市河道垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fcd7ca5504
原文节选
第二条（节选）　本市行政区域内河道垃圾治理适用本条例。
地域与主事项核对
-/
def check_5e7102f40bf4_2 : Rule := ⟨"本市行政区域内", "河道垃圾治理", none⟩
theorem rule_5e7102f40bf4_2 (e : Evidence) :
    matched (review check_5e7102f40bf4_2 e) ↔ (e check_5e7102f40bf4_2).withinArea "本市行政区域内" = .yes ∧
      (e check_5e7102f40bf4_2).excluded = .no ∧
      ((e check_5e7102f40bf4_2).primary "河道垃圾治理" = .yes ∨ extensionFact check_5e7102f40bf4_2 (e check_5e7102f40bf4_2) = .yes) :=
  review_iff check_5e7102f40bf4_2 e
example : tests check_5e7102f40bf4_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《辽源市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
原文节选
第二条（节选）　本条例适用于本市行政区域内辽河流域水环境协同保护及其他有关活动。
地域与主事项核对
-/
def check_a357b84ef0d0_2 : Rule := ⟨"本市行政区域内", "辽河流域水环境协同保护及其他有关活动", none⟩
theorem rule_a357b84ef0d0_2 (e : Evidence) :
    matched (review check_a357b84ef0d0_2 e) ↔ (e check_a357b84ef0d0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a357b84ef0d0_2).excluded = .no ∧
      ((e check_a357b84ef0d0_2).primary "辽河流域水环境协同保护及其他有关活动" = .yes ∨ extensionFact check_a357b84ef0d0_2 (e check_a357b84ef0d0_2) = .yes) :=
  review_iff check_a357b84ef0d0_2 e
example : tests check_a357b84ef0d0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
