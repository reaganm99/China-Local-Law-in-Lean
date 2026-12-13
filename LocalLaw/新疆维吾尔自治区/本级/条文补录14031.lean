import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第三条（节选）　法律、行政法规另有规定的，按其规定执行。
完整前件与适用依据分支
-/
def check_c4b4ccb13a8e_3 : Rule :=
  ⟨"法律、行政法规另有规定的", "按其规定执行", .referral⟩
theorem rule_c4b4ccb13a8e_3 (e : Evidence) :
    applyRule check_c4b4ccb13a8e_3 e = result check_c4b4ccb13a8e_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4b4ccb13a8e_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4b4ccb13a8e_3.response = .yes :=
  triggered_iff check_c4b4ccb13a8e_3 e
example : tests check_c4b4ccb13a8e_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b666160e41cf7
原文节选
第二十六条（节选）　建设单位新建、改建、扩建建设项目申请取水许可的，应当同时提交水资源论证报告。
完整前件与应办分支
-/
def check_c4b4ccb13a8e_26 : Rule :=
  ⟨"建设单位新建、改建、扩建建设项目申请取水许可的", "应当同时提交水资源论证报告", .duty⟩
theorem rule_c4b4ccb13a8e_26 (e : Evidence) :
    applyRule check_c4b4ccb13a8e_26 e = result check_c4b4ccb13a8e_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4b4ccb13a8e_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4b4ccb13a8e_26.response = .yes :=
  triggered_iff check_c4b4ccb13a8e_26 e
example : tests check_c4b4ccb13a8e_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十五条（节选）　不动产登记需要进行测绘的，应当由具有相应测绘资质的单位测制。
完整前件与应办分支
-/
def check_4b95d4548d2d_15 : Rule :=
  ⟨"不动产登记需要进行测绘的", "应当由具有相应测绘资质的单位测制", .duty⟩
theorem rule_4b95d4548d2d_15 (e : Evidence) :
    applyRule check_4b95d4548d2d_15 e = result check_4b95d4548d2d_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b95d4548d2d_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b95d4548d2d_15.response = .yes :=
  triggered_iff check_4b95d4548d2d_15 e
example : tests check_4b95d4548d2d_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b4d11c0cc0ffb
原文节选
第十九条（节选）　取得测绘资质的单位名称、注册地址、法定代表人发生变更的，应当在有关部门核准完成变更后三十日内，向测绘资质审批机关申请变更登记。
完整前件与应办分支
-/
def check_4b95d4548d2d_19 : Rule :=
  ⟨"取得测绘资质的单位名称、注册地址、法定代表人发生变更的", "应当在有关部门核准完成变更后三十日内，向测绘资质审批机关申请变更登记", .duty⟩
theorem rule_4b95d4548d2d_19 (e : Evidence) :
    applyRule check_4b95d4548d2d_19 e = result check_4b95d4548d2d_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b95d4548d2d_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b95d4548d2d_19.response = .yes :=
  triggered_iff check_4b95d4548d2d_19 e
example : tests check_4b95d4548d2d_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第二十条（节选）　使用授权品种的，应当取得植物新品种权所有人的许可。
完整前件与应办分支
-/
def check_4d2536d2ddb1_20 : Rule :=
  ⟨"使用授权品种的", "应当取得植物新品种权所有人的许可", .duty⟩
theorem rule_4d2536d2ddb1_20 (e : Evidence) :
    applyRule check_4d2536d2ddb1_20 e = result check_4d2536d2ddb1_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d2536d2ddb1_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d2536d2ddb1_20.response = .yes :=
  triggered_iff check_4d2536d2ddb1_20 e
example : tests check_4d2536d2ddb1_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第四十二条（节选）　申请者在申请品种审定、认定和引种备案过程中有欺骗、贿赂等不正当行为的，三年内不受理其申请。
完整前件与排除分支
-/
def check_4d2536d2ddb1_42 : Rule :=
  ⟨"申请者在申请品种审定、认定和引种备案过程中有欺骗、贿赂等不正当行为的", "三年内不受理其申请", .exclusion⟩
theorem rule_4d2536d2ddb1_42 (e : Evidence) :
    applyRule check_4d2536d2ddb1_42 e = result check_4d2536d2ddb1_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d2536d2ddb1_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d2536d2ddb1_42.response = .yes :=
  triggered_iff check_4d2536d2ddb1_42 e
example : tests check_4d2536d2ddb1_42 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第十一条（节选）　机动车需要更换车身或者车架的，应当更换同类型机动车车身或者车架。
完整前件与应办分支
-/
def check_bed1f4886268_11 : Rule :=
  ⟨"机动车需要更换车身或者车架的", "应当更换同类型机动车车身或者车架", .duty⟩
theorem rule_bed1f4886268_11 (e : Evidence) :
    applyRule check_bed1f4886268_11 e = result check_bed1f4886268_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bed1f4886268_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bed1f4886268_11.response = .yes :=
  triggered_iff check_bed1f4886268_11 e
example : tests check_bed1f4886268_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7465f4883e60
原文节选
第五十七条（节选）　违反本条例规定的其他行为，法律法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3daff42bd4b6_57 : Rule :=
  ⟨"违反本条例规定的其他行为，法律法规已有规定的", "从其规定", .referral⟩
theorem rule_3daff42bd4b6_57 (e : Evidence) :
    applyRule check_3daff42bd4b6_57 e = result check_3daff42bd4b6_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3daff42bd4b6_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3daff42bd4b6_57.response = .yes :=
  triggered_iff check_3daff42bd4b6_57 e
example : tests check_3daff42bd4b6_57 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十条（节选）　个人要求对其个人信息相关数据进行处理，或者要求对其个人信息相关数据处理规则进行解释说明的，数据处理者应当依法予以处理或者解释说明。
完整前件与应办分支
-/
def check_2f1dadf24251_30 : Rule :=
  ⟨"个人要求对其个人信息相关数据进行处理，或者要求对其个人信息相关数据处理规则进行解释说明的", "数据处理者应当依法予以处理或者解释说明", .duty⟩
theorem rule_2f1dadf24251_30 (e : Evidence) :
    applyRule check_2f1dadf24251_30 e = result check_2f1dadf24251_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f1dadf24251_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f1dadf24251_30.response = .yes :=
  triggered_iff check_2f1dadf24251_30 e
example : tests check_2f1dadf24251_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十四条（节选）　超出法定职责或者提供公共服务范围使用公共数据的，数据主管部门和数据提供单位应当在发现后立即终止其继续获取公共数据。
完整前件与应办分支
-/
def check_2f1dadf24251_34 : Rule :=
  ⟨"超出法定职责或者提供公共服务范围使用公共数据的", "数据主管部门和数据提供单位应当在发现后立即终止其继续获取公共数据", .duty⟩
theorem rule_2f1dadf24251_34 (e : Evidence) :
    applyRule check_2f1dadf24251_34 e = result check_2f1dadf24251_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f1dadf24251_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f1dadf24251_34.response = .yes :=
  triggered_iff check_2f1dadf24251_34 e
example : tests check_2f1dadf24251_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第三十六条（节选）　自然人、法人和非法人组织申请有条件开放公共数据的，应当签订承诺书，明确公共数据应用场景、安全保障措施等内容。
完整前件与应办分支
-/
def check_2f1dadf24251_36 : Rule :=
  ⟨"自然人、法人和非法人组织申请有条件开放公共数据的", "应当签订承诺书，明确公共数据应用场景、安全保障措施等内容", .duty⟩
theorem rule_2f1dadf24251_36 (e : Evidence) :
    applyRule check_2f1dadf24251_36 e = result check_2f1dadf24251_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f1dadf24251_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f1dadf24251_36.response = .yes :=
  triggered_iff check_2f1dadf24251_36 e
example : tests check_2f1dadf24251_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十八条（节选）　学校、幼儿园使用校车的，应当依法取得校车使用许可，建立校车安全管理制度。
完整前件与应办分支
-/
def check_5206f77c34a1_18 : Rule :=
  ⟨"学校、幼儿园使用校车的", "应当依法取得校车使用许可，建立校车安全管理制度", .duty⟩
theorem rule_5206f77c34a1_18 (e : Evidence) :
    applyRule check_5206f77c34a1_18 e = result check_5206f77c34a1_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5206f77c34a1_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5206f77c34a1_18.response = .yes :=
  triggered_iff check_5206f77c34a1_18 e
example : tests check_5206f77c34a1_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第三十六条（节选）　村民选举委员会确认选举无效的，依照本办法重新组织选举。
完整前件与适用依据分支
-/
def check_dbf913d3f972_36 : Rule :=
  ⟨"村民选举委员会确认选举无效的", "依照本办法重新组织选举", .referral⟩
theorem rule_dbf913d3f972_36 (e : Evidence) :
    applyRule check_dbf913d3f972_36 e = result check_dbf913d3f972_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbf913d3f972_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbf913d3f972_36.response = .yes :=
  triggered_iff check_dbf913d3f972_36 e
example : tests check_dbf913d3f972_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十三条（节选）　村民委员会成员违反法律、法规和国家政策，或者无正当理由不参加村民委员会工作的，乡级人民政府可以提出罢免建议。
完整前件与可选分支
-/
def check_dbf913d3f972_43 : Rule :=
  ⟨"村民委员会成员违反法律、法规和国家政策，或者无正当理由不参加村民委员会工作的", "乡级人民政府可以提出罢免建议", .option⟩
theorem rule_dbf913d3f972_43 (e : Evidence) :
    applyRule check_dbf913d3f972_43 e = result check_dbf913d3f972_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbf913d3f972_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbf913d3f972_43.response = .yes :=
  triggered_iff check_dbf913d3f972_43 e
example : tests check_dbf913d3f972_43 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十三条（节选）　通过其他渠道进行自我声明公开的，应当确保自我声明公开的信息可获取、可追溯和防篡改，并在国家统一的企业标准信息公共服务平台明示公开渠道。
完整前件与应办分支
-/
def check_6faa9a96f8e2_33 : Rule :=
  ⟨"通过其他渠道进行自我声明公开的", "应当确保自我声明公开的信息可获取、可追溯和防篡改，并在国家统一的企业标准信息公共服务平台明示公开渠道", .duty⟩
theorem rule_6faa9a96f8e2_33 (e : Evidence) :
    applyRule check_6faa9a96f8e2_33 e = result check_6faa9a96f8e2_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6faa9a96f8e2_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6faa9a96f8e2_33.response = .yes :=
  triggered_iff check_6faa9a96f8e2_33 e
example : tests check_6faa9a96f8e2_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十三条（节选）　人民政府决定采取转移、疏散的，公民、法人和其他组织应当服从当地人民政府、有关部门的指挥和安排。
完整前件与应办分支
-/
def check_be94c747ad50_33 : Rule :=
  ⟨"人民政府决定采取转移、疏散的", "公民、法人和其他组织应当服从当地人民政府、有关部门的指挥和安排", .duty⟩
theorem rule_be94c747ad50_33 (e : Evidence) :
    applyRule check_be94c747ad50_33 e = result check_be94c747ad50_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_be94c747ad50_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_be94c747ad50_33.response = .yes :=
  triggered_iff check_be94c747ad50_33 e
example : tests check_be94c747ad50_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189dd62ce330b96
原文节选
第二十二条（节选）　监护人、近亲属代为办理的，应当提供委托人、代办人的合法有效身份证件。
完整前件与应办分支
-/
def check_d4995dd07292_22 : Rule :=
  ⟨"监护人、近亲属代为办理的", "应当提供委托人、代办人的合法有效身份证件", .duty⟩
theorem rule_d4995dd07292_22 (e : Evidence) :
    applyRule check_d4995dd07292_22 e = result check_d4995dd07292_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4995dd07292_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4995dd07292_22.response = .yes :=
  triggered_iff check_d4995dd07292_22 e
example : tests check_d4995dd07292_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第三条（节选）　实行政府定价和政府指导价的，从其规定，不进行价格认定。
完整前件与适用依据分支
-/
def check_597bb242d9a8_3 : Rule :=
  ⟨"实行政府定价和政府指导价的", "从其规定，不进行价格认定", .referral⟩
theorem rule_597bb242d9a8_3 (e : Evidence) :
    applyRule check_597bb242d9a8_3 e = result check_597bb242d9a8_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_597bb242d9a8_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_597bb242d9a8_3.response = .yes :=
  triggered_iff check_597bb242d9a8_3 e
example : tests check_597bb242d9a8_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十条（节选）　材料不齐全的，价格认定机构应当一次性告知提出机关予以补充。
完整前件与应办分支
-/
def check_597bb242d9a8_10 : Rule :=
  ⟨"材料不齐全的", "价格认定机构应当一次性告知提出机关予以补充", .duty⟩
theorem rule_597bb242d9a8_10 (e : Evidence) :
    applyRule check_597bb242d9a8_10 e = result check_597bb242d9a8_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_597bb242d9a8_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_597bb242d9a8_10.response = .yes :=
  triggered_iff check_597bb242d9a8_10 e
example : tests check_597bb242d9a8_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06a1a3e929d9
原文节选
第十一条（节选）　提出机关补足相关材料后，符合受理条件的，价格认定机构应当及时受理。
完整前件与应办分支
-/
def check_597bb242d9a8_11 : Rule :=
  ⟨"提出机关补足相关材料后，符合受理条件的", "价格认定机构应当及时受理", .duty⟩
theorem rule_597bb242d9a8_11 (e : Evidence) :
    applyRule check_597bb242d9a8_11 e = result check_597bb242d9a8_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_597bb242d9a8_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_597bb242d9a8_11.response = .yes :=
  triggered_iff check_597bb242d9a8_11 e
example : tests check_597bb242d9a8_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十五条（节选）　物业管理区域内的水、电、燃气、热力等市政公用设施、设备由建设单位出资建设的，建设单位应当分别与水、电、燃气、热力等专业经营单位就供应方式、主要技术指标、质量保证和使用年限等进行协商，签订书面协议。
完整前件与应办分支
-/
def check_4ff48313a194_15 : Rule :=
  ⟨"物业管理区域内的水、电、燃气、热力等市政公用设施、设备由建设单位出资建设的", "建设单位应当分别与水、电、燃气、热力等专业经营单位就供应方式、主要技术指标、质量保证和使用年限等进行协商，签订书面协议", .duty⟩
theorem rule_4ff48313a194_15 (e : Evidence) :
    applyRule check_4ff48313a194_15 e = result check_4ff48313a194_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_15.response = .yes :=
  triggered_iff check_4ff48313a194_15 e
example : tests check_4ff48313a194_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第十六条（节选）　属于建设单位所有的，应当优先为本物业管理区域内业主服务。
完整前件与应办分支
-/
def check_4ff48313a194_16 : Rule :=
  ⟨"属于建设单位所有的", "应当优先为本物业管理区域内业主服务", .duty⟩
theorem rule_4ff48313a194_16 (e : Evidence) :
    applyRule check_4ff48313a194_16 e = result check_4ff48313a194_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_16.response = .yes :=
  triggered_iff check_4ff48313a194_16 e
example : tests check_4ff48313a194_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十七条（节选）　业主代表参加业主大会会议的，应当事先以书面或者电子方式征求所代表的业主的意见，并经业主签字确认。
完整前件与应办分支
-/
def check_4ff48313a194_27 : Rule :=
  ⟨"业主代表参加业主大会会议的", "应当事先以书面或者电子方式征求所代表的业主的意见，并经业主签字确认", .duty⟩
theorem rule_4ff48313a194_27 (e : Evidence) :
    applyRule check_4ff48313a194_27 e = result check_4ff48313a194_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_27.response = .yes :=
  triggered_iff check_4ff48313a194_27 e
example : tests check_4ff48313a194_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十九条（节选）　业主委员会人数不足的，应当及时补选。
完整前件与应办分支
-/
def check_4ff48313a194_29 : Rule :=
  ⟨"业主委员会人数不足的", "应当及时补选", .duty⟩
theorem rule_4ff48313a194_29 (e : Evidence) :
    applyRule check_4ff48313a194_29 e = result check_4ff48313a194_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_29.response = .yes :=
  triggered_iff check_4ff48313a194_29 e
example : tests check_4ff48313a194_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十条（节选）　物业服务人代收水、电、燃气、热力费用的，不得向业主收取手续费等额外费用。
完整前件与禁止分支
-/
def check_4ff48313a194_60 : Rule :=
  ⟨"物业服务人代收水、电、燃气、热力费用的", "不得向业主收取手续费等额外费用", .ban⟩
theorem rule_4ff48313a194_60 (e : Evidence) :
    applyRule check_4ff48313a194_60 e = result check_4ff48313a194_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_60.response = .yes :=
  triggered_iff check_4ff48313a194_60 e
example : tests check_4ff48313a194_60 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十一条（节选）　业主对公示内容有异议的，物业服务人应当及时予以答复。
完整前件与应办分支
-/
def check_4ff48313a194_61 : Rule :=
  ⟨"业主对公示内容有异议的", "物业服务人应当及时予以答复", .duty⟩
theorem rule_4ff48313a194_61 (e : Evidence) :
    applyRule check_4ff48313a194_61 e = result check_4ff48313a194_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_61.response = .yes :=
  triggered_iff check_4ff48313a194_61 e
example : tests check_4ff48313a194_61 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十四条（节选）　物业服务人发现违法违规行为的，应当及时劝阻、制止，并报告有关单位。
完整前件与应办分支
-/
def check_4ff48313a194_64 : Rule :=
  ⟨"物业服务人发现违法违规行为的", "应当及时劝阻、制止，并报告有关单位", .duty⟩
theorem rule_4ff48313a194_64 (e : Evidence) :
    applyRule check_4ff48313a194_64 e = result check_4ff48313a194_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_64.response = .yes :=
  triggered_iff check_4ff48313a194_64 e
example : tests check_4ff48313a194_64 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第六十八条（节选）　物业管理区域内规划的车库、车位尚有空余的，物业服务人不得占用业主共有道路、场地设置车库、车位。
完整前件与禁止分支
-/
def check_4ff48313a194_68 : Rule :=
  ⟨"物业管理区域内规划的车库、车位尚有空余的", "物业服务人不得占用业主共有道路、场地设置车库、车位", .ban⟩
theorem rule_4ff48313a194_68 (e : Evidence) :
    applyRule check_4ff48313a194_68 e = result check_4ff48313a194_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ff48313a194_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ff48313a194_68.response = .yes :=
  triggered_iff check_4ff48313a194_68 e
example : tests check_4ff48313a194_68 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第二十九条（节选）　采矿权人长期达不到申请采矿登记有关资料中所确定的设计年产量的，原颁发采矿许可证的地质矿产主管部门可以按有关规定核减其矿区范围和开采范围。
完整前件与可选分支
-/
def check_262cd64c1084_29 : Rule :=
  ⟨"采矿权人长期达不到申请采矿登记有关资料中所确定的设计年产量的", "原颁发采矿许可证的地质矿产主管部门可以按有关规定核减其矿区范围和开采范围", .option⟩
theorem rule_262cd64c1084_29 (e : Evidence) :
    applyRule check_262cd64c1084_29 e = result check_262cd64c1084_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_262cd64c1084_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_262cd64c1084_29.response = .yes :=
  triggered_iff check_262cd64c1084_29 e
example : tests check_262cd64c1084_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333208941d4
原文节选
第三十二条（节选）　发生采矿权属或者矿界纠纷，由颁发采矿许可证的地质矿产主管部门会同有关部门协调解决，协调不成的，由地质矿产主管部门依法裁决。
完整前件与指定办理分支
-/
def check_262cd64c1084_32 : Rule :=
  ⟨"发生采矿权属或者矿界纠纷，由颁发采矿许可证的地质矿产主管部门会同有关部门协调解决，协调不成的", "由地质矿产主管部门依法裁决", .assignment⟩
theorem rule_262cd64c1084_32 (e : Evidence) :
    applyRule check_262cd64c1084_32 e = result check_262cd64c1084_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_262cd64c1084_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_262cd64c1084_32.response = .yes :=
  triggered_iff check_262cd64c1084_32 e
example : tests check_262cd64c1084_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二条（节选）　法律、行政法规对社会信用另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_e1a22fb29741_2 : Rule :=
  ⟨"法律、行政法规对社会信用另有规定的", "从其规定", .referral⟩
theorem rule_e1a22fb29741_2 (e : Evidence) :
    applyRule check_e1a22fb29741_2 e = result check_e1a22fb29741_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1a22fb29741_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1a22fb29741_2.response = .yes :=
  triggered_iff check_e1a22fb29741_2 e
example : tests check_e1a22fb29741_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十四条（节选）　《中华人民共和国个人信息保护法》等法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_e1a22fb29741_24 : Rule :=
  ⟨"《中华人民共和国个人信息保护法》等法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_e1a22fb29741_24 (e : Evidence) :
    applyRule check_e1a22fb29741_24 e = result check_e1a22fb29741_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1a22fb29741_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1a22fb29741_24.response = .yes :=
  triggered_iff check_e1a22fb29741_24 e
example : tests check_e1a22fb29741_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十五条（节选）　信用主体认为社会信用信息存在错误、遗漏等情形，或者侵犯信用主体合法权益的，可以向社会信用信息提供或者归集组织提出异议并提交证明材料。
完整前件与可选分支
-/
def check_e1a22fb29741_45 : Rule :=
  ⟨"信用主体认为社会信用信息存在错误、遗漏等情形，或者侵犯信用主体合法权益的", "可以向社会信用信息提供或者归集组织提出异议并提交证明材料", .option⟩
theorem rule_e1a22fb29741_45 (e : Evidence) :
    applyRule check_e1a22fb29741_45 e = result check_e1a22fb29741_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1a22fb29741_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1a22fb29741_45.response = .yes :=
  triggered_iff check_e1a22fb29741_45 e
example : tests check_e1a22fb29741_45 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十七条（节选）　社会信用信息记录、采集、归集、存储、披露等组织对已经共享的公共信用信息作出变更的，应当及时共享变更后的公共信用信息。
完整前件与应办分支
-/
def check_e1a22fb29741_47 : Rule :=
  ⟨"社会信用信息记录、采集、归集、存储、披露等组织对已经共享的公共信用信息作出变更的", "应当及时共享变更后的公共信用信息", .duty⟩
theorem rule_e1a22fb29741_47 (e : Evidence) :
    applyRule check_e1a22fb29741_47 e = result check_e1a22fb29741_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1a22fb29741_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1a22fb29741_47.response = .yes :=
  triggered_iff check_e1a22fb29741_47 e
example : tests check_e1a22fb29741_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第十六条（节选）　县级以上人民政府统计机构，应定期对同级各主管部门和下级人民政府使用的统计资料进行监督检查，发现错误的，应当责成纠正。
完整前件与应办分支
-/
def check_411e0661be46_16 : Rule :=
  ⟨"县级以上人民政府统计机构，应定期对同级各主管部门和下级人民政府使用的统计资料进行监督检查，发现错误的", "应当责成纠正", .duty⟩
theorem rule_411e0661be46_16 (e : Evidence) :
    applyRule check_411e0661be46_16 e = result check_411e0661be46_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_411e0661be46_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_411e0661be46_16.response = .yes :=
  triggered_iff check_411e0661be46_16 e
example : tests check_411e0661be46_16 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3167c2691529
原文节选
第二十三条（节选）　篡改统计资料、编造虚假数据，骗取职务、职称、荣誉称号和物质奖励的，由做出有关决定的机关或者其上级机关、监察机关取消其荣誉称号、追缴物质奖励和撤消晋升的职务、职称。
完整前件与指定办理分支
-/
def check_411e0661be46_23 : Rule :=
  ⟨"篡改统计资料、编造虚假数据，骗取职务、职称、荣誉称号和物质奖励的", "由做出有关决定的机关或者其上级机关、监察机关取消其荣誉称号、追缴物质奖励和撤消晋升的职务、职称", .assignment⟩
theorem rule_411e0661be46_23 (e : Evidence) :
    applyRule check_411e0661be46_23 e = result check_411e0661be46_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_411e0661be46_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_411e0661be46_23.response = .yes :=
  triggered_iff check_411e0661be46_23 e
example : tests check_411e0661be46_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十一条（节选）　法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_a1852eeacfb2_11 : Rule :=
  ⟨"法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_a1852eeacfb2_11 (e : Evidence) :
    applyRule check_a1852eeacfb2_11 e = result check_a1852eeacfb2_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1852eeacfb2_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1852eeacfb2_11.response = .yes :=
  triggered_iff check_a1852eeacfb2_11 e
example : tests check_a1852eeacfb2_11 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第二十六条（节选）　行政执法监督机关认为行政执法监督事项涉及被监督机关以外单位职责的，可以向有关机关提出协助请求。
完整前件与可选分支
-/
def check_a1852eeacfb2_26 : Rule :=
  ⟨"行政执法监督机关认为行政执法监督事项涉及被监督机关以外单位职责的", "可以向有关机关提出协助请求", .option⟩
theorem rule_a1852eeacfb2_26 (e : Evidence) :
    applyRule check_a1852eeacfb2_26 e = result check_a1852eeacfb2_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1852eeacfb2_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1852eeacfb2_26.response = .yes :=
  triggered_iff check_a1852eeacfb2_26 e
example : tests check_a1852eeacfb2_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第二十四条（节选）　非边境管理区居民、非常住边境管理区的人员在边境管理区住宿的，留宿单位或者个人应当对住宿人员姓名、住址、来往事由等情况予以记录，并于二十四小时内向边境派出所申报登记。
完整前件与应办分支
-/
def check_a83d2f297a4a_24 : Rule :=
  ⟨"非边境管理区居民、非常住边境管理区的人员在边境管理区住宿的", "留宿单位或者个人应当对住宿人员姓名、住址、来往事由等情况予以记录，并于二十四小时内向边境派出所申报登记", .duty⟩
theorem rule_a83d2f297a4a_24 (e : Evidence) :
    applyRule check_a83d2f297a4a_24 e = result check_a83d2f297a4a_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a83d2f297a4a_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a83d2f297a4a_24.response = .yes :=
  triggered_iff check_a83d2f297a4a_24 e
example : tests check_a83d2f297a4a_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第四十二条（节选）　在边境管理工作中，我国与他国签订的协定或者法律法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_a83d2f297a4a_42 : Rule :=
  ⟨"在边境管理工作中，我国与他国签订的协定或者法律法规另有规定的", "从其规定", .referral⟩
theorem rule_a83d2f297a4a_42 (e : Evidence) :
    applyRule check_a83d2f297a4a_42 e = result check_a83d2f297a4a_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a83d2f297a4a_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a83d2f297a4a_42.response = .yes :=
  triggered_iff check_a83d2f297a4a_42 e
example : tests check_a83d2f297a4a_42 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三条（节选）　从事道路运输经营以及道路运输相关业务的，应当依法经营、诚实守信、公平竞争，为服务对象提供安全、便捷、优质服务。
完整前件与应办分支
-/
def check_cf90d061170f_3 : Rule :=
  ⟨"从事道路运输经营以及道路运输相关业务的", "应当依法经营、诚实守信、公平竞争，为服务对象提供安全、便捷、优质服务", .duty⟩
theorem rule_cf90d061170f_3 (e : Evidence) :
    applyRule check_cf90d061170f_3 e = result check_cf90d061170f_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf90d061170f_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf90d061170f_3.response = .yes :=
  triggered_iff check_cf90d061170f_3 e
example : tests check_cf90d061170f_3 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第三十九条（节选）　法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_cf90d061170f_39 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_cf90d061170f_39 (e : Evidence) :
    applyRule check_cf90d061170f_39 e = result check_cf90d061170f_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf90d061170f_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf90d061170f_39.response = .yes :=
  triggered_iff check_cf90d061170f_39 e
example : tests check_cf90d061170f_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第二十二条（节选）　用户变更名称、邮件投递地址的，应当书面通知当地邮政企业或者分支机构。
完整前件与应办分支
-/
def check_2a37d639f7de_22 : Rule :=
  ⟨"用户变更名称、邮件投递地址的", "应当书面通知当地邮政企业或者分支机构", .duty⟩
theorem rule_2a37d639f7de_22 (e : Evidence) :
    applyRule check_2a37d639f7de_22 e = result check_2a37d639f7de_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a37d639f7de_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a37d639f7de_22.response = .yes :=
  triggered_iff check_2a37d639f7de_22 e
example : tests check_2a37d639f7de_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区邮政条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681228a0f30110
原文节选
第三十条（节选）　快递企业设立、撤销分支机构，或者分支机构名称、地址、负责人等事项发生变更的，应当按照有关规定到企业登记主管部门和所在地邮政管理机构办理相关手续。
完整前件与应办分支
-/
def check_2a37d639f7de_30 : Rule :=
  ⟨"快递企业设立、撤销分支机构，或者分支机构名称、地址、负责人等事项发生变更的", "应当按照有关规定到企业登记主管部门和所在地邮政管理机构办理相关手续", .duty⟩
theorem rule_2a37d639f7de_30 (e : Evidence) :
    applyRule check_2a37d639f7de_30 e = result check_2a37d639f7de_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a37d639f7de_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a37d639f7de_30.response = .yes :=
  triggered_iff check_2a37d639f7de_30 e
example : tests check_2a37d639f7de_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十二条（节选）　信息网络使用者不提供真实身份信息的，信息网络服务提供者不得为其提供相关服务。
完整前件与禁止分支
-/
def check_9f36dea8153e_12 : Rule :=
  ⟨"信息网络使用者不提供真实身份信息的", "信息网络服务提供者不得为其提供相关服务", .ban⟩
theorem rule_9f36dea8153e_12 (e : Evidence) :
    applyRule check_9f36dea8153e_12 e = result check_9f36dea8153e_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f36dea8153e_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f36dea8153e_12.response = .yes :=
  triggered_iff check_9f36dea8153e_12 e
example : tests check_9f36dea8153e_12 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第十二条（节选）　双方达成一致意见的，应当签订集体合同。
完整前件与应办分支
-/
def check_505ecf508649_12 : Rule :=
  ⟨"双方达成一致意见的", "应当签订集体合同", .duty⟩
theorem rule_505ecf508649_12 (e : Evidence) :
    applyRule check_505ecf508649_12 e = result check_505ecf508649_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_505ecf508649_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_505ecf508649_12.response = .yes :=
  triggered_iff check_505ecf508649_12 e
example : tests check_505ecf508649_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十三条（节选）　集体协商一方提出变更或者解除集体合同要求的，应当向另一方提供相关证据材料并说明理由。
完整前件与应办分支
-/
def check_505ecf508649_33 : Rule :=
  ⟨"集体协商一方提出变更或者解除集体合同要求的", "应当向另一方提供相关证据材料并说明理由", .duty⟩
theorem rule_505ecf508649_33 (e : Evidence) :
    applyRule check_505ecf508649_33 e = result check_505ecf508649_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_505ecf508649_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_505ecf508649_33.response = .yes :=
  triggered_iff check_505ecf508649_33 e
example : tests check_505ecf508649_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d305e52df6726
原文节选
第三十四条（节选）　变更集体合同的，应当适用本条例规定的集体协商程序，并报送县级以上人民政府人力资源和社会保障行政部门审查。
完整前件与应办分支
-/
def check_505ecf508649_34 : Rule :=
  ⟨"变更集体合同的", "应当适用本条例规定的集体协商程序，并报送县级以上人民政府人力资源和社会保障行政部门审查", .duty⟩
theorem rule_505ecf508649_34 (e : Evidence) :
    applyRule check_505ecf508649_34 e = result check_505ecf508649_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_505ecf508649_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_505ecf508649_34.response = .yes :=
  triggered_iff check_505ecf508649_34 e
example : tests check_505ecf508649_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第十九条（节选）　企业濒临破产进行整顿期间或者生产经营状况发生严重困难，确需裁减人员的，应当提前３０日向工会或者全体劳动者说明情况，听取工会和劳动者的意见。
完整前件与应办分支
-/
def check_f13fb516ab1d_19 : Rule :=
  ⟨"企业濒临破产进行整顿期间或者生产经营状况发生严重困难，确需裁减人员的", "应当提前３０日向工会或者全体劳动者说明情况，听取工会和劳动者的意见", .duty⟩
theorem rule_f13fb516ab1d_19 (e : Evidence) :
    applyRule check_f13fb516ab1d_19 e = result check_f13fb516ab1d_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f13fb516ab1d_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f13fb516ab1d_19.response = .yes :=
  triggered_iff check_f13fb516ab1d_19 e
example : tests check_f13fb516ab1d_19 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第二十八条（节选）　确需变动的，应当征得本企业工会委员会和上一级工会的同意。
完整前件与应办分支
-/
def check_f13fb516ab1d_28 : Rule :=
  ⟨"确需变动的", "应当征得本企业工会委员会和上一级工会的同意", .duty⟩
theorem rule_f13fb516ab1d_28 (e : Evidence) :
    applyRule check_f13fb516ab1d_28 e = result check_f13fb516ab1d_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f13fb516ab1d_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f13fb516ab1d_28.response = .yes :=
  triggered_iff check_f13fb516ab1d_28 e
example : tests check_f13fb516ab1d_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区非公有制企业工会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d70d7a80a2d3f
原文节选
第三十二条（节选）　企业违反本条例第二十三条规定，不拨交工会经费的，企业工会或上一级工会可以向当地人民法院申请支付令或者提起诉讼。
完整前件与可选分支
-/
def check_f13fb516ab1d_32 : Rule :=
  ⟨"企业违反本条例第二十三条规定，不拨交工会经费的", "企业工会或上一级工会可以向当地人民法院申请支付令或者提起诉讼", .option⟩
theorem rule_f13fb516ab1d_32 (e : Evidence) :
    applyRule check_f13fb516ab1d_32 e = result check_f13fb516ab1d_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f13fb516ab1d_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f13fb516ab1d_32.response = .yes :=
  triggered_iff check_f13fb516ab1d_32 e
example : tests check_f13fb516ab1d_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十八条（节选）　专门学校（班级）的未成年学生的学籍保留在原学校，符合毕业条件的，原学校应当颁发毕业证书。
完整前件与应办分支
-/
def check_6ebf0ceac28a_38 : Rule :=
  ⟨"专门学校（班级）的未成年学生的学籍保留在原学校，符合毕业条件的", "原学校应当颁发毕业证书", .duty⟩
theorem rule_6ebf0ceac28a_38 (e : Evidence) :
    applyRule check_6ebf0ceac28a_38 e = result check_6ebf0ceac28a_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ebf0ceac28a_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ebf0ceac28a_38.response = .yes :=
  triggered_iff check_6ebf0ceac28a_38 e
example : tests check_6ebf0ceac28a_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十条（节选）　存在严重违法行为的，应当列入不良信用名录，给予信用惩戒。
完整前件与应办分支
-/
def check_60dd0b435128_40 : Rule :=
  ⟨"存在严重违法行为的", "应当列入不良信用名录，给予信用惩戒", .duty⟩
theorem rule_60dd0b435128_40 (e : Evidence) :
    applyRule check_60dd0b435128_40 e = result check_60dd0b435128_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60dd0b435128_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60dd0b435128_40.response = .yes :=
  triggered_iff check_60dd0b435128_40 e
example : tests check_60dd0b435128_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《石河子经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716647002d96
原文节选
第十四条（节选）　开发区内的行政管理机构实行政务限时办理制度，对公民、法人、和其它组织申请办理的行政许可事项符合条件的，应当在法定期限内办理完毕。
完整前件与应办分支
-/
def check_a07bc7351f03_14 : Rule :=
  ⟨"开发区内的行政管理机构实行政务限时办理制度，对公民、法人、和其它组织申请办理的行政许可事项符合条件的", "应当在法定期限内办理完毕", .duty⟩
theorem rule_a07bc7351f03_14 (e : Evidence) :
    applyRule check_a07bc7351f03_14 e = result check_a07bc7351f03_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a07bc7351f03_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a07bc7351f03_14.response = .yes :=
  triggered_iff check_a07bc7351f03_14 e
example : tests check_a07bc7351f03_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
