import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第五条（节选）　（二）农业农村主管部门负责推进农村生活垃圾源头减量，指导农村开展生活垃圾分类管理工作。
机构身份与职责记录
-/
def check_6b431ce82e03_5 : Rule :=
  ⟨"（二）农业农村主管部门", "推进农村生活垃圾源头减量，指导农村开展生活垃圾分类管理工作", .responsible⟩
theorem rule_6b431ce82e03_5 (e : Evidence) :
    review check_6b431ce82e03_5 e = finding check_6b431ce82e03_5.role true ↔ e.sameCase = true ∧
    e.identity check_6b431ce82e03_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6b431ce82e03_5.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6b431ce82e03_5.office check_6b431ce82e03_5.remit = .yes :=
  seen_iff check_6b431ce82e03_5 e
example : tests check_6b431ce82e03_5 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
