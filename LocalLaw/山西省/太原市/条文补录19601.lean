import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第五十条（节选）　市房产主管部门负责制定全市物业管理活动的相关政策措施，研究制定物业服务标准规范。
职责主体与前置条件
-/
def check_a9475638fdb3_50 : Rule :=
  ⟨"市房产主管部门", "制定全市物业管理活动的相关政策措施", .responsible⟩
def applies_a9475638fdb3_50 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_a9475638fdb3_50 e == .carriedOut
theorem rule_a9475638fdb3_50 (s : String → Bool) (e : Evidence) :
    applies_a9475638fdb3_50 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市房产主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定全市物业管理活动的相关政策措施" = .yes ∧ e.conditions = .yes ∧ e.action "市房产主管部门" "制定全市物业管理活动的相关政策措施" = .yes := by
  unfold applies_a9475638fdb3_50
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_a9475638fdb3_50 e
example : tests check_a9475638fdb3_50 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_a9475638fdb3_50 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
