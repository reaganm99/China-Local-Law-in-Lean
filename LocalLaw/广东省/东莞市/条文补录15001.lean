import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第五条（节选）　市城市管理综合执法部门负责本市市容和环境卫生监督管理工作，组织、协调、指导和监督镇（街道）市容和环境卫生管理工作，依法查处市容和环境卫生违法行为。
机构身份与职责记录
-/
def check_fa0e74f8f417_5 : Rule :=
  ⟨"市城市管理综合执法部门", "本市市容和环境卫生监督管理工作，组织、协调、指导和监督镇（街道）市容和环境卫生管理工作，依法查处市容和环境卫生违法行为", .responsible⟩
theorem rule_fa0e74f8f417_5 (e : Evidence) :
    review check_fa0e74f8f417_5 e = finding check_fa0e74f8f417_5.role true ↔ e.sameCase = true ∧
    e.identity check_fa0e74f8f417_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_fa0e74f8f417_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_fa0e74f8f417_5.office check_fa0e74f8f417_5.remit = .yes :=
  seen_iff check_fa0e74f8f417_5 e
example : tests check_fa0e74f8f417_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
