import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第二十七条（节选）　水库管理机构负责一级保护区内库区垃圾等漂浮物清捞、水面巡查，对各类违法行为进行劝阻、制止并及时向有关部门报告。
机构身份与职责记录
-/
def check_45ea263bbe27_27 : Rule :=
  ⟨"水库管理机构", "一级保护区内库区垃圾等漂浮物清捞、水面巡查，对各类违法行为进行劝阻、制止并及时向有关部门报告", .responsible⟩
theorem rule_45ea263bbe27_27 (e : Evidence) :
    review check_45ea263bbe27_27 e = finding check_45ea263bbe27_27.role true ↔ e.sameCase = true ∧
    e.identity check_45ea263bbe27_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_45ea263bbe27_27.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_45ea263bbe27_27.office check_45ea263bbe27_27.remit = .yes :=
  seen_iff check_45ea263bbe27_27 e
example : tests check_45ea263bbe27_27 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
