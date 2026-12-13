import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第十七条（节选）　市园林行政主管部门负责制定公园管理服务规范和技术养护规范，指导公园管理单位的日常管理服务和养护工作。
职责主体与前置条件
-/
def check_8541475737e4_17 : Rule :=
  ⟨"市园林行政主管部门", "制定公园管理服务规范和技术养护规范", .responsible⟩
def applies_8541475737e4_17 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_8541475737e4_17 e == .carriedOut
theorem rule_8541475737e4_17 (s : String → Bool) (e : Evidence) :
    applies_8541475737e4_17 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "市园林行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定公园管理服务规范和技术养护规范" = .yes ∧ e.conditions = .yes ∧ e.action "市园林行政主管部门" "制定公园管理服务规范和技术养护规范" = .yes := by
  unfold applies_8541475737e4_17
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_8541475737e4_17 e
example : tests check_8541475737e4_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_8541475737e4_17 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
