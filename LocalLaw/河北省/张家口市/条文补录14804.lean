import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第五条（节选）　市、县级人民政府住房和城乡建设主管部门负责本行政区域内无障碍设施工程建设活动的监督管理，依法对无障碍设施工程建设情况进行监督检查。
机构身份与职责记录
-/
def check_6d97ed1f1c34_5 : Rule :=
  ⟨"市、县级人民政府住房和城乡建设主管部门", "本行政区域内无障碍设施工程建设活动的监督管理，依法对无障碍设施工程建设情况进行监督检查", .responsible⟩
theorem rule_6d97ed1f1c34_5 (e : Evidence) :
    review check_6d97ed1f1c34_5 e = finding check_6d97ed1f1c34_5.role true ↔ e.sameCase = true ∧
    e.identity check_6d97ed1f1c34_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6d97ed1f1c34_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6d97ed1f1c34_5.office check_6d97ed1f1c34_5.remit = .yes :=
  seen_iff check_6d97ed1f1c34_5 e
example : tests check_6d97ed1f1c34_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
