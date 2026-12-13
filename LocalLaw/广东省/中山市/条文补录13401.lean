import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第十条（节选）　市、镇人民政府应当落实各重点河涌河（段）长、河（段）长为包干河段保护管理的第一责任人，督导相关部门履行职责，对河段的污染治理负责。
机构身份与应办事项记录
-/
def check_a0789d8a85d8_10 : Rule :=
  ⟨"市、镇人民政府", "落实各重点河涌河（段）长、河（段）长为包干河段保护管理的第一责任人，督导相关部门履行职责，对河段的污染治理负责", .duty⟩
theorem rule_a0789d8a85d8_10 (e : Evidence) :
    review check_a0789d8a85d8_10 e = finding check_a0789d8a85d8_10.role true ↔ e.sameCase = true ∧
    e.identity check_a0789d8a85d8_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a0789d8a85d8_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a0789d8a85d8_10.office check_a0789d8a85d8_10.remit = .yes :=
  seen_iff check_a0789d8a85d8_10 e
example : tests check_a0789d8a85d8_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
