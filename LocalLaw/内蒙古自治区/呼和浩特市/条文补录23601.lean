import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《呼和浩特市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a45b6e0d3442a
原文节选
第九条（节选）　（四）自然资源部门负责物业服务用房、业主委员会议事活动用房、公共服务设施等物业相关设施的规划审查、核实；
明示公职主体的承办范围
-/
def check_09efb66b2d87_9 : Rule :=
  ⟨"（四）自然资源部门", "负责物业服务用房、业主委员会议事活动用房、公共服务设施等物业相关设施的规划审查、核实", .responsible⟩
def applies_09efb66b2d87_9 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "本条的权限和适用前提" && review check_09efb66b2d87_9 e == .carriedOut
theorem rule_09efb66b2d87_9 (s : String → Bool) (e : Evidence) :
    applies_09efb66b2d87_9 s e = true ↔ s "本条的权限和适用前提" = true ∧
    e.sameCase = true ∧ e.identity "（四）自然资源部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责物业服务用房、业主委员会议事活动用房、公共服务设施等物业相关设施的规划审查、核实" = .yes ∧ e.conditions = .yes ∧ e.action "（四）自然资源部门" "负责物业服务用房、业主委员会议事活动用房、公共服务设施等物业相关设施的规划审查、核实" = .yes := by
  unfold applies_09efb66b2d87_9
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_09efb66b2d87_9 e
example : tests check_09efb66b2d87_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_09efb66b2d87_9 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
