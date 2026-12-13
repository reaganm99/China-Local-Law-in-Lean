import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
原文节选
第四条（节选）　市、区县（市）人民政府负责房屋使用安全管理的统一领导、组织协调，建立健全房屋使用安全工作协调机制和房屋安全应急处置机制，及时解决房屋使用安全管理中的重大问题，将由政府承担的房屋使用安全管理工作经费纳入本级财政预算。
明示公共机构与工作事项核对
-/
def check_5c720787244a_4 : Rule :=
  ⟨"市、区县（市）人民政府", "负责房屋使用安全管理的统一领导、组织协调，建立健全房屋使用安全工作协调机制和房屋安全应急处置机制，及时解决房屋使用安全管理中的重大问题，将由政府承担的房屋使用安全管理工作经费纳入本级财政预算", .responsible⟩
theorem rule_5c720787244a_4 (e : Evidence) :
    review check_5c720787244a_4 e = finding check_5c720787244a_4.role true ↔ e.sameCase = true ∧
    e.identity check_5c720787244a_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5c720787244a_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5c720787244a_4.office check_5c720787244a_4.remit = .yes :=
  seen_iff check_5c720787244a_4 e
example : tests check_5c720787244a_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
