import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第二十二条（节选）　（二）新建、改建、扩建工程项目和综合开发项目的绿化工程，由建设单位负责建设；
指定单位办理及其前提
-/
def check_367c357a3d58_22 : Rule :=
  ⟨"建设单位", "负责建设", .responsible⟩
def applies_367c357a3d58_22 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（二）新建、改建、扩建工程项目和综合开发项目的绿化工程" && review check_367c357a3d58_22 e == .carriedOut
theorem rule_367c357a3d58_22 (s : String → Bool) (e : Evidence) :
    applies_367c357a3d58_22 s e = true ↔ s "（二）新建、改建、扩建工程项目和综合开发项目的绿化工程" = true ∧
    e.sameCase = true ∧ e.identity "建设单位" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责建设" = .yes ∧ e.conditions = .yes ∧ e.action "建设单位" "负责建设" = .yes := by
  unfold applies_367c357a3d58_22
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_367c357a3d58_22 e
example : tests check_367c357a3d58_22 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_367c357a3d58_22 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
