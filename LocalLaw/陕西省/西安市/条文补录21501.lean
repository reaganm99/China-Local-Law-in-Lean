import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文节选
第六条（节选）　车辆被扣押期间的保管费用由公安机关交通管理部门承担，自扣押解除之日起，车辆保管费用由当事人承担。
指定承办关系与权限
-/
def check_997c5f3dffac_6 : Rule :=
  ⟨"公安机关交通管理部门", "车辆被扣押期间的保管费用", .responsible⟩
def applies_997c5f3dffac_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_997c5f3dffac_6 e == .carriedOut
theorem rule_997c5f3dffac_6 (s : String → Bool) (e : Evidence) :
    applies_997c5f3dffac_6 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "公安机关交通管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "车辆被扣押期间的保管费用" = .yes ∧ e.conditions = .yes ∧ e.action "公安机关交通管理部门" "车辆被扣押期间的保管费用" = .yes := by
  unfold applies_997c5f3dffac_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_997c5f3dffac_6 e
example : tests check_997c5f3dffac_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_997c5f3dffac_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
