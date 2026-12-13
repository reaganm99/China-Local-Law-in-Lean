import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第六条（节选）　住房和城市更新部门负责督促指导物业服务企业配合做好物业区域内的养犬管理工作。
分句明示机构与承办事项
-/
def check_7050ce6b1e91_6 : Rule :=
  ⟨"住房和城市更新部门", "负责督促指导物业服务企业配合做好物业区域内的养犬管理工作", .responsible⟩
theorem rule_7050ce6b1e91_6 (e : Evidence) :
    review check_7050ce6b1e91_6 e = finding check_7050ce6b1e91_6.role true ↔ e.sameCase = true ∧
    e.identity check_7050ce6b1e91_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_7050ce6b1e91_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_7050ce6b1e91_6.office check_7050ce6b1e91_6.remit = .yes :=
  seen_iff check_7050ce6b1e91_6 e
example : tests check_7050ce6b1e91_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
