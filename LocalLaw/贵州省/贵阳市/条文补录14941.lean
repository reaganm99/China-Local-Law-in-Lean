import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第十六条（节选）　县级以上人民政府数据主管部门依法授权具备条件的市场主体运营本级所归集的公共数据。
明示公共机构与工作事项核对
-/
def check_db32acbd181b_16 : Rule :=
  ⟨"县级以上人民政府数据主管部门", "依法授权具备条件的市场主体运营本级所归集的公共数据", .responsible⟩
theorem rule_db32acbd181b_16 (e : Evidence) :
    review check_db32acbd181b_16 e = finding check_db32acbd181b_16.role true ↔ e.sameCase = true ∧
    e.identity check_db32acbd181b_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_db32acbd181b_16.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_db32acbd181b_16.office check_db32acbd181b_16.remit = .yes :=
  seen_iff check_db32acbd181b_16 e
example : tests check_db32acbd181b_16 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
