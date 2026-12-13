import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十四条（节选）　市、县（区）人民政府应当实施“归雁兴菏”行动等人才回引政策，健全市、县、乡、村四级返乡创业工作联动机制，完善返乡创业服务平台，加大推介宣传力度，吸引在外人员返乡创业就业。
机构身份与应办事项记录
-/
def check_0a599f01b7f1_34 : Rule :=
  ⟨"市、县（区）人民政府", "实施“归雁兴菏”行动等人才回引政策，健全市、县、乡、村四级返乡创业工作联动机制，完善返乡创业服务平台，加大推介宣传力度，吸引在外人员返乡创业就业", .duty⟩
theorem rule_0a599f01b7f1_34 (e : Evidence) :
    review check_0a599f01b7f1_34 e = finding check_0a599f01b7f1_34.role true ↔ e.sameCase = true ∧
    e.identity check_0a599f01b7f1_34.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a599f01b7f1_34.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a599f01b7f1_34.office check_0a599f01b7f1_34.remit = .yes :=
  seen_iff check_0a599f01b7f1_34 e
example : tests check_0a599f01b7f1_34 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十七条（节选）　市、县（区）人民政府及其有关部门应当深化“互联网+监管”系统应用，利用大数据分析建立企业经营风险分析模型，按照不同风险等级对企业进行分级分类，实施差异化监管措施。
机构身份与应办事项记录
-/
def check_0a599f01b7f1_37 : Rule :=
  ⟨"市、县（区）人民政府及其有关部门", "深化“互联网+监管”系统应用，利用大数据分析建立企业经营风险分析模型，按照不同风险等级对企业进行分级分类，实施差异化监管措施", .duty⟩
theorem rule_0a599f01b7f1_37 (e : Evidence) :
    review check_0a599f01b7f1_37 e = finding check_0a599f01b7f1_37.role true ↔ e.sameCase = true ∧
    e.identity check_0a599f01b7f1_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0a599f01b7f1_37.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0a599f01b7f1_37.office check_0a599f01b7f1_37.remit = .yes :=
  seen_iff check_0a599f01b7f1_37 e
example : tests check_0a599f01b7f1_37 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
