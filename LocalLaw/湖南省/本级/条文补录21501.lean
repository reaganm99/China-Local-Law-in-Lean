import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810a749510c
原文节选
第四条（节选）　县级以上人民政府教育督导机构（以下简称教育督导机构）负责本行政区域内的教育督导工作，并接受上级人民政府教育督导机构的指导。
职责分配中的具体承办事项
-/
def check_af5d1b19f8e4_4 : Rule :=
  ⟨"县级以上人民政府教育督导机构（以下简称教育督导机构）", "负责本行政区域内的教育督导工作", .responsible⟩
def applies_af5d1b19f8e4_4 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_af5d1b19f8e4_4 e == .carriedOut
theorem rule_af5d1b19f8e4_4 (s : String → Bool) (e : Evidence) :
    applies_af5d1b19f8e4_4 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府教育督导机构（以下简称教育督导机构）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内的教育督导工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府教育督导机构（以下简称教育督导机构）" "负责本行政区域内的教育督导工作" = .yes := by
  unfold applies_af5d1b19f8e4_4
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_af5d1b19f8e4_4 e
example : tests check_af5d1b19f8e4_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_af5d1b19f8e4_4 (fun _ => false) e = false := rfl

/- 《湖南省社会保险基金监管条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c391bf8685a7a
原文节选
第五条（节选）　县级以上人民政府人力资源和社会保障行政部门、医疗保障行政部门（以下统称社会保险行政部门）主管本行政区域各自职责范围内的社会保险基金监管工作。
职责分配中的具体承办事项
-/
def check_6201debd981a_5 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障行政部门、医疗保障行政部门（以下统称社会保险行政部门）", "主管本行政区域各自职责范围内的社会保险基金监管工作", .responsible⟩
def applies_6201debd981a_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_6201debd981a_5 e == .carriedOut
theorem rule_6201debd981a_5 (s : String → Bool) (e : Evidence) :
    applies_6201debd981a_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府人力资源和社会保障行政部门、医疗保障行政部门（以下统称社会保险行政部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "主管本行政区域各自职责范围内的社会保险基金监管工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府人力资源和社会保障行政部门、医疗保障行政部门（以下统称社会保险行政部门）" "主管本行政区域各自职责范围内的社会保险基金监管工作" = .yes := by
  unfold applies_6201debd981a_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_6201debd981a_5 e
example : tests check_6201debd981a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_6201debd981a_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
