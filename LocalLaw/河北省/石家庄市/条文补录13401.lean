import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第四十一条（节选）　市、县(市、区)人民政府应当畅通各级政务服务机构、一体化政务服务平台、12345政务服务便民热线等政务服务质量评价渠道，建立评价、整改、反馈、监督全流程衔接的政务服务评价机制，评价结果纳入绩效考核范围。
机构身份与应办事项记录
-/
def check_cc0a9c3d7703_41 : Rule :=
  ⟨"市、县(市、区)人民政府", "畅通各级政务服务机构、一体化政务服务平台、12345政务服务便民热线等政务服务质量评价渠道，建立评价、整改、反馈、监督全流程衔接的政务服务评价机制，评价结果纳入绩效考核范围", .duty⟩
theorem rule_cc0a9c3d7703_41 (e : Evidence) :
    review check_cc0a9c3d7703_41 e = finding check_cc0a9c3d7703_41.role true ↔ e.sameCase = true ∧
    e.identity check_cc0a9c3d7703_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_cc0a9c3d7703_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_cc0a9c3d7703_41.office check_cc0a9c3d7703_41.remit = .yes :=
  seen_iff check_cc0a9c3d7703_41 e
example : tests check_cc0a9c3d7703_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《石家庄市滹沱河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a0184378718c432ee
原文节选
第四十一条（节选）　市、沿河县（市、区）人民政府相关行政主管部门应当将企事业单位和其他生产经营者破坏滹沱河生态环境的违法信息记入信用档案，纳入公共信用信息共享平台，依法实行失信联合惩戒。
机构身份与应办事项记录
-/
def check_63307f983d56_41 : Rule :=
  ⟨"市、沿河县（市、区）人民政府相关行政主管部门", "将企事业单位和其他生产经营者破坏滹沱河生态环境的违法信息记入信用档案，纳入公共信用信息共享平台，依法实行失信联合惩戒", .duty⟩
theorem rule_63307f983d56_41 (e : Evidence) :
    review check_63307f983d56_41 e = finding check_63307f983d56_41.role true ↔ e.sameCase = true ∧
    e.identity check_63307f983d56_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_63307f983d56_41.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_63307f983d56_41.office check_63307f983d56_41.remit = .yes :=
  seen_iff check_63307f983d56_41 e
example : tests check_63307f983d56_41 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
