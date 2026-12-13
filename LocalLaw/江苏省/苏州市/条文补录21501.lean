import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第六条（节选）　市、县级市（区）城乡规划主管部门（以下简称规划部门）负责古村落的规划监督管理工作，并会同有关部门组织实施本条例。
职责分配中的具体承办事项
-/
def check_4b4dd3722bfd_6 : Rule :=
  ⟨"市、县级市（区）城乡规划主管部门（以下简称规划部门）", "负责古村落的规划监督管理工作", .responsible⟩
def applies_4b4dd3722bfd_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_4b4dd3722bfd_6 e == .carriedOut
theorem rule_4b4dd3722bfd_6 (s : String → Bool) (e : Evidence) :
    applies_4b4dd3722bfd_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市、县级市（区）城乡规划主管部门（以下简称规划部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责古村落的规划监督管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "市、县级市（区）城乡规划主管部门（以下简称规划部门）" "负责古村落的规划监督管理工作" = .yes := by
  unfold applies_4b4dd3722bfd_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_4b4dd3722bfd_6 e
example : tests check_4b4dd3722bfd_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_4b4dd3722bfd_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
