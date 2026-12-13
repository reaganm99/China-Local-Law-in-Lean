import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第十五条（节选）　市、县（市）水行政主管部门根据批准的水量分配方案、用水定额，结合本行政区域用水状况及下一年度预测来水量制定年度水量分配方案和年度取水计划，对本行政区域内的年度取水实行总量控制。
分句明示机构与承办事项
-/
def check_c6737056e579_15 : Rule :=
  ⟨"市、县（市）水行政主管部门", "根据批准的水量分配方案、用水定额，结合本行政区域用水状况及下一年度预测来水量制定年度水量分配方案和年度取水计划，对本行政区域内的年度取水实行总量控制", .responsible⟩
theorem rule_c6737056e579_15 (e : Evidence) :
    review check_c6737056e579_15 e = finding check_c6737056e579_15.role true ↔ e.sameCase = true ∧
    e.identity check_c6737056e579_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_c6737056e579_15.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_c6737056e579_15.office check_c6737056e579_15.remit = .yes :=
  seen_iff check_c6737056e579_15 e
example : tests check_c6737056e579_15 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
