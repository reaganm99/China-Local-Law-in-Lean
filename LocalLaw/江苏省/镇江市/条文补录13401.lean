import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第二十八条（节选）　市、县级市（区）人民政府及其有关部门可以通过委托第三方、公开招募等方式，在礼仪示范、秩序维护等方面开展宣传引导服务，劝阻不文明行为。
机构身份与可选事项记录
-/
def check_a13ccf2e9f5c_28 : Rule :=
  ⟨"市、县级市（区）人民政府及其有关部门", "通过委托第三方、公开招募等方式，在礼仪示范、秩序维护等方面开展宣传引导服务，劝阻不文明行为", .permission⟩
theorem rule_a13ccf2e9f5c_28 (e : Evidence) :
    review check_a13ccf2e9f5c_28 e = finding check_a13ccf2e9f5c_28.role true ↔ e.sameCase = true ∧
    e.identity check_a13ccf2e9f5c_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a13ccf2e9f5c_28.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a13ccf2e9f5c_28.office check_a13ccf2e9f5c_28.remit = .yes :=
  seen_iff check_a13ccf2e9f5c_28 e
example : tests check_a13ccf2e9f5c_28 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
