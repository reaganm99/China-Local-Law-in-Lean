import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第五条（节选）　医疗保障部门负责完善医疗保障政策措施，推进实施长期护理保险制度，配合开展医养结合等工作。
明示公共机构与工作事项核对
-/
def check_31f37b2dcf2a_5 : Rule :=
  ⟨"医疗保障部门", "负责完善医疗保障政策措施，推进实施长期护理保险制度，配合开展医养结合等工作", .responsible⟩
theorem rule_31f37b2dcf2a_5 (e : Evidence) :
    review check_31f37b2dcf2a_5 e = finding check_31f37b2dcf2a_5.role true ↔ e.sameCase = true ∧
    e.identity check_31f37b2dcf2a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_31f37b2dcf2a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_31f37b2dcf2a_5.office check_31f37b2dcf2a_5.remit = .yes :=
  seen_iff check_31f37b2dcf2a_5 e
example : tests check_31f37b2dcf2a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
