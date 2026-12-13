import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省万泉河流域生态环境保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162b7de50fe37d1
原文节选
第二十九条（节选）　违反本规定第八条第二款，未取得河道采砂许可从事河道采砂的，未依照批准的采砂范围、数量、方式进行开采的，由县级以上人民政府水行政主管部门按照《海南省河道采砂管理规定》的有关规定进行处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d858a1088755_29 : Rule :=
  ⟨"违反本规定第八条第二款，未取得河道采砂许可从事河道采砂的，未依照批准的采砂范围、数量、方式进行开采的", "由县级以上人民政府水行政主管部门按照《海南省河道采砂管理规定》的有关规定进行处罚", .assignment⟩
theorem rule_d858a1088755_29 (e : Evidence) :
    applyRule check_d858a1088755_29 e = result check_d858a1088755_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d858a1088755_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d858a1088755_29.response = .yes :=
  triggered_iff check_d858a1088755_29 e
example : tests check_d858a1088755_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六十七条（节选）　地方性法规、自治条例、单行条例另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_f96c7ddec92d_67 : Rule :=
  ⟨"地方性法规、自治条例、单行条例另有规定的", "从其规定", .referral⟩
theorem rule_f96c7ddec92d_67 (e : Evidence) :
    applyRule check_f96c7ddec92d_67 e = result check_f96c7ddec92d_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f96c7ddec92d_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f96c7ddec92d_67.response = .yes :=
  triggered_iff check_f96c7ddec92d_67 e
example : tests check_f96c7ddec92d_67 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第三十四条（节选）　违反本规定第二十二条第二款，未经审批同意从事河道采砂的，未依照批准的采砂范围、数量、方式进行开采的，由县级以上人民政府水行政主管部门按照《海南省河道采砂管理规定》的有关规定进行处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_85a1932dad39_34 : Rule :=
  ⟨"违反本规定第二十二条第二款，未经审批同意从事河道采砂的，未依照批准的采砂范围、数量、方式进行开采的", "由县级以上人民政府水行政主管部门按照《海南省河道采砂管理规定》的有关规定进行处罚", .assignment⟩
theorem rule_85a1932dad39_34 (e : Evidence) :
    applyRule check_85a1932dad39_34 e = result check_85a1932dad39_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85a1932dad39_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85a1932dad39_34.response = .yes :=
  triggered_iff check_85a1932dad39_34 e
example : tests check_85a1932dad39_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第五十一条（节选）　逾期不退出的，由县级以上自然资源和规划主管部门责令改正或者向人民法院申请强制执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_21ef2179a007_51 : Rule :=
  ⟨"逾期不退出的", "由县级以上自然资源和规划主管部门责令改正或者向人民法院申请强制执行", .assignment⟩
theorem rule_21ef2179a007_51 (e : Evidence) :
    applyRule check_21ef2179a007_51 e = result check_21ef2179a007_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_21ef2179a007_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_21ef2179a007_51.response = .yes :=
  triggered_iff check_21ef2179a007_51 e
example : tests check_21ef2179a007_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第十一条（节选）　未委托专业经营单位的，由业主、业主委员会或者物业服务人等自行负责，其运行维护、修理更新等费用按照相关合同约定收取。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f50b929bac03_11 : Rule :=
  ⟨"未委托专业经营单位的", "由业主、业主委员会或者物业服务人等自行负责，其运行维护、修理更新等费用按照相关合同约定收取", .assignment⟩
theorem rule_f50b929bac03_11 (e : Evidence) :
    applyRule check_f50b929bac03_11 e = result check_f50b929bac03_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f50b929bac03_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f50b929bac03_11.response = .yes :=
  triggered_iff check_f50b929bac03_11 e
example : tests check_f50b929bac03_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第五十条（节选）　拒不提供的，由医疗保障经办机构按照本条例规定处理，有关行政部门按照有关规定给予行政处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_42f4603e0bfc_50 : Rule :=
  ⟨"拒不提供的", "由医疗保障经办机构按照本条例规定处理，有关行政部门按照有关规定给予行政处罚", .assignment⟩
theorem rule_42f4603e0bfc_50 (e : Evidence) :
    applyRule check_42f4603e0bfc_50 e = result check_42f4603e0bfc_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42f4603e0bfc_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42f4603e0bfc_50.response = .yes :=
  triggered_iff check_42f4603e0bfc_50 e
example : tests check_42f4603e0bfc_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第三十三条（节选）　职位相同的，由选举时得票多者留任；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_95be9d924bec_33 : Rule :=
  ⟨"职位相同的", "由选举时得票多者留任", .assignment⟩
theorem rule_95be9d924bec_33 (e : Evidence) :
    applyRule check_95be9d924bec_33 e = result check_95be9d924bec_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95be9d924bec_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95be9d924bec_33.response = .yes :=
  triggered_iff check_95be9d924bec_33 e
example : tests check_95be9d924bec_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第四十八条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法处理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_95be9d924bec_48 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法处理", .assignment⟩
theorem rule_95be9d924bec_48 (e : Evidence) :
    applyRule check_95be9d924bec_48 e = result check_95be9d924bec_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95be9d924bec_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95be9d924bec_48.response = .yes :=
  triggered_iff check_95be9d924bec_48 e
example : tests check_95be9d924bec_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第二十五条（节选）　违反本规定的行为，本规定未设定处罚但有关法律、法规已有处罚规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_07ca87ca45ce_25 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚但有关法律、法规已有处罚规定的", "从其规定", .referral⟩
theorem rule_07ca87ca45ce_25 (e : Evidence) :
    applyRule check_07ca87ca45ce_25 e = result check_07ca87ca45ce_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07ca87ca45ce_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07ca87ca45ce_25.response = .yes :=
  triggered_iff check_07ca87ca45ce_25 e
example : tests check_07ca87ca45ce_25 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第五十三条（节选）　符合烈士申报条件的，依照国家有关规定办理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e9152350f818_53 : Rule :=
  ⟨"符合烈士申报条件的", "依照国家有关规定办理", .referral⟩
theorem rule_e9152350f818_53 (e : Evidence) :
    applyRule check_e9152350f818_53 e = result check_e9152350f818_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9152350f818_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9152350f818_53.response = .yes :=
  triggered_iff check_e9152350f818_53 e
example : tests check_e9152350f818_53 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第六十条（节选）　违反本条例规定的行为，本条例未设定处罚但法律、法规已设定处罚的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e9152350f818_60 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚但法律、法规已设定处罚的", "从其规定", .referral⟩
theorem rule_e9152350f818_60 (e : Evidence) :
    applyRule check_e9152350f818_60 e = result check_e9152350f818_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9152350f818_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9152350f818_60.response = .yes :=
  triggered_iff check_e9152350f818_60 e
example : tests check_e9152350f818_60 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省海洋环境保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285af9861a57
原文节选
第三十一条（节选）　船舶发生海难事故，造成或者可能造成海洋环境重大污染损害的，由海事部门依法采取强制清除、打捞或者拖航等应急处置措施，避免或者减少污染损害。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_cf28889c0d39_31 : Rule :=
  ⟨"船舶发生海难事故，造成或者可能造成海洋环境重大污染损害的", "由海事部门依法采取强制清除、打捞或者拖航等应急处置措施，避免或者减少污染损害", .assignment⟩
theorem rule_cf28889c0d39_31 (e : Evidence) :
    applyRule check_cf28889c0d39_31 e = result check_cf28889c0d39_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf28889c0d39_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf28889c0d39_31.response = .yes :=
  triggered_iff check_cf28889c0d39_31 e
example : tests check_cf28889c0d39_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第三十八条（节选）　违反本条例规定的行为，本条例未设定处罚但其他法律、法规已作出处罚、处分规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_9cae984094d0_38 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚但其他法律、法规已作出处罚、处分规定的", "从其规定", .referral⟩
theorem rule_9cae984094d0_38 (e : Evidence) :
    applyRule check_9cae984094d0_38 e = result check_9cae984094d0_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9cae984094d0_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9cae984094d0_38.response = .yes :=
  triggered_iff check_9cae984094d0_38 e
example : tests check_9cae984094d0_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第四十四条（节选）　违反本条例的行为，本条例未设定处罚但有关法律法规已有处罚规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_b939f600d908_44 : Rule :=
  ⟨"违反本条例的行为，本条例未设定处罚但有关法律法规已有处罚规定的", "从其规定", .referral⟩
theorem rule_b939f600d908_44 (e : Evidence) :
    applyRule check_b939f600d908_44 e = result check_b939f600d908_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b939f600d908_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b939f600d908_44.response = .yes :=
  triggered_iff check_b939f600d908_44 e
example : tests check_b939f600d908_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十三条（节选）　符合革命烈士条件的，由所在地区或者单位报请有关机关批准为革命烈士，其家属享受革命烈士家属待遇。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_87004d71769d_33 : Rule :=
  ⟨"符合革命烈士条件的", "由所在地区或者单位报请有关机关批准为革命烈士，其家属享受革命烈士家属待遇", .assignment⟩
theorem rule_87004d71769d_33 (e : Evidence) :
    applyRule check_87004d71769d_33 e = result check_87004d71769d_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87004d71769d_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87004d71769d_33.response = .yes :=
  triggered_iff check_87004d71769d_33 e
example : tests check_87004d71769d_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省统计管理规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501898c6d8d2e6e91
原文节选
第二十四条（节选）　违反本规定的行为，本规定未设定处罚，但《中华人民共和国统计法》和《中华人民共和国统计法实施条例》等有关法律法规已设定处罚的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e80af3bbafce_24 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚，但《中华人民共和国统计法》和《中华人民共和国统计法实施条例》等有关法律法规已设定处罚的", "从其规定", .referral⟩
theorem rule_e80af3bbafce_24 (e : Evidence) :
    applyRule check_e80af3bbafce_24 e = result check_e80af3bbafce_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e80af3bbafce_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e80af3bbafce_24.response = .yes :=
  triggered_iff check_e80af3bbafce_24 e
example : tests check_e80af3bbafce_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第五十二条（节选）　违反本条例规定的行为，本条例未设定处罚但法律、法规已设定处罚的，从其规定；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_91fccf5c65b4_52 : Rule :=
  ⟨"违反本条例规定的行为，本条例未设定处罚但法律、法规已设定处罚的", "从其规定", .referral⟩
theorem rule_91fccf5c65b4_52 (e : Evidence) :
    applyRule check_91fccf5c65b4_52 e = result check_91fccf5c65b4_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91fccf5c65b4_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91fccf5c65b4_52.response = .yes :=
  triggered_iff check_91fccf5c65b4_52 e
example : tests check_91fccf5c65b4_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第四十条（节选）　快递企业运递快件的专用车辆报省邮政管理部门核定后，按照规定喷涂快递企业专用标志。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_54f7ec134c97_40 : Rule :=
  ⟨"快递企业运递快件的专用车辆报省邮政管理部门核定后", "按照规定喷涂快递企业专用标志", .referral⟩
theorem rule_54f7ec134c97_40 (e : Evidence) :
    applyRule check_54f7ec134c97_40 e = result check_54f7ec134c97_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_54f7ec134c97_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_54f7ec134c97_40.response = .yes :=
  triggered_iff check_54f7ec134c97_40 e
example : tests check_54f7ec134c97_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第二十九条（节选）　违反本规定的行为，本规定未设定处罚但有关法律、法规已有处罚规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_8e86b1c274aa_29 : Rule :=
  ⟨"违反本规定的行为，本规定未设定处罚但有关法律、法规已有处罚规定的", "从其规定", .referral⟩
theorem rule_8e86b1c274aa_29 (e : Evidence) :
    applyRule check_8e86b1c274aa_29 e = result check_8e86b1c274aa_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e86b1c274aa_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e86b1c274aa_29.response = .yes :=
  triggered_iff check_8e86b1c274aa_29 e
example : tests check_8e86b1c274aa_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
