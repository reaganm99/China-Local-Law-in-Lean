import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《平凉市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d305a1230b0c
原文节选
第二条（节选）　本市行政区域内古树名木及古树后续资源（以下统称古树名木）的保护管理适用本条例。
地域与主事项核对
-/
def check_a498fa4a2b5b_2 : Rule := ⟨"本市行政区域内", "古树名木及古树后续资源（以下统称古树名木）的保护管理", none⟩
theorem rule_a498fa4a2b5b_2 (e : Evidence) :
    matched (review check_a498fa4a2b5b_2 e) ↔ (e check_a498fa4a2b5b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a498fa4a2b5b_2).excluded = .no ∧
      ((e check_a498fa4a2b5b_2).primary "古树名木及古树后续资源（以下统称古树名木）的保护管理" = .yes ∨ extensionFact check_a498fa4a2b5b_2 (e check_a498fa4a2b5b_2) = .yes) :=
  review_iff check_a498fa4a2b5b_2 e
example : tests check_a498fa4a2b5b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
