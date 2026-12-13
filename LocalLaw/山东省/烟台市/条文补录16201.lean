import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第八条（节选）　市、区（市）人民政府水行政主管部门会同有关部门，根据用水定额、经济技术条件以及水量分配方案、地下水控制指标等确定的可供本辖区使用的水量，制定本辖区年度用水计划，对年度用水实行总量控制。
分句明示机构与承办事项
-/
def check_6401d47f0ce9_8 : Rule :=
  ⟨"市、区（市）人民政府水行政主管部门", "会同有关部门，根据用水定额、经济技术条件以及水量分配方案、地下水控制指标等确定的可供本辖区使用的水量，制定本辖区年度用水计划，对年度用水实行总量控制", .responsible⟩
theorem rule_6401d47f0ce9_8 (e : Evidence) :
    review check_6401d47f0ce9_8 e = finding check_6401d47f0ce9_8.role true ↔ e.sameCase = true ∧
    e.identity check_6401d47f0ce9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6401d47f0ce9_8.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6401d47f0ce9_8.office check_6401d47f0ce9_8.remit = .yes :=
  seen_iff check_6401d47f0ce9_8 e
example : tests check_6401d47f0ce9_8 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
