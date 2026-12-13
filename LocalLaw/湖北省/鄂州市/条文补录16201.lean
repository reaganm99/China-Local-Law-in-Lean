import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第六条（节选）　卫生健康主管部门负责犬类引起的危害人体健康相关疾病的防控、监测、预防宣传，以及狂犬病暴露后预防处置、狂犬病人诊治的监督管理。
分句明示机构与承办事项
-/
def check_ed78a2cbabdc_6 : Rule :=
  ⟨"卫生健康主管部门", "负责犬类引起的危害人体健康相关疾病的防控、监测、预防宣传，以及狂犬病暴露后预防处置、狂犬病人诊治的监督管理", .responsible⟩
theorem rule_ed78a2cbabdc_6 (e : Evidence) :
    review check_ed78a2cbabdc_6 e = finding check_ed78a2cbabdc_6.role true ↔ e.sameCase = true ∧
    e.identity check_ed78a2cbabdc_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_ed78a2cbabdc_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_ed78a2cbabdc_6.office check_ed78a2cbabdc_6.remit = .yes :=
  seen_iff check_ed78a2cbabdc_6 e
example : tests check_ed78a2cbabdc_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第二十条（节选）　发展改革、农业农村、商务等部门负责推进冷链物流基础设施建设，鼓励企业打造开放性智慧冷链物流平台，支持建设集生产、加工、储存、交易、配送于一体的综合冷链服务市场。
分句明示机构与承办事项
-/
def check_f56d63836b01_20 : Rule :=
  ⟨"发展改革、农业农村、商务等部门", "负责推进冷链物流基础设施建设，鼓励企业打造开放性智慧冷链物流平台，支持建设集生产、加工、储存、交易、配送于一体的综合冷链服务市场", .responsible⟩
theorem rule_f56d63836b01_20 (e : Evidence) :
    review check_f56d63836b01_20 e = finding check_f56d63836b01_20.role true ↔ e.sameCase = true ∧
    e.identity check_f56d63836b01_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_f56d63836b01_20.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_f56d63836b01_20.office check_f56d63836b01_20.remit = .yes :=
  seen_iff check_f56d63836b01_20 e
example : tests check_f56d63836b01_20 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
