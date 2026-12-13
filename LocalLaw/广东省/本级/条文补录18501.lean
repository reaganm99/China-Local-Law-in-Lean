import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十二条（节选）　场地或者设备的提供者不得纵容、庇护使用者生产、销售违反本条例第五条规定的产品，发现违法行为的，应当立即向主管部门或其他有关部门举报。
按条内指引核对完整前件与应办分支
-/
def check_8eac5d407c67_12 : Rule :=
  ⟨"场地或者设备的提供者不得纵容、庇护使用者生产、销售违反本条例第五条规定的产品，发现违法行为的", "应当立即向主管部门或其他有关部门举报", .duty⟩
theorem rule_8eac5d407c67_12 (e : Evidence) :
    applyRule check_8eac5d407c67_12 e = result check_8eac5d407c67_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8eac5d407c67_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8eac5d407c67_12.response = .yes :=
  triggered_iff check_8eac5d407c67_12 e
example : tests check_8eac5d407c67_12 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第三十五条（节选）　国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_716516e12e56_35 : Rule :=
  ⟨"国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_716516e12e56_35 (e : Evidence) :
    applyRule check_716516e12e56_35 e = result check_716516e12e56_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_716516e12e56_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_716516e12e56_35.response = .yes :=
  triggered_iff check_716516e12e56_35 e
example : tests check_716516e12e56_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288bac3f424c
原文节选
第二十四条（节选）　违反前款规定收费的，企业有权拒绝。
按条内指引核对完整前件与行权分支
-/
def check_ee848b5b04cf_24 : Rule :=
  ⟨"违反前款规定收费的", "企业有权拒绝", .right⟩
theorem rule_ee848b5b04cf_24 (e : Evidence) :
    applyRule check_ee848b5b04cf_24 e = result check_ee848b5b04cf_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee848b5b04cf_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee848b5b04cf_24.response = .yes :=
  triggered_iff check_ee848b5b04cf_24 e
example : tests check_ee848b5b04cf_24 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第三十条（节选）　县级以上各级人民政府卫生行政主管部门、环境保护行政主管部门或者其他有关部门有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；
按条内指引核对完整前件与指定办理分支
-/
def check_2ea226a6781a_30 : Rule :=
  ⟨"县级以上各级人民政府卫生行政主管部门、环境保护行政主管部门或者其他有关部门有下列行为之一的", "由本级人民政府或者上级人民政府有关部门责令改正，通报批评", .assignment⟩
theorem rule_2ea226a6781a_30 (e : Evidence) :
    applyRule check_2ea226a6781a_30 e = result check_2ea226a6781a_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ea226a6781a_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ea226a6781a_30.response = .yes :=
  triggered_iff check_2ea226a6781a_30 e
example : tests check_2ea226a6781a_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第三十五条（节选）　必须到现场或者鉴定材料所在地的，应当遵守法律、法规、规章和技术操作规范等相关规定。
按条内指引核对完整前件与应办分支
-/
def check_30a0141263f9_35 : Rule :=
  ⟨"必须到现场或者鉴定材料所在地的", "应当遵守法律、法规、规章和技术操作规范等相关规定", .duty⟩
theorem rule_30a0141263f9_35 (e : Evidence) :
    applyRule check_30a0141263f9_35 e = result check_30a0141263f9_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30a0141263f9_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30a0141263f9_35.response = .yes :=
  triggered_iff check_30a0141263f9_35 e
example : tests check_30a0141263f9_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国价格法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d06a042d
原文节选
第四十一条（节选）　县级以上人民政府价格主管部门及其工作人员不得将依法取得的资料或者了解的情况用于价格监督管理以外的任何其他目的，不得泄露当事人的商业秘密。
按条内指引核对完整前件与禁止分支
-/
def check_a286ee24b324_41 : Rule :=
  ⟨"县级以上人民政府价格主管部门及其工作人员不得将依法取得的资料或者了解的情况用于价格监督管理以外的任何其他目的", "不得泄露当事人的商业秘密", .ban⟩
theorem rule_a286ee24b324_41 (e : Evidence) :
    applyRule check_a286ee24b324_41 e = result check_a286ee24b324_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a286ee24b324_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a286ee24b324_41.response = .yes :=
  triggered_iff check_a286ee24b324_41 e
example : tests check_a286ee24b324_41 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第二十六条（节选）　当事人逾期不申请复议也不向人民法院起诉，又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行。
按条内指引核对完整前件与可选分支
-/
def check_0450a1482a92_26 : Rule :=
  ⟨"当事人逾期不申请复议也不向人民法院起诉，又不履行处罚决定的", "作出处罚决定的机关可以申请人民法院强制执行", .option⟩
theorem rule_0450a1482a92_26 (e : Evidence) :
    applyRule check_0450a1482a92_26 e = result check_0450a1482a92_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0450a1482a92_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0450a1482a92_26.response = .yes :=
  triggered_iff check_0450a1482a92_26 e
example : tests check_0450a1482a92_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696811f43a1e
原文节选
第二十六条（节选）　建设、交通、水利等行政主管部门有下列行为之一的，由其上级行政机关责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_7dc95508f848_26 : Rule :=
  ⟨"建设、交通、水利等行政主管部门有下列行为之一的", "由其上级行政机关责令改正", .assignment⟩
theorem rule_7dc95508f848_26 (e : Evidence) :
    applyRule check_7dc95508f848_26 e = result check_7dc95508f848_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7dc95508f848_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7dc95508f848_26.response = .yes :=
  triggered_iff check_7dc95508f848_26 e
example : tests check_7dc95508f848_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省征兵工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd21d108c6829
原文节选
第二十九条（节选）　本规定第二十四条、第二十五条、第二十六条、第二十七条规定的处罚，由县级以上人民政府兵役机关会同有关部门查明事实，经同级人民政府作出处罚决定后，由县级以上人民政府兵役机关、发展改革、公安、卫生健康、教育、人力资源社会保障等主管部门按照职责分工具体执行。
按条内指引核对完整前件与指定办理分支
-/
def check_6d95c28e5955_29 : Rule :=
  ⟨"本规定第二十四条、第二十五条、第二十六条、第二十七条规定的处罚，由县级以上人民政府兵役机关会同有关部门查明事实，经同级人民政府作出处罚决定后", "由县级以上人民政府兵役机关、发展改革、公安、卫生健康、教育、人力资源社会保障等主管部门按照职责分工具体执行", .assignment⟩
theorem rule_6d95c28e5955_29 (e : Evidence) :
    applyRule check_6d95c28e5955_29 e = result check_6d95c28e5955_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d95c28e5955_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d95c28e5955_29.response = .yes :=
  triggered_iff check_6d95c28e5955_29 e
example : tests check_6d95c28e5955_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第三十四条（节选）　另行选举时，根据前一次投票时得票多少的顺序，按照本办法第二十一条规定的差额数，从未获当选者中确定候选人。
按条内指引核对完整前件与适用依据分支
-/
def check_d7af62f10d57_34 : Rule :=
  ⟨"另行选举时", "根据前一次投票时得票多少的顺序，按照本办法第二十一条规定的差额数，从未获当选者中确定候选人", .referral⟩
theorem rule_d7af62f10d57_34 (e : Evidence) :
    applyRule check_d7af62f10d57_34 e = result check_d7af62f10d57_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d7af62f10d57_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d7af62f10d57_34.response = .yes :=
  triggered_iff check_d7af62f10d57_34 e
example : tests check_d7af62f10d57_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四十七条（节选）　林权争议调处期间有下列情形之一的，调处机构可以报本级人民政府批准，终止调处。
按条内指引核对完整前件与可选分支
-/
def check_49b213a3db02_47 : Rule :=
  ⟨"林权争议调处期间有下列情形之一的", "调处机构可以报本级人民政府批准，终止调处", .option⟩
theorem rule_49b213a3db02_47 (e : Evidence) :
    applyRule check_49b213a3db02_47 e = result check_49b213a3db02_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49b213a3db02_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49b213a3db02_47.response = .yes :=
  triggered_iff check_49b213a3db02_47 e
example : tests check_49b213a3db02_47 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第四十六条（节选）　渔业行政主管部门和渔政监督管理机构及其工作人员有下列行为之一的，按照国家有关规定给予行政处分；
按条内指引核对完整前件与适用依据分支
-/
def check_47305c5ca850_46 : Rule :=
  ⟨"渔业行政主管部门和渔政监督管理机构及其工作人员有下列行为之一的", "按照国家有关规定给予行政处分", .referral⟩
theorem rule_47305c5ca850_46 (e : Evidence) :
    applyRule check_47305c5ca850_46 e = result check_47305c5ca850_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_47305c5ca850_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_47305c5ca850_46.response = .yes :=
  triggered_iff check_47305c5ca850_46 e
example : tests check_47305c5ca850_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第十条（节选）　从事特种设备活动依法应当取得许可的，未依法取得许可不得从事特种设备活动。
按条内指引核对完整前件与禁止分支
-/
def check_ecbb29321be5_10 : Rule :=
  ⟨"从事特种设备活动依法应当取得许可的", "未依法取得许可不得从事特种设备活动", .ban⟩
theorem rule_ecbb29321be5_10 (e : Evidence) :
    applyRule check_ecbb29321be5_10 e = result check_ecbb29321be5_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ecbb29321be5_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ecbb29321be5_10.response = .yes :=
  triggered_iff check_ecbb29321be5_10 e
example : tests check_ecbb29321be5_10 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省社会力量参与救灾促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224b796403b1
原文节选
第三十一条（节选）　单位或者个人违反本条例规定，有下列情形之一的，由县级以上人民政府及其有关部门责令改正，依法给予行政处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_2602c837660d_31 : Rule :=
  ⟨"单位或者个人违反本条例规定，有下列情形之一的", "由县级以上人民政府及其有关部门责令改正，依法给予行政处罚", .assignment⟩
theorem rule_2602c837660d_31 (e : Evidence) :
    applyRule check_2602c837660d_31 e = result check_2602c837660d_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2602c837660d_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2602c837660d_31.response = .yes :=
  triggered_iff check_2602c837660d_31 e
example : tests check_2602c837660d_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广东省租赁房屋治安管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48e080a071ec
原文节选
第十七条（节选）　以小时、日计算租期的租赁房屋，接受未成年人入住时，应当询问并记录未成年人父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并加强安全巡查，发现有违法犯罪嫌疑的，应当立即报告公安机关，及时联系未成年人的父母或者其他监护人，并采取必要的安全保护措施。
按条内指引核对完整前件与应办分支
-/
def check_d6857baa7519_17 : Rule :=
  ⟨"以小时、日计算租期的租赁房屋，接受未成年人入住时，应当询问并记录未成年人父母或者其他监护人的联系方式、入住人员的身份关系等有关情况，并加强安全巡查，发现有违法犯罪嫌疑的", "应当立即报告公安机关，及时联系未成年人的父母或者其他监护人，并采取必要的安全保护措施", .duty⟩
theorem rule_d6857baa7519_17 (e : Evidence) :
    applyRule check_d6857baa7519_17 e = result check_d6857baa7519_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d6857baa7519_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d6857baa7519_17.response = .yes :=
  triggered_iff check_d6857baa7519_17 e
example : tests check_d6857baa7519_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二十三条（节选）　其中提供资金、设备的条件优惠，或者转让的技术先进，需要给予更多减征、免征优惠待遇的，由管委会审核，报市政府批准。
按条内指引核对完整前件与指定办理分支
-/
def check_9c7d64412b9d_23 : Rule :=
  ⟨"其中提供资金、设备的条件优惠，或者转让的技术先进，需要给予更多减征、免征优惠待遇的", "由管委会审核，报市政府批准", .assignment⟩
theorem rule_9c7d64412b9d_23 (e : Evidence) :
    applyRule check_9c7d64412b9d_23 e = result check_9c7d64412b9d_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c7d64412b9d_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c7d64412b9d_23.response = .yes :=
  triggered_iff check_9c7d64412b9d_23 e
example : tests check_9c7d64412b9d_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
