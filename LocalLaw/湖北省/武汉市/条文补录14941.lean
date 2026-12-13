import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第九条（节选）　市水行政主管部门会同市发展改革主管部门，根据国民经济和社会发展计划、用水定额标准、水资源和供水状况、用水需求和节约用水规划组织制订全市年度用水计划，对年度用水实行总量控制。
明示公共机构与工作事项核对
-/
def check_6282b8a740fe_9 : Rule :=
  ⟨"市水行政主管部门", "会同市发展改革主管部门，根据国民经济和社会发展计划、用水定额标准、水资源和供水状况、用水需求和节约用水规划组织制订全市年度用水计划，对年度用水实行总量控制", .responsible⟩
theorem rule_6282b8a740fe_9 (e : Evidence) :
    review check_6282b8a740fe_9 e = finding check_6282b8a740fe_9.role true ↔ e.sameCase = true ∧
    e.identity check_6282b8a740fe_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_6282b8a740fe_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_6282b8a740fe_9.office check_6282b8a740fe_9.remit = .yes :=
  seen_iff check_6282b8a740fe_9 e
example : tests check_6282b8a740fe_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第六条（节选）　市、区人民政府或者卫生主管部门对在院前医疗急救工作中做出显著成绩的单位和个人给予表彰和奖励。
明示公共机构与工作事项核对
-/
def check_be3d90d59304_6 : Rule :=
  ⟨"市、区人民政府或者卫生主管部门", "对在院前医疗急救工作中做出显著成绩的单位和个人给予表彰和奖励", .responsible⟩
theorem rule_be3d90d59304_6 (e : Evidence) :
    review check_be3d90d59304_6 e = finding check_be3d90d59304_6.role true ↔ e.sameCase = true ∧
    e.identity check_be3d90d59304_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_be3d90d59304_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_be3d90d59304_6.office check_be3d90d59304_6.remit = .yes :=
  seen_iff check_be3d90d59304_6 e
example : tests check_be3d90d59304_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
