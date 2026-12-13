import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁夏回族自治区乡、镇人民政府工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbda341e2b6d
原文节选
第十条（节选）　本条例具体应用中的问题由自治区民政厅负责解释。
职责分配中的具体承办事项
-/
def check_3612aca98493_10 : Rule :=
  ⟨"自治区民政厅", "负责解释", .responsible⟩
def applies_3612aca98493_10 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条例具体应用中的问题" && review check_3612aca98493_10 e == .carriedOut
theorem rule_3612aca98493_10 (s : String → Bool) (e : Evidence) :
    applies_3612aca98493_10 s e = true ↔ s "本条例具体应用中的问题" = true ∧
    e.sameCase = true ∧ e.identity "自治区民政厅" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责解释" = .yes ∧ e.conditions = .yes ∧ e.action "自治区民政厅" "负责解释" = .yes := by
  unfold applies_3612aca98493_10
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_3612aca98493_10 e
example : tests check_3612aca98493_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_3612aca98493_10 (fun _ => false) e = false := rfl

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门或者县级以上人民政府确定的供热管理部门（以下统称供热主管部门）负责本行政区域内的供热监督管理工作。
职责分配中的具体承办事项
-/
def check_99fc5d1f9424_5 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设主管部门或者县级以上人民政府确定的供热管理部门（以下统称供热主管部门）", "负责本行政区域内的供热监督管理工作", .responsible⟩
def applies_99fc5d1f9424_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_99fc5d1f9424_5 e == .carriedOut
theorem rule_99fc5d1f9424_5 (s : String → Bool) (e : Evidence) :
    applies_99fc5d1f9424_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府住房和城乡建设主管部门或者县级以上人民政府确定的供热管理部门（以下统称供热主管部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内的供热监督管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府住房和城乡建设主管部门或者县级以上人民政府确定的供热管理部门（以下统称供热主管部门）" "负责本行政区域内的供热监督管理工作" = .yes := by
  unfold applies_99fc5d1f9424_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_99fc5d1f9424_5 e
example : tests check_99fc5d1f9424_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_99fc5d1f9424_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
