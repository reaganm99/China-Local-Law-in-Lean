import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二条（节选）　本市行政区域内的火灾预防、扑救和相关应急救援工作，适用本条例。
地域与主事项核对
-/
def check_499aab650e6e_2 : Rule := ⟨"本市行政区域内", "的火灾预防、扑救和相关应急救援工作", none⟩
theorem rule_499aab650e6e_2 (e : Evidence) :
    matched (review check_499aab650e6e_2 e) ↔ (e check_499aab650e6e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_499aab650e6e_2).excluded = .no ∧
      ((e check_499aab650e6e_2).primary "的火灾预防、扑救和相关应急救援工作" = .yes ∨ extensionFact check_499aab650e6e_2 (e check_499aab650e6e_2) = .yes) :=
  review_iff check_499aab650e6e_2 e
example : tests check_499aab650e6e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《南通市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941abd99d466fa
原文节选
第二条（节选）　本市行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。
地域与主事项核对
-/
def check_6d630212b1b1_2 : Rule := ⟨"本市行政区域内", "知识产权创造、运用、保护、管理、服务以及相关活动", none⟩
theorem rule_6d630212b1b1_2 (e : Evidence) :
    matched (review check_6d630212b1b1_2 e) ↔ (e check_6d630212b1b1_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6d630212b1b1_2).excluded = .no ∧
      ((e check_6d630212b1b1_2).primary "知识产权创造、运用、保护、管理、服务以及相关活动" = .yes ∨ extensionFact check_6d630212b1b1_2 (e check_6d630212b1b1_2) = .yes) :=
  review_iff check_6d630212b1b1_2 e
example : tests check_6d630212b1b1_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
