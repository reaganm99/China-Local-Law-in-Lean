import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第七条（节选）　商务部门负责编制农贸市场专项规划和建设规范，指导农贸市场规范建设、达标改造。
分句明示机构与承办事项
-/
def check_f239a5ad7142_7 : Rule :=
  ⟨"商务部门", "负责编制农贸市场专项规划和建设规范，指导农贸市场规范建设、达标改造", .responsible⟩
theorem rule_f239a5ad7142_7 (e : Evidence) :
    review check_f239a5ad7142_7 e = finding check_f239a5ad7142_7.role true ↔ e.sameCase = true ∧
    e.identity check_f239a5ad7142_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f239a5ad7142_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f239a5ad7142_7.office check_f239a5ad7142_7.remit = .yes :=
  seen_iff check_f239a5ad7142_7 e
example : tests check_f239a5ad7142_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第七条（节选）　市、县级人民政府交通运输主管部门会同发展改革、规划、住房城乡建设、国土资源、公安、环保、城管执法等部门，按照城市规划和土地利用总体规划，遵循科学合理、适度超前、换乘便捷、方便出行的原则，编制城市公共汽车客运发展规划及线网规划，报本级人民政府批准后实施。
分句明示机构与承办事项
-/
def check_a1349aab887a_7 : Rule :=
  ⟨"市、县级人民政府交通运输主管部门", "会同发展改革、规划、住房城乡建设、国土资源、公安、环保、城管执法等部门，按照城市规划和土地利用总体规划，遵循科学合理、适度超前、换乘便捷、方便出行的原则，编制城市公共汽车客运发展规划及线网规划，报本级人民政府批准后实施", .responsible⟩
theorem rule_a1349aab887a_7 (e : Evidence) :
    review check_a1349aab887a_7 e = finding check_a1349aab887a_7.role true ↔ e.sameCase = true ∧
    e.identity check_a1349aab887a_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_a1349aab887a_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_a1349aab887a_7.office check_a1349aab887a_7.remit = .yes :=
  seen_iff check_a1349aab887a_7 e
example : tests check_a1349aab887a_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第七条（节选）　电力主管部门负责指导供电专业经营单位做好供电共用设施设备及相关管线的移交和维护管理。
分句明示机构与承办事项
-/
def check_098003c0081d_7 : Rule :=
  ⟨"电力主管部门", "负责指导供电专业经营单位做好供电共用设施设备及相关管线的移交和维护管理", .responsible⟩
theorem rule_098003c0081d_7 (e : Evidence) :
    review check_098003c0081d_7 e = finding check_098003c0081d_7.role true ↔ e.sameCase = true ∧
    e.identity check_098003c0081d_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_098003c0081d_7.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_098003c0081d_7.office check_098003c0081d_7.remit = .yes :=
  seen_iff check_098003c0081d_7 e
example : tests check_098003c0081d_7 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
