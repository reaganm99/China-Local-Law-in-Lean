import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第二条（节选）　本市行政区域内列入国家保护名录的中国传统村落的保护和利用，适用本条例。
地域与主事项核对
-/
def check_d9d0476b263e_2 : Rule := ⟨"本市行政区域内", "列入国家保护名录的中国传统村落的保护和利用", none⟩
theorem rule_d9d0476b263e_2 (e : Evidence) :
    matched (review check_d9d0476b263e_2 e) ↔ (e check_d9d0476b263e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d9d0476b263e_2).excluded = .no ∧
      ((e check_d9d0476b263e_2).primary "列入国家保护名录的中国传统村落的保护和利用" = .yes ∨ extensionFact check_d9d0476b263e_2 (e check_d9d0476b263e_2) = .yes) :=
  review_iff check_d9d0476b263e_2 e
example : tests check_d9d0476b263e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
