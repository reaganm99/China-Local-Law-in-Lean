import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第二条（节选）　本市行政区域内传统村落的保护和发展，适用本条例。
地域与主事项核对
-/
def check_26db3c0682d0_2 : Rule := ⟨"本市行政区域内", "传统村落的保护和发展", none⟩
theorem rule_26db3c0682d0_2 (e : Evidence) :
    matched (review check_26db3c0682d0_2 e) ↔ (e check_26db3c0682d0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_26db3c0682d0_2).excluded = .no ∧
      ((e check_26db3c0682d0_2).primary "传统村落的保护和发展" = .yes ∨ extensionFact check_26db3c0682d0_2 (e check_26db3c0682d0_2) = .yes) :=
  review_iff check_26db3c0682d0_2 e
example : tests check_26db3c0682d0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《柳州市天然水域垂钓管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a7cfe604440
原文节选
第二条（节选）　在本市行政区域内的天然水域进行垂钓活动适用本规定。
地域与主事项核对
-/
def check_c07b507d3d43_2 : Rule := ⟨"本市行政区域内", "的天然水域进行垂钓活动", none⟩
theorem rule_c07b507d3d43_2 (e : Evidence) :
    matched (review check_c07b507d3d43_2 e) ↔ (e check_c07b507d3d43_2).withinArea "本市行政区域内" = .yes ∧
      (e check_c07b507d3d43_2).excluded = .no ∧
      ((e check_c07b507d3d43_2).primary "的天然水域进行垂钓活动" = .yes ∨ extensionFact check_c07b507d3d43_2 (e check_c07b507d3d43_2) = .yes) :=
  review_iff check_c07b507d3d43_2 e
example : tests check_c07b507d3d43_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
