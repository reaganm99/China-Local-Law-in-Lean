import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《湖州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
原文节选
第三十一条（节选）　市场监督管理部门负责客运出租汽车运价、计价器、公平竞争等事项的监督管理，依法查处价格违法、计量违法、不正当竞争等行为。
机构身份与职责记录
-/
def check_7a0e1e066337_31 : Rule :=
  ⟨"市场监督管理部门", "客运出租汽车运价、计价器、公平竞争等事项的监督管理，依法查处价格违法、计量违法、不正当竞争等行为", .responsible⟩
theorem rule_7a0e1e066337_31 (e : Evidence) :
    review check_7a0e1e066337_31 e = finding check_7a0e1e066337_31.role true ↔ e.sameCase = true ∧
    e.identity check_7a0e1e066337_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7a0e1e066337_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7a0e1e066337_31.office check_7a0e1e066337_31.remit = .yes :=
  seen_iff check_7a0e1e066337_31 e
example : tests check_7a0e1e066337_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
