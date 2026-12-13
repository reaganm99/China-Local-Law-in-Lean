import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第九条（节选）　市人民政府生态环境主管部门根据本行政区域的大气环境承载力、重点大气污染物排放总量控制指标的要求以及排污单位排放大气污染物的种类、数量和浓度等因素，依法商有关部门确定全市重点排污单位名录，并向社会公布。
明示公共机构与工作事项核对
-/
def check_e7df511470a1_9 : Rule :=
  ⟨"市人民政府生态环境主管部门", "根据本行政区域的大气环境承载力、重点大气污染物排放总量控制指标的要求以及排污单位排放大气污染物的种类、数量和浓度等因素，依法商有关部门确定全市重点排污单位名录，并向社会公布", .responsible⟩
theorem rule_e7df511470a1_9 (e : Evidence) :
    review check_e7df511470a1_9 e = finding check_e7df511470a1_9.role true ↔ e.sameCase = true ∧
    e.identity check_e7df511470a1_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e7df511470a1_9.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e7df511470a1_9.office check_e7df511470a1_9.remit = .yes :=
  seen_iff check_e7df511470a1_9 e
example : tests check_e7df511470a1_9 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第六条（节选）　市、县（区）人民政府根据本行政区域自然气候条件和火灾发生规律确定森林草原防火期、高火险期，并向社会公布。
明示公共机构与工作事项核对
-/
def check_f817f495db3f_6 : Rule :=
  ⟨"市、县（区）人民政府", "根据本行政区域自然气候条件和火灾发生规律确定森林草原防火期、高火险期，并向社会公布", .responsible⟩
theorem rule_f817f495db3f_6 (e : Evidence) :
    review check_f817f495db3f_6 e = finding check_f817f495db3f_6.role true ↔ e.sameCase = true ∧
    e.identity check_f817f495db3f_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f817f495db3f_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f817f495db3f_6.office check_f817f495db3f_6.remit = .yes :=
  seen_iff check_f817f495db3f_6 e
example : tests check_f817f495db3f_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
