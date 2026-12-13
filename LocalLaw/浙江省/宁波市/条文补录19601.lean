import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第二十七条（节选）　城市绿地的养护管理经费，由养护管理责任人承担。
指定事项与负责主体
-/
def check_ff74d3ef57ae_27 : Rule :=
  ⟨"养护管理责任人", "城市绿地的养护管理经费", .responsible⟩
def applies_ff74d3ef57ae_27 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "城市绿地的养护管理经费" && review check_ff74d3ef57ae_27 e == .carriedOut
theorem rule_ff74d3ef57ae_27 (s : String → Bool) (e : Evidence) :
    applies_ff74d3ef57ae_27 s e = true ↔ s "城市绿地的养护管理经费" = true ∧
    e.sameCase = true ∧ e.identity "养护管理责任人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "城市绿地的养护管理经费" = .yes ∧ e.conditions = .yes ∧ e.action "养护管理责任人" "城市绿地的养护管理经费" = .yes := by
  unfold applies_ff74d3ef57ae_27
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ff74d3ef57ae_27 e
example : tests check_ff74d3ef57ae_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ff74d3ef57ae_27 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
