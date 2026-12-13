import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第五条（节选）　市、区（市）人民政府安全生产委员会对本行政区域内安全生产监督管理工作实施指导协调、动员部署、监督检查、巡查督查。
明示公共机构与工作事项核对
-/
def check_a3518b1c0700_5 : Rule :=
  ⟨"市、区（市）人民政府安全生产委员会", "对本行政区域内安全生产监督管理工作实施指导协调、动员部署、监督检查、巡查督查", .responsible⟩
theorem rule_a3518b1c0700_5 (e : Evidence) :
    review check_a3518b1c0700_5 e = finding check_a3518b1c0700_5.role true ↔ e.sameCase = true ∧
    e.identity check_a3518b1c0700_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a3518b1c0700_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a3518b1c0700_5.office check_a3518b1c0700_5.remit = .yes :=
  seen_iff check_a3518b1c0700_5 e
example : tests check_a3518b1c0700_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
