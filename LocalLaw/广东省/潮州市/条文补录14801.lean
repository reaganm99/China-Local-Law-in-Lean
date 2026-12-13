import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《潮州市潮剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9569dd383537
原文节选
第八条（节选）　市、县（区）人民政府文化和旅游主管部门应当组织对本行政区域内的潮剧资源状况进行调查，建立潮剧资料档案和相关数据库。
机构身份与应办事项记录
-/
def check_6261a15caed8_8 : Rule :=
  ⟨"市、县（区）人民政府文化和旅游主管部门", "组织对本行政区域内的潮剧资源状况进行调查，建立潮剧资料档案和相关数据库", .duty⟩
theorem rule_6261a15caed8_8 (e : Evidence) :
    review check_6261a15caed8_8 e = finding check_6261a15caed8_8.role true ↔ e.sameCase = true ∧
    e.identity check_6261a15caed8_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6261a15caed8_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6261a15caed8_8.office check_6261a15caed8_8.remit = .yes :=
  seen_iff check_6261a15caed8_8 e
example : tests check_6261a15caed8_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
