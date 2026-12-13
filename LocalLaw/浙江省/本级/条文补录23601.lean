import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第三十四条（节选）　（二）设区的市行政区域内，跨县（市、区）和涉及全市供水安全、防洪安全的水利工程以及其他市本级水利工程，由设区的市水行政主管部门负责监督管理；
指定单位办理及其前提
-/
def check_5235ea733c1f_34 : Rule :=
  ⟨"设区的市水行政主管部门", "负责监督管理", .responsible⟩
def applies_5235ea733c1f_34 (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "（二）设区的市行政区域内，跨县（市、区）和涉及全市供水安全、防洪安全的水利工程以及其他市本级水利工程" && review check_5235ea733c1f_34 e == .carriedOut
theorem rule_5235ea733c1f_34 (s : String → Bool) (e : Evidence) :
    applies_5235ea733c1f_34 s e = true ↔ s "（二）设区的市行政区域内，跨县（市、区）和涉及全市供水安全、防洪安全的水利工程以及其他市本级水利工程" = true ∧
    e.sameCase = true ∧ e.identity "设区的市水行政主管部门" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "负责监督管理" = .yes ∧ e.conditions = .yes ∧ e.action "设区的市水行政主管部门" "负责监督管理" = .yes := by
  unfold applies_5235ea733c1f_34
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_5235ea733c1f_34 e
example : tests check_5235ea733c1f_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_5235ea733c1f_34 (fun _ => false) e = false := rfl

end LocalLaw.Supplement
