import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第四条（节选）　市、不设区的市、区交通行政管理部门主管辖区内出租汽车管理工作，其所属的运输管理机构具体负责辖区内出租汽车的监督管理工作。
机构身份与职责记录
-/
def check_75b813b18933_4 : Rule :=
  ⟨"市、不设区的市、区交通行政管理部门", "辖区内出租汽车管理工作，其所属的运输管理机构具体负责辖区内出租汽车的监督管理工作", .responsible⟩
theorem rule_75b813b18933_4 (e : Evidence) :
    review check_75b813b18933_4 e = finding check_75b813b18933_4.role true ↔ e.sameCase = true ∧
    e.identity check_75b813b18933_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_75b813b18933_4.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_75b813b18933_4.office check_75b813b18933_4.remit = .yes :=
  seen_iff check_75b813b18933_4 e
example : tests check_75b813b18933_4 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
