import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《常州市劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a250fb6f505ef
原文节选
第二条（节选）　本市行政区域内大中小学劳动教育促进工作，适用本条例。
地域与主事项核对
-/
def check_7164a3c0e01f_2 : Rule := ⟨"本市行政区域内", "大中小学劳动教育促进工作", none⟩
theorem rule_7164a3c0e01f_2 (e : Evidence) :
    matched (review check_7164a3c0e01f_2 e) ↔ (e check_7164a3c0e01f_2).withinArea "本市行政区域内" = .yes ∧
      (e check_7164a3c0e01f_2).excluded = .no ∧
      ((e check_7164a3c0e01f_2).primary "大中小学劳动教育促进工作" = .yes ∨ extensionFact check_7164a3c0e01f_2 (e check_7164a3c0e01f_2) = .yes) :=
  review_iff check_7164a3c0e01f_2 e
example : tests check_7164a3c0e01f_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第二条（节选）　本市行政区域内历史文化名城的规划、保护、管理和利用，适用本条例。
地域与主事项核对
-/
def check_b939f66f4944_2 : Rule := ⟨"本市行政区域内", "历史文化名城的规划、保护、管理和利用", none⟩
theorem rule_b939f66f4944_2 (e : Evidence) :
    matched (review check_b939f66f4944_2 e) ↔ (e check_b939f66f4944_2).withinArea "本市行政区域内" = .yes ∧
      (e check_b939f66f4944_2).excluded = .no ∧
      ((e check_b939f66f4944_2).primary "历史文化名城的规划、保护、管理和利用" = .yes ∨ extensionFact check_b939f66f4944_2 (e check_b939f66f4944_2) = .yes) :=
  review_iff check_b939f66f4944_2 e
example : tests check_b939f66f4944_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
