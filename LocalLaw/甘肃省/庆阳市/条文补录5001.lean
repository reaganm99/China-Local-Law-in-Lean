import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《庆阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
原文节选
第二条（节选）　本条例适用于本市行政区域内的物业管理活动。
地域与主事项核对
-/
def check_e39cb1f0f207_2 : Rule := ⟨"本市行政区域内", "的物业管理活动", none⟩
theorem rule_e39cb1f0f207_2 (e : Evidence) :
    matched (review check_e39cb1f0f207_2 e) ↔ (e check_e39cb1f0f207_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e39cb1f0f207_2).excluded = .no ∧
      ((e check_e39cb1f0f207_2).primary "的物业管理活动" = .yes ∨ extensionFact check_e39cb1f0f207_2 (e check_e39cb1f0f207_2) = .yes) :=
  review_iff check_e39cb1f0f207_2 e
example : tests check_e39cb1f0f207_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《庆阳市禁牧条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
原文节选
第二条（节选）　本市行政区域内的禁牧活动适用本条例。
地域与主事项核对
-/
def check_bfba18517205_2 : Rule := ⟨"本市行政区域内", "的禁牧活动", none⟩
theorem rule_bfba18517205_2 (e : Evidence) :
    matched (review check_bfba18517205_2 e) ↔ (e check_bfba18517205_2).withinArea "本市行政区域内" = .yes ∧
      (e check_bfba18517205_2).excluded = .no ∧
      ((e check_bfba18517205_2).primary "的禁牧活动" = .yes ∨ extensionFact check_bfba18517205_2 (e check_bfba18517205_2) = .yes) :=
  review_iff check_bfba18517205_2 e
example : tests check_bfba18517205_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
