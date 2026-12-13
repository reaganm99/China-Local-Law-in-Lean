import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第六条（节选）　市、县级市（区）人民政府鼓励、支持企业、社会团体和教育、科研机构等加强标准化建设，开展或者参与标准化工作。
明示公共机构与工作事项核对
-/
def check_8b345bf64c37_6 : Rule :=
  ⟨"市、县级市（区）人民政府", "鼓励、支持企业、社会团体和教育、科研机构等加强标准化建设，开展或者参与标准化工作", .responsible⟩
theorem rule_8b345bf64c37_6 (e : Evidence) :
    review check_8b345bf64c37_6 e = finding check_8b345bf64c37_6.role true ↔ e.sameCase = true ∧
    e.identity check_8b345bf64c37_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b345bf64c37_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b345bf64c37_6.office check_8b345bf64c37_6.remit = .yes :=
  seen_iff check_8b345bf64c37_6 e
example : tests check_8b345bf64c37_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第三十条（节选）　市、县级市（区）人民政府鼓励标准化服务业发展，支持、引导标准化服务机构提升服务能力，推进标准化服务业与相关产业融合发展。
明示公共机构与工作事项核对
-/
def check_8b345bf64c37_30 : Rule :=
  ⟨"市、县级市（区）人民政府", "鼓励标准化服务业发展，支持、引导标准化服务机构提升服务能力，推进标准化服务业与相关产业融合发展", .responsible⟩
theorem rule_8b345bf64c37_30 (e : Evidence) :
    review check_8b345bf64c37_30 e = finding check_8b345bf64c37_30.role true ↔ e.sameCase = true ∧
    e.identity check_8b345bf64c37_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_8b345bf64c37_30.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_8b345bf64c37_30.office check_8b345bf64c37_30.remit = .yes :=
  seen_iff check_8b345bf64c37_30 e
example : tests check_8b345bf64c37_30 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
