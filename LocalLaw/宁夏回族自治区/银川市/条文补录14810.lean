import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《银川市学生校外就餐休息场所卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6d6636626512
原文节选
第五条（节选）　县(市)区审批部门负责学生校外就餐休息场所营业执照和食品生产经营登记证的核发。
机构身份与职责记录
-/
def check_d3559e3e08d8_5 : Rule :=
  ⟨"县(市)区审批部门", "学生校外就餐休息场所营业执照和食品生产经营登记证的核发", .responsible⟩
theorem rule_d3559e3e08d8_5 (e : Evidence) :
    review check_d3559e3e08d8_5 e = finding check_d3559e3e08d8_5.role true ↔ e.sameCase = true ∧
    e.identity check_d3559e3e08d8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_d3559e3e08d8_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_d3559e3e08d8_5.office check_d3559e3e08d8_5.remit = .yes :=
  seen_iff check_d3559e3e08d8_5 e
example : tests check_d3559e3e08d8_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第五条（节选）　县（市）区人民政府确定的燃气管理部门负责本行政区域内的燃气管理工作，业务上接受市燃气管理部门的指导和监督。
机构身份与职责记录
-/
def check_874ad26f884a_5 : Rule :=
  ⟨"县（市）区人民政府确定的燃气管理部门", "本行政区域内的燃气管理工作，业务上接受市燃气管理部门的指导和监督", .responsible⟩
theorem rule_874ad26f884a_5 (e : Evidence) :
    review check_874ad26f884a_5 e = finding check_874ad26f884a_5.role true ↔ e.sameCase = true ∧
    e.identity check_874ad26f884a_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_874ad26f884a_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_874ad26f884a_5.office check_874ad26f884a_5.remit = .yes :=
  seen_iff check_874ad26f884a_5 e
example : tests check_874ad26f884a_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
