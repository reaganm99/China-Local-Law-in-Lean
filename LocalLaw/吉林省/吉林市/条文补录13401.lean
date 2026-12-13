import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当依法保护工业遗产所有权人、使用权人和管理人的合法权益，支持其优先开展保护、利用，鼓励其依法利用工业遗产取得利益。
机构身份与应办事项记录
-/
def check_a215fae0fbd1_27 : Rule :=
  ⟨"市、县（市、区）人民政府", "依法保护工业遗产所有权人、使用权人和管理人的合法权益，支持其优先开展保护、利用，鼓励其依法利用工业遗产取得利益", .duty⟩
theorem rule_a215fae0fbd1_27 (e : Evidence) :
    review check_a215fae0fbd1_27 e = finding check_a215fae0fbd1_27.role true ↔ e.sameCase = true ∧
    e.identity check_a215fae0fbd1_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a215fae0fbd1_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a215fae0fbd1_27.office check_a215fae0fbd1_27.remit = .yes :=
  seen_iff check_a215fae0fbd1_27 e
example : tests check_a215fae0fbd1_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第十九条（节选）　市、县（市）气象主管机构应当在评审委员会成员中选取5人以上奇数人员组成专家评审组，在10个工作日内对规划或者建设项目的气候可行性论证报告进行评审，出具书面评审意见。
机构身份与应办事项记录
-/
def check_bc61d3ffe012_19 : Rule :=
  ⟨"市、县（市）气象主管机构", "在评审委员会成员中选取5人以上奇数人员组成专家评审组，在10个工作日内对规划或者建设项目的气候可行性论证报告进行评审，出具书面评审意见", .duty⟩
theorem rule_bc61d3ffe012_19 (e : Evidence) :
    review check_bc61d3ffe012_19 e = finding check_bc61d3ffe012_19.role true ↔ e.sameCase = true ∧
    e.identity check_bc61d3ffe012_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc61d3ffe012_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc61d3ffe012_19.office check_bc61d3ffe012_19.remit = .yes :=
  seen_iff check_bc61d3ffe012_19 e
example : tests check_bc61d3ffe012_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
