import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第二十七条（节选）　青岩古镇保护范围内的消防站、消防供水、消防通信和消防车通道等公共消防设施，由古镇管理机构会同青岩镇人民政府、应急等主管部门制定计划，按照保护规划、消防规划和消防技术标准建设或者改造。
指定单位办理及其前提
-/
def check_d95d3177fdf7_27 : Rule :=
  ⟨"古镇管理机构", "会同青岩镇人民政府、应急等主管部门制定计划，按照保护规划、消防规划和消防技术标准建设或者改造", .responsible⟩
def applies_d95d3177fdf7_27 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "青岩古镇保护范围内的消防站、消防供水、消防通信和消防车通道等公共消防设施" && review check_d95d3177fdf7_27 e == .carriedOut
theorem rule_d95d3177fdf7_27 (s : String → Bool) (e : Evidence) :
    applies_d95d3177fdf7_27 s e = true ↔ s "青岩古镇保护范围内的消防站、消防供水、消防通信和消防车通道等公共消防设施" = true ∧
    e.sameCase = true ∧ e.identity "古镇管理机构" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "会同青岩镇人民政府、应急等主管部门制定计划，按照保护规划、消防规划和消防技术标准建设或者改造" = .yes ∧ e.conditions = .yes ∧ e.action "古镇管理机构" "会同青岩镇人民政府、应急等主管部门制定计划，按照保护规划、消防规划和消防技术标准建设或者改造" = .yes := by
  unfold applies_d95d3177fdf7_27
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_d95d3177fdf7_27 e
example : tests check_d95d3177fdf7_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_d95d3177fdf7_27 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
