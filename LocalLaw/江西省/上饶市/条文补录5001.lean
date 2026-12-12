import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第二条（节选）　本市行政区域内噪声污染的防治，适用本条例。
地域与主事项核对
-/
def check_8a2ee72a6d2a_2 : Rule := ⟨"本市行政区域内", "噪声污染的防治", none⟩
theorem rule_8a2ee72a6d2a_2 (e : Evidence) :
    matched (review check_8a2ee72a6d2a_2 e) ↔ (e check_8a2ee72a6d2a_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8a2ee72a6d2a_2).excluded = .no ∧
      ((e check_8a2ee72a6d2a_2).primary "噪声污染的防治" = .yes ∨ extensionFact check_8a2ee72a6d2a_2 (e check_8a2ee72a6d2a_2) = .yes) :=
  review_iff check_8a2ee72a6d2a_2 e
example : tests check_8a2ee72a6d2a_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
