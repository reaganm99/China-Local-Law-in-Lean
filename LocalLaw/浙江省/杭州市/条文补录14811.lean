import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第二十一条（节选）　市和区、县（市）人民政府及有关部门应当扶持和发展为老志愿服务组织，为志愿者相关技能培训提供便利。
机构身份与应办事项记录
-/
def check_c8036594617d_21 : Rule :=
  ⟨"市和区、县（市）人民政府及有关部门", "扶持和发展为老志愿服务组织，为志愿者相关技能培训提供便利", .duty⟩
theorem rule_c8036594617d_21 (e : Evidence) :
    review check_c8036594617d_21 e = finding check_c8036594617d_21.role true ↔ e.sameCase = true ∧
    e.identity check_c8036594617d_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c8036594617d_21.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c8036594617d_21.office check_c8036594617d_21.remit = .yes :=
  seen_iff check_c8036594617d_21 e
example : tests check_c8036594617d_21 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第四十一条（节选）　个人和单位有权对相关部门及其工作人员不履行或者不适当履行文明行为促进职责的行为进行批评和投诉。
机构身份与权利行使记录
-/
def check_6f77528500ac_41 : Rule :=
  ⟨"个人和单位", "对相关部门及其工作人员不履行或者不适当履行文明行为促进职责的行为进行批评和投诉", .entitlement⟩
theorem rule_6f77528500ac_41 (e : Evidence) :
    review check_6f77528500ac_41 e = finding check_6f77528500ac_41.role true ↔ e.sameCase = true ∧
    e.identity check_6f77528500ac_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6f77528500ac_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6f77528500ac_41.office check_6f77528500ac_41.remit = .yes :=
  seen_iff check_6f77528500ac_41 e
example : tests check_6f77528500ac_41 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
