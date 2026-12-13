import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第二十九条（节选）　违反第（七）（八）项规定的，由管委会责令其停止违法行为，并没收危险品。
指定单位办理及其前提
-/
def check_f9b6e26766b2_29 : Rule :=
  ⟨"管委会", "责令其停止违法行为，并没收危险品", .responsible⟩
def applies_f9b6e26766b2_29 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "违反第（七）（八）项规定的" && review check_f9b6e26766b2_29 e == .carriedOut
theorem rule_f9b6e26766b2_29 (s : String → Bool) (e : Evidence) :
    applies_f9b6e26766b2_29 s e = true ↔ s "违反第（七）（八）项规定的" = true ∧
    e.sameCase = true ∧ e.identity "管委会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令其停止违法行为，并没收危险品" = .yes ∧ e.conditions = .yes ∧ e.action "管委会" "责令其停止违法行为，并没收危险品" = .yes := by
  unfold applies_f9b6e26766b2_29
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f9b6e26766b2_29 e
example : tests check_f9b6e26766b2_29 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f9b6e26766b2_29 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
