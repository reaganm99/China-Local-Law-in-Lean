import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《漯河市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e1f326f6364
原文节选
第二条（节选）　本条例适用于本市行政区域内的扬尘污染防治与监督管理活动。
地域与主事项核对
-/
def check_da13e6aa35ea_2 : Rule := ⟨"本市行政区域内", "的扬尘污染防治与监督管理活动", none⟩
theorem rule_da13e6aa35ea_2 (e : Evidence) :
    matched (review check_da13e6aa35ea_2 e) ↔ (e check_da13e6aa35ea_2).withinArea "本市行政区域内" = .yes ∧
      (e check_da13e6aa35ea_2).excluded = .no ∧
      ((e check_da13e6aa35ea_2).primary "的扬尘污染防治与监督管理活动" = .yes ∨ extensionFact check_da13e6aa35ea_2 (e check_da13e6aa35ea_2) = .yes) :=
  review_iff check_da13e6aa35ea_2 e
example : tests check_da13e6aa35ea_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第二条（节选）　本市行政区域内的机动车和非道路移动机械排气污染防治工作，适用本条例。
地域与主事项核对
-/
def check_d63706766b0d_2 : Rule := ⟨"本市行政区域内", "的机动车和非道路移动机械排气污染防治工作", none⟩
theorem rule_d63706766b0d_2 (e : Evidence) :
    matched (review check_d63706766b0d_2 e) ↔ (e check_d63706766b0d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d63706766b0d_2).excluded = .no ∧
      ((e check_d63706766b0d_2).primary "的机动车和非道路移动机械排气污染防治工作" = .yes ∨ extensionFact check_d63706766b0d_2 (e check_d63706766b0d_2) = .yes) :=
  review_iff check_d63706766b0d_2 e
example : tests check_d63706766b0d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第二条（节选）　本条例适用于本市行政区域内澧河集中式饮用水水源地的保护。
地域与主事项核对
-/
def check_3f0334e0b49b_2 : Rule := ⟨"本市行政区域内", "澧河集中式饮用水水源地的保护", none⟩
theorem rule_3f0334e0b49b_2 (e : Evidence) :
    matched (review check_3f0334e0b49b_2 e) ↔ (e check_3f0334e0b49b_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3f0334e0b49b_2).excluded = .no ∧
      ((e check_3f0334e0b49b_2).primary "澧河集中式饮用水水源地的保护" = .yes ∨ extensionFact check_3f0334e0b49b_2 (e check_3f0334e0b49b_2) = .yes) :=
  review_iff check_3f0334e0b49b_2 e
example : tests check_3f0334e0b49b_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
