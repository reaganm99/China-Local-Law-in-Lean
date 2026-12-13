import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第十三条（节选）　管理委员会推动信用信息开放与流通，规范企业信用行为。
明示公共机构与工作事项核对
-/
def check_da0d7566ae59_13 : Rule :=
  ⟨"管理委员会", "推动信用信息开放与流通，规范企业信用行为", .responsible⟩
theorem rule_da0d7566ae59_13 (e : Evidence) :
    review check_da0d7566ae59_13 e = finding check_da0d7566ae59_13.role true ↔ e.sameCase = true ∧
    e.identity check_da0d7566ae59_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_da0d7566ae59_13.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_da0d7566ae59_13.office check_da0d7566ae59_13.remit = .yes :=
  seen_iff check_da0d7566ae59_13 e
example : tests check_da0d7566ae59_13 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
