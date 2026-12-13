import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第四十二条（节选）　未及时清理燃放废弃物的，由城市管理部门责令限期改正，拒不改正的，处五十元以上二百元以下罚款。
指定单位办理及其前提
-/
def check_ee8032f9c823_42 : Rule :=
  ⟨"城市管理部门", "责令限期改正，拒不改正的，处五十元以上二百元以下罚款", .responsible⟩
def applies_ee8032f9c823_42 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "未及时清理燃放废弃物的" && review check_ee8032f9c823_42 e == .carriedOut
theorem rule_ee8032f9c823_42 (s : String → Bool) (e : Evidence) :
    applies_ee8032f9c823_42 s e = true ↔ s "未及时清理燃放废弃物的" = true ∧
    e.sameCase = true ∧ e.identity "城市管理部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "责令限期改正，拒不改正的，处五十元以上二百元以下罚款" = .yes ∧ e.conditions = .yes ∧ e.action "城市管理部门" "责令限期改正，拒不改正的，处五十元以上二百元以下罚款" = .yes := by
  unfold applies_ee8032f9c823_42
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_ee8032f9c823_42 e
example : tests check_ee8032f9c823_42 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_ee8032f9c823_42 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
