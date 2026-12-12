import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《凉山彝族自治州艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e017491100dc707d3
原文节选
第二条（节选）　本条例适用于自治州行政区域内开展艾滋病防治及其监督管理工作。
地域和管理活动扩展核对
-/
def check_24060305691a_2 : Rule := ⟨"自治州行政区域内", "开展艾滋病防治", (some "及其监督管理工作")⟩
theorem rule_24060305691a_2 (e : Evidence) :
    matched (review check_24060305691a_2 e) ↔ (e check_24060305691a_2).withinArea "自治州行政区域内" = .yes ∧
      (e check_24060305691a_2).excluded = .no ∧
      ((e check_24060305691a_2).primary "开展艾滋病防治" = .yes ∨ extensionFact check_24060305691a_2 (e check_24060305691a_2) = .yes) :=
  review_iff check_24060305691a_2 e
example : tests check_24060305691a_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
