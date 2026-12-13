import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第二十七条（节选）　前期物业管理由建设单位负责，前期物业管理的临时管理规约由建设单位制定。
指定办理主体与事项
-/
def check_9df7081475d8_27 : Rule :=
  ⟨"建设单位", "制定", .responsible⟩
def applies_9df7081475d8_27 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "前期物业管理由建设单位负责，前期物业管理的临时管理规约" && review check_9df7081475d8_27 e == .carriedOut
theorem rule_9df7081475d8_27 (s : String → Bool) (e : Evidence) :
    applies_9df7081475d8_27 s e = true ↔ s "前期物业管理由建设单位负责，前期物业管理的临时管理规约" = true ∧
    e.sameCase = true ∧ e.identity "建设单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "制定" = .yes ∧ e.conditions = .yes ∧ e.action "建设单位" "制定" = .yes := by
  unfold applies_9df7081475d8_27
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9df7081475d8_27 e
example : tests check_9df7081475d8_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9df7081475d8_27 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
