import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第二条（节选）　本市行政区域内的非物质文化遗产保护、保存和管理适用本办法。
地域和管理活动扩展核对
-/
def check_b15b918371c3_2 : Rule := ⟨"本市行政区域内", "的非物质文化遗产保护、保存", (some "和管理")⟩
theorem rule_b15b918371c3_2 (e : Evidence) :
    matched (review check_b15b918371c3_2 e) ↔ (e check_b15b918371c3_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b15b918371c3_2).excluded = .no ∧
      ((e check_b15b918371c3_2).primary "的非物质文化遗产保护、保存" = .yes ∨ extensionFact check_b15b918371c3_2 (e check_b15b918371c3_2) = .yes) :=
  review_iff check_b15b918371c3_2 e
example : tests check_b15b918371c3_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
