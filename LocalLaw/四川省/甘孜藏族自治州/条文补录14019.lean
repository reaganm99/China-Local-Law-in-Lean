import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第五条（节选）　自治州、县（市）人民政府住房城乡建设主管部门按照有关规定，分级负责本行政区域内传统村落保护与利用工作的组织、协调、指导和监督管理。
指定主体实际经办的核对
-/
def check_1a9fd1a0ccfc_5 : Rule :=
  ⟨"自治州、县（市）人民政府住房城乡建设主管部门", "自治州、县（市）人民政府住房城乡建设主管部门", "按照有关规定，分级负责本行政区域内传统村落保护与利用工作的组织、协调、指导和监督管理", .routine⟩
theorem rule_1a9fd1a0ccfc_5 (e : Evidence) :
    completed check_1a9fd1a0ccfc_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_1a9fd1a0ccfc_5.scope = .yes ∧
    e.identity check_1a9fd1a0ccfc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1a9fd1a0ccfc_5.office check_1a9fd1a0ccfc_5.task = .yes ∧
    e.recorded check_1a9fd1a0ccfc_5.office check_1a9fd1a0ccfc_5.task = .yes ∧ routeCheck check_1a9fd1a0ccfc_5.route e = .yes :=
  completed_iff check_1a9fd1a0ccfc_5 e
example : tests check_1a9fd1a0ccfc_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第九条（节选）　自治州、县（市）人民政府对在传统村落保护与利用工作中做出突出贡献的单位、组织和个人，按照规定给予表彰。
指定主体实际经办的核对
-/
def check_1a9fd1a0ccfc_9 : Rule :=
  ⟨"自治州、县（市）人民政府", "自治州、县（市）人民政府", "对在传统村落保护与利用工作中做出突出贡献的单位、组织和个人，按照规定给予表彰", .routine⟩
theorem rule_1a9fd1a0ccfc_9 (e : Evidence) :
    completed check_1a9fd1a0ccfc_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_1a9fd1a0ccfc_9.scope = .yes ∧
    e.identity check_1a9fd1a0ccfc_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1a9fd1a0ccfc_9.office check_1a9fd1a0ccfc_9.task = .yes ∧
    e.recorded check_1a9fd1a0ccfc_9.office check_1a9fd1a0ccfc_9.task = .yes ∧ routeCheck check_1a9fd1a0ccfc_9.route e = .yes :=
  completed_iff check_1a9fd1a0ccfc_9 e
example : tests check_1a9fd1a0ccfc_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘孜藏族自治州传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
原文节选
第十一条（节选）　申报州级传统村落，实行逐级申报、专家审查、社会公示，由自治州人民政府审定和公布。
指定主体实际经办的核对
-/
def check_1a9fd1a0ccfc_11 : Rule :=
  ⟨"申报州级传统村落，实行逐级申报、专家审查、社会公示，由", "自治州人民政府", "审定和公布", .routine⟩
theorem rule_1a9fd1a0ccfc_11 (e : Evidence) :
    completed check_1a9fd1a0ccfc_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_1a9fd1a0ccfc_11.scope = .yes ∧
    e.identity check_1a9fd1a0ccfc_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_1a9fd1a0ccfc_11.office check_1a9fd1a0ccfc_11.task = .yes ∧
    e.recorded check_1a9fd1a0ccfc_11.office check_1a9fd1a0ccfc_11.task = .yes ∧ routeCheck check_1a9fd1a0ccfc_11.route e = .yes :=
  completed_iff check_1a9fd1a0ccfc_11 e
example : tests check_1a9fd1a0ccfc_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘孜藏族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca57ec40405cc
原文节选
第二十四条（节选）　鼓励企事业单位、社会组织对员工、会员的文明行为进行表扬奖励。
指定主体实际经办的核对
-/
def check_dbdef0fec394_24 : Rule :=
  ⟨"鼓励企事业单位、社会组织", "鼓励企事业单位、社会组织", "对员工、会员的文明行为进行表扬奖励", .routine⟩
theorem rule_dbdef0fec394_24 (e : Evidence) :
    completed check_dbdef0fec394_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_dbdef0fec394_24.scope = .yes ∧
    e.identity check_dbdef0fec394_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dbdef0fec394_24.office check_dbdef0fec394_24.task = .yes ∧
    e.recorded check_dbdef0fec394_24.office check_dbdef0fec394_24.task = .yes ∧ routeCheck check_dbdef0fec394_24.route e = .yes :=
  completed_iff check_dbdef0fec394_24 e
example : tests check_dbdef0fec394_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘孜藏族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b33f75092454
原文节选
第十条（节选）　自治州、县（市）人民政府其他有关部门按照职责分工，负责森林草原防灭火有关工作。
指定主体实际经办的核对
-/
def check_e735523eaed2_10 : Rule :=
  ⟨"自治州、县（市）人民政府其他有关部门", "自治州、县（市）人民政府其他有关部门", "按照职责分工，负责森林草原防灭火有关工作", .routine⟩
theorem rule_e735523eaed2_10 (e : Evidence) :
    completed check_e735523eaed2_10 e = true ↔ e.sameMatter = true ∧ e.conditions check_e735523eaed2_10.scope = .yes ∧
    e.identity check_e735523eaed2_10.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e735523eaed2_10.office check_e735523eaed2_10.task = .yes ∧
    e.recorded check_e735523eaed2_10.office check_e735523eaed2_10.task = .yes ∧ routeCheck check_e735523eaed2_10.route e = .yes :=
  completed_iff check_e735523eaed2_10 e
example : tests check_e735523eaed2_10 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
