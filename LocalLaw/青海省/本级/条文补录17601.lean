import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《青海省包虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b09001663f6
原文节选
第六条（节选）　县级以上人民政府卫生健康主管部门负责包虫病防治及其监督管理工作，健全省、市（州）、县（市、区）、乡（镇）四级诊疗联动机制，开展包虫病防治工作人员技能培训，统筹本行政区域内医疗卫生机构实施人群包虫病筛查、流行情况监测及患者随访管理，引导患者早诊断、早治疗。
同一办理主体的机构身份与职责记录
-/
def check_98067b9f4748_6 : Rule :=
  ⟨"县级以上人民政府卫生健康主管部门", "包虫病防治及其监督管理工作，健全省、市（州）、县（市、区）、乡（镇）四级诊疗联动机制，开展包虫病防治工作人员技能培训，统筹本行政区域内医疗卫生机构实施人群包虫病筛查、流行情况监测及患者随访管理，引导患者早诊断、早治疗", .responsible⟩
theorem rule_98067b9f4748_6 (e : Evidence) :
    review check_98067b9f4748_6 e = finding check_98067b9f4748_6.role true ↔ e.sameCase = true ∧
    e.identity check_98067b9f4748_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_98067b9f4748_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_98067b9f4748_6.office check_98067b9f4748_6.remit = .yes :=
  seen_iff check_98067b9f4748_6 e
example : tests check_98067b9f4748_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《青海省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3d1ba0640719
原文节选
第三十八条（节选）　乡（镇）人民政府、街道办事处负责实施社区戒毒、社区康复工作，根据工作需要成立工作领导小组，设置社区戒毒康复工作站，按照规定比例配备专职工作人员，组织落实社区戒毒、社区康复措施。
同一办理主体的机构身份与职责记录
-/
def check_dc3f6704bba5_38 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", "实施社区戒毒、社区康复工作，根据工作需要成立工作领导小组，设置社区戒毒康复工作站，按照规定比例配备专职工作人员，组织落实社区戒毒、社区康复措施", .responsible⟩
theorem rule_dc3f6704bba5_38 (e : Evidence) :
    review check_dc3f6704bba5_38 e = finding check_dc3f6704bba5_38.role true ↔ e.sameCase = true ∧
    e.identity check_dc3f6704bba5_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dc3f6704bba5_38.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dc3f6704bba5_38.office check_dc3f6704bba5_38.remit = .yes :=
  seen_iff check_dc3f6704bba5_38 e
example : tests check_dc3f6704bba5_38 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
