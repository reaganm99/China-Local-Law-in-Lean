import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《乌兰察布市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019197e773381f65
原文节选
第四十七条（节选）　市、旗县人民代表大会常务委员会可以对违反本条例相关规定的人民政府及其组成部门、组成人员依法启动询问、特定问题调查或者质询、撤职等监督程序。
机构身份与可选事项记录
-/
def check_4e29d5ce8ad7_47 : Rule :=
  ⟨"市、旗县人民代表大会常务委员会", "对违反本条例相关规定的人民政府及其组成部门、组成人员依法启动询问、特定问题调查或者质询、撤职等监督程序", .permission⟩
theorem rule_4e29d5ce8ad7_47 (e : Evidence) :
    review check_4e29d5ce8ad7_47 e = finding check_4e29d5ce8ad7_47.role true ↔ e.sameCase = true ∧
    e.identity check_4e29d5ce8ad7_47.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_4e29d5ce8ad7_47.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_4e29d5ce8ad7_47.office check_4e29d5ce8ad7_47.remit = .yes :=
  seen_iff check_4e29d5ce8ad7_47 e
example : tests check_4e29d5ce8ad7_47 =
    [.used, .unused, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
