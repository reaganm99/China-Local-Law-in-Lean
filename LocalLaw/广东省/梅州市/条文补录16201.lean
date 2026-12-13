import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第三十一条（节选）　市、县级人民政府及其体育、教育行政部门受理关于青少年足球赛风赛纪、资格审查、人才选拔、安全管理等方面的投诉和举报，接受社会监督。
分句明示机构与承办事项
-/
def check_3a98f472df22_31 : Rule :=
  ⟨"市、县级人民政府及其体育、教育行政部门", "受理关于青少年足球赛风赛纪、资格审查、人才选拔、安全管理等方面的投诉和举报，接受社会监督", .responsible⟩
theorem rule_3a98f472df22_31 (e : Evidence) :
    review check_3a98f472df22_31 e = finding check_3a98f472df22_31.role true ↔ e.sameCase = true ∧
    e.identity check_3a98f472df22_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3a98f472df22_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3a98f472df22_31.office check_3a98f472df22_31.remit = .yes :=
  seen_iff check_3a98f472df22_31 e
example : tests check_3a98f472df22_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
