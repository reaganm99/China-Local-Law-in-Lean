import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第二十五条（节选）　本办法实施中的问题由西藏自治区民政厅负责解释。
职责分配中的具体承办事项
-/
def check_67c994c5df06_25 : Rule :=
  ⟨"西藏自治区民政厅", "负责解释", .responsible⟩
def applies_67c994c5df06_25 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本办法实施中的问题" && review check_67c994c5df06_25 e == .carriedOut
theorem rule_67c994c5df06_25 (s : String → Bool) (e : Evidence) :
    applies_67c994c5df06_25 s e = true ↔ s "本办法实施中的问题" = true ∧
    e.sameCase = true ∧ e.identity "西藏自治区民政厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "西藏自治区民政厅" "负责解释" = .yes := by
  unfold applies_67c994c5df06_25
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_67c994c5df06_25 e
example : tests check_67c994c5df06_25 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_67c994c5df06_25 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
