import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《库尔勒市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3aadc0a82ebc
原文节选
第五条（节选）　住房和城乡建设部门负责指导、督促物业服务企业协助开展养犬管理工作，对物业服务区域违法养犬行为进行劝阻和记录，并及时报告有关部门；
分句明示机构与承办事项
-/
def check_abde26052107_5 : Rule :=
  ⟨"住房和城乡建设部门", "负责指导、督促物业服务企业协助开展养犬管理工作，对物业服务区域违法养犬行为进行劝阻和记录，并及时报告有关部门", .responsible⟩
theorem rule_abde26052107_5 (e : Evidence) :
    review check_abde26052107_5 e = finding check_abde26052107_5.role true ↔ e.sameCase = true ∧
    e.identity check_abde26052107_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_abde26052107_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_abde26052107_5.office check_abde26052107_5.remit = .yes :=
  seen_iff check_abde26052107_5 e
example : tests check_abde26052107_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
