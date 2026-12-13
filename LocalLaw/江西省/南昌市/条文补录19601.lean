import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第二十二条（节选）　见义勇为负伤人员的医疗费用以及营养费、护理费、交通费等，由加害人或者责任人承担；
指定事项与负责主体
-/
def check_9d688e19a9fb_22 : Rule :=
  ⟨"加害人或者责任人", "见义勇为负伤人员的医疗费用以及营养费、护理费、交通费等", .responsible⟩
def applies_9d688e19a9fb_22 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "见义勇为负伤人员的医疗费用以及营养费、护理费、交通费等" && review check_9d688e19a9fb_22 e == .carriedOut
theorem rule_9d688e19a9fb_22 (s : String → Bool) (e : Evidence) :
    applies_9d688e19a9fb_22 s e = true ↔ s "见义勇为负伤人员的医疗费用以及营养费、护理费、交通费等" = true ∧
    e.sameCase = true ∧ e.identity "加害人或者责任人" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "见义勇为负伤人员的医疗费用以及营养费、护理费、交通费等" = .yes ∧ e.conditions = .yes ∧ e.action "加害人或者责任人" "见义勇为负伤人员的医疗费用以及营养费、护理费、交通费等" = .yes := by
  unfold applies_9d688e19a9fb_22
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_9d688e19a9fb_22 e
example : tests check_9d688e19a9fb_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_9d688e19a9fb_22 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
