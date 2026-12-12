import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第二条（节选）　本市行政区域内的物业管理活动及其监督管理适用本条例。
地域和管理活动扩展核对
-/
def check_fe565ba2ea69_2 : Rule := ⟨"本市行政区域内", "的物业管理活动", (some "及其监督管理")⟩
theorem rule_fe565ba2ea69_2 (e : Evidence) :
    matched (review check_fe565ba2ea69_2 e) ↔ (e check_fe565ba2ea69_2).withinArea "本市行政区域内" = .yes ∧
      (e check_fe565ba2ea69_2).excluded = .no ∧
      ((e check_fe565ba2ea69_2).primary "的物业管理活动" = .yes ∨ extensionFact check_fe565ba2ea69_2 (e check_fe565ba2ea69_2) = .yes) :=
  review_iff check_fe565ba2ea69_2 e
example : tests check_fe565ba2ea69_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
