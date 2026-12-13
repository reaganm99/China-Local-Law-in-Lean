import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第三十一条（节选）　乡镇人民代表大会主席团主持本次乡镇人民代表大会会议，并负责召集下一次的乡镇人民代表大会会议。
指定主体实际经办的核对
-/
def check_adb3eff7335a_31 : Rule :=
  ⟨"乡镇人民代表大会主席团", "乡镇人民代表大会主席团", "主持本次乡镇人民代表大会会议，并负责召集下一次的乡镇人民代表大会会议", .routine⟩
theorem rule_adb3eff7335a_31 (e : Evidence) :
    completed check_adb3eff7335a_31 e = true ↔ e.sameMatter = true ∧ e.conditions check_adb3eff7335a_31.scope = .yes ∧
    e.identity check_adb3eff7335a_31.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_adb3eff7335a_31.office check_adb3eff7335a_31.task = .yes ∧
    e.recorded check_adb3eff7335a_31.office check_adb3eff7335a_31.task = .yes ∧ routeCheck check_adb3eff7335a_31.route e = .yes :=
  completed_iff check_adb3eff7335a_31 e
example : tests check_adb3eff7335a_31 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第七条（节选）　常务委员会根据省监察委员会主任的提名，任免省监察委员会副主任、委员。
指定主体实际经办的核对
-/
def check_8e9e37f1adf5_7 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据省监察委员会主任的提名，任免省监察委员会副主任、委员", .routine⟩
theorem rule_8e9e37f1adf5_7 (e : Evidence) :
    completed check_8e9e37f1adf5_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e9e37f1adf5_7.scope = .yes ∧
    e.identity check_8e9e37f1adf5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e9e37f1adf5_7.office check_8e9e37f1adf5_7.task = .yes ∧
    e.recorded check_8e9e37f1adf5_7.office check_8e9e37f1adf5_7.task = .yes ∧ routeCheck check_8e9e37f1adf5_7.route e = .yes :=
  completed_iff check_8e9e37f1adf5_7 e
example : tests check_8e9e37f1adf5_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第八条（节选）　常务委员会根据省高级人民法院院长的提名，任免省高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员。
指定主体实际经办的核对
-/
def check_8e9e37f1adf5_8 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据省高级人民法院院长的提名，任免省高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员", .routine⟩
theorem rule_8e9e37f1adf5_8 (e : Evidence) :
    completed check_8e9e37f1adf5_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e9e37f1adf5_8.scope = .yes ∧
    e.identity check_8e9e37f1adf5_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e9e37f1adf5_8.office check_8e9e37f1adf5_8.task = .yes ∧
    e.recorded check_8e9e37f1adf5_8.office check_8e9e37f1adf5_8.task = .yes ∧ routeCheck check_8e9e37f1adf5_8.route e = .yes :=
  completed_iff check_8e9e37f1adf5_8 e
example : tests check_8e9e37f1adf5_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第九条（节选）　常务委员会根据省人民检察院检察长的提名，任免省人民检察院副检察长、检察委员会委员、检察员。
指定主体实际经办的核对
-/
def check_8e9e37f1adf5_9 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据省人民检察院检察长的提名，任免省人民检察院副检察长、检察委员会委员、检察员", .routine⟩
theorem rule_8e9e37f1adf5_9 (e : Evidence) :
    completed check_8e9e37f1adf5_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e9e37f1adf5_9.scope = .yes ∧
    e.identity check_8e9e37f1adf5_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e9e37f1adf5_9.office check_8e9e37f1adf5_9.task = .yes ∧
    e.recorded check_8e9e37f1adf5_9.office check_8e9e37f1adf5_9.task = .yes ∧ routeCheck check_8e9e37f1adf5_9.route e = .yes :=
  completed_iff check_8e9e37f1adf5_9 e
example : tests check_8e9e37f1adf5_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第二十八条（节选）　常务委员会根据省人民检察院检察长的提请，批准设区的市人民检察院检察长的辞职。
指定主体实际经办的核对
-/
def check_8e9e37f1adf5_28 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据省人民检察院检察长的提请，批准设区的市人民检察院检察长的辞职", .routine⟩
theorem rule_8e9e37f1adf5_28 (e : Evidence) :
    completed check_8e9e37f1adf5_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e9e37f1adf5_28.scope = .yes ∧
    e.identity check_8e9e37f1adf5_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e9e37f1adf5_28.office check_8e9e37f1adf5_28.task = .yes ∧
    e.recorded check_8e9e37f1adf5_28.office check_8e9e37f1adf5_28.task = .yes ∧ routeCheck check_8e9e37f1adf5_28.route e = .yes :=
  completed_iff check_8e9e37f1adf5_28 e
example : tests check_8e9e37f1adf5_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十二条（节选）　常务委员会根据省长的提请，决定撤销省人民政府秘书长、厅长、委员会主任等的职务。
指定主体实际经办的核对
-/
def check_8e9e37f1adf5_32 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据省长的提请，决定撤销省人民政府秘书长、厅长、委员会主任等的职务", .routine⟩
theorem rule_8e9e37f1adf5_32 (e : Evidence) :
    completed check_8e9e37f1adf5_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e9e37f1adf5_32.scope = .yes ∧
    e.identity check_8e9e37f1adf5_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e9e37f1adf5_32.office check_8e9e37f1adf5_32.task = .yes ∧
    e.recorded check_8e9e37f1adf5_32.office check_8e9e37f1adf5_32.task = .yes ∧ routeCheck check_8e9e37f1adf5_32.route e = .yes :=
  completed_iff check_8e9e37f1adf5_32 e
example : tests check_8e9e37f1adf5_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十三条（节选）　常务委员会根据省监察委员会主任的提请，决定撤销省监察委员会副主任、委员的职务。
指定主体实际经办的核对
-/
def check_8e9e37f1adf5_33 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据省监察委员会主任的提请，决定撤销省监察委员会副主任、委员的职务", .routine⟩
theorem rule_8e9e37f1adf5_33 (e : Evidence) :
    completed check_8e9e37f1adf5_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e9e37f1adf5_33.scope = .yes ∧
    e.identity check_8e9e37f1adf5_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e9e37f1adf5_33.office check_8e9e37f1adf5_33.task = .yes ∧
    e.recorded check_8e9e37f1adf5_33.office check_8e9e37f1adf5_33.task = .yes ∧ routeCheck check_8e9e37f1adf5_33.route e = .yes :=
  completed_iff check_8e9e37f1adf5_33 e
example : tests check_8e9e37f1adf5_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第三十五条（节选）　常务委员会根据省高级人民法院院长的提请，决定撤销省高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员的职务。
指定主体实际经办的核对
-/
def check_8e9e37f1adf5_35 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据省高级人民法院院长的提请，决定撤销省高级人民法院副院长、庭长、副庭长、审判委员会委员、审判员的职务", .routine⟩
theorem rule_8e9e37f1adf5_35 (e : Evidence) :
    completed check_8e9e37f1adf5_35 e = true ↔ e.sameMatter = true ∧ e.conditions check_8e9e37f1adf5_35.scope = .yes ∧
    e.identity check_8e9e37f1adf5_35.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8e9e37f1adf5_35.office check_8e9e37f1adf5_35.task = .yes ∧
    e.recorded check_8e9e37f1adf5_35.office check_8e9e37f1adf5_35.task = .yes ∧ routeCheck check_8e9e37f1adf5_35.route e = .yes :=
  completed_iff check_8e9e37f1adf5_35 e
example : tests check_8e9e37f1adf5_35 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四条（节选）　常务委员会审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权。
指定主体实际经办的核对
-/
def check_b7c33371cae0_4 : Rule :=
  ⟨"常务委员会", "常务委员会", "审议议案、决定问题，实行民主集中制的原则，充分发扬民主，集体行使职权", .routine⟩
theorem rule_b7c33371cae0_4 (e : Evidence) :
    completed check_b7c33371cae0_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7c33371cae0_4.scope = .yes ∧
    e.identity check_b7c33371cae0_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7c33371cae0_4.office check_b7c33371cae0_4.task = .yes ∧
    e.recorded check_b7c33371cae0_4.office check_b7c33371cae0_4.task = .yes ∧ routeCheck check_b7c33371cae0_4.route e = .yes :=
  completed_iff check_b7c33371cae0_4 e
example : tests check_b7c33371cae0_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第三十二条（节选）　常务委员会根据年度工作计划和需要，听取省人民政府、省监察委员会、省高级人民法院、省人民检察院的专项工作报告。
指定主体实际经办的核对
-/
def check_b7c33371cae0_32 : Rule :=
  ⟨"常务委员会", "常务委员会", "根据年度工作计划和需要，听取省人民政府、省监察委员会、省高级人民法院、省人民检察院的专项工作报告", .routine⟩
theorem rule_b7c33371cae0_32 (e : Evidence) :
    completed check_b7c33371cae0_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_b7c33371cae0_32.scope = .yes ∧
    e.identity check_b7c33371cae0_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b7c33371cae0_32.office check_b7c33371cae0_32.task = .yes ∧
    e.recorded check_b7c33371cae0_32.office check_b7c33371cae0_32.task = .yes ∧ routeCheck check_b7c33371cae0_32.route e = .yes :=
  completed_iff check_b7c33371cae0_32 e
example : tests check_b7c33371cae0_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
原文节选
第三条（节选）　省人民政府根据企业投资项目类型确定政府统一服务事项的内容、标准、流程等，并以清单形式在在线政务服务平台、省投资项目在线审批监管平台公开发布。
指定主体实际经办的核对
-/
def check_b55ef44ffe1b_3 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据企业投资项目类型确定政府统一服务事项的内容、标准、流程等，并以清单形式在在线政务服务平台、省投资项目在线审批监管平台公开发布", .routine⟩
theorem rule_b55ef44ffe1b_3 (e : Evidence) :
    completed check_b55ef44ffe1b_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_b55ef44ffe1b_3.scope = .yes ∧
    e.identity check_b55ef44ffe1b_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b55ef44ffe1b_3.office check_b55ef44ffe1b_3.task = .yes ∧
    e.recorded check_b55ef44ffe1b_3.office check_b55ef44ffe1b_3.task = .yes ∧ routeCheck check_b55ef44ffe1b_3.route e = .yes :=
  completed_iff check_b55ef44ffe1b_3 e
example : tests check_b55ef44ffe1b_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第八条（节选）　企业对行政机关作出的涉及企业经营管理的事项有知情权。
指定主体实际经办的核对
-/
def check_375bd5577111_8 : Rule :=
  ⟨"企业", "企业", "对行政机关作出的涉及企业经营管理的事项有知情权", .routine⟩
theorem rule_375bd5577111_8 (e : Evidence) :
    completed check_375bd5577111_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_375bd5577111_8.scope = .yes ∧
    e.identity check_375bd5577111_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_375bd5577111_8.office check_375bd5577111_8.task = .yes ∧
    e.recorded check_375bd5577111_8.office check_375bd5577111_8.task = .yes ∧ routeCheck check_375bd5577111_8.route e = .yes :=
  completed_iff check_375bd5577111_8 e
example : tests check_375bd5577111_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150b7455b8
原文节选
第三十条（节选）　劳动行政部门依法对企业集体合同的履行情况进行监督检查。
指定主体实际经办的核对
-/
def check_ba35a0ef2261_30 : Rule :=
  ⟨"劳动行政部门", "劳动行政部门", "依法对企业集体合同的履行情况进行监督检查", .routine⟩
theorem rule_ba35a0ef2261_30 (e : Evidence) :
    completed check_ba35a0ef2261_30 e = true ↔ e.sameMatter = true ∧ e.conditions check_ba35a0ef2261_30.scope = .yes ∧
    e.identity check_ba35a0ef2261_30.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ba35a0ef2261_30.office check_ba35a0ef2261_30.task = .yes ∧
    e.recorded check_ba35a0ef2261_30.office check_ba35a0ef2261_30.task = .yes ∧ routeCheck check_ba35a0ef2261_30.route e = .yes :=
  completed_iff check_ba35a0ef2261_30 e
example : tests check_ba35a0ef2261_30 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第二十八条（节选）　雁门关农牧交错带内设区的市、县（市、区）人民政府根据当地地域特点、风情特色、资源禀赋，鼓励适度发展休闲度假、养生养老、旅游观光、特色体育活动等新兴产业。
指定主体实际经办的核对
-/
def check_a060a236c9e1_28 : Rule :=
  ⟨"雁门关农牧交错带内设区的市、县（市、区）人民政府", "雁门关农牧交错带内设区的市、县（市、区）人民政府", "根据当地地域特点、风情特色、资源禀赋，鼓励适度发展休闲度假、养生养老、旅游观光、特色体育活动等新兴产业", .routine⟩
theorem rule_a060a236c9e1_28 (e : Evidence) :
    completed check_a060a236c9e1_28 e = true ↔ e.sameMatter = true ∧ e.conditions check_a060a236c9e1_28.scope = .yes ∧
    e.identity check_a060a236c9e1_28.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a060a236c9e1_28.office check_a060a236c9e1_28.task = .yes ∧
    e.recorded check_a060a236c9e1_28.office check_a060a236c9e1_28.task = .yes ∧ routeCheck check_a060a236c9e1_28.route e = .yes :=
  completed_iff check_a060a236c9e1_28 e
example : tests check_a060a236c9e1_28 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第十一条（节选）　鼓励农民专业合作社统一采购和供应农业生产资料，统一加工、运输、贮藏，统一技术指导和培训，统一提供信息，统一销售价格或者出售成员产品，降低成本，提高市场竞争力。
指定主体实际经办的核对
-/
def check_ea300d78147b_11 : Rule :=
  ⟨"鼓励农民专业合作社", "鼓励农民专业合作社", "统一采购和供应农业生产资料，统一加工、运输、贮藏，统一技术指导和培训，统一提供信息，统一销售价格或者出售成员产品，降低成本，提高市场竞争力", .routine⟩
theorem rule_ea300d78147b_11 (e : Evidence) :
    completed check_ea300d78147b_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_ea300d78147b_11.scope = .yes ∧
    e.identity check_ea300d78147b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ea300d78147b_11.office check_ea300d78147b_11.task = .yes ∧
    e.recorded check_ea300d78147b_11.office check_ea300d78147b_11.task = .yes ∧ routeCheck check_ea300d78147b_11.route e = .yes :=
  completed_iff check_ea300d78147b_11 e
example : tests check_ea300d78147b_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第三条（节选）　常务委员会按照民主集中制的原则，集体行使监督司法工作的职权。
指定主体实际经办的核对
-/
def check_2645c4bd67ee_3 : Rule :=
  ⟨"常务委员会", "常务委员会", "按照民主集中制的原则，集体行使监督司法工作的职权", .routine⟩
theorem rule_2645c4bd67ee_3 (e : Evidence) :
    completed check_2645c4bd67ee_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_2645c4bd67ee_3.scope = .yes ∧
    e.identity check_2645c4bd67ee_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_2645c4bd67ee_3.office check_2645c4bd67ee_3.task = .yes ∧
    e.recorded check_2645c4bd67ee_3.office check_2645c4bd67ee_3.task = .yes ∧ routeCheck check_2645c4bd67ee_3.route e = .yes :=
  completed_iff check_2645c4bd67ee_3 e
example : tests check_2645c4bd67ee_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第七条（节选）　省人民政府住房城乡建设主管部门会同财政、国土资源、发展改革等有关部门，指导全省房屋征收与补偿实施工作。
指定主体共同办理的核对
-/
def check_26b4a3b2de48_7 : Rule :=
  ⟨"省人民政府住房城乡建设主管部门", "省人民政府住房城乡建设主管部门", "会同财政、国土资源、发展改革等有关部门，指导全省房屋征收与补偿实施工作", .coordination⟩
theorem rule_26b4a3b2de48_7 (e : Evidence) :
    completed check_26b4a3b2de48_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_26b4a3b2de48_7.scope = .yes ∧
    e.identity check_26b4a3b2de48_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_26b4a3b2de48_7.office check_26b4a3b2de48_7.task = .yes ∧
    e.recorded check_26b4a3b2de48_7.office check_26b4a3b2de48_7.task = .yes ∧ routeCheck check_26b4a3b2de48_7.route e = .yes :=
  completed_iff check_26b4a3b2de48_7 e
example : tests check_26b4a3b2de48_7 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第八十一条（节选）　省人民代表大会常务委员会对法规作出的立法解释，同法规具有同等的法律效力。
指定主体实际经办的核对
-/
def check_5801dd930fe3_81 : Rule :=
  ⟨"省人民代表大会常务委员会", "省人民代表大会常务委员会", "对法规作出的立法解释，同法规具有同等的法律效力", .routine⟩
theorem rule_5801dd930fe3_81 (e : Evidence) :
    completed check_5801dd930fe3_81 e = true ↔ e.sameMatter = true ∧ e.conditions check_5801dd930fe3_81.scope = .yes ∧
    e.identity check_5801dd930fe3_81.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_5801dd930fe3_81.office check_5801dd930fe3_81.task = .yes ∧
    e.recorded check_5801dd930fe3_81.office check_5801dd930fe3_81.task = .yes ∧ routeCheck check_5801dd930fe3_81.route e = .yes :=
  completed_iff check_5801dd930fe3_81 e
example : tests check_5801dd930fe3_81 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省城乡居民补充养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb8638d4ff6
原文节选
第十六条（节选）　参保人中断缴费的，其个人账户由社会保险经办机构予以保留，不间断计息。
指定主体实际经办的核对
-/
def check_215eb8c8f34a_16 : Rule :=
  ⟨"参保人中断缴费的，其个人账户由", "社会保险经办机构", "予以保留，不间断计息", .routine⟩
theorem rule_215eb8c8f34a_16 (e : Evidence) :
    completed check_215eb8c8f34a_16 e = true ↔ e.sameMatter = true ∧ e.conditions check_215eb8c8f34a_16.scope = .yes ∧
    e.identity check_215eb8c8f34a_16.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_215eb8c8f34a_16.office check_215eb8c8f34a_16.task = .yes ∧
    e.recorded check_215eb8c8f34a_16.office check_215eb8c8f34a_16.task = .yes ∧ routeCheck check_215eb8c8f34a_16.route e = .yes :=
  completed_iff check_215eb8c8f34a_16 e
example : tests check_215eb8c8f34a_16 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818bb01597a
原文节选
第五条（节选）　外商投资企业工会依照宪法、法律和《中国工会章程》独立自主地开展工作。
指定主体实际经办的核对
-/
def check_0fb94d727ff2_5 : Rule :=
  ⟨"外商投资企业工会", "外商投资企业工会", "依照宪法、法律和《中国工会章程》独立自主地开展工作", .routine⟩
theorem rule_0fb94d727ff2_5 (e : Evidence) :
    completed check_0fb94d727ff2_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_0fb94d727ff2_5.scope = .yes ∧
    e.identity check_0fb94d727ff2_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0fb94d727ff2_5.office check_0fb94d727ff2_5.task = .yes ∧
    e.recorded check_0fb94d727ff2_5.office check_0fb94d727ff2_5.task = .yes ∧ routeCheck check_0fb94d727ff2_5.route e = .yes :=
  completed_iff check_0fb94d727ff2_5 e
example : tests check_0fb94d727ff2_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第十一条（节选）　省人民政府根据主体功能区划、区域大气环境质量状况和大气污染传输扩散规律，划定大气污染防治重点区域，统筹协调区域内的大气污染防治工作。
指定主体实际经办的核对
-/
def check_224eedd27f0b_11 : Rule :=
  ⟨"省人民政府", "省人民政府", "根据主体功能区划、区域大气环境质量状况和大气污染传输扩散规律，划定大气污染防治重点区域，统筹协调区域内的大气污染防治工作", .routine⟩
theorem rule_224eedd27f0b_11 (e : Evidence) :
    completed check_224eedd27f0b_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_224eedd27f0b_11.scope = .yes ∧
    e.identity check_224eedd27f0b_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_224eedd27f0b_11.office check_224eedd27f0b_11.task = .yes ∧
    e.recorded check_224eedd27f0b_11.office check_224eedd27f0b_11.task = .yes ∧ routeCheck check_224eedd27f0b_11.route e = .yes :=
  completed_iff check_224eedd27f0b_11 e
example : tests check_224eedd27f0b_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第六十一条（节选）　具体办法由省人民政府制定。
指定主体实际经办的核对
-/
def check_d5ea0dcba52e_61 : Rule :=
  ⟨"具体办法由", "省人民政府", "制定", .routine⟩
theorem rule_d5ea0dcba52e_61 (e : Evidence) :
    completed check_d5ea0dcba52e_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_d5ea0dcba52e_61.scope = .yes ∧
    e.identity check_d5ea0dcba52e_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d5ea0dcba52e_61.office check_d5ea0dcba52e_61.task = .yes ∧
    e.recorded check_d5ea0dcba52e_61.office check_d5ea0dcba52e_61.task = .yes ∧ routeCheck check_d5ea0dcba52e_61.route e = .yes :=
  completed_iff check_d5ea0dcba52e_61 e
example : tests check_d5ea0dcba52e_61 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第三条（节选）　居民委员会根据居民居住状况，按照便于居民自治的原则，一般在100户至700户的范围内设立。
指定主体实际经办的核对
-/
def check_01a905e14c02_3 : Rule :=
  ⟨"居民委员会", "居民委员会", "根据居民居住状况，按照便于居民自治的原则，一般在100户至700户的范围内设立", .routine⟩
theorem rule_01a905e14c02_3 (e : Evidence) :
    completed check_01a905e14c02_3 e = true ↔ e.sameMatter = true ∧ e.conditions check_01a905e14c02_3.scope = .yes ∧
    e.identity check_01a905e14c02_3.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_01a905e14c02_3.office check_01a905e14c02_3.task = .yes ∧
    e.recorded check_01a905e14c02_3.office check_01a905e14c02_3.task = .yes ∧ routeCheck check_01a905e14c02_3.route e = .yes :=
  completed_iff check_01a905e14c02_3 e
example : tests check_01a905e14c02_3 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
原文节选
第五条（节选）　省人民政府领导和管理全省高等教育事业，将高等教育列入国民经济和社会发展规划，制定高等教育发展规划，优化高等教育结构和资源配置，提高高等教育质量与效益，建立健全高等学校分类发展体系，引导高等学校明确办学定位、突出办学特色，建设一流大学和一流学科。
指定主体实际经办的核对
-/
def check_ebe976809862_5 : Rule :=
  ⟨"省人民政府", "省人民政府", "领导和管理全省高等教育事业，将高等教育列入国民经济和社会发展规划，制定高等教育发展规划，优化高等教育结构和资源配置，提高高等教育质量与效益，建立健全高等学校分类发展体系，引导高等学校明确办学定位、突出办学特色，建设一流大学和一流学科", .routine⟩
theorem rule_ebe976809862_5 (e : Evidence) :
    completed check_ebe976809862_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_ebe976809862_5.scope = .yes ∧
    e.identity check_ebe976809862_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ebe976809862_5.office check_ebe976809862_5.task = .yes ∧
    e.recorded check_ebe976809862_5.office check_ebe976809862_5.task = .yes ∧ routeCheck check_ebe976809862_5.route e = .yes :=
  completed_iff check_ebe976809862_5 e
example : tests check_ebe976809862_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第二十七条（节选）　对列入省人民政府重点工程的重大建设项目招标投标活动的监督执法及有关部门的具体职权划分，由省人民政府规定。
指定主体实际经办的核对
-/
def check_18b91f7b3923_27 : Rule :=
  ⟨"对列入省人民政府重点工程的重大建设项目招标投标活动的监督执法及有关部门的具体职权划分，由", "省人民政府", "规定", .routine⟩
theorem rule_18b91f7b3923_27 (e : Evidence) :
    completed check_18b91f7b3923_27 e = true ↔ e.sameMatter = true ∧ e.conditions check_18b91f7b3923_27.scope = .yes ∧
    e.identity check_18b91f7b3923_27.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_18b91f7b3923_27.office check_18b91f7b3923_27.task = .yes ∧
    e.recorded check_18b91f7b3923_27.office check_18b91f7b3923_27.task = .yes ∧ routeCheck check_18b91f7b3923_27.route e = .yes :=
  completed_iff check_18b91f7b3923_27 e
example : tests check_18b91f7b3923_27 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f1f28dc462e
原文节选
第四条（节选）　有关部门在本级人民政府征兵办公室的统一组织下，按照职责做好征兵工作。
指定主体实际经办的核对
-/
def check_a825328a09d5_4 : Rule :=
  ⟨"有关部门", "有关部门", "在本级人民政府征兵办公室的统一组织下，按照职责做好征兵工作", .routine⟩
theorem rule_a825328a09d5_4 (e : Evidence) :
    completed check_a825328a09d5_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_a825328a09d5_4.scope = .yes ∧
    e.identity check_a825328a09d5_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a825328a09d5_4.office check_a825328a09d5_4.task = .yes ∧
    e.recorded check_a825328a09d5_4.office check_a825328a09d5_4.task = .yes ∧ routeCheck check_a825328a09d5_4.route e = .yes :=
  completed_iff check_a825328a09d5_4 e
example : tests check_a825328a09d5_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017988fb526a6761
原文节选
第十一条（节选）　各级人民政府及其有关部门依法通过购买服务等方式，支持符合条件的慈善组织向社会提供服务。
指定主体实际经办的核对
-/
def check_62dfd32adbe0_11 : Rule :=
  ⟨"各级人民政府及其有关部门", "各级人民政府及其有关部门", "依法通过购买服务等方式，支持符合条件的慈善组织向社会提供服务", .routine⟩
theorem rule_62dfd32adbe0_11 (e : Evidence) :
    completed check_62dfd32adbe0_11 e = true ↔ e.sameMatter = true ∧ e.conditions check_62dfd32adbe0_11.scope = .yes ∧
    e.identity check_62dfd32adbe0_11.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_62dfd32adbe0_11.office check_62dfd32adbe0_11.task = .yes ∧
    e.recorded check_62dfd32adbe0_11.office check_62dfd32adbe0_11.task = .yes ∧ routeCheck check_62dfd32adbe0_11.route e = .yes :=
  completed_iff check_62dfd32adbe0_11 e
example : tests check_62dfd32adbe0_11 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十三条（节选）　技术贸易机构在核准的经营范围内依法自主经营，并接受技术市场主管部门的指导、监督和检查。
指定主体实际经办的核对
-/
def check_6dd7ebcc7278_13 : Rule :=
  ⟨"技术贸易机构", "技术贸易机构", "在核准的经营范围内依法自主经营，并接受技术市场主管部门的指导、监督和检查", .routine⟩
theorem rule_6dd7ebcc7278_13 (e : Evidence) :
    completed check_6dd7ebcc7278_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_6dd7ebcc7278_13.scope = .yes ∧
    e.identity check_6dd7ebcc7278_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6dd7ebcc7278_13.office check_6dd7ebcc7278_13.task = .yes ∧
    e.recorded check_6dd7ebcc7278_13.office check_6dd7ebcc7278_13.task = .yes ∧ routeCheck check_6dd7ebcc7278_13.route e = .yes :=
  completed_iff check_6dd7ebcc7278_13 e
example : tests check_6dd7ebcc7278_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第二十四条（节选）　省技术市场主管部门统一管理全省行政区域内的技术合同认定登记工作，负责委托各地、市、县及有关部门设立技术合同登记机构。
指定主体实际经办的核对
-/
def check_6dd7ebcc7278_24 : Rule :=
  ⟨"省技术市场主管部门", "省技术市场主管部门", "统一管理全省行政区域内的技术合同认定登记工作，负责委托各地、市、县及有关部门设立技术合同登记机构", .routine⟩
theorem rule_6dd7ebcc7278_24 (e : Evidence) :
    completed check_6dd7ebcc7278_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_6dd7ebcc7278_24.scope = .yes ∧
    e.identity check_6dd7ebcc7278_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6dd7ebcc7278_24.office check_6dd7ebcc7278_24.task = .yes ∧
    e.recorded check_6dd7ebcc7278_24.office check_6dd7ebcc7278_24.task = .yes ∧ routeCheck check_6dd7ebcc7278_24.route e = .yes :=
  completed_iff check_6dd7ebcc7278_24 e
example : tests check_6dd7ebcc7278_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第五十二条（节选）　省人民政府及其有关部门对文物安全工作进行督察指导。
指定主体实际经办的核对
-/
def check_b8ccdbd0218a_52 : Rule :=
  ⟨"省人民政府及其有关部门", "省人民政府及其有关部门", "对文物安全工作进行督察指导", .routine⟩
theorem rule_b8ccdbd0218a_52 (e : Evidence) :
    completed check_b8ccdbd0218a_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_b8ccdbd0218a_52.scope = .yes ∧
    e.identity check_b8ccdbd0218a_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_b8ccdbd0218a_52.office check_b8ccdbd0218a_52.task = .yes ∧
    e.recorded check_b8ccdbd0218a_52.office check_b8ccdbd0218a_52.task = .yes ∧ routeCheck check_b8ccdbd0218a_52.route e = .yes :=
  completed_iff check_b8ccdbd0218a_52 e
example : tests check_b8ccdbd0218a_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第十七条（节选）　具体办法由省人民政府制定。
指定主体实际经办的核对
-/
def check_13905b1b4cad_17 : Rule :=
  ⟨"具体办法由", "省人民政府", "制定", .routine⟩
theorem rule_13905b1b4cad_17 (e : Evidence) :
    completed check_13905b1b4cad_17 e = true ↔ e.sameMatter = true ∧ e.conditions check_13905b1b4cad_17.scope = .yes ∧
    e.identity check_13905b1b4cad_17.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_13905b1b4cad_17.office check_13905b1b4cad_17.task = .yes ∧
    e.recorded check_13905b1b4cad_17.office check_13905b1b4cad_17.task = .yes ∧ routeCheck check_13905b1b4cad_17.route e = .yes :=
  completed_iff check_13905b1b4cad_17 e
example : tests check_13905b1b4cad_17 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831c9c47224d8
原文节选
第十三条（节选）　省人民政府林业草原主管部门会同自然资源、水行政、住房城乡建设、生态环境、农业农村等部门，提出省级重要湿地建议名录以及范围。
指定主体共同办理的核对
-/
def check_fc7b5e9e58a3_13 : Rule :=
  ⟨"省人民政府林业草原主管部门", "省人民政府林业草原主管部门", "会同自然资源、水行政、住房城乡建设、生态环境、农业农村等部门，提出省级重要湿地建议名录以及范围", .coordination⟩
theorem rule_fc7b5e9e58a3_13 (e : Evidence) :
    completed check_fc7b5e9e58a3_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_fc7b5e9e58a3_13.scope = .yes ∧
    e.identity check_fc7b5e9e58a3_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_fc7b5e9e58a3_13.office check_fc7b5e9e58a3_13.task = .yes ∧
    e.recorded check_fc7b5e9e58a3_13.office check_fc7b5e9e58a3_13.task = .yes ∧ routeCheck check_fc7b5e9e58a3_13.route e = .yes :=
  completed_iff check_fc7b5e9e58a3_13 e
example : tests check_fc7b5e9e58a3_13 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《山西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0f26e352468c
原文节选
第三十二条（节选）　省人民政府科学技术行政部门建设科学技术研究开发机构管理信息系统，加强信息统筹管理。
指定主体实际经办的核对
-/
def check_ffcac9ec235b_32 : Rule :=
  ⟨"省人民政府科学技术行政部门建设科学技术研究开发机构", "省人民政府科学技术行政部门建设科学技术研究开发机构", "管理信息系统，加强信息统筹管理", .routine⟩
theorem rule_ffcac9ec235b_32 (e : Evidence) :
    completed check_ffcac9ec235b_32 e = true ↔ e.sameMatter = true ∧ e.conditions check_ffcac9ec235b_32.scope = .yes ∧
    e.identity check_ffcac9ec235b_32.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ffcac9ec235b_32.office check_ffcac9ec235b_32.task = .yes ∧
    e.recorded check_ffcac9ec235b_32.office check_ffcac9ec235b_32.task = .yes ∧ routeCheck check_ffcac9ec235b_32.route e = .yes :=
  completed_iff check_ffcac9ec235b_32 e
example : tests check_ffcac9ec235b_32 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省科技创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
原文节选
第二十五条（节选）　高等学校、研究开发机构和企业在科技成果转让、许可或者作价投资过程中，通过协议、挂牌交易、拍卖等市场化方式确定价格。
指定主体实际经办的核对
-/
def check_e0be0ffad8fe_25 : Rule :=
  ⟨"高等学校、研究开发机构和企业", "高等学校、研究开发机构和企业", "在科技成果转让、许可或者作价投资过程中，通过协议、挂牌交易、拍卖等市场化方式确定价格", .routine⟩
theorem rule_e0be0ffad8fe_25 (e : Evidence) :
    completed check_e0be0ffad8fe_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_e0be0ffad8fe_25.scope = .yes ∧
    e.identity check_e0be0ffad8fe_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e0be0ffad8fe_25.office check_e0be0ffad8fe_25.task = .yes ∧
    e.recorded check_e0be0ffad8fe_25.office check_e0be0ffad8fe_25.task = .yes ∧ routeCheck check_e0be0ffad8fe_25.route e = .yes :=
  completed_iff check_e0be0ffad8fe_25 e
example : tests check_e0be0ffad8fe_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省见义勇为人员保护和奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077786494b
原文节选
第二十三条（节选）　授予荣誉称号的条件和颁发奖金的标准，由省人民政府制定。
指定主体实际经办的核对
-/
def check_bc1593e02c5e_23 : Rule :=
  ⟨"授予荣誉称号的条件和颁发奖金的标准，由", "省人民政府", "制定", .routine⟩
theorem rule_bc1593e02c5e_23 (e : Evidence) :
    completed check_bc1593e02c5e_23 e = true ↔ e.sameMatter = true ∧ e.conditions check_bc1593e02c5e_23.scope = .yes ∧
    e.identity check_bc1593e02c5e_23.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bc1593e02c5e_23.office check_bc1593e02c5e_23.task = .yes ∧
    e.recorded check_bc1593e02c5e_23.office check_bc1593e02c5e_23.task = .yes ∧ routeCheck check_bc1593e02c5e_23.route e = .yes :=
  completed_iff check_bc1593e02c5e_23 e
example : tests check_bc1593e02c5e_23 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《山西省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d2e9569a
原文节选
第十二条（节选）　邮政企业在公共场所按照规划设置邮筒（箱）、阅报橱窗、占地五平方米以内的邮政报刊亭等提供邮政普遍服务的公用基础设施，免交城市道路占道费。
指定主体实际经办的核对
-/
def check_0a109722ec7b_12 : Rule :=
  ⟨"邮政企业", "邮政企业", "在公共场所按照规划设置邮筒（箱）、阅报橱窗、占地五平方米以内的邮政报刊亭等提供邮政普遍服务的公用基础设施，免交城市道路占道费", .routine⟩
theorem rule_0a109722ec7b_12 (e : Evidence) :
    completed check_0a109722ec7b_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_0a109722ec7b_12.scope = .yes ∧
    e.identity check_0a109722ec7b_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_0a109722ec7b_12.office check_0a109722ec7b_12.task = .yes ∧
    e.recorded check_0a109722ec7b_12.office check_0a109722ec7b_12.task = .yes ∧ routeCheck check_0a109722ec7b_12.route e = .yes :=
  completed_iff check_0a109722ec7b_12 e
example : tests check_0a109722ec7b_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement
