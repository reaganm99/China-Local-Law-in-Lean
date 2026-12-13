import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十九条（节选）　社会团体、企业事业单位应当结合各自实际，积极开展本单位文明创建活动，承担应尽的社会责任，组织和支持本单位会员、员工参与志愿服务等社会公益活动。
机构身份与应办事项记录
-/
def check_11b3d906f18f_39 : Rule :=
  ⟨"社会团体、企业事业单位", "结合各自实际，积极开展本单位文明创建活动，承担应尽的社会责任，组织和支持本单位会员、员工参与志愿服务等社会公益活动", .duty⟩
theorem rule_11b3d906f18f_39 (e : Evidence) :
    review check_11b3d906f18f_39 e = finding check_11b3d906f18f_39.role true ↔ e.sameCase = true ∧
    e.identity check_11b3d906f18f_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_11b3d906f18f_39.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_11b3d906f18f_39.office check_11b3d906f18f_39.remit = .yes :=
  seen_iff check_11b3d906f18f_39 e
example : tests check_11b3d906f18f_39 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十六条（节选）　市和区农业技术推广部门应当定期对国家农业技术推广机构的农业技术推广效果、效益、效率进行评估，采取相应措施，不断提高农业技术推广水平。
机构身份与应办事项记录
-/
def check_dbe5e9489fa4_36 : Rule :=
  ⟨"市和区农业技术推广部门", "定期对国家农业技术推广机构的农业技术推广效果、效益、效率进行评估，采取相应措施，不断提高农业技术推广水平", .duty⟩
theorem rule_dbe5e9489fa4_36 (e : Evidence) :
    review check_dbe5e9489fa4_36 e = finding check_dbe5e9489fa4_36.role true ↔ e.sameCase = true ∧
    e.identity check_dbe5e9489fa4_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_dbe5e9489fa4_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_dbe5e9489fa4_36.office check_dbe5e9489fa4_36.remit = .yes :=
  seen_iff check_dbe5e9489fa4_36 e
example : tests check_dbe5e9489fa4_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第六条（节选）　市和区发展改革部门负责本行政区域内管道保护的监督管理工作，协调处理管道保护工作中的重大问题，指导、监督有关单位履行管道保护义务，依法查处危害管道安全的违法行为。
机构身份与职责记录
-/
def check_90dd59f693af_6 : Rule :=
  ⟨"市和区发展改革部门", "本行政区域内管道保护的监督管理工作，协调处理管道保护工作中的重大问题，指导、监督有关单位履行管道保护义务，依法查处危害管道安全的违法行为", .responsible⟩
theorem rule_90dd59f693af_6 (e : Evidence) :
    review check_90dd59f693af_6 e = finding check_90dd59f693af_6.role true ↔ e.sameCase = true ∧
    e.identity check_90dd59f693af_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_90dd59f693af_6.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_90dd59f693af_6.office check_90dd59f693af_6.remit = .yes :=
  seen_iff check_90dd59f693af_6 e
example : tests check_90dd59f693af_6 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第二十六条（节选）　市、区人大常委会应当加强预算审查监督信息化建设。
机构身份与应办事项记录
-/
def check_83d7a4b95db2_26 : Rule :=
  ⟨"市、区人大常委会", "加强预算审查监督信息化建设", .duty⟩
theorem rule_83d7a4b95db2_26 (e : Evidence) :
    review check_83d7a4b95db2_26 e = finding check_83d7a4b95db2_26.role true ↔ e.sameCase = true ∧
    e.identity check_83d7a4b95db2_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83d7a4b95db2_26.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83d7a4b95db2_26.office check_83d7a4b95db2_26.remit = .yes :=
  seen_iff check_83d7a4b95db2_26 e
example : tests check_83d7a4b95db2_26 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第三十六条（节选）　市、区人民政府应当根据本级人大常委会的有关决议或者审议意见，对审计工作报告中提出问题的纠正情况和处理结果，于第四季度向本级人大常委会作出整改情况的报告。
机构身份与应办事项记录
-/
def check_83d7a4b95db2_36 : Rule :=
  ⟨"市、区人民政府", "根据本级人大常委会的有关决议或者审议意见，对审计工作报告中提出问题的纠正情况和处理结果，于第四季度向本级人大常委会作出整改情况的报告", .duty⟩
theorem rule_83d7a4b95db2_36 (e : Evidence) :
    review check_83d7a4b95db2_36 e = finding check_83d7a4b95db2_36.role true ↔ e.sameCase = true ∧
    e.identity check_83d7a4b95db2_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_83d7a4b95db2_36.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_83d7a4b95db2_36.office check_83d7a4b95db2_36.remit = .yes :=
  seen_iff check_83d7a4b95db2_36 e
example : tests check_83d7a4b95db2_36 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
