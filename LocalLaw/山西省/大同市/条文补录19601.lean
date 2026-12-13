import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大同市企务公开条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174346d47237b55
原文节选
第六条（节选）　企业法定代表人或者负责人是企务公开的主要责任人，企业工会负责企务公开的日常工作，并负责组织职工对企务公开工作进行评议和监督。
职责主体与前置条件
-/
def check_feb4429d0b5c_6 : Rule :=
  ⟨"企业工会", "企务公开的日常工作", .responsible⟩
def applies_feb4429d0b5c_6 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "企业法定代表人或者负责人是企务公开的主要责任人" && review check_feb4429d0b5c_6 e == .carriedOut
theorem rule_feb4429d0b5c_6 (s : String → Bool) (e : Evidence) :
    applies_feb4429d0b5c_6 s e = true ↔ s "企业法定代表人或者负责人是企务公开的主要责任人" = true ∧
    e.sameCase = true ∧ e.identity "企业工会" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "企务公开的日常工作" = .yes ∧ e.conditions = .yes ∧ e.action "企业工会" "企务公开的日常工作" = .yes := by
  unfold applies_feb4429d0b5c_6
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_feb4429d0b5c_6 e
example : tests check_feb4429d0b5c_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_feb4429d0b5c_6 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
