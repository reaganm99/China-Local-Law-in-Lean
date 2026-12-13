import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第十一条（节选）　县级以上人民政府可再生能源综合管理部门依法履行可再生能源投资建设项目的批准、核准或者备案以及其他相关监督管理职责，依法承担可再生能源装备制造产业发展和科技进步相关工作，并对依法需经国家批准或者核准的投资建设项目提出审查意见。
职责分配中的具体承办事项
-/
def check_b1a3141355f3_11 : Rule :=
  ⟨"县级以上人民政府可再生能源综合管理部门", "依法履行可再生能源投资建设项目的批准、核准或者备案以及其他相关监督管理职责", .responsible⟩
def applies_b1a3141355f3_11 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_b1a3141355f3_11 e == .carriedOut
theorem rule_b1a3141355f3_11 (s : String → Bool) (e : Evidence) :
    applies_b1a3141355f3_11 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "县级以上人民政府可再生能源综合管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "依法履行可再生能源投资建设项目的批准、核准或者备案以及其他相关监督管理职责" = .yes ∧ e.conditions = .yes ∧ e.action "县级以上人民政府可再生能源综合管理部门" "依法履行可再生能源投资建设项目的批准、核准或者备案以及其他相关监督管理职责" = .yes := by
  unfold applies_b1a3141355f3_11
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_b1a3141355f3_11 e
example : tests check_b1a3141355f3_11 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_b1a3141355f3_11 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
