import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
原文节选
第二条（节选）　本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用及其监督管理活动，适用本办法。
地域和管理活动扩展核对
-/
def check_470d261d03ac_2 : Rule := ⟨"本市行政区域内", "生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用", (some "及其监督管理活动")⟩
theorem rule_470d261d03ac_2 (e : Evidence) :
    matched (review check_470d261d03ac_2 e) ↔ (e check_470d261d03ac_2).withinArea "本市行政区域内" = .yes ∧
      (e check_470d261d03ac_2).excluded = .no ∧
      ((e check_470d261d03ac_2).primary "生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理、资源化利用" = .yes ∨ extensionFact check_470d261d03ac_2 (e check_470d261d03ac_2) = .yes) :=
  review_iff check_470d261d03ac_2 e
example : tests check_470d261d03ac_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
