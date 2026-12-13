import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第三十四条（节选）　城市消火栓由公安消防机构专用，城市供水企业负责维修。
职责主体与前置条件
-/
def check_148f56f02fb0_34 : Rule :=
  ⟨"城市供水企业", "维修", .responsible⟩
def applies_148f56f02fb0_34 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "城市消火栓由公安消防机构专用" && review check_148f56f02fb0_34 e == .carriedOut
theorem rule_148f56f02fb0_34 (s : String → Bool) (e : Evidence) :
    applies_148f56f02fb0_34 s e = true ↔ s "城市消火栓由公安消防机构专用" = true ∧
    e.sameCase = true ∧ e.identity "城市供水企业" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "维修" = .yes ∧ e.conditions = .yes ∧ e.action "城市供水企业" "维修" = .yes := by
  unfold applies_148f56f02fb0_34
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_148f56f02fb0_34 e
example : tests check_148f56f02fb0_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_148f56f02fb0_34 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
