import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第十七条（节选）　有权评定专业技术职称的单位应当将优秀社会科学普及成果作为相应系列社会科学专业技术职称评定、职务评聘和工作业绩考核评价的内容。
同一办理主体的机构身份与应办事项记录
-/
def check_2944a0f4e6bb_17 : Rule :=
  ⟨"有权评定专业技术职称的单位", "将优秀社会科学普及成果作为相应系列社会科学专业技术职称评定、职务评聘和工作业绩考核评价的内容", .duty⟩
theorem rule_2944a0f4e6bb_17 (e : Evidence) :
    review check_2944a0f4e6bb_17 e = finding check_2944a0f4e6bb_17.role true ↔ e.sameCase = true ∧
    e.identity check_2944a0f4e6bb_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_2944a0f4e6bb_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_2944a0f4e6bb_17.office check_2944a0f4e6bb_17.remit = .yes :=
  seen_iff check_2944a0f4e6bb_17 e
example : tests check_2944a0f4e6bb_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
