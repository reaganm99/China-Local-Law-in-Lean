import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第七条（节选）　市人民代表大会法制委员会（以下简称法制委员会）负责立法规划、年度立法计划的初步审查工作。
职责分配中的具体承办事项
-/
def check_c1a3abfdb4f8_7 : Rule :=
  ⟨"市人民代表大会法制委员会（以下简称法制委员会）", "负责立法规划、年度立法计划的初步审查工作", .responsible⟩
def applies_c1a3abfdb4f8_7 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_c1a3abfdb4f8_7 e == .carriedOut
theorem rule_c1a3abfdb4f8_7 (s : String → Bool) (e : Evidence) :
    applies_c1a3abfdb4f8_7 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市人民代表大会法制委员会（以下简称法制委员会）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责立法规划、年度立法计划的初步审查工作" = .yes ∧ e.conditions = .yes ∧ e.action "市人民代表大会法制委员会（以下简称法制委员会）" "负责立法规划、年度立法计划的初步审查工作" = .yes := by
  unfold applies_c1a3abfdb4f8_7
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_c1a3abfdb4f8_7 e
example : tests check_c1a3abfdb4f8_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_c1a3abfdb4f8_7 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
