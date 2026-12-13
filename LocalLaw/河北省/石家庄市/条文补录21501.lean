import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第六条（节选）　县级以上人民政府园林绿化主管部门（以下简称园林部门）负责本行政区域内公园的监督管理工作。
职责分配中的具体承办事项
-/
def check_89b2e074d9b3_6 : Rule :=
  ⟨"县级以上人民政府园林绿化主管部门（以下简称园林部门）", "负责本行政区域内公园的监督管理工作", .responsible⟩
def applies_89b2e074d9b3_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_89b2e074d9b3_6 e == .carriedOut
theorem rule_89b2e074d9b3_6 (s : String → Bool) (e : Evidence) :
    applies_89b2e074d9b3_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府园林绿化主管部门（以下简称园林部门）" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责本行政区域内公园的监督管理工作" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府园林绿化主管部门（以下简称园林部门）" "负责本行政区域内公园的监督管理工作" = .yes := by
  unfold applies_89b2e074d9b3_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_89b2e074d9b3_6 e
example : tests check_89b2e074d9b3_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_89b2e074d9b3_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
