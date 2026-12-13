import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第四十七条（节选）　遇到所投选票是否有效的疑难问题时，由选区的选举主持人和监票人、计票人共同研究决定；
按条内指引核对完整前件与指定办理分支
-/
def check_9dd5f7b353fc_47 : Rule :=
  ⟨"遇到所投选票是否有效的疑难问题时", "由选区的选举主持人和监票人、计票人共同研究决定", .assignment⟩
theorem rule_9dd5f7b353fc_47 (e : Evidence) :
    applyRule check_9dd5f7b353fc_47 e = result check_9dd5f7b353fc_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dd5f7b353fc_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dd5f7b353fc_47.response = .yes :=
  triggered_iff check_9dd5f7b353fc_47 e
example : tests check_9dd5f7b353fc_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第五十九条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_9dd5f7b353fc_59 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_9dd5f7b353fc_59 (e : Evidence) :
    applyRule check_9dd5f7b353fc_59 e = result check_9dd5f7b353fc_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dd5f7b353fc_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dd5f7b353fc_59.response = .yes :=
  triggered_iff check_9dd5f7b353fc_59 e
example : tests check_9dd5f7b353fc_59 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第二十八条（节选）　省人民政府一般应当在每年七月底以前，设区的市、自治州和县级人民政府一般应当在每年九月底以前，提请本级常务委员会审查和批准上一年度的本级决算草案，报告本年度上一阶段国民经济和社会发展计划、预算的执行情况、上一年度政府债务管理情况。
按条内指引核对完整前件与应办分支
-/
def check_c8f68368cb0a_28 : Rule :=
  ⟨"省人民政府一般应当在每年七月底以前", "设区的市、自治州和县级人民政府一般应当在每年九月底以前，提请本级常务委员会审查和批准上一年度的本级决算草案，报告本年度上一阶段国民经济和社会发展计划、预算的执行情况、上一年度政府债务管理情况", .duty⟩
theorem rule_c8f68368cb0a_28 (e : Evidence) :
    applyRule check_c8f68368cb0a_28 e = result check_c8f68368cb0a_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8f68368cb0a_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8f68368cb0a_28.response = .yes :=
  triggered_iff check_c8f68368cb0a_28 e
example : tests check_c8f68368cb0a_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第十条（节选）　具有教育教学能力和担任教学工作所必须的身体条件和健康状况，具备规定的学历或经国家教师资格考试合格，经认定合格的，可以取得教师资格。
按条内指引核对完整前件与可选分支
-/
def check_76e25cb8a3bc_10 : Rule :=
  ⟨"具有教育教学能力和担任教学工作所必须的身体条件和健康状况，具备规定的学历或经国家教师资格考试合格，经认定合格的", "可以取得教师资格", .option⟩
theorem rule_76e25cb8a3bc_10 (e : Evidence) :
    applyRule check_76e25cb8a3bc_10 e = result check_76e25cb8a3bc_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76e25cb8a3bc_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76e25cb8a3bc_10.response = .yes :=
  triggered_iff check_76e25cb8a3bc_10 e
example : tests check_76e25cb8a3bc_10 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省《中华人民共和国野生动物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba76e16f609ff
原文节选
第三十条（节选）　网络平台经营者知道或者应当知道平台存在非法野生动物交易行为的，应当立即采取删除、屏蔽、断开链接、终止交易和服务等必要措施，并按照有关部门要求提供相关数据和信息。
按条内指引核对完整前件与应办分支
-/
def check_03e2e02345c9_30 : Rule :=
  ⟨"网络平台经营者知道或者应当知道平台存在非法野生动物交易行为的", "应当立即采取删除、屏蔽、断开链接、终止交易和服务等必要措施，并按照有关部门要求提供相关数据和信息", .duty⟩
theorem rule_03e2e02345c9_30 (e : Evidence) :
    applyRule check_03e2e02345c9_30 e = result check_03e2e02345c9_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03e2e02345c9_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03e2e02345c9_30.response = .yes :=
  triggered_iff check_03e2e02345c9_30 e
example : tests check_03e2e02345c9_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第十三条（节选）　正式申报世界遗产的项目，由所在地市（州）人民政府向省人民政府提出申请，经省世界遗产评审委员会评审通过后，由省人民政府世界遗产主管部门组织专家论证、征求相关省级部门意见，提出审核建议，报省人民政府审查同意后，由省人民政府世界遗产主管部门向国务院世界遗产主管部门提出申请。
按条内指引核对完整前件与指定办理分支
-/
def check_bd567fc22f64_13 : Rule :=
  ⟨"正式申报世界遗产的项目，由所在地市（州）人民政府向省人民政府提出申请，经省世界遗产评审委员会评审通过后，由省人民政府世界遗产主管部门组织专家论证、征求相关省级部门意见，提出审核建议，报省人民政府审查同意后", "由省人民政府世界遗产主管部门向国务院世界遗产主管部门提出申请", .assignment⟩
theorem rule_bd567fc22f64_13 (e : Evidence) :
    applyRule check_bd567fc22f64_13 e = result check_bd567fc22f64_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd567fc22f64_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd567fc22f64_13.response = .yes :=
  triggered_iff check_bd567fc22f64_13 e
example : tests check_bd567fc22f64_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第十二条（节选）　人民调解委员会委员和人民调解员不能履行职责的，或者不正当履行职责损害国家利益、社会公共利益或者给他人利益造成严重后果的，或者违法违纪被追究责任的，由产生单位撤换或者解聘。
按条内指引核对完整前件与指定办理分支
-/
def check_93e482a949c5_12 : Rule :=
  ⟨"人民调解委员会委员和人民调解员不能履行职责的，或者不正当履行职责损害国家利益、社会公共利益或者给他人利益造成严重后果的，或者违法违纪被追究责任的", "由产生单位撤换或者解聘", .assignment⟩
theorem rule_93e482a949c5_12 (e : Evidence) :
    applyRule check_93e482a949c5_12 e = result check_93e482a949c5_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_93e482a949c5_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_93e482a949c5_12.response = .yes :=
  triggered_iff check_93e482a949c5_12 e
example : tests check_93e482a949c5_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第二十六条（节选）　当事人对依照本条例规定作出的行政处罚决定不服的，可依法申请行政复议或提起行政诉讼，当事人逾期不申请行政复议或不提起行政诉讼又不履行行政处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_1c5f20a953df_26 : Rule :=
  ⟨"当事人对依照本条例规定作出的行政处罚决定不服的，可依法申请行政复议或提起行政诉讼，当事人逾期不申请行政复议或不提起行政诉讼又不履行行政处罚决定的", "由作出处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_1c5f20a953df_26 (e : Evidence) :
    applyRule check_1c5f20a953df_26 e = result check_1c5f20a953df_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c5f20a953df_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c5f20a953df_26.response = .yes :=
  triggered_iff check_1c5f20a953df_26 e
example : tests check_1c5f20a953df_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第四十二条（节选）　房屋征收部门与被征收人在征收补偿方案确定的签约期限内达不成补偿协议的，或者被征收房屋所有权人无法明确的，由房屋征收部门报请作出房屋征收决定的市、县级人民政府依照本条例规定，按照征收补偿方案作出补偿决定，并在房屋征收范围内予以公告。
按条内指引核对完整前件与指定办理分支
-/
def check_22082081f069_42 : Rule :=
  ⟨"房屋征收部门与被征收人在征收补偿方案确定的签约期限内达不成补偿协议的，或者被征收房屋所有权人无法明确的", "由房屋征收部门报请作出房屋征收决定的市、县级人民政府依照本条例规定，按照征收补偿方案作出补偿决定，并在房屋征收范围内予以公告", .assignment⟩
theorem rule_22082081f069_42 (e : Evidence) :
    applyRule check_22082081f069_42 e = result check_22082081f069_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22082081f069_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22082081f069_42.response = .yes :=
  triggered_iff check_22082081f069_42 e
example : tests check_22082081f069_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第六条（节选）　人大街道工委举行会议时，根据需要可以通知街道办事处和相关国家机关派驻街道工作机构的负责人列席；
按条内指引核对完整前件与可选分支
-/
def check_ea068b789041_6 : Rule :=
  ⟨"人大街道工委举行会议时", "根据需要可以通知街道办事处和相关国家机关派驻街道工作机构的负责人列席", .option⟩
theorem rule_ea068b789041_6 (e : Evidence) :
    applyRule check_ea068b789041_6 e = result check_ea068b789041_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea068b789041_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea068b789041_6.response = .yes :=
  triggered_iff check_ea068b789041_6 e
example : tests check_ea068b789041_6 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914b8047f4
原文节选
第三十二条（节选）　审计机关在政府投资建设项目审计中发现应当追究相关领导干部和国有或者国有控股企业领导人员责任的，应当提出问责建议并移交有关部门处理。
按条内指引核对完整前件与应办分支
-/
def check_cf9894ad5548_32 : Rule :=
  ⟨"审计机关在政府投资建设项目审计中发现应当追究相关领导干部和国有或者国有控股企业领导人员责任的", "应当提出问责建议并移交有关部门处理", .duty⟩
theorem rule_cf9894ad5548_32 (e : Evidence) :
    applyRule check_cf9894ad5548_32 e = result check_cf9894ad5548_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cf9894ad5548_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cf9894ad5548_32.response = .yes :=
  triggered_iff check_cf9894ad5548_32 e
example : tests check_cf9894ad5548_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128824c2e3b5d
原文节选
第二十八条（节选）　殡仪馆、火葬场、殡葬服务站、社会公共墓地不得以营利为目的，其收费项目和标准应当按照国家和本省的有关规定执行。
按条内指引核对完整前件与应办分支
-/
def check_9ebfc8ee6000_28 : Rule :=
  ⟨"殡仪馆、火葬场、殡葬服务站、社会公共墓地不得以营利为目的", "其收费项目和标准应当按照国家和本省的有关规定执行", .duty⟩
theorem rule_9ebfc8ee6000_28 (e : Evidence) :
    applyRule check_9ebfc8ee6000_28 e = result check_9ebfc8ee6000_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ebfc8ee6000_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ebfc8ee6000_28.response = .yes :=
  triggered_iff check_9ebfc8ee6000_28 e
example : tests check_9ebfc8ee6000_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第三十七条（节选）　前款所列的活动完成后，建设、施工单位或者活动的组织者应当按照通航管理、航标管理规定和航务海事管理机构、航道管理机构的要求及时清理遗留物和恢复原状，并申请通航验收。
按条内指引核对完整前件与应办分支
-/
def check_034771c40f9d_37 : Rule :=
  ⟨"前款所列的活动完成后", "建设、施工单位或者活动的组织者应当按照通航管理、航标管理规定和航务海事管理机构、航道管理机构的要求及时清理遗留物和恢复原状，并申请通航验收", .duty⟩
theorem rule_034771c40f9d_37 (e : Evidence) :
    applyRule check_034771c40f9d_37 e = result check_034771c40f9d_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_034771c40f9d_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_034771c40f9d_37.response = .yes :=
  triggered_iff check_034771c40f9d_37 e
example : tests check_034771c40f9d_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第二十二条（节选）　有下列情形之一的，省人民政府生态环境主管部门应当会同有关部门约谈相关县级以上地方人民政府及其有关部门主要负责人，要求其采取措施及时整改。
按条内指引核对完整前件与应办分支
-/
def check_faf4e3e98b56_22 : Rule :=
  ⟨"有下列情形之一的", "省人民政府生态环境主管部门应当会同有关部门约谈相关县级以上地方人民政府及其有关部门主要负责人，要求其采取措施及时整改", .duty⟩
theorem rule_faf4e3e98b56_22 (e : Evidence) :
    applyRule check_faf4e3e98b56_22 e = result check_faf4e3e98b56_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_faf4e3e98b56_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_faf4e3e98b56_22.response = .yes :=
  triggered_iff check_faf4e3e98b56_22 e
example : tests check_faf4e3e98b56_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第三十二条（节选）　烟草专卖零售经营者因违法经营一年内被烟草专卖行政主管部门处罚两次以上的，或者拒绝、阻碍烟草专卖行政主管部门执法，经责令改正仍然拒绝、阻碍执法的，烟草专卖行政主管部门可以吊销烟草专卖零售许可证。
按条内指引核对完整前件与可选分支
-/
def check_faf0861f09f6_32 : Rule :=
  ⟨"烟草专卖零售经营者因违法经营一年内被烟草专卖行政主管部门处罚两次以上的，或者拒绝、阻碍烟草专卖行政主管部门执法，经责令改正仍然拒绝、阻碍执法的", "烟草专卖行政主管部门可以吊销烟草专卖零售许可证", .option⟩
theorem rule_faf0861f09f6_32 (e : Evidence) :
    applyRule check_faf0861f09f6_32 e = result check_faf0861f09f6_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_faf0861f09f6_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_faf0861f09f6_32.response = .yes :=
  triggered_iff check_faf0861f09f6_32 e
example : tests check_faf0861f09f6_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第三十六条（节选）　行政机关在履行职责过程中，对与行政管理活动有关的民事纠纷，依法可以由行政机关裁决的，可以根据当事人的申请，依照法定职权进行裁决。
按条内指引核对完整前件与可选分支
-/
def check_626c251a338b_36 : Rule :=
  ⟨"行政机关在履行职责过程中，对与行政管理活动有关的民事纠纷，依法可以由行政机关裁决的", "可以根据当事人的申请，依照法定职权进行裁决", .option⟩
theorem rule_626c251a338b_36 (e : Evidence) :
    applyRule check_626c251a338b_36 e = result check_626c251a338b_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_626c251a338b_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_626c251a338b_36.response = .yes :=
  triggered_iff check_626c251a338b_36 e
example : tests check_626c251a338b_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省群众义务消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
原文节选
第十七条（节选）　起火单位对起火没有责任的，或者确实无力负担的，以及火灾由住户引起的，由当地人民政府给予医疗、抚恤。
按条内指引核对完整前件与指定办理分支
-/
def check_98b3c83a6de2_17 : Rule :=
  ⟨"起火单位对起火没有责任的，或者确实无力负担的，以及火灾由住户引起的", "由当地人民政府给予医疗、抚恤", .assignment⟩
theorem rule_98b3c83a6de2_17 (e : Evidence) :
    applyRule check_98b3c83a6de2_17 e = result check_98b3c83a6de2_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98b3c83a6de2_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98b3c83a6de2_17.response = .yes :=
  triggered_iff check_98b3c83a6de2_17 e
example : tests check_98b3c83a6de2_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第八条（节选）　凡具有下列条件之一的，应当建立自然保护区。
按条内指引核对完整前件与应办分支
-/
def check_b90efb018fd0_8 : Rule :=
  ⟨"凡具有下列条件之一的", "应当建立自然保护区", .duty⟩
theorem rule_b90efb018fd0_8 (e : Evidence) :
    applyRule check_b90efb018fd0_8 e = result check_b90efb018fd0_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b90efb018fd0_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b90efb018fd0_8.response = .yes :=
  triggered_iff check_b90efb018fd0_8 e
example : tests check_b90efb018fd0_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
