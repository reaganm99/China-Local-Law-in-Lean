import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第三条（节选）　市人民代表大会财政经济委员会对五年规划及五年规划中期评估报告，年度计划草案初步方案及上一年计划执行情况，本级预算草案初步方案及上一年预算执行情况，五年规划、年度计划和本级预算调整初步方案及本级决算草案进行初步审查，提出初步审查意见。
明示公共机构与工作事项核对
-/
def check_55f0e797b17b_3 : Rule :=
  ⟨"市人民代表大会财政经济委员会", "对五年规划及五年规划中期评估报告，年度计划草案初步方案及上一年计划执行情况，本级预算草案初步方案及上一年预算执行情况，五年规划、年度计划和本级预算调整初步方案及本级决算草案进行初步审查，提出初步审查意见", .responsible⟩
theorem rule_55f0e797b17b_3 (e : Evidence) :
    review check_55f0e797b17b_3 e = finding check_55f0e797b17b_3.role true ↔ e.sameCase = true ∧
    e.identity check_55f0e797b17b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_55f0e797b17b_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_55f0e797b17b_3.office check_55f0e797b17b_3.remit = .yes :=
  seen_iff check_55f0e797b17b_3 e
example : tests check_55f0e797b17b_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第十七条（节选）　市人民代表大会审议市人民政府关于上年度计划和预算执行情况或上个五年规划执行情况和本年度计划和预算草案或本五年规划草案的报告，同时审议市人民代表大会财政经济委员会的审查结果报告。
明示公共机构与工作事项核对
-/
def check_55f0e797b17b_17 : Rule :=
  ⟨"市人民代表大会", "审议市人民政府关于上年度计划和预算执行情况或上个五年规划执行情况和本年度计划和预算草案或本五年规划草案的报告，同时审议市人民代表大会财政经济委员会的审查结果报告", .responsible⟩
theorem rule_55f0e797b17b_17 (e : Evidence) :
    review check_55f0e797b17b_17 e = finding check_55f0e797b17b_17.role true ↔ e.sameCase = true ∧
    e.identity check_55f0e797b17b_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_55f0e797b17b_17.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_55f0e797b17b_17.office check_55f0e797b17b_17.remit = .yes :=
  seen_iff check_55f0e797b17b_17 e
example : tests check_55f0e797b17b_17 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《乌鲁木齐市城市管理行政综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016daa9e67ff65d9
原文节选
第三条（节选）　市、区（县）城市管理行政综合执法机关是本级人民政府实施城市管理行政综合执法的行政执法机关，按照职责分工，依法查处发生在本辖区范围内的行政违法行为，并对其作出的具体行政行为承担法律责任。
明示公共机构与工作事项核对
-/
def check_bc659efdb77f_3 : Rule :=
  ⟨"市、区（县）城市管理行政综合执法机关是本级人民政府", "实施城市管理行政综合执法的行政执法机关，按照职责分工，依法查处发生在本辖区范围内的行政违法行为，并对其作出的具体行政行为承担法律责任", .responsible⟩
theorem rule_bc659efdb77f_3 (e : Evidence) :
    review check_bc659efdb77f_3 e = finding check_bc659efdb77f_3.role true ↔ e.sameCase = true ∧
    e.identity check_bc659efdb77f_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_bc659efdb77f_3.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_bc659efdb77f_3.office check_bc659efdb77f_3.remit = .yes :=
  seen_iff check_bc659efdb77f_3 e
example : tests check_bc659efdb77f_3 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
