import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第五条（节选）　州、县（市）人民政府发展和改革、工业和信息化、财政、应急管理、科学技术、人力资源和社会保障、自然资源、教育等部门在各自职责范围内，负责煤矿安全智能化建设相关工作。
同一办理主体的机构身份与职责记录
-/
def check_72517a167d62_5 : Rule :=
  ⟨"州、县（市）人民政府发展和改革、工业和信息化、财政、应急管理、科学技术、人力资源和社会保障、自然资源、教育等部门", "煤矿安全智能化建设相关工作", .responsible⟩
theorem rule_72517a167d62_5 (e : Evidence) :
    review check_72517a167d62_5 e = finding check_72517a167d62_5.role true ↔ e.sameCase = true ∧
    e.identity check_72517a167d62_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_72517a167d62_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_72517a167d62_5.office check_72517a167d62_5.remit = .yes :=
  seen_iff check_72517a167d62_5 e
example : tests check_72517a167d62_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
