import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第六条（节选）　卫生健康、医疗保障部门负责居家老年人健康卫生与医疗保障工作，实施和推进医养结合。
明示公共机构与工作事项核对
-/
def check_3ac151d1dd43_6 : Rule :=
  ⟨"卫生健康、医疗保障部门", "负责居家老年人健康卫生与医疗保障工作，实施和推进医养结合", .responsible⟩
theorem rule_3ac151d1dd43_6 (e : Evidence) :
    review check_3ac151d1dd43_6 e = finding check_3ac151d1dd43_6.role true ↔ e.sameCase = true ∧
    e.identity check_3ac151d1dd43_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_3ac151d1dd43_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_3ac151d1dd43_6.office check_3ac151d1dd43_6.remit = .yes :=
  seen_iff check_3ac151d1dd43_6 e
example : tests check_3ac151d1dd43_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
