import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第三条（节选）　市人民代表大会常务委员会监督本行政区国民经济和社会发展计划的执行，审查和批准年度计划的调整方案。
指定主体实际经办的核对
-/
def check_aec289d514b4_3 : Rule :=
  ⟨"市人民代表大会常务委员会", "市人民代表大会常务委员会", "监督本行政区国民经济和社会发展计划的执行，审查和批准年度计划的调整方案", .routine⟩
theorem rule_aec289d514b4_3 (e : Evidence) :
    completed check_aec289d514b4_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_aec289d514b4_3.scope = .yes ∧
    e.identity check_aec289d514b4_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_aec289d514b4_3.office check_aec289d514b4_3.task = .yes ∧
    e.recorded check_aec289d514b4_3.office check_aec289d514b4_3.task = .yes ∧ routeCheck check_aec289d514b4_3.route e = .yes :=
  completed_iff check_aec289d514b4_3 e
example : tests check_aec289d514b4_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《沈阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a094e4aee175db
原文节选
第五条（节选）　市生态环境主管部门对大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_98dd6e7f29af_5 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对大气污染防治实施统一监督管理", .routine⟩
theorem rule_98dd6e7f29af_5 (e : Evidence) :
    completed check_98dd6e7f29af_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_98dd6e7f29af_5.scope = .yes ∧
    e.identity check_98dd6e7f29af_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_98dd6e7f29af_5.office check_98dd6e7f29af_5.task = .yes ∧
    e.recorded check_98dd6e7f29af_5.office check_98dd6e7f29af_5.task = .yes ∧ routeCheck check_98dd6e7f29af_5.route e = .yes :=
  completed_iff check_98dd6e7f29af_5 e
example : tests check_98dd6e7f29af_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《沈阳市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232dc26538
原文节选
第五条（节选）　市和区、县（市）人民政府根据中国妇女发展纲要和辽宁省妇女发展规划，制定本行政区域的妇女发展规划，并将其纳入本行政区域的国民经济和社会发展计划。
指定主体实际经办的核对
-/
def check_6c9e04c59817_5 : Rule :=
  ⟨"市和区、县（市）人民政府", "市和区、县（市）人民政府", "根据中国妇女发展纲要和辽宁省妇女发展规划，制定本行政区域的妇女发展规划，并将其纳入本行政区域的国民经济和社会发展计划", .routine⟩
theorem rule_6c9e04c59817_5 (e : Evidence) :
    completed check_6c9e04c59817_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_6c9e04c59817_5.scope = .yes ∧
    e.identity check_6c9e04c59817_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6c9e04c59817_5.office check_6c9e04c59817_5.task = .yes ∧
    e.recorded check_6c9e04c59817_5.office check_6c9e04c59817_5.task = .yes ∧ routeCheck check_6c9e04c59817_5.route e = .yes :=
  completed_iff check_6c9e04c59817_5 e
example : tests check_6c9e04c59817_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《沈阳市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926612117a1f21
原文节选
第五条（节选）　其他负责人对职责范围内的安全生产工作负责。
指定主体实际经办的核对
-/
def check_0d54bd2d8dd6_5 : Rule :=
  ⟨"其他负责人", "其他负责人", "对职责范围内的安全生产工作负责", .routine⟩
theorem rule_0d54bd2d8dd6_5 (e : Evidence) :
    completed check_0d54bd2d8dd6_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0d54bd2d8dd6_5.scope = .yes ∧
    e.identity check_0d54bd2d8dd6_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0d54bd2d8dd6_5.office check_0d54bd2d8dd6_5.task = .yes ∧
    e.recorded check_0d54bd2d8dd6_5.office check_0d54bd2d8dd6_5.task = .yes ∧ routeCheck check_0d54bd2d8dd6_5.route e = .yes :=
  completed_iff check_0d54bd2d8dd6_5 e
example : tests check_0d54bd2d8dd6_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《沈阳市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747aee1d6309f8
原文节选
第七条（节选）　本市共享平台和开放平台由市人民政府统一建设，用于汇聚、存储、共享、开放本市政务数据资源。
指定主体实际经办的核对
-/
def check_b0fc2a046ba2_7 : Rule :=
  ⟨"本市共享平台和开放平台由", "市人民政府", "统一建设，用于汇聚、存储、共享、开放本市政务数据资源", .routine⟩
theorem rule_b0fc2a046ba2_7 (e : Evidence) :
    completed check_b0fc2a046ba2_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_b0fc2a046ba2_7.scope = .yes ∧
    e.identity check_b0fc2a046ba2_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b0fc2a046ba2_7.office check_b0fc2a046ba2_7.task = .yes ∧
    e.recorded check_b0fc2a046ba2_7.office check_b0fc2a046ba2_7.task = .yes ∧ routeCheck check_b0fc2a046ba2_7.route e = .yes :=
  completed_iff check_b0fc2a046ba2_7 e
example : tests check_b0fc2a046ba2_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《沈阳市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7a511dad
原文节选
第九条（节选）　企业事业单位根据实际工作需要，可设置档案馆，负责收集和保管本单位及其所属机构形成的档案，并在一定范围内提供利用。
指定主体实际经办的核对
-/
def check_f70145dd7620_9 : Rule :=
  ⟨"企业事业单位", "企业事业单位", "根据实际工作需要，可设置档案馆，负责收集和保管本单位及其所属机构形成的档案，并在一定范围内提供利用", .routine⟩
theorem rule_f70145dd7620_9 (e : Evidence) :
    completed check_f70145dd7620_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_f70145dd7620_9.scope = .yes ∧
    e.identity check_f70145dd7620_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f70145dd7620_9.office check_f70145dd7620_9.task = .yes ∧
    e.recorded check_f70145dd7620_9.office check_f70145dd7620_9.task = .yes ∧ routeCheck check_f70145dd7620_9.route e = .yes :=
  completed_iff check_f70145dd7620_9 e
example : tests check_f70145dd7620_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《沈阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a094e4af011711
原文节选
第八条（节选）　市生态环境主管部门对本市行政区域内的水污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_f52b376657da_8 : Rule :=
  ⟨"市生态环境主管部门", "市生态环境主管部门", "对本市行政区域内的水污染防治实施统一监督管理", .routine⟩
theorem rule_f52b376657da_8 (e : Evidence) :
    completed check_f52b376657da_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_f52b376657da_8.scope = .yes ∧
    e.identity check_f52b376657da_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f52b376657da_8.office check_f52b376657da_8.task = .yes ∧
    e.recorded check_f52b376657da_8.office check_f52b376657da_8.task = .yes ∧ routeCheck check_f52b376657da_8.route e = .yes :=
  completed_iff check_f52b376657da_8 e
example : tests check_f52b376657da_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《沈阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c61ae1a9569f1
原文节选
第十四条（节选）　（八）其他类型建设项目由其行业主管部门根据海绵城市规划与技术标准等内容制定具体建设要求。
指定主体实际经办的核对
-/
def check_a94f6905ce35_14 : Rule :=
  ⟨"（八）其他类型建设项目由", "其行业主管部门", "根据海绵城市规划与技术标准等内容制定具体建设要求", .routine⟩
theorem rule_a94f6905ce35_14 (e : Evidence) :
    completed check_a94f6905ce35_14 e = true ↔ e.sameMatter = true ∧ e.conditions check_a94f6905ce35_14.scope = .yes ∧
    e.identity check_a94f6905ce35_14.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a94f6905ce35_14.office check_a94f6905ce35_14.task = .yes ∧
    e.recorded check_a94f6905ce35_14.office check_a94f6905ce35_14.task = .yes ∧ routeCheck check_a94f6905ce35_14.route e = .yes :=
  completed_iff check_a94f6905ce35_14 e
example : tests check_a94f6905ce35_14 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《沈阳市集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eee2f52eb3
原文节选
第六条（节选）　市和区、县（市）人力资源和社会保障行政部门会同工会和用人单位代表组织或者用人单位方面代表，建立协调劳动关系三方机制，共同研究解决有关集体协商、订立和履行集体合同的重大问题。
指定主体共同办理的核对
-/
def check_eb56fef7b0da_6 : Rule :=
  ⟨"市和区、县（市）人力资源和社会保障行政部门", "市和区、县（市）人力资源和社会保障行政部门", "会同工会和用人单位代表组织或者用人单位方面代表，建立协调劳动关系三方机制，共同研究解决有关集体协商、订立和履行集体合同的重大问题", .coordination⟩
theorem rule_eb56fef7b0da_6 (e : Evidence) :
    completed check_eb56fef7b0da_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_eb56fef7b0da_6.scope = .yes ∧
    e.identity check_eb56fef7b0da_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_eb56fef7b0da_6.office check_eb56fef7b0da_6.task = .yes ∧
    e.recorded check_eb56fef7b0da_6.office check_eb56fef7b0da_6.task = .yes ∧ routeCheck check_eb56fef7b0da_6.route e = .yes :=
  completed_iff check_eb56fef7b0da_6 e
example : tests check_eb56fef7b0da_6 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
