import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第五条（节选）　自治州、县（市）人民政府住房和城乡建设管理部门负责本辖区内住宅物业的监督管理。
指定主体实际经办的核对
-/
def check_594403bd1123_5 : Rule :=
  ⟨"自治州、县（市）人民政府住房和城乡建设管理部门", "自治州、县（市）人民政府住房和城乡建设管理部门", "负责本辖区内住宅物业的监督管理", .routine⟩
theorem rule_594403bd1123_5 (e : Evidence) :
    completed check_594403bd1123_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_594403bd1123_5.scope = .yes ∧
    e.identity check_594403bd1123_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_594403bd1123_5.office check_594403bd1123_5.task = .yes ∧
    e.recorded check_594403bd1123_5.office check_594403bd1123_5.task = .yes ∧ routeCheck check_594403bd1123_5.route e = .yes :=
  completed_iff check_594403bd1123_5 e
example : tests check_594403bd1123_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第十八条（节选）　街道办事处、乡镇人民政府协调、帮助、鼓励和支持有实力的物业服务人托管分散楼栋，逐步实现物业管理全覆盖。
指定主体实际经办的核对
-/
def check_594403bd1123_18 : Rule :=
  ⟨"街道办事处、乡镇人民政府", "街道办事处、乡镇人民政府", "协调、帮助、鼓励和支持有实力的物业服务人托管分散楼栋，逐步实现物业管理全覆盖", .routine⟩
theorem rule_594403bd1123_18 (e : Evidence) :
    completed check_594403bd1123_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_594403bd1123_18.scope = .yes ∧
    e.identity check_594403bd1123_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_594403bd1123_18.office check_594403bd1123_18.task = .yes ∧
    e.recorded check_594403bd1123_18.office check_594403bd1123_18.task = .yes ∧ routeCheck check_594403bd1123_18.route e = .yes :=
  completed_iff check_594403bd1123_18 e
example : tests check_594403bd1123_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十三条（节选）　车库、车位使用人对停放的机动车辆有安全保管要求的，由车库、车位使用人与物业服务人另行签订安全保管合同，约定保管费用，保管费用归物业服务人所有。
指定主体实际经办的核对
-/
def check_594403bd1123_23 : Rule :=
  ⟨"车库、车位使用人对停放的机动车辆有安全保管要求的，由", "车库、车位使用人与物业服务人", "另行签订安全保管合同，约定保管费用，保管费用归物业服务人所有", .routine⟩
theorem rule_594403bd1123_23 (e : Evidence) :
    completed check_594403bd1123_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_594403bd1123_23.scope = .yes ∧
    e.identity check_594403bd1123_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_594403bd1123_23.office check_594403bd1123_23.task = .yes ∧
    e.recorded check_594403bd1123_23.office check_594403bd1123_23.task = .yes ∧ routeCheck check_594403bd1123_23.route e = .yes :=
  completed_iff check_594403bd1123_23 e
example : tests check_594403bd1123_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第二十四条（节选）　建设单位、物业服务人在楼道、电梯轿厢、围栏、墙体等共用设施从事经营活动的收益属于业主共有。
指定主体实际经办的核对
-/
def check_594403bd1123_24 : Rule :=
  ⟨"建设单位、物业服务人", "建设单位、物业服务人", "在楼道、电梯轿厢、围栏、墙体等共用设施从事经营活动的收益属于业主共有", .routine⟩
theorem rule_594403bd1123_24 (e : Evidence) :
    completed check_594403bd1123_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_594403bd1123_24.scope = .yes ∧
    e.identity check_594403bd1123_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_594403bd1123_24.office check_594403bd1123_24.task = .yes ∧
    e.recorded check_594403bd1123_24.office check_594403bd1123_24.task = .yes ∧ routeCheck check_594403bd1123_24.route e = .yes :=
  completed_iff check_594403bd1123_24 e
example : tests check_594403bd1123_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第五条（节选）　自治州、县（市）人民政府文化主管部门负责公共文化服务工作。
指定主体实际经办的核对
-/
def check_0d34c929c5ad_5 : Rule :=
  ⟨"自治州、县（市）人民政府文化主管部门", "自治州、县（市）人民政府文化主管部门", "负责公共文化服务工作", .routine⟩
theorem rule_0d34c929c5ad_5 (e : Evidence) :
    completed check_0d34c929c5ad_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0d34c929c5ad_5.scope = .yes ∧
    e.identity check_0d34c929c5ad_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0d34c929c5ad_5.office check_0d34c929c5ad_5.task = .yes ∧
    e.recorded check_0d34c929c5ad_5.office check_0d34c929c5ad_5.task = .yes ∧ routeCheck check_0d34c929c5ad_5.route e = .yes :=
  completed_iff check_0d34c929c5ad_5 e
example : tests check_0d34c929c5ad_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36a0a9630288
原文节选
第二十一条（节选）　公共图书馆、博物馆、文化馆等公共文化设施管理单位根据功能定位，按照有关法律、法规的规定建立和完善法人治理结构，吸收有关方面代表、专业人士和公众参与管理。
指定主体实际经办的核对
-/
def check_0d34c929c5ad_21 : Rule :=
  ⟨"公共图书馆、博物馆、文化馆等公共文化设施管理单位", "公共图书馆、博物馆、文化馆等公共文化设施管理单位", "根据功能定位，按照有关法律、法规的规定建立和完善法人治理结构，吸收有关方面代表、专业人士和公众参与管理", .routine⟩
theorem rule_0d34c929c5ad_21 (e : Evidence) :
    completed check_0d34c929c5ad_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_0d34c929c5ad_21.scope = .yes ∧
    e.identity check_0d34c929c5ad_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0d34c929c5ad_21.office check_0d34c929c5ad_21.task = .yes ∧
    e.recorded check_0d34c929c5ad_21.office check_0d34c929c5ad_21.task = .yes ∧ routeCheck check_0d34c929c5ad_21.route e = .yes :=
  completed_iff check_0d34c929c5ad_21 e
example : tests check_0d34c929c5ad_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第五条（节选）　自治州人民政府林业和草原主管部门负责指导合作城区面山区域绿化工作。
指定主体实际经办的核对
-/
def check_7ff6ed31e8b0_5 : Rule :=
  ⟨"自治州人民政府林业和草原主管部门", "自治州人民政府林业和草原主管部门", "负责指导合作城区面山区域绿化工作", .routine⟩
theorem rule_7ff6ed31e8b0_5 (e : Evidence) :
    completed check_7ff6ed31e8b0_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ff6ed31e8b0_5.scope = .yes ∧
    e.identity check_7ff6ed31e8b0_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ff6ed31e8b0_5.office check_7ff6ed31e8b0_5.task = .yes ∧
    e.recorded check_7ff6ed31e8b0_5.office check_7ff6ed31e8b0_5.task = .yes ∧ routeCheck check_7ff6ed31e8b0_5.route e = .yes :=
  completed_iff check_7ff6ed31e8b0_5 e
example : tests check_7ff6ed31e8b0_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州合作城区面山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a874b1e8630f4
原文节选
第九条（节选）　合作市人民政府根据国土空间总体规划，科学合理确定绿化用地，扩大城区面山绿化区域，增加绿化面积。
指定主体实际经办的核对
-/
def check_7ff6ed31e8b0_9 : Rule :=
  ⟨"合作市人民政府", "合作市人民政府", "根据国土空间总体规划，科学合理确定绿化用地，扩大城区面山绿化区域，增加绿化面积", .routine⟩
theorem rule_7ff6ed31e8b0_9 (e : Evidence) :
    completed check_7ff6ed31e8b0_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_7ff6ed31e8b0_9.scope = .yes ∧
    e.identity check_7ff6ed31e8b0_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_7ff6ed31e8b0_9.office check_7ff6ed31e8b0_9.task = .yes ∧
    e.recorded check_7ff6ed31e8b0_9.office check_7ff6ed31e8b0_9.task = .yes ∧ routeCheck check_7ff6ed31e8b0_9.route e = .yes :=
  completed_iff check_7ff6ed31e8b0_9 e
example : tests check_7ff6ed31e8b0_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第十八条（节选）　热费由供热单位向热用户收取，鼓励热用户提前交纳用热费。
指定主体实际经办的核对
-/
def check_8b75c0677101_18 : Rule :=
  ⟨"热费由", "供热单位", "向热用户收取，鼓励热用户提前交纳用热费", .routine⟩
theorem rule_8b75c0677101_18 (e : Evidence) :
    completed check_8b75c0677101_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b75c0677101_18.scope = .yes ∧
    e.identity check_8b75c0677101_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b75c0677101_18.office check_8b75c0677101_18.task = .yes ∧
    e.recorded check_8b75c0677101_18.office check_8b75c0677101_18.task = .yes ∧ routeCheck check_8b75c0677101_18.route e = .yes :=
  completed_iff check_8b75c0677101_18 e
example : tests check_8b75c0677101_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州城镇供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017bde2a5212297f
原文节选
第三十六条（节选）　自治州人民政府根据具体情况和实际需要，制定本条例的实施办法。
指定主体实际经办的核对
-/
def check_8b75c0677101_36 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "根据具体情况和实际需要，制定本条例的实施办法", .routine⟩
theorem rule_8b75c0677101_36 (e : Evidence) :
    completed check_8b75c0677101_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b75c0677101_36.scope = .yes ∧
    e.identity check_8b75c0677101_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b75c0677101_36.office check_8b75c0677101_36.task = .yes ∧
    e.recorded check_8b75c0677101_36.office check_8b75c0677101_36.task = .yes ∧ routeCheck check_8b75c0677101_36.route e = .yes :=
  completed_iff check_8b75c0677101_36 e
example : tests check_8b75c0677101_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第五条（节选）　自治州人民政府生态环境主管部门及其派出机构对洮河流域生态保护工作实施统一监督管理。
指定主体实际经办的核对
-/
def check_276f5d20afaa_5 : Rule :=
  ⟨"自治州人民政府生态环境主管部门及其派出机构", "自治州人民政府生态环境主管部门及其派出机构", "对洮河流域生态保护工作实施统一监督管理", .routine⟩
theorem rule_276f5d20afaa_5 (e : Evidence) :
    completed check_276f5d20afaa_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_276f5d20afaa_5.scope = .yes ∧
    e.identity check_276f5d20afaa_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_276f5d20afaa_5.office check_276f5d20afaa_5.task = .yes ∧
    e.recorded check_276f5d20afaa_5.office check_276f5d20afaa_5.task = .yes ∧ routeCheck check_276f5d20afaa_5.route e = .yes :=
  completed_iff check_276f5d20afaa_5 e
example : tests check_276f5d20afaa_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十一条（节选）　自治州人民政府对洮河流域生态保护实行目标责任考核评价制度，考核评价结果向社会公布。
指定主体实际经办的核对
-/
def check_276f5d20afaa_11 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "对洮河流域生态保护实行目标责任考核评价制度，考核评价结果向社会公布", .routine⟩
theorem rule_276f5d20afaa_11 (e : Evidence) :
    completed check_276f5d20afaa_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_276f5d20afaa_11.scope = .yes ∧
    e.identity check_276f5d20afaa_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_276f5d20afaa_11.office check_276f5d20afaa_11.task = .yes ∧
    e.recorded check_276f5d20afaa_11.office check_276f5d20afaa_11.task = .yes ∧ routeCheck check_276f5d20afaa_11.route e = .yes :=
  completed_iff check_276f5d20afaa_11 e
example : tests check_276f5d20afaa_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第十二条（节选）　自治州、洮河流域县（市）人民政府对洮河流域生态保护和绿色发展工作中成绩显著的单位和个人按照国家有关规定给予表彰和奖励。
指定主体实际经办的核对
-/
def check_276f5d20afaa_12 : Rule :=
  ⟨"自治州、洮河流域县（市）人民政府", "自治州、洮河流域县（市）人民政府", "对洮河流域生态保护和绿色发展工作中成绩显著的单位和个人按照国家有关规定给予表彰和奖励", .routine⟩
theorem rule_276f5d20afaa_12 (e : Evidence) :
    completed check_276f5d20afaa_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_276f5d20afaa_12.scope = .yes ∧
    e.identity check_276f5d20afaa_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_276f5d20afaa_12.office check_276f5d20afaa_12.task = .yes ∧
    e.recorded check_276f5d20afaa_12.office check_276f5d20afaa_12.task = .yes ∧ routeCheck check_276f5d20afaa_12.route e = .yes :=
  completed_iff check_276f5d20afaa_12 e
example : tests check_276f5d20afaa_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十四条（节选）　组织开展湿地动态监测，并在湿地资源调查和监测基础上，建立和更新湿地资源档案。
指定主体实际经办的核对
-/
def check_276f5d20afaa_24 : Rule :=
  ⟨"组织", "组织", "开展湿地动态监测，并在湿地资源调查和监测基础上，建立和更新湿地资源档案", .routine⟩
theorem rule_276f5d20afaa_24 (e : Evidence) :
    completed check_276f5d20afaa_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_276f5d20afaa_24.scope = .yes ∧
    e.identity check_276f5d20afaa_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_276f5d20afaa_24.office check_276f5d20afaa_24.task = .yes ∧
    e.recorded check_276f5d20afaa_24.office check_276f5d20afaa_24.task = .yes ∧ routeCheck check_276f5d20afaa_24.route e = .yes :=
  completed_iff check_276f5d20afaa_24 e
example : tests check_276f5d20afaa_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十七条（节选）　自治州人民政府生态环境主管部门按照相关规定开展洮河流域水生态环境质量监测，定期向社会公布监测评价结果。
指定主体实际经办的核对
-/
def check_276f5d20afaa_27 : Rule :=
  ⟨"自治州人民政府生态环境主管部门", "自治州人民政府生态环境主管部门", "按照相关规定开展洮河流域水生态环境质量监测，定期向社会公布监测评价结果", .routine⟩
theorem rule_276f5d20afaa_27 (e : Evidence) :
    completed check_276f5d20afaa_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_276f5d20afaa_27.scope = .yes ∧
    e.identity check_276f5d20afaa_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_276f5d20afaa_27.office check_276f5d20afaa_27.task = .yes ∧
    e.recorded check_276f5d20afaa_27.office check_276f5d20afaa_27.task = .yes ∧ routeCheck check_276f5d20afaa_27.route e = .yes :=
  completed_iff check_276f5d20afaa_27 e
example : tests check_276f5d20afaa_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第四十一条（节选）　组织村（居）民委员会实施生态环境保护工作和公共卫生清洁工作，持续改善农村人居环境。
指定主体实际经办的核对
-/
def check_276f5d20afaa_41 : Rule :=
  ⟨"组织村（居）民委员会", "组织村（居）民委员会", "实施生态环境保护工作和公共卫生清洁工作，持续改善农村人居环境", .routine⟩
theorem rule_276f5d20afaa_41 (e : Evidence) :
    completed check_276f5d20afaa_41 e = true ↔ e.sameMatter = true ∧ e.conditions check_276f5d20afaa_41.scope = .yes ∧
    e.identity check_276f5d20afaa_41.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_276f5d20afaa_41.office check_276f5d20afaa_41.task = .yes ∧
    e.recorded check_276f5d20afaa_41.office check_276f5d20afaa_41.task = .yes ∧ routeCheck check_276f5d20afaa_41.route e = .yes :=
  completed_iff check_276f5d20afaa_41 e
example : tests check_276f5d20afaa_41 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第五条（节选）　自治州行政区域内各级各类自然保护区管理机构依照国家有关法律法规负责所管辖自然保护区草畜平衡监督管理工作。
指定主体实际经办的核对
-/
def check_5d437548f3d9_5 : Rule :=
  ⟨"自治州行政区域内各级各类自然保护区管理机构", "自治州行政区域内各级各类自然保护区管理机构", "依照国家有关法律法规负责所管辖自然保护区草畜平衡监督管理工作", .routine⟩
theorem rule_5d437548f3d9_5 (e : Evidence) :
    completed check_5d437548f3d9_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d437548f3d9_5.scope = .yes ∧
    e.identity check_5d437548f3d9_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d437548f3d9_5.office check_5d437548f3d9_5.task = .yes ∧
    e.recorded check_5d437548f3d9_5.office check_5d437548f3d9_5.task = .yes ∧ routeCheck check_5d437548f3d9_5.route e = .yes :=
  completed_iff check_5d437548f3d9_5 e
example : tests check_5d437548f3d9_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第八条（节选）　县（市）人民政府草原行政主管部门负责草畜平衡载畜量核定、草原动态监测、草畜平衡日常监督管理，与农业农村部门、乡（镇）人民政府信息共享，协作配合开展草畜平衡监督工作。
指定主体实际经办的核对
-/
def check_5d437548f3d9_8 : Rule :=
  ⟨"县（市）人民政府草原行政主管部门", "县（市）人民政府草原行政主管部门", "负责草畜平衡载畜量核定、草原动态监测、草畜平衡日常监督管理，与农业农村部门、乡（镇）人民政府信息共享，协作配合开展草畜平衡监督工作", .routine⟩
theorem rule_5d437548f3d9_8 (e : Evidence) :
    completed check_5d437548f3d9_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d437548f3d9_8.scope = .yes ∧
    e.identity check_5d437548f3d9_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d437548f3d9_8.office check_5d437548f3d9_8.task = .yes ∧
    e.recorded check_5d437548f3d9_8.office check_5d437548f3d9_8.task = .yes ∧ routeCheck check_5d437548f3d9_8.route e = .yes :=
  completed_iff check_5d437548f3d9_8 e
example : tests check_5d437548f3d9_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十一条（节选）　县（市）人民政府财政部门会同农业农村、草原行政主管部门依据草畜平衡完成情况决定拨付奖励资金。
指定主体共同办理的核对
-/
def check_5d437548f3d9_11 : Rule :=
  ⟨"县（市）人民政府财政部门", "县（市）人民政府财政部门", "会同农业农村、草原行政主管部门依据草畜平衡完成情况决定拨付奖励资金", .coordination⟩
theorem rule_5d437548f3d9_11 (e : Evidence) :
    completed check_5d437548f3d9_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d437548f3d9_11.scope = .yes ∧
    e.identity check_5d437548f3d9_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d437548f3d9_11.office check_5d437548f3d9_11.task = .yes ∧
    e.recorded check_5d437548f3d9_11.office check_5d437548f3d9_11.task = .yes ∧ routeCheck check_5d437548f3d9_11.route e = .yes :=
  completed_iff check_5d437548f3d9_11 e
example : tests check_5d437548f3d9_11 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《甘南藏族自治州草畜平衡条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bef72b5e7733c
原文节选
第十八条（节选）　村民委员会依照法律规定，管理本村属于村民集体所有的草原，设立村级草原管理委员会，组织村民自主管理草畜平衡事务。
指定主体实际经办的核对
-/
def check_5d437548f3d9_18 : Rule :=
  ⟨"村民委员会", "村民委员会", "依照法律规定，管理本村属于村民集体所有的草原，设立村级草原管理委员会，组织村民自主管理草畜平衡事务", .routine⟩
theorem rule_5d437548f3d9_18 (e : Evidence) :
    completed check_5d437548f3d9_18 e = true ↔ e.sameMatter = true ∧ e.conditions check_5d437548f3d9_18.scope = .yes ∧
    e.identity check_5d437548f3d9_18.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5d437548f3d9_18.office check_5d437548f3d9_18.task = .yes ∧
    e.recorded check_5d437548f3d9_18.office check_5d437548f3d9_18.task = .yes ∧ routeCheck check_5d437548f3d9_18.route e = .yes :=
  completed_iff check_5d437548f3d9_18 e
example : tests check_5d437548f3d9_18 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三条（节选）　黄河文化保护传承弘扬实行政府负责、部门协作、区域协同、社会参与的工作机制，遵循保护优先、分类施策、合理利用、创新发展的方针。
指定主体实际经办的核对
-/
def check_730c99375a64_3 : Rule :=
  ⟨"黄河文化保护传承弘扬实行政府", "黄河文化保护传承弘扬实行政府", "负责、部门协作、区域协同、社会参与的工作机制，遵循保护优先、分类施策、合理利用、创新发展的方针", .routine⟩
theorem rule_730c99375a64_3 (e : Evidence) :
    completed check_730c99375a64_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_3.scope = .yes ∧
    e.identity check_730c99375a64_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_3.office check_730c99375a64_3.task = .yes ∧
    e.recorded check_730c99375a64_3.office check_730c99375a64_3.task = .yes ∧ routeCheck check_730c99375a64_3.route e = .yes :=
  completed_iff check_730c99375a64_3 e
example : tests check_730c99375a64_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第五条（节选）　自治州、县（市）人民政府文化和旅游主管部门负责黄河文化保护传承弘扬工作的组织实施和监督管理。
指定主体实际经办的核对
-/
def check_730c99375a64_5 : Rule :=
  ⟨"自治州、县（市）人民政府文化和旅游主管部门", "自治州、县（市）人民政府文化和旅游主管部门", "负责黄河文化保护传承弘扬工作的组织实施和监督管理", .routine⟩
theorem rule_730c99375a64_5 (e : Evidence) :
    completed check_730c99375a64_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_5.scope = .yes ∧
    e.identity check_730c99375a64_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_5.office check_730c99375a64_5.task = .yes ∧
    e.recorded check_730c99375a64_5.office check_730c99375a64_5.task = .yes ∧ routeCheck check_730c99375a64_5.route e = .yes :=
  completed_iff check_730c99375a64_5 e
example : tests check_730c99375a64_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第二十一条（节选）　鼓励档案馆、博物馆、方志馆、纪念馆、文化馆、美术馆、图书馆等单位对关于黄河文化的重要档案、文献、手稿、声像资料和实物等依法进行征集、收购、交换。
指定主体实际经办的核对
-/
def check_730c99375a64_21 : Rule :=
  ⟨"鼓励档案馆、博物馆、方志馆、纪念馆、文化馆、美术馆、图书馆等单位", "鼓励档案馆、博物馆、方志馆、纪念馆、文化馆、美术馆、图书馆等单位", "对关于黄河文化的重要档案、文献、手稿、声像资料和实物等依法进行征集、收购、交换", .routine⟩
theorem rule_730c99375a64_21 (e : Evidence) :
    completed check_730c99375a64_21 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_21.scope = .yes ∧
    e.identity check_730c99375a64_21.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_21.office check_730c99375a64_21.task = .yes ∧
    e.recorded check_730c99375a64_21.office check_730c99375a64_21.task = .yes ∧ routeCheck check_730c99375a64_21.route e = .yes :=
  completed_iff check_730c99375a64_21 e
example : tests check_730c99375a64_21 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十条（节选）　鼓励、支持公民、法人和其他组织在有效保护的基础上，合理利用黄河文化资源，挖掘黄河文化资源的文化价值和经济价值，打造具有黄河文化特色的旅游品牌和旅游精品线路。
指定主体实际经办的核对
-/
def check_730c99375a64_30 : Rule :=
  ⟨"鼓励、支持公民、法人和其他组织", "鼓励、支持公民、法人和其他组织", "在有效保护的基础上，合理利用黄河文化资源，挖掘黄河文化资源的文化价值和经济价值，打造具有黄河文化特色的旅游品牌和旅游精品线路", .routine⟩
theorem rule_730c99375a64_30 (e : Evidence) :
    completed check_730c99375a64_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_30.scope = .yes ∧
    e.identity check_730c99375a64_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_30.office check_730c99375a64_30.task = .yes ∧
    e.recorded check_730c99375a64_30.office check_730c99375a64_30.task = .yes ∧ routeCheck check_730c99375a64_30.route e = .yes :=
  completed_iff check_730c99375a64_30 e
example : tests check_730c99375a64_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十二条（节选）　鼓励和支持公民、法人和其他组织依法通过非遗工坊、文化电商、研学实践等市场化方式，活化利用黄河文化资源，发展黄河文化创意产业，培育具有区域影响力的文化创意品牌，开发具有黄河文化特色的旅游文创产品、纪念品。
指定主体实际经办的核对
-/
def check_730c99375a64_32 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织", "鼓励和支持公民、法人和其他组织", "依法通过非遗工坊、文化电商、研学实践等市场化方式，活化利用黄河文化资源，发展黄河文化创意产业，培育具有区域影响力的文化创意品牌，开发具有黄河文化特色的旅游文创产品、纪念品", .routine⟩
theorem rule_730c99375a64_32 (e : Evidence) :
    completed check_730c99375a64_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_32.scope = .yes ∧
    e.identity check_730c99375a64_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_32.office check_730c99375a64_32.task = .yes ∧
    e.recorded check_730c99375a64_32.office check_730c99375a64_32.task = .yes ∧ routeCheck check_730c99375a64_32.route e = .yes :=
  completed_iff check_730c99375a64_32 e
example : tests check_730c99375a64_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十五条（节选）　自治州人民政府与三市（州）人民政府共同建立黄河文化保护联席会议制度，围绕黄河文化保护传承和创新发展开展合作，协调解决黄河文化保护传承弘扬相关重大事项。
指定主体共同办理的核对
-/
def check_730c99375a64_35 : Rule :=
  ⟨"自治州人民政府与三市（州）人民政府", "自治州人民政府与三市（州）人民政府", "共同建立黄河文化保护联席会议制度，围绕黄河文化保护传承和创新发展开展合作，协调解决黄河文化保护传承弘扬相关重大事项", .coordination⟩
theorem rule_730c99375a64_35 (e : Evidence) :
    completed check_730c99375a64_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_35.scope = .yes ∧
    e.identity check_730c99375a64_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_35.office check_730c99375a64_35.task = .yes ∧
    e.recorded check_730c99375a64_35.office check_730c99375a64_35.task = .yes ∧ routeCheck check_730c99375a64_35.route e = .yes :=
  completed_iff check_730c99375a64_35 e
example : tests check_730c99375a64_35 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十七条（节选）　自治州人民政府有关部门会同三市（州）人民政府有关部门建立健全黄河文化信息共享系统，推进黄河文化资源基础数据产生、整合，推动黄河文化信息资源数据共享、开发利用、数字化展示。
指定主体共同办理的核对
-/
def check_730c99375a64_37 : Rule :=
  ⟨"自治州人民政府有关部门", "自治州人民政府有关部门", "会同三市（州）人民政府有关部门建立健全黄河文化信息共享系统，推进黄河文化资源基础数据产生、整合，推动黄河文化信息资源数据共享、开发利用、数字化展示", .coordination⟩
theorem rule_730c99375a64_37 (e : Evidence) :
    completed check_730c99375a64_37 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_37.scope = .yes ∧
    e.identity check_730c99375a64_37.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_37.office check_730c99375a64_37.task = .yes ∧
    e.recorded check_730c99375a64_37.office check_730c99375a64_37.task = .yes ∧ routeCheck check_730c99375a64_37.route e = .yes :=
  completed_iff check_730c99375a64_37 e
example : tests check_730c99375a64_37 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十八条（节选）　自治州人民政府会同三市（州）人民政府加强对黄河水利遗产、红色文化遗产、工业遗产和城墙遗址、丝路古道等线性、带状文化遗产的协同保护，推进遗产廊道、文化旅游线路、文化景观等的协同建设，提升黄河干流沿线整体文化风貌。
指定主体共同办理的核对
-/
def check_730c99375a64_38 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "会同三市（州）人民政府加强对黄河水利遗产、红色文化遗产、工业遗产和城墙遗址、丝路古道等线性、带状文化遗产的协同保护，推进遗产廊道、文化旅游线路、文化景观等的协同建设，提升黄河干流沿线整体文化风貌", .coordination⟩
theorem rule_730c99375a64_38 (e : Evidence) :
    completed check_730c99375a64_38 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_38.scope = .yes ∧
    e.identity check_730c99375a64_38.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_38.office check_730c99375a64_38.task = .yes ∧
    e.recorded check_730c99375a64_38.office check_730c99375a64_38.task = .yes ∧ routeCheck check_730c99375a64_38.route e = .yes :=
  completed_iff check_730c99375a64_38 e
example : tests check_730c99375a64_38 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第三十九条（节选）　自治州人民政府有关部门会同三市（州）人民政府有关部门共同培育壮大与黄河文化密切相关的创意设计服务、内容创作生产、文化投资运营、文化娱乐休闲服务等文化产业，共同推动形成优势互补、特色鲜明的黄河文化产业体系。
指定主体共同办理的核对
-/
def check_730c99375a64_39 : Rule :=
  ⟨"自治州人民政府有关部门", "自治州人民政府有关部门", "会同三市（州）人民政府有关部门共同培育壮大与黄河文化密切相关的创意设计服务、内容创作生产、文化投资运营、文化娱乐休闲服务等文化产业，共同推动形成优势互补、特色鲜明的黄河文化产业体系", .coordination⟩
theorem rule_730c99375a64_39 (e : Evidence) :
    completed check_730c99375a64_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_39.scope = .yes ∧
    e.identity check_730c99375a64_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_39.office check_730c99375a64_39.task = .yes ∧
    e.recorded check_730c99375a64_39.office check_730c99375a64_39.task = .yes ∧ routeCheck check_730c99375a64_39.route e = .yes :=
  completed_iff check_730c99375a64_39 e
example : tests check_730c99375a64_39 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第四十条（节选）　自治州人民政府会同三市（州）人民政府建立健全旅游协同发展机制，采取沿黄旅游一卡通、门票互认等方式，共同开发以黄河文化为主题的精品旅游线路，联动推出红色研学、生态体验、非遗展示等主题产品，推动资源共享、客源互送、市场互促。
指定主体共同办理的核对
-/
def check_730c99375a64_40 : Rule :=
  ⟨"自治州人民政府", "自治州人民政府", "会同三市（州）人民政府建立健全旅游协同发展机制，采取沿黄旅游一卡通、门票互认等方式，共同开发以黄河文化为主题的精品旅游线路，联动推出红色研学、生态体验、非遗展示等主题产品，推动资源共享、客源互送、市场互促", .coordination⟩
theorem rule_730c99375a64_40 (e : Evidence) :
    completed check_730c99375a64_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_730c99375a64_40.scope = .yes ∧
    e.identity check_730c99375a64_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_730c99375a64_40.office check_730c99375a64_40.task = .yes ∧
    e.recorded check_730c99375a64_40.office check_730c99375a64_40.task = .yes ∧ routeCheck check_730c99375a64_40.route e = .yes :=
  completed_iff check_730c99375a64_40 e
example : tests check_730c99375a64_40 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement
