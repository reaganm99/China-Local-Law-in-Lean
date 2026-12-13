import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第六条（节选）　市城市管理综合执法部门负责全市市容和环境卫生综合执法工作的指导、监督和考核，协调跨区域和重大复杂违法案件的查处。
分句明示机构与承办事项
-/
def check_0d5594b6f57e_6 : Rule :=
  ⟨"市城市管理综合执法部门", "负责全市市容和环境卫生综合执法工作的指导、监督和考核，协调跨区域和重大复杂违法案件的查处", .responsible⟩
theorem rule_0d5594b6f57e_6 (e : Evidence) :
    review check_0d5594b6f57e_6 e = finding check_0d5594b6f57e_6.role true ↔ e.sameCase = true ∧
    e.identity check_0d5594b6f57e_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_0d5594b6f57e_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_0d5594b6f57e_6.office check_0d5594b6f57e_6.remit = .yes :=
  seen_iff check_0d5594b6f57e_6 e
example : tests check_0d5594b6f57e_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
