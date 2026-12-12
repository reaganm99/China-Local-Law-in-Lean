import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第二条（节选）　本条例适用于本市行政区域内浑江流域水环境的保护和管理。
地域和管理活动扩展核对
-/
def check_8f5c0d76b74b_2 : Rule := ⟨"本市行政区域内", "浑江流域水环境的保护", (some "和管理")⟩
theorem rule_8f5c0d76b74b_2 (e : Evidence) :
    matched (review check_8f5c0d76b74b_2 e) ↔ (e check_8f5c0d76b74b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_8f5c0d76b74b_2).excluded = .no ∧
      ((e check_8f5c0d76b74b_2).primary "浑江流域水环境的保护" = .yes ∨ extensionFact check_8f5c0d76b74b_2 (e check_8f5c0d76b74b_2) = .yes) :=
  review_iff check_8f5c0d76b74b_2 e
example : tests check_8f5c0d76b74b_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
