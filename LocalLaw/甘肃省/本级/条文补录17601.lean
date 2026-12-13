import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处负责社区戒毒、社区康复工作，根据需要成立工作领导小组，设置社区戒毒康复工作站，配备专职工作人员，制定社区戒毒、社区康复工作计划，组织落实社区戒毒、社区康复措施。
同一办理主体的机构身份与职责记录
-/
def check_1856cfe5cbc9_33 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "社区戒毒、社区康复工作，根据需要成立工作领导小组，设置社区戒毒康复工作站，配备专职工作人员，制定社区戒毒、社区康复工作计划，组织落实社区戒毒、社区康复措施", .responsible⟩
theorem rule_1856cfe5cbc9_33 (e : Evidence) :
    review check_1856cfe5cbc9_33 e = finding check_1856cfe5cbc9_33.role true ↔ e.sameCase = true ∧
    e.identity check_1856cfe5cbc9_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_1856cfe5cbc9_33.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_1856cfe5cbc9_33.office check_1856cfe5cbc9_33.remit = .yes :=
  seen_iff check_1856cfe5cbc9_33 e
example : tests check_1856cfe5cbc9_33 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第十二条（节选）　市场监管部门负责对机动车安全技术检验机构实行计量认证管理，对机动车安全技术检验设备进行检定，对执行国家机动车安全技术检验标准的情况进行监督；
同一办理主体的机构身份与职责记录
-/
def check_00d78b626194_12 : Rule :=
  ⟨"市场监管部门", "对机动车安全技术检验机构实行计量认证管理，对机动车安全技术检验设备进行检定，对执行国家机动车安全技术检验标准的情况进行监督", .responsible⟩
theorem rule_00d78b626194_12 (e : Evidence) :
    review check_00d78b626194_12 e = finding check_00d78b626194_12.role true ↔ e.sameCase = true ∧
    e.identity check_00d78b626194_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_00d78b626194_12.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_00d78b626194_12.office check_00d78b626194_12.remit = .yes :=
  seen_iff check_00d78b626194_12 e
example : tests check_00d78b626194_12 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
