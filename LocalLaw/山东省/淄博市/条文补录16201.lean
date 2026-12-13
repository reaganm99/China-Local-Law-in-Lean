import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第六条（节选）　住房城乡建设部门负责指导物业服务人配合做好住宅小区内的养犬管理工作。
分句明示机构与承办事项
-/
def check_6b7c0005acd7_6 : Rule :=
  ⟨"住房城乡建设部门", "负责指导物业服务人配合做好住宅小区内的养犬管理工作", .responsible⟩
theorem rule_6b7c0005acd7_6 (e : Evidence) :
    review check_6b7c0005acd7_6 e = finding check_6b7c0005acd7_6.role true ↔ e.sameCase = true ∧
    e.identity check_6b7c0005acd7_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b7c0005acd7_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b7c0005acd7_6.office check_6b7c0005acd7_6.remit = .yes :=
  seen_iff check_6b7c0005acd7_6 e
example : tests check_6b7c0005acd7_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
