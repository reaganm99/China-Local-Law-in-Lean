import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第十七条（节选）　市民政部门会同市发展改革、财政、卫生健康等部门，根据上级有关规定和养老服务供需状况，制定政府提供居家养老服务的指导性目录，明确居家养老服务标准体系。
明示公共机构与工作事项核对
-/
def check_bbae76bc49ab_17 : Rule :=
  ⟨"市民政部门", "会同市发展改革、财政、卫生健康等部门，根据上级有关规定和养老服务供需状况，制定政府提供居家养老服务的指导性目录，明确居家养老服务标准体系", .responsible⟩
theorem rule_bbae76bc49ab_17 (e : Evidence) :
    review check_bbae76bc49ab_17 e = finding check_bbae76bc49ab_17.role true ↔ e.sameCase = true ∧
    e.identity check_bbae76bc49ab_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bbae76bc49ab_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bbae76bc49ab_17.office check_bbae76bc49ab_17.remit = .yes :=
  seen_iff check_bbae76bc49ab_17 e
example : tests check_bbae76bc49ab_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
