import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第二十六条（节选）　县级人民政府有关部门依法取缔违法的洗煤厂和经营性储煤（配煤）场及散煤销售摊点。
明示公共机构与工作事项核对
-/
def check_685506ab50f3_26 : Rule :=
  ⟨"县级人民政府有关部门", "依法取缔违法的洗煤厂和经营性储煤（配煤）场及散煤销售摊点", .responsible⟩
theorem rule_685506ab50f3_26 (e : Evidence) :
    review check_685506ab50f3_26 e = finding check_685506ab50f3_26.role true ↔ e.sameCase = true ∧
    e.identity check_685506ab50f3_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_685506ab50f3_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_685506ab50f3_26.office check_685506ab50f3_26.remit = .yes :=
  seen_iff check_685506ab50f3_26 e
example : tests check_685506ab50f3_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《石家庄市肉品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196186b6fe5388f
原文节选
第三十一条（节选）　市、县两级人民政府组织本级农业农村、市场监督管理、商务等部门制定本行政区域的肉品监督管理计划，并依法组织开展监督检查、监督抽检、执法查处、应急处置等工作。
明示公共机构与工作事项核对
-/
def check_05399d7e0318_31 : Rule :=
  ⟨"市、县两级人民政府组织本级农业农村、市场监督管理、商务等部门", "制定本行政区域的肉品监督管理计划，并依法组织开展监督检查、监督抽检、执法查处、应急处置等工作", .responsible⟩
theorem rule_05399d7e0318_31 (e : Evidence) :
    review check_05399d7e0318_31 e = finding check_05399d7e0318_31.role true ↔ e.sameCase = true ∧
    e.identity check_05399d7e0318_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_05399d7e0318_31.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_05399d7e0318_31.office check_05399d7e0318_31.remit = .yes :=
  seen_iff check_05399d7e0318_31 e
example : tests check_05399d7e0318_31 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
