import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第五条（节选）　市、县级人民政府依据省人民政府公布的区域性指导地价，制定本行政区域内城镇基准地价和出让金、租金收取标准，并定期公布。
明示公共机构与工作事项核对
-/
def check_a7efacf4f037_5 : Rule :=
  ⟨"市、县级人民政府", "依据省人民政府公布的区域性指导地价，制定本行政区域内城镇基准地价和出让金、租金收取标准，并定期公布", .responsible⟩
theorem rule_a7efacf4f037_5 (e : Evidence) :
    review check_a7efacf4f037_5 e = finding check_a7efacf4f037_5.role true ↔ e.sameCase = true ∧
    e.identity check_a7efacf4f037_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a7efacf4f037_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a7efacf4f037_5.office check_a7efacf4f037_5.remit = .yes :=
  seen_iff check_a7efacf4f037_5 e
example : tests check_a7efacf4f037_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《吉林市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e199144f2b
原文节选
第十二条（节选）　各系统、各部门、各单位应根据当地人民政府编制的绿化规划的要求，按照绿化委员会下达的任务，结合本系统、本部门、本单位的实际，制定绿化规划和年度计划并组织实施。
明示公共机构与工作事项核对
-/
def check_97a3e3e7b107_12 : Rule :=
  ⟨"各系统、各部门、各单位应根据当地人民政府", "编制的绿化规划的要求，按照绿化委员会下达的任务，结合本系统、本部门、本单位的实际，制定绿化规划和年度计划并组织实施", .responsible⟩
theorem rule_97a3e3e7b107_12 (e : Evidence) :
    review check_97a3e3e7b107_12 e = finding check_97a3e3e7b107_12.role true ↔ e.sameCase = true ∧
    e.identity check_97a3e3e7b107_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97a3e3e7b107_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97a3e3e7b107_12.office check_97a3e3e7b107_12.remit = .yes :=
  seen_iff check_97a3e3e7b107_12 e
example : tests check_97a3e3e7b107_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
