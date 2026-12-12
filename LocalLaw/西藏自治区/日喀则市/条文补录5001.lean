import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第二条（节选）　本条例适用于本市行政区域内的住宅物业管理活动及其监督管理。
地域和管理活动扩展核对
-/
def check_b6f896f333dd_2 : Rule := ⟨"本市行政区域内", "的住宅物业管理活动", (some "及其监督管理")⟩
theorem rule_b6f896f333dd_2 (e : Evidence) :
    matched (review check_b6f896f333dd_2 e) ↔ (e check_b6f896f333dd_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b6f896f333dd_2).excluded = .no ∧
      ((e check_b6f896f333dd_2).primary "的住宅物业管理活动" = .yes ∨ extensionFact check_b6f896f333dd_2 (e check_b6f896f333dd_2) = .yes) :=
  review_iff check_b6f896f333dd_2 e
example : tests check_b6f896f333dd_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第二条（节选）　本市行政区域内非物质文化遗产的保护、保存和管理适用本条例。
地域和管理活动扩展核对
-/
def check_42c965811658_2 : Rule := ⟨"本市行政区域内", "非物质文化遗产的保护、保存", (some "和管理")⟩
theorem rule_42c965811658_2 (e : Evidence) :
    matched (review check_42c965811658_2 e) ↔ (e check_42c965811658_2).withinArea "本市行政区域内" = .yes ∧
      (e check_42c965811658_2).excluded = .no ∧
      ((e check_42c965811658_2).primary "非物质文化遗产的保护、保存" = .yes ∨ extensionFact check_42c965811658_2 (e check_42c965811658_2) = .yes) :=
  review_iff check_42c965811658_2 e
example : tests check_42c965811658_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
