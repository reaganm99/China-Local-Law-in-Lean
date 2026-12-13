import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《三门峡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb118c21b4197
原文节选
第十四条（节选）　县（市）、区人民政府古树名木主管部门应当在人员活动频繁的区域内，对正常生长容易受到影响的古树名木，设置保护围栏，并根据需要及时设置排水沟渠、支撑架、避雷装置等保护设施。
机构身份与应办事项记录
-/
def check_14725648f1b8_14 : Rule :=
  ⟨"县（市）、区人民政府古树名木主管部门", "在人员活动频繁的区域内，对正常生长容易受到影响的古树名木，设置保护围栏，并根据需要及时设置排水沟渠、支撑架、避雷装置等保护设施", .duty⟩
theorem rule_14725648f1b8_14 (e : Evidence) :
    review check_14725648f1b8_14 e = finding check_14725648f1b8_14.role true ↔ e.sameCase = true ∧
    e.identity check_14725648f1b8_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_14725648f1b8_14.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_14725648f1b8_14.office check_14725648f1b8_14.remit = .yes :=
  seen_iff check_14725648f1b8_14 e
example : tests check_14725648f1b8_14 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
