import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《昆明市旅游业监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad8a5b06d26
原文节选
第三条（节选）　市旅游行政主管部门负责全市旅游业监察工作的管理，县（市、区）旅游行政主管部门按照管理权限负责本行政区域内旅游业监察工作的管理。
机构身份与职责记录
-/
def check_16951e37d460_3 : Rule :=
  ⟨"市旅游行政主管部门", "全市旅游业监察工作的管理，县（市、区）旅游行政主管部门按照管理权限负责本行政区域内旅游业监察工作的管理", .responsible⟩
theorem rule_16951e37d460_3 (e : Evidence) :
    review check_16951e37d460_3 e = finding check_16951e37d460_3.role true ↔ e.sameCase = true ∧
    e.identity check_16951e37d460_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_16951e37d460_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_16951e37d460_3.office check_16951e37d460_3.remit = .yes :=
  seen_iff check_16951e37d460_3 e
example : tests check_16951e37d460_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第九条（节选）　市、县（市、区）人民政府应当将知识产权促进与保护专项资金纳入同级财政预算，保证其规模与本地经济社会发展相适应,并逐步增加。
机构身份与应办事项记录
-/
def check_6932ab7639aa_9 : Rule :=
  ⟨"市、县（市、区）人民政府", "将知识产权促进与保护专项资金纳入同级财政预算，保证其规模与本地经济社会发展相适应,并逐步增加", .duty⟩
theorem rule_6932ab7639aa_9 (e : Evidence) :
    review check_6932ab7639aa_9 e = finding check_6932ab7639aa_9.role true ↔ e.sameCase = true ∧
    e.identity check_6932ab7639aa_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6932ab7639aa_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6932ab7639aa_9.office check_6932ab7639aa_9.remit = .yes :=
  seen_iff check_6932ab7639aa_9 e
example : tests check_6932ab7639aa_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
