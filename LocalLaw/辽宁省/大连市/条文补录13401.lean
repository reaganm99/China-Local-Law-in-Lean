import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十条（节选）　市生态环境主管部门负责管理本行政区域内海洋环境综合信息，定期评价海洋环境质量，发布海洋环境质量信息，为海洋环境保护监督管理提供服务。
机构身份与职责记录
-/
def check_5dad91f0e2d5_10 : Rule :=
  ⟨"市生态环境主管部门", "管理本行政区域内海洋环境综合信息，定期评价海洋环境质量，发布海洋环境质量信息，为海洋环境保护监督管理提供服务", .responsible⟩
theorem rule_5dad91f0e2d5_10 (e : Evidence) :
    review check_5dad91f0e2d5_10 e = finding check_5dad91f0e2d5_10.role true ↔ e.sameCase = true ∧
    e.identity check_5dad91f0e2d5_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_5dad91f0e2d5_10.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_5dad91f0e2d5_10.office check_5dad91f0e2d5_10.remit = .yes :=
  seen_iff check_5dad91f0e2d5_10 e
example : tests check_5dad91f0e2d5_10 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
