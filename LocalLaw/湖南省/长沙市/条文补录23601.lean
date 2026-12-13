import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
原文节选
第三十四条（节选）　违反本条例第十八条第（二）项规定，涂污、刻划或者损坏文物尚不严重的，由炭河里遗址保护管理机构或者公安机关给予警告，可并处二百元罚款。
指定单位办理及其前提
-/
def check_fe561022b93d_34 : Rule :=
  ⟨"炭河里遗址保护管理机构或者公安机关", "给予警告，可并处二百元罚款", .responsible⟩
def applies_fe561022b93d_34 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反本条例第十八条第（二）项规定，涂污、刻划或者损坏文物尚不严重的" && review check_fe561022b93d_34 e == .carriedOut
theorem rule_fe561022b93d_34 (s : String → Bool) (e : Evidence) :
    applies_fe561022b93d_34 s e = true ↔ s "违反本条例第十八条第（二）项规定，涂污、刻划或者损坏文物尚不严重的" = true ∧
    e.sameCase = true ∧ e.identity "炭河里遗址保护管理机构或者公安机关" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "给予警告，可并处二百元罚款" = .yes ∧ e.conditions = .yes ∧ e.action "炭河里遗址保护管理机构或者公安机关" "给予警告，可并处二百元罚款" = .yes := by
  unfold applies_fe561022b93d_34
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_fe561022b93d_34 e
example : tests check_fe561022b93d_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_fe561022b93d_34 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
