import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第五条（节选）　教育行政部门负责统筹协调学校周边环境管理工作，会同公安机关做好学校周边安全综合治理工作机制的日常工作。
明示公共机构与工作事项核对
-/
def check_97450335b7fc_5 : Rule :=
  ⟨"教育行政部门", "负责统筹协调学校周边环境管理工作，会同公安机关做好学校周边安全综合治理工作机制的日常工作", .responsible⟩
theorem rule_97450335b7fc_5 (e : Evidence) :
    review check_97450335b7fc_5 e = finding check_97450335b7fc_5.role true ↔ e.sameCase = true ∧
    e.identity check_97450335b7fc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_97450335b7fc_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_97450335b7fc_5.office check_97450335b7fc_5.remit = .yes :=
  seen_iff check_97450335b7fc_5 e
example : tests check_97450335b7fc_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
