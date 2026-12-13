import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第八条（节选）　上级红十字会指导下级红十字会工作。
监督、指导与职权范围
-/
def check_bdbe34b4f9a2_8 : Rule :=
  ⟨"上级红十字会", "指导下级红十字会工作", .responsible⟩
def applies_bdbe34b4f9a2_8 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_bdbe34b4f9a2_8 e == .carriedOut
theorem rule_bdbe34b4f9a2_8 (s : String → Bool) (e : Evidence) :
    applies_bdbe34b4f9a2_8 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "上级红十字会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "指导下级红十字会工作" = .yes ∧ e.conditions = .yes ∧ e.action "上级红十字会" "指导下级红十字会工作" = .yes := by
  unfold applies_bdbe34b4f9a2_8
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_bdbe34b4f9a2_8 e
example : tests check_bdbe34b4f9a2_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_bdbe34b4f9a2_8 (fun _ => false) e = false := rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第五条（节选）　省通信主管部门及其所属管理机构（以下简称通信主管部门）负责全省通信设施的规划、建设与保护的监督管理和组织协调工作。
职责分配中的具体承办事项
-/
def check_f9868d94c22d_5 : Rule :=
  ⟨"省通信主管部门及其所属管理机构（以下简称通信主管部门）", "负责全省通信设施的规划、建设与保护的监督管理和组织协调工作", .responsible⟩
def applies_f9868d94c22d_5 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_f9868d94c22d_5 e == .carriedOut
theorem rule_f9868d94c22d_5 (s : String → Bool) (e : Evidence) :
    applies_f9868d94c22d_5 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "省通信主管部门及其所属管理机构（以下简称通信主管部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责全省通信设施的规划、建设与保护的监督管理和组织协调工作" = .yes ∧ e.conditions = .yes ∧ e.action "省通信主管部门及其所属管理机构（以下简称通信主管部门）" "负责全省通信设施的规划、建设与保护的监督管理和组织协调工作" = .yes := by
  unfold applies_f9868d94c22d_5
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f9868d94c22d_5 e
example : tests check_f9868d94c22d_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f9868d94c22d_5 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
