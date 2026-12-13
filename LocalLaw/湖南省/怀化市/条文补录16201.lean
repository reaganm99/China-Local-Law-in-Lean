import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《怀化市殡葬管理服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c41768bba5de8
原文节选
第八条（节选）　民政、卫生健康等相关部门会同公安机关依法查处殡葬从业人员、医疗机构工作人员和其他中介组织出售或者非法提供逝者及其遗属个人信息、人口死亡信息牟利的行为。
分句明示机构与承办事项
-/
def check_433680f31ddc_8 : Rule :=
  ⟨"民政、卫生健康等相关部门", "会同公安机关依法查处殡葬从业人员、医疗机构工作人员和其他中介组织出售或者非法提供逝者及其遗属个人信息、人口死亡信息牟利的行为", .responsible⟩
theorem rule_433680f31ddc_8 (e : Evidence) :
    review check_433680f31ddc_8 e = finding check_433680f31ddc_8.role true ↔ e.sameCase = true ∧
    e.identity check_433680f31ddc_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_433680f31ddc_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_433680f31ddc_8.office check_433680f31ddc_8.remit = .yes :=
  seen_iff check_433680f31ddc_8 e
example : tests check_433680f31ddc_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
