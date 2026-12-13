import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《哈尔滨市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a32afc6824fb
原文节选
第二十六条（节选）　（二）违反本条例第二十条第一款规定，拒绝、拖延接收院前医疗急救机构转运的患者或者占用院前医疗急救救护车急救设施、设备的，由卫生健康主管部门责令改正，处一万元以上三万元以下的罚款；
指定单位办理及其前提
-/
def check_f83d7fcb1036_26 : Rule :=
  ⟨"卫生健康主管部门", "责令改正，处一万元以上三万元以下的罚款", .responsible⟩
def applies_f83d7fcb1036_26 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（二）违反本条例第二十条第一款规定，拒绝、拖延接收院前医疗急救机构转运的患者或者占用院前医疗急救救护车急救设施、设备的" && review check_f83d7fcb1036_26 e == .carriedOut
theorem rule_f83d7fcb1036_26 (s : String → Bool) (e : Evidence) :
    applies_f83d7fcb1036_26 s e = true ↔ s "（二）违反本条例第二十条第一款规定，拒绝、拖延接收院前医疗急救机构转运的患者或者占用院前医疗急救救护车急救设施、设备的" = true ∧
    e.sameCase = true ∧ e.identity "卫生健康主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令改正，处一万元以上三万元以下的罚款" = .yes ∧ e.conditions = .yes ∧ e.action "卫生健康主管部门" "责令改正，处一万元以上三万元以下的罚款" = .yes := by
  unfold applies_f83d7fcb1036_26
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_f83d7fcb1036_26 e
example : tests check_f83d7fcb1036_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_f83d7fcb1036_26 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
