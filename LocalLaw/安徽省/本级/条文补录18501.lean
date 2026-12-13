import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第三十二条（节选）　省人民检察院副检察长、检察委员会委员和检察员等，换届后职务未变动的，不再重新任命。
按条内指引核对完整前件与排除分支
-/
def check_71f958398023_32 : Rule :=
  ⟨"省人民检察院副检察长、检察委员会委员和检察员等，换届后职务未变动的", "不再重新任命", .exclusion⟩
theorem rule_71f958398023_32 (e : Evidence) :
    applyRule check_71f958398023_32 e = result check_71f958398023_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_71f958398023_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_71f958398023_32.response = .yes :=
  triggered_iff check_71f958398023_32 e
example : tests check_71f958398023_32 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187efef432c0670
原文节选
第二十五条（节选）　县级以上人民政府市场监督管理部门工作人员不得将依法取得的资料或者了解的情况用于依法进行价格监督检查以外的任何其他目的，不得泄露当事人的商业秘密。
按条内指引核对完整前件与禁止分支
-/
def check_5ab207dc2548_25 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门工作人员不得将依法取得的资料或者了解的情况用于依法进行价格监督检查以外的任何其他目的", "不得泄露当事人的商业秘密", .ban⟩
theorem rule_5ab207dc2548_25 (e : Evidence) :
    applyRule check_5ab207dc2548_25 e = result check_5ab207dc2548_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ab207dc2548_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ab207dc2548_25.response = .yes :=
  triggered_iff check_5ab207dc2548_25 e
example : tests check_5ab207dc2548_25 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第十三条（节选）　应当审定的农作物品种未经审定的，不得发布广告、推广、销售。
按条内指引核对完整前件与禁止分支
-/
def check_13d312b14424_13 : Rule :=
  ⟨"应当审定的农作物品种未经审定的", "不得发布广告、推广、销售", .ban⟩
theorem rule_13d312b14424_13 (e : Evidence) :
    applyRule check_13d312b14424_13 e = result check_13d312b14424_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13d312b14424_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13d312b14424_13.response = .yes :=
  triggered_iff check_13d312b14424_13 e
example : tests check_13d312b14424_13 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第五十一条（节选）　矿山和锅炉压力容器安全管理除适用本条例外，法律、法规另有规定的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_4c8391f57392_51 : Rule :=
  ⟨"矿山和锅炉压力容器安全管理除适用本条例外，法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_4c8391f57392_51 (e : Evidence) :
    applyRule check_4c8391f57392_51 e = result check_4c8391f57392_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c8391f57392_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c8391f57392_51.response = .yes :=
  triggered_iff check_4c8391f57392_51 e
example : tests check_4c8391f57392_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省各级人民代表大会及其常务委员会执行地方组织法的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4307b92d9d
原文节选
第十二条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_9f16616b1ed6_12 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_9f16616b1ed6_12 (e : Evidence) :
    applyRule check_9f16616b1ed6_12 e = result check_9f16616b1ed6_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f16616b1ed6_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f16616b1ed6_12.response = .yes :=
  triggered_iff check_9f16616b1ed6_12 e
example : tests check_9f16616b1ed6_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第五十七条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_8238333422ae_57 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_8238333422ae_57 (e : Evidence) :
    applyRule check_8238333422ae_57 e = result check_8238333422ae_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8238333422ae_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8238333422ae_57.response = .yes :=
  triggered_iff check_8238333422ae_57 e
example : tests check_8238333422ae_57 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190818aa4d01d3a
原文节选
第三十七条（节选）　物业服务企业等管理单位在为装修人办理房屋装饰装修登记手续时，要告知装饰装修禁止行为和临时用电、动火作业等安全注意事项，加强现场巡查检查，发现违法行为的，应当及时制止，并报告乡镇人民政府、街道办事处或者有关部门。
按条内指引核对完整前件与应办分支
-/
def check_685a58746ce8_37 : Rule :=
  ⟨"物业服务企业等管理单位在为装修人办理房屋装饰装修登记手续时，要告知装饰装修禁止行为和临时用电、动火作业等安全注意事项，加强现场巡查检查，发现违法行为的", "应当及时制止，并报告乡镇人民政府、街道办事处或者有关部门", .duty⟩
theorem rule_685a58746ce8_37 (e : Evidence) :
    applyRule check_685a58746ce8_37 e = result check_685a58746ce8_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_685a58746ce8_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_685a58746ce8_37.response = .yes :=
  triggered_iff check_685a58746ce8_37 e
example : tests check_685a58746ce8_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第七条（节选）　依法必须进行招标的项目，全部使用国有资金或者国有资金占控股或者主导地位的，应当公开招标。
按条内指引核对完整前件与应办分支
-/
def check_a387c888d0f2_7 : Rule :=
  ⟨"依法必须进行招标的项目，全部使用国有资金或者国有资金占控股或者主导地位的", "应当公开招标", .duty⟩
theorem rule_a387c888d0f2_7 (e : Evidence) :
    applyRule check_a387c888d0f2_7 e = result check_a387c888d0f2_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a387c888d0f2_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a387c888d0f2_7.response = .yes :=
  triggered_iff check_a387c888d0f2_7 e
example : tests check_a387c888d0f2_7 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第十八条（节选）　调离的，不再享受。
按条内指引核对完整前件与排除分支
-/
def check_1c27c6e89571_18 : Rule :=
  ⟨"调离的", "不再享受", .exclusion⟩
theorem rule_1c27c6e89571_18 (e : Evidence) :
    applyRule check_1c27c6e89571_18 e = result check_1c27c6e89571_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c27c6e89571_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c27c6e89571_18.response = .yes :=
  triggered_iff check_1c27c6e89571_18 e
example : tests check_1c27c6e89571_18 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第四十二条（节选）　水行政主管部门或者其他有关部门以及水工程管理单位及其工作人员，有下列情形之一的，由有关部门对负有责任的主管人员和直接责任人员予以处分；
按条内指引核对完整前件与指定办理分支
-/
def check_d947b7882b46_42 : Rule :=
  ⟨"水行政主管部门或者其他有关部门以及水工程管理单位及其工作人员，有下列情形之一的", "由有关部门对负有责任的主管人员和直接责任人员予以处分", .assignment⟩
theorem rule_d947b7882b46_42 (e : Evidence) :
    applyRule check_d947b7882b46_42 e = result check_d947b7882b46_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d947b7882b46_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d947b7882b46_42.response = .yes :=
  triggered_iff check_d947b7882b46_42 e
example : tests check_d947b7882b46_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第三十五条（节选）　劳动行政主管部门的矿山安全监督人员有权进入矿山企业，检查安全状况，发现有危及职工安全的紧急险情时，有权要求矿山企业立即处理。
按条内指引核对完整前件与行权分支
-/
def check_f641ea2e23fc_35 : Rule :=
  ⟨"劳动行政主管部门的矿山安全监督人员有权进入矿山企业，检查安全状况，发现有危及职工安全的紧急险情时", "有权要求矿山企业立即处理", .right⟩
theorem rule_f641ea2e23fc_35 (e : Evidence) :
    applyRule check_f641ea2e23fc_35 e = result check_f641ea2e23fc_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f641ea2e23fc_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f641ea2e23fc_35.response = .yes :=
  triggered_iff check_f641ea2e23fc_35 e
example : tests check_f641ea2e23fc_35 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四十六条（节选）　矿山企业及其主管部门的主管人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分，构成犯罪的，由司法机关依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_f641ea2e23fc_46 : Rule :=
  ⟨"矿山企业及其主管部门的主管人员有下列行为之一的，由其所在单位或者上级主管部门给予行政处分，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_f641ea2e23fc_46 (e : Evidence) :
    applyRule check_f641ea2e23fc_46 e = result check_f641ea2e23fc_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f641ea2e23fc_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f641ea2e23fc_46.response = .yes :=
  triggered_iff check_f641ea2e23fc_46 e
example : tests check_f641ea2e23fc_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四十七条（节选）　矿山企业的作业人员有下列行为之一的，由其所在单位或者有关主管部门给予行政处分，构成犯罪的，由司法机关依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_f641ea2e23fc_47 : Rule :=
  ⟨"矿山企业的作业人员有下列行为之一的，由其所在单位或者有关主管部门给予行政处分，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_f641ea2e23fc_47 (e : Evidence) :
    applyRule check_f641ea2e23fc_47 e = result check_f641ea2e23fc_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f641ea2e23fc_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f641ea2e23fc_47.response = .yes :=
  triggered_iff check_f641ea2e23fc_47 e
example : tests check_f641ea2e23fc_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第四十八条（节选）　矿山安全监督人员玩忽职守、滥用监督职权有下列行为之一的，由其所在单位或者上级主管部门给予行政处分，构成犯罪的，由司法机关依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_f641ea2e23fc_48 : Rule :=
  ⟨"矿山安全监督人员玩忽职守、滥用监督职权有下列行为之一的，由其所在单位或者上级主管部门给予行政处分，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_f641ea2e23fc_48 (e : Evidence) :
    applyRule check_f641ea2e23fc_48 e = result check_f641ea2e23fc_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f641ea2e23fc_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f641ea2e23fc_48.response = .yes :=
  triggered_iff check_f641ea2e23fc_48 e
example : tests check_f641ea2e23fc_48 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十四条（节选）　有扶养能力的一方不履行扶养义务时，需要扶养的一方有权要求对方履行扶养义务。
按条内指引核对完整前件与行权分支
-/
def check_c7d8836680aa_14 : Rule :=
  ⟨"有扶养能力的一方不履行扶养义务时", "需要扶养的一方有权要求对方履行扶养义务", .right⟩
theorem rule_c7d8836680aa_14 (e : Evidence) :
    applyRule check_c7d8836680aa_14 e = result check_c7d8836680aa_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7d8836680aa_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7d8836680aa_14.response = .yes :=
  triggered_iff check_c7d8836680aa_14 e
example : tests check_c7d8836680aa_14 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十四条（节选）　对下级地质矿产主管部门应当给予探矿权人、采矿权人行政处罚而不给予行政处罚的，有权责令改正或者直接给予行政处罚。
按条内指引核对完整前件与行权分支
-/
def check_a5e857bb1b65_44 : Rule :=
  ⟨"对下级地质矿产主管部门应当给予探矿权人、采矿权人行政处罚而不给予行政处罚的", "有权责令改正或者直接给予行政处罚", .right⟩
theorem rule_a5e857bb1b65_44 (e : Evidence) :
    applyRule check_a5e857bb1b65_44 e = result check_a5e857bb1b65_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a5e857bb1b65_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a5e857bb1b65_44.response = .yes :=
  triggered_iff check_a5e857bb1b65_44 e
example : tests check_a5e857bb1b65_44 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843dbfceb63008
原文节选
第八条（节选）　街道人大工委举行会议时，根据需要可以通知街道办事处和有关工作机构的负责人列席；
按条内指引核对完整前件与可选分支
-/
def check_ec58fb61238f_8 : Rule :=
  ⟨"街道人大工委举行会议时", "根据需要可以通知街道办事处和有关工作机构的负责人列席", .option⟩
theorem rule_ec58fb61238f_8 (e : Evidence) :
    applyRule check_ec58fb61238f_8 e = result check_ec58fb61238f_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ec58fb61238f_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ec58fb61238f_8.response = .yes :=
  triggered_iff check_ec58fb61238f_8 e
example : tests check_ec58fb61238f_8 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第三十六条（节选）　现场计量交易的商品，应当明示计量器具操作过程和计量器具显示值，对方有异议的，应当重新操作并显示其示值。
按条内指引核对完整前件与应办分支
-/
def check_e8ba5ef856ed_36 : Rule :=
  ⟨"现场计量交易的商品，应当明示计量器具操作过程和计量器具显示值，对方有异议的", "应当重新操作并显示其示值", .duty⟩
theorem rule_e8ba5ef856ed_36 (e : Evidence) :
    applyRule check_e8ba5ef856ed_36 e = result check_e8ba5ef856ed_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e8ba5ef856ed_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e8ba5ef856ed_36.response = .yes :=
  triggered_iff check_e8ba5ef856ed_36 e
example : tests check_e8ba5ef856ed_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
