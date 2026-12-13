import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第十五条（节选）　卫生健康行政部门负责推动儿童专科医院、精神专科医院、妇幼保健院、综合医院的心理专科门诊建设，增加学生心理健康医疗资源供给，为学生心理健康工作提供专业技术支持。
明示公共机构与工作事项核对
-/
def check_fc0418839e1d_15 : Rule :=
  ⟨"卫生健康行政部门", "负责推动儿童专科医院、精神专科医院、妇幼保健院、综合医院的心理专科门诊建设，增加学生心理健康医疗资源供给，为学生心理健康工作提供专业技术支持", .responsible⟩
theorem rule_fc0418839e1d_15 (e : Evidence) :
    review check_fc0418839e1d_15 e = finding check_fc0418839e1d_15.role true ↔ e.sameCase = true ∧
    e.identity check_fc0418839e1d_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fc0418839e1d_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fc0418839e1d_15.office check_fc0418839e1d_15.remit = .yes :=
  seen_iff check_fc0418839e1d_15 e
example : tests check_fc0418839e1d_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第五十八条（节选）　市、县级市（区）人民政府支持深入开展跨区域科技创新合作，高水平建设环太湖科创圈、吴淞江科创带，积极参与苏锡常科技创新一体化建设，深度融入长三角科技创新共同体，健全共享合作机制，促进创新要素合理流动和高效集聚。
明示公共机构与工作事项核对
-/
def check_89dce6e46fe9_58 : Rule :=
  ⟨"市、县级市（区）人民政府", "支持深入开展跨区域科技创新合作，高水平建设环太湖科创圈、吴淞江科创带，积极参与苏锡常科技创新一体化建设，深度融入长三角科技创新共同体，健全共享合作机制，促进创新要素合理流动和高效集聚", .responsible⟩
theorem rule_89dce6e46fe9_58 (e : Evidence) :
    review check_89dce6e46fe9_58 e = finding check_89dce6e46fe9_58.role true ↔ e.sameCase = true ∧
    e.identity check_89dce6e46fe9_58.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_89dce6e46fe9_58.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_89dce6e46fe9_58.office check_89dce6e46fe9_58.remit = .yes :=
  seen_iff check_89dce6e46fe9_58 e
example : tests check_89dce6e46fe9_58 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
