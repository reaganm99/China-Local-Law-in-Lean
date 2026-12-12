import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第七条（节选）　本条例适用于本市行政区域内的一切组织和个人。
地域与主事项核对
-/
def check_a3af22f897c6_7 : Rule := ⟨"本市行政区域内", "的一切组织和个人", none⟩
theorem rule_a3af22f897c6_7 (e : Evidence) :
    matched (review check_a3af22f897c6_7 e) ↔ (e check_a3af22f897c6_7).withinArea "本市行政区域内" = .yes ∧
      (e check_a3af22f897c6_7).excluded = .no ∧
      ((e check_a3af22f897c6_7).primary "的一切组织和个人" = .yes ∨ extensionFact check_a3af22f897c6_7 (e check_a3af22f897c6_7) = .yes) :=
  review_iff check_a3af22f897c6_7 e
example : tests check_a3af22f897c6_7 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第二条（节选）　本市行政区域内实施生活垃圾分类区域的生活垃圾的分类投放、分类收集、分类运输、分类处理及其管理活动，适用本条例。
地域和管理活动扩展核对
-/
def check_ce6447a3e0bb_2 : Rule := ⟨"本市行政区域内", "实施生活垃圾分类区域的生活垃圾的分类投放、分类收集、分类运输、分类处理", (some "及其管理活动")⟩
theorem rule_ce6447a3e0bb_2 (e : Evidence) :
    matched (review check_ce6447a3e0bb_2 e) ↔ (e check_ce6447a3e0bb_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ce6447a3e0bb_2).excluded = .no ∧
      ((e check_ce6447a3e0bb_2).primary "实施生活垃圾分类区域的生活垃圾的分类投放、分类收集、分类运输、分类处理" = .yes ∨ extensionFact check_ce6447a3e0bb_2 (e check_ce6447a3e0bb_2) = .yes) :=
  review_iff check_ce6447a3e0bb_2 e
example : tests check_ce6447a3e0bb_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
