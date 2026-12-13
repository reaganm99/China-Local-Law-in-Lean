import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十条（节选）　市公园主管部门负责制定本市公园管理服务规范和技术养护规范，指导公园管理机构的日常管理服务和养护工作。
职责主体与前置条件
-/
def check_d5c8356ed507_20 : Rule :=
  ⟨"市公园主管部门", "制定本市公园管理服务规范和技术养护规范", .responsible⟩
def applies_d5c8356ed507_20 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_d5c8356ed507_20 e == .carriedOut
theorem rule_d5c8356ed507_20 (s : String → Bool) (e : Evidence) :
    applies_d5c8356ed507_20 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市公园主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定本市公园管理服务规范和技术养护规范" = .yes ∧ e.conditions = .yes ∧ e.action "市公园主管部门" "制定本市公园管理服务规范和技术养护规范" = .yes := by
  unfold applies_d5c8356ed507_20
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d5c8356ed507_20 e
example : tests check_d5c8356ed507_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d5c8356ed507_20 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
