import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二条（节选）　在本市行政区域内从事河道采砂及其监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_0bb8b763f17f_2 : Rule := ⟨"本市行政区域内", "从事河道采砂", (some "及其监督管理活动")⟩
theorem rule_0bb8b763f17f_2 (e : Evidence) :
    matched (review check_0bb8b763f17f_2 e) ↔ (e check_0bb8b763f17f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_0bb8b763f17f_2).excluded = .no ∧
      ((e check_0bb8b763f17f_2).primary "从事河道采砂" = .yes ∨ extensionFact check_0bb8b763f17f_2 (e check_0bb8b763f17f_2) = .yes) :=
  review_iff check_0bb8b763f17f_2 e
example : tests check_0bb8b763f17f_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
