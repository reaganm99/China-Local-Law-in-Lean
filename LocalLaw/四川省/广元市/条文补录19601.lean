import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第三十四条（节选）　市、县（区）人民政府负责剑门蜀道保护的主管部门或者其他有关部门、机构，不履行或者不正确履行本条例规定的职责，对直接负责的主管人员和其他直接责任人员依法追究责任。
职责主体与前置条件
-/
def check_d683bfa29475_34 : Rule :=
  ⟨"市、县（区）人民政府", "剑门蜀道保护的主管部门或者其他有关部门、机构", .responsible⟩
def applies_d683bfa29475_34 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_d683bfa29475_34 e == .carriedOut
theorem rule_d683bfa29475_34 (s : String → Bool) (e : Evidence) :
    applies_d683bfa29475_34 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市、县（区）人民政府" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "剑门蜀道保护的主管部门或者其他有关部门、机构" = .yes ∧ e.conditions = .yes ∧ e.action "市、县（区）人民政府" "剑门蜀道保护的主管部门或者其他有关部门、机构" = .yes := by
  unfold applies_d683bfa29475_34
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d683bfa29475_34 e
example : tests check_d683bfa29475_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d683bfa29475_34 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
