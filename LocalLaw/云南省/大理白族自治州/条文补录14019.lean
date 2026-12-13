import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第八条（节选）　自治州、县（市）人民政府乡村清洁办事机构负责对乡村清洁工作的统筹协调、监督管理和检查考核。
指定主体实际经办的核对
-/
def check_aa0fa60bb8b3_8 : Rule :=
  ⟨"自治州、县（市）人民政府乡村清洁办事机构", "自治州、县（市）人民政府乡村清洁办事机构", "负责对乡村清洁工作的统筹协调、监督管理和检查考核", .routine⟩
theorem rule_aa0fa60bb8b3_8 (e : Evidence) :
    completed check_aa0fa60bb8b3_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa0fa60bb8b3_8.scope = .yes ∧
    e.identity check_aa0fa60bb8b3_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa0fa60bb8b3_8.office check_aa0fa60bb8b3_8.task = .yes ∧
    e.recorded check_aa0fa60bb8b3_8.office check_aa0fa60bb8b3_8.task = .yes ∧ routeCheck check_aa0fa60bb8b3_8.route e = .yes :=
  completed_iff check_aa0fa60bb8b3_8 e
example : tests check_aa0fa60bb8b3_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第十五条（节选）　自然村村民自治组织、村民小组根据自然村居住人口数量等实际情况，在征求村民意见后提出保洁方式和保洁员数额意见，由村（居）民委员会报乡（镇）人民政府确定。
指定主体实际经办的核对
-/
def check_aa0fa60bb8b3_15 : Rule :=
  ⟨"自然村村民自治组织、村民小组根据自然村居住人口数量等实际情况，在征求村民意见后提出保洁方式和保洁员数额意见，由", "村（居）民委员会", "报乡（镇）人民政府确定", .routine⟩
theorem rule_aa0fa60bb8b3_15 (e : Evidence) :
    completed check_aa0fa60bb8b3_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_aa0fa60bb8b3_15.scope = .yes ∧
    e.identity check_aa0fa60bb8b3_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aa0fa60bb8b3_15.office check_aa0fa60bb8b3_15.task = .yes ∧
    e.recorded check_aa0fa60bb8b3_15.office check_aa0fa60bb8b3_15.task = .yes ∧ routeCheck check_aa0fa60bb8b3_15.route e = .yes :=
  completed_iff check_aa0fa60bb8b3_15 e
example : tests check_aa0fa60bb8b3_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第五条（节选）　县人民政府住房和城乡建设主管部门会同文化和旅游主管部门，负责名城保护管理和监督工作。
指定主体共同办理的核对
-/
def check_5fc6dee5a2ec_5 : Rule :=
  ⟨"县人民政府住房和城乡建设主管部门", "县人民政府住房和城乡建设主管部门", "会同文化和旅游主管部门，负责名城保护管理和监督工作", .coordination⟩
theorem rule_5fc6dee5a2ec_5 (e : Evidence) :
    completed check_5fc6dee5a2ec_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5fc6dee5a2ec_5.scope = .yes ∧
    e.identity check_5fc6dee5a2ec_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5fc6dee5a2ec_5.office check_5fc6dee5a2ec_5.task = .yes ∧
    e.recorded check_5fc6dee5a2ec_5.office check_5fc6dee5a2ec_5.task = .yes ∧ routeCheck check_5fc6dee5a2ec_5.route e = .yes :=
  completed_iff check_5fc6dee5a2ec_5 e
example : tests check_5fc6dee5a2ec_5 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第八条（节选）　代表性项目认定条件由本级文化行政主管部门制定并向社会公布。
指定主体实际经办的核对
-/
def check_c2540e3171f2_8 : Rule :=
  ⟨"代表性项目认定条件由", "本级文化行政主管部门", "制定并向社会公布", .routine⟩
theorem rule_c2540e3171f2_8 (e : Evidence) :
    completed check_c2540e3171f2_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2540e3171f2_8.scope = .yes ∧
    e.identity check_c2540e3171f2_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2540e3171f2_8.office check_c2540e3171f2_8.task = .yes ∧
    e.recorded check_c2540e3171f2_8.office check_c2540e3171f2_8.task = .yes ∧ routeCheck check_c2540e3171f2_8.route e = .yes :=
  completed_iff check_c2540e3171f2_8 e
example : tests check_c2540e3171f2_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第十一条（节选）　自治州、县（市）人民政府文化行政主管部门对拟列入本级或者推荐为上一级的代表性项目及其保护责任单位，组织专家评审委员会进行评审。
指定主体实际经办的核对
-/
def check_c2540e3171f2_11 : Rule :=
  ⟨"自治州、县（市）人民政府文化行政主管部门", "自治州、县（市）人民政府文化行政主管部门", "对拟列入本级或者推荐为上一级的代表性项目及其保护责任单位，组织专家评审委员会进行评审", .routine⟩
theorem rule_c2540e3171f2_11 (e : Evidence) :
    completed check_c2540e3171f2_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2540e3171f2_11.scope = .yes ∧
    e.identity check_c2540e3171f2_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2540e3171f2_11.office check_c2540e3171f2_11.task = .yes ∧
    e.recorded check_c2540e3171f2_11.office check_c2540e3171f2_11.task = .yes ∧ routeCheck check_c2540e3171f2_11.route e = .yes :=
  completed_iff check_c2540e3171f2_11 e
example : tests check_c2540e3171f2_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第三十一条（节选）　民族传统文化生态保护区分为省级、州级、县（市）级，按程序逐级申报，报有审批权限的人民政府批准公布，由所在地县（市）人民政府进行管理和整体性保护。
指定主体实际经办的核对
-/
def check_c2540e3171f2_31 : Rule :=
  ⟨"民族传统文化生态保护区分为省级、州级、县（市）级，按程序逐级申报，报有审批权限的人民政府批准公布，由", "所在地县（市）人民政府", "进行管理和整体性保护", .routine⟩
theorem rule_c2540e3171f2_31 (e : Evidence) :
    completed check_c2540e3171f2_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_c2540e3171f2_31.scope = .yes ∧
    e.identity check_c2540e3171f2_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c2540e3171f2_31.office check_c2540e3171f2_31.task = .yes ∧
    e.recorded check_c2540e3171f2_31.office check_c2540e3171f2_31.task = .yes ∧ routeCheck check_c2540e3171f2_31.route e = .yes :=
  completed_iff check_c2540e3171f2_31 e
example : tests check_c2540e3171f2_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
