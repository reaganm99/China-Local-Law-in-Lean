import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第二十二条（节选）　违反本条例规定，造成保护区污染或者生态破坏的，由生态环境主管部门依法进行查处；
分句明示条件·完整前件与指定办理分支
-/
def check_812a4f9f750c_22 : Rule :=
  ⟨"违反本条例规定，造成保护区污染或者生态破坏的", "由生态环境主管部门依法进行查处", .assignment⟩
theorem rule_812a4f9f750c_22 (e : Evidence) :
    applyRule check_812a4f9f750c_22 e = result check_812a4f9f750c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_812a4f9f750c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_812a4f9f750c_22.response = .yes :=
  triggered_iff check_812a4f9f750c_22 e
example : tests check_812a4f9f750c_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林向海国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685012e3ba0cba
原文节选
第二十三条（节选）　当事人对保护局行政处罚决定不服的，可依法申请复议或者提请诉讼。
分句明示条件·完整前件与可选分支
-/
def check_a52e78b2d8da_23 : Rule :=
  ⟨"当事人对保护局行政处罚决定不服的", "可依法申请复议或者提请诉讼", .option⟩
theorem rule_a52e78b2d8da_23 (e : Evidence) :
    applyRule check_a52e78b2d8da_23 e = result check_a52e78b2d8da_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a52e78b2d8da_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a52e78b2d8da_23.response = .yes :=
  triggered_iff check_a52e78b2d8da_23 e
example : tests check_a52e78b2d8da_23 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第五十八条（节选）　食品、保健食品、药品、日化产品等相关法律、行政法规对人参及其产品有规定的，依照其规定进行处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_2e4d9cf7473b_58 : Rule :=
  ⟨"食品、保健食品、药品、日化产品等相关法律、行政法规对人参及其产品有规定的", "依照其规定进行处罚", .referral⟩
theorem rule_2e4d9cf7473b_58 (e : Evidence) :
    applyRule check_2e4d9cf7473b_58 e = result check_2e4d9cf7473b_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e4d9cf7473b_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e4d9cf7473b_58.response = .yes :=
  triggered_iff check_2e4d9cf7473b_58 e
example : tests check_2e4d9cf7473b_58 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第四十条（节选）　对经公证赋予强制执行效力的债权文书，债务人不履行或者履行不适当的，债权人可以依法向有管辖权的人民法院申请执行。
分句明示条件·完整前件与可选分支
-/
def check_250f28f7f8c9_40 : Rule :=
  ⟨"对经公证赋予强制执行效力的债权文书，债务人不履行或者履行不适当的", "债权人可以依法向有管辖权的人民法院申请执行", .option⟩
theorem rule_250f28f7f8c9_40 (e : Evidence) :
    applyRule check_250f28f7f8c9_40 e = result check_250f28f7f8c9_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_250f28f7f8c9_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_250f28f7f8c9_40.response = .yes :=
  triggered_iff check_250f28f7f8c9_40 e
example : tests check_250f28f7f8c9_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第四十一条（节选）　法律、行政法规规定未经公证的事项不具有法律效力的，依照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_250f28f7f8c9_41 : Rule :=
  ⟨"法律、行政法规规定未经公证的事项不具有法律效力的", "依照其规定", .referral⟩
theorem rule_250f28f7f8c9_41 (e : Evidence) :
    applyRule check_250f28f7f8c9_41 e = result check_250f28f7f8c9_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_250f28f7f8c9_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_250f28f7f8c9_41.response = .yes :=
  triggered_iff check_250f28f7f8c9_41 e
example : tests check_250f28f7f8c9_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第二十五条（节选）　引种备案品种有在使用过程中出现不可克服严重缺陷、种性严重退化或者失去生产利用价值、造成重大经济损失、原审定机关已经撤销品种审定、引种者自愿撤销备案等情形之一的，由省人民政府农业农村主管部门撤销引种备案，并发布公告，停止发布广告、推广、销售。
分句明示条件·完整前件与指定办理分支
-/
def check_77ac511e913e_25 : Rule :=
  ⟨"引种备案品种有在使用过程中出现不可克服严重缺陷、种性严重退化或者失去生产利用价值、造成重大经济损失、原审定机关已经撤销品种审定、引种者自愿撤销备案等情形之一的", "由省人民政府农业农村主管部门撤销引种备案，并发布公告，停止发布广告、推广、销售", .assignment⟩
theorem rule_77ac511e913e_25 (e : Evidence) :
    applyRule check_77ac511e913e_25 e = result check_77ac511e913e_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77ac511e913e_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77ac511e913e_25.response = .yes :=
  triggered_iff check_77ac511e913e_25 e
example : tests check_77ac511e913e_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四十六条（节选）　当事人对行政处罚决定不服的，可依法申请复议或提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_0499cfb75e65_46 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请复议或提起诉讼", .option⟩
theorem rule_0499cfb75e65_46 (e : Evidence) :
    applyRule check_0499cfb75e65_46 e = result check_0499cfb75e65_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0499cfb75e65_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0499cfb75e65_46.response = .yes :=
  triggered_iff check_0499cfb75e65_46 e
example : tests check_0499cfb75e65_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第五十二条（节选）　事业单位与实行聘用制的工作人员订立、履行、变更、解除或者终止劳动合同，法律、行政法规或者国务院另有规定的，依照其规定；
分句明示条件·完整前件与适用依据分支
-/
def check_3d8c3a79e706_52 : Rule :=
  ⟨"事业单位与实行聘用制的工作人员订立、履行、变更、解除或者终止劳动合同，法律、行政法规或者国务院另有规定的", "依照其规定", .referral⟩
theorem rule_3d8c3a79e706_52 (e : Evidence) :
    applyRule check_3d8c3a79e706_52 e = result check_3d8c3a79e706_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d8c3a79e706_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d8c3a79e706_52.response = .yes :=
  triggered_iff check_3d8c3a79e706_52 e
example : tests check_3d8c3a79e706_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第三十二条（节选）　确因保护需要，无法按照标准和规范设置的，由城市、县人民政府保护主管部门会同应急管理等相关部门制定符合同等安全保障要求的替代方案。
分句明示条件·完整前件与指定办理分支
-/
def check_cb72b751a051_32 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的", "由城市、县人民政府保护主管部门会同应急管理等相关部门制定符合同等安全保障要求的替代方案", .assignment⟩
theorem rule_cb72b751a051_32 (e : Evidence) :
    applyRule check_cb72b751a051_32 e = result check_cb72b751a051_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb72b751a051_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb72b751a051_32.response = .yes :=
  triggered_iff check_cb72b751a051_32 e
example : tests check_cb72b751a051_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第三十八条（节选）　备案审查工作机构、相关专工委经审查，认为规范性文件不存在本条例第二十四条规定情形，但是存在可能造成理解歧义、执行不当等问题的，可以由备案审查工作机构向制定机关提出有关意见建议。
分句明示条件·完整前件与可选分支
-/
def check_cb0b626188a9_38 : Rule :=
  ⟨"备案审查工作机构、相关专工委经审查，认为规范性文件不存在本条例第二十四条规定情形，但是存在可能造成理解歧义、执行不当等问题的", "可以由备案审查工作机构向制定机关提出有关意见建议", .option⟩
theorem rule_cb0b626188a9_38 (e : Evidence) :
    applyRule check_cb0b626188a9_38 e = result check_cb0b626188a9_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb0b626188a9_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb0b626188a9_38.response = .yes :=
  triggered_iff check_cb0b626188a9_38 e
example : tests check_cb0b626188a9_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十五条（节选）　常委会组成人员对备案审查工作情况提出审议意见的，由备案审查工作机构及时汇总整理，经人大常委会主任会议通过，连同备案审查工作报告以及审查发现的问题，一并交由有关制定机关研究处理。
分句明示条件·完整前件与指定办理分支
-/
def check_cb0b626188a9_45 : Rule :=
  ⟨"常委会组成人员对备案审查工作情况提出审议意见的", "由备案审查工作机构及时汇总整理，经人大常委会主任会议通过，连同备案审查工作报告以及审查发现的问题，一并交由有关制定机关研究处理", .assignment⟩
theorem rule_cb0b626188a9_45 (e : Evidence) :
    applyRule check_cb0b626188a9_45 e = result check_cb0b626188a9_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb0b626188a9_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb0b626188a9_45.response = .yes :=
  triggered_iff check_cb0b626188a9_45 e
example : tests check_cb0b626188a9_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第六十一条（节选）　发布征收土地公告并依法足额支付征地补偿费用后，被征收土地所有权人、使用权人在规定或者约定的期限内拒不交出土地的，由县级以上人民政府责令交出土地；
分句明示条件·完整前件与指定办理分支
-/
def check_818527fe48c0_61 : Rule :=
  ⟨"发布征收土地公告并依法足额支付征地补偿费用后，被征收土地所有权人、使用权人在规定或者约定的期限内拒不交出土地的", "由县级以上人民政府责令交出土地", .assignment⟩
theorem rule_818527fe48c0_61 (e : Evidence) :
    applyRule check_818527fe48c0_61 e = result check_818527fe48c0_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_818527fe48c0_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_818527fe48c0_61.response = .yes :=
  triggered_iff check_818527fe48c0_61 e
example : tests check_818527fe48c0_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第三十四条（节选）　热经营企业违反本条例第十九条规定情形之一的，县级以上人民政府城市供热主管部门应当责令改正；
分句明示条件·完整前件与应办分支
-/
def check_1e8b5130c80e_34 : Rule :=
  ⟨"热经营企业违反本条例第十九条规定情形之一的", "县级以上人民政府城市供热主管部门应当责令改正", .duty⟩
theorem rule_1e8b5130c80e_34 (e : Evidence) :
    applyRule check_1e8b5130c80e_34 e = result check_1e8b5130c80e_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e8b5130c80e_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e8b5130c80e_34.response = .yes :=
  triggered_iff check_1e8b5130c80e_34 e
example : tests check_1e8b5130c80e_34 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dc725930b01fc
原文节选
第三十七条（节选）　热经营企业在定期考核中，存在供热质量不达标，用户投诉量大，对存在问题长期不予解决，严重影响公共利益情形的，由县级以上人民政府城市供热主管部门责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_1e8b5130c80e_37 : Rule :=
  ⟨"热经营企业在定期考核中，存在供热质量不达标，用户投诉量大，对存在问题长期不予解决，严重影响公共利益情形的", "由县级以上人民政府城市供热主管部门责令限期改正", .assignment⟩
theorem rule_1e8b5130c80e_37 (e : Evidence) :
    applyRule check_1e8b5130c80e_37 e = result check_1e8b5130c80e_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e8b5130c80e_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e8b5130c80e_37.response = .yes :=
  triggered_iff check_1e8b5130c80e_37 e
example : tests check_1e8b5130c80e_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十八条（节选）　当事人对行政处罚不服的，可以依据《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》，申请复议或者提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_d713a09afa9a_28 : Rule :=
  ⟨"当事人对行政处罚不服的", "可以依据《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》，申请复议或者提起诉讼", .option⟩
theorem rule_d713a09afa9a_28 (e : Evidence) :
    applyRule check_d713a09afa9a_28 e = result check_d713a09afa9a_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d713a09afa9a_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d713a09afa9a_28.response = .yes :=
  triggered_iff check_d713a09afa9a_28 e
example : tests check_d713a09afa9a_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十九条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_8c311be551e7_59 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_8c311be551e7_59 (e : Evidence) :
    applyRule check_8c311be551e7_59 e = result check_8c311be551e7_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c311be551e7_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c311be551e7_59.response = .yes :=
  triggered_iff check_8c311be551e7_59 e
example : tests check_8c311be551e7_59 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十四条（节选）　归侨、侨眷出国留学，学成后要求来本省工作的，由有关教育主管部门或者人事部门协助联系工作单位；
分句明示条件·完整前件与指定办理分支
-/
def check_76896c41a232_24 : Rule :=
  ⟨"归侨、侨眷出国留学，学成后要求来本省工作的", "由有关教育主管部门或者人事部门协助联系工作单位", .assignment⟩
theorem rule_76896c41a232_24 (e : Evidence) :
    applyRule check_76896c41a232_24 e = result check_76896c41a232_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76896c41a232_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76896c41a232_24.response = .yes :=
  triggered_iff check_76896c41a232_24 e
example : tests check_76896c41a232_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第十四条（节选）　零星分散的，可由农民承包经营，也可作价划归农民作为自留山。
分句明示条件·完整前件与可选分支
-/
def check_686679d1da66_14 : Rule :=
  ⟨"零星分散的", "可由农民承包经营，也可作价划归农民作为自留山", .option⟩
theorem rule_686679d1da66_14 (e : Evidence) :
    applyRule check_686679d1da66_14 e = result check_686679d1da66_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_686679d1da66_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_686679d1da66_14.response = .yes :=
  triggered_iff check_686679d1da66_14 e
example : tests check_686679d1da66_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第二十七条（节选）　在机场电磁环境保护区域内设置、使用非民用航空无线电台（站）的，省无线电管理机构应当在征求地区民航管理机构、机场管理机构的意见后，按照国家和省无线电管理的有关规定审批。
分句明示条件·完整前件与应办分支
-/
def check_91b31d7a41ce_27 : Rule :=
  ⟨"在机场电磁环境保护区域内设置、使用非民用航空无线电台（站）的", "省无线电管理机构应当在征求地区民航管理机构、机场管理机构的意见后，按照国家和省无线电管理的有关规定审批", .duty⟩
theorem rule_91b31d7a41ce_27 (e : Evidence) :
    applyRule check_91b31d7a41ce_27 e = result check_91b31d7a41ce_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91b31d7a41ce_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91b31d7a41ce_27.response = .yes :=
  triggered_iff check_91b31d7a41ce_27 e
example : tests check_91b31d7a41ce_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第三十一条（节选）　挤占、干扰依法设立的气象无线电台（站）、频率的，依照无线电管理相关法律法规的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_0821c50c221d_31 : Rule :=
  ⟨"挤占、干扰依法设立的气象无线电台（站）、频率的", "依照无线电管理相关法律法规的规定予以处罚", .referral⟩
theorem rule_0821c50c221d_31 (e : Evidence) :
    applyRule check_0821c50c221d_31 e = result check_0821c50c221d_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0821c50c221d_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0821c50c221d_31.response = .yes :=
  triggered_iff check_0821c50c221d_31 e
example : tests check_0821c50c221d_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省流动人口计划生育工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2b0c911fa
原文节选
第十三条（节选）　已婚育龄流动人口的节育手术费，有用工单位的，由用工单位负担；
分句明示条件·完整前件与指定办理分支
-/
def check_8531d98ee642_13 : Rule :=
  ⟨"已婚育龄流动人口的节育手术费，有用工单位的", "由用工单位负担", .assignment⟩
theorem rule_8531d98ee642_13 (e : Evidence) :
    applyRule check_8531d98ee642_13 e = result check_8531d98ee642_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8531d98ee642_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8531d98ee642_13.response = .yes :=
  triggered_iff check_8531d98ee642_13 e
example : tests check_8531d98ee642_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第三十六条（节选）　有保价约定的，按照约定赔偿。
分句明示条件·完整前件与适用依据分支
-/
def check_e9cd50e8c94a_36 : Rule :=
  ⟨"有保价约定的", "按照约定赔偿", .referral⟩
theorem rule_e9cd50e8c94a_36 (e : Evidence) :
    applyRule check_e9cd50e8c94a_36 e = result check_e9cd50e8c94a_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9cd50e8c94a_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9cd50e8c94a_36.response = .yes :=
  triggered_iff check_e9cd50e8c94a_36 e
example : tests check_e9cd50e8c94a_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第六十七条（节选）　责令停止施工、停止使用、停产停业或者采取临时查封措施，对经济和社会生活影响较大的，由公安机关消防机构、公安派出所提出意见，并由公安机关报请本级人民政府依法决定。
分句明示条件·完整前件与指定办理分支
-/
def check_25a3e998ed82_67 : Rule :=
  ⟨"责令停止施工、停止使用、停产停业或者采取临时查封措施，对经济和社会生活影响较大的", "由公安机关消防机构、公安派出所提出意见，并由公安机关报请本级人民政府依法决定", .assignment⟩
theorem rule_25a3e998ed82_67 (e : Evidence) :
    applyRule check_25a3e998ed82_67 e = result check_25a3e998ed82_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25a3e998ed82_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25a3e998ed82_67.response = .yes :=
  triggered_iff check_25a3e998ed82_67 e
example : tests check_25a3e998ed82_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第四十一条（节选）　统计机构、统计人员泄漏国家秘密的，依法追究法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_b0296096f321_41 : Rule :=
  ⟨"统计机构、统计人员泄漏国家秘密的", "依法追究法律责任", .referral⟩
theorem rule_b0296096f321_41 (e : Evidence) :
    applyRule check_b0296096f321_41 e = result check_b0296096f321_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b0296096f321_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b0296096f321_41.response = .yes :=
  triggered_iff check_b0296096f321_41 e
example : tests check_b0296096f321_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第二十九条（节选）　城市树木，禁止擅自修剪或者砍伐损坏，确需砍伐的，必须按城市绿化管理的法规规定办理审批手续。
分句明示条件·完整前件与应办分支
-/
def check_7d0bac280339_29 : Rule :=
  ⟨"城市树木，禁止擅自修剪或者砍伐损坏，确需砍伐的", "必须按城市绿化管理的法规规定办理审批手续", .duty⟩
theorem rule_7d0bac280339_29 (e : Evidence) :
    applyRule check_7d0bac280339_29 e = result check_7d0bac280339_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d0bac280339_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d0bac280339_29.response = .yes :=
  triggered_iff check_7d0bac280339_29 e
example : tests check_7d0bac280339_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69d9ae8c388f
原文节选
第三十六条（节选）　当事人对行政处罚不服的，可依法申请复议或者向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_7d0bac280339_36 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请复议或者向人民法院起诉", .option⟩
theorem rule_7d0bac280339_36 (e : Evidence) :
    applyRule check_7d0bac280339_36 e = result check_7d0bac280339_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d0bac280339_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d0bac280339_36.response = .yes :=
  triggered_iff check_7d0bac280339_36 e
example : tests check_7d0bac280339_36 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十五条（节选）　违反本条例规定，执法机关及其执法人员截留、挪用、私分或者变相私分罚没收入以及扣押款项的，由财政部门或者有关部门予以追缴；
分句明示条件·完整前件与指定办理分支
-/
def check_f01f6b2c7517_25 : Rule :=
  ⟨"违反本条例规定，执法机关及其执法人员截留、挪用、私分或者变相私分罚没收入以及扣押款项的", "由财政部门或者有关部门予以追缴", .assignment⟩
theorem rule_f01f6b2c7517_25 (e : Evidence) :
    applyRule check_f01f6b2c7517_25 e = result check_f01f6b2c7517_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f01f6b2c7517_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f01f6b2c7517_25.response = .yes :=
  triggered_iff check_f01f6b2c7517_25 e
example : tests check_f01f6b2c7517_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三十九条（节选）　对有证据证明质量问题是由生产环节导致的，应当依法处理。
分句明示条件·完整前件与应办分支
-/
def check_2ec210b2fe84_39 : Rule :=
  ⟨"对有证据证明质量问题是由生产环节导致的", "应当依法处理", .duty⟩
theorem rule_2ec210b2fe84_39 (e : Evidence) :
    applyRule check_2ec210b2fe84_39 e = result check_2ec210b2fe84_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ec210b2fe84_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ec210b2fe84_39.response = .yes :=
  triggered_iff check_2ec210b2fe84_39 e
example : tests check_2ec210b2fe84_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第十条（节选）　行政机关依法委托的组织作出具体行政行为的，委托的行政机关是被申请人。
分句明示条件·完整前件与指定办理分支
-/
def check_f7e7571aa064_10 : Rule :=
  ⟨"行政机关依法委托的组织作出具体行政行为的", "委托的行政机关是被申请人", .assignment⟩
theorem rule_f7e7571aa064_10 (e : Evidence) :
    applyRule check_f7e7571aa064_10 e = result check_f7e7571aa064_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7e7571aa064_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7e7571aa064_10.response = .yes :=
  triggered_iff check_f7e7571aa064_10 e
example : tests check_f7e7571aa064_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第二十二条（节选）　见义勇为牺牲人员家属或者致残人员在支付房租金、医疗费、子女上学费用等方面有实际困难的，由其单位给予补助；
分句明示条件·完整前件与指定办理分支
-/
def check_3fee857051a3_22 : Rule :=
  ⟨"见义勇为牺牲人员家属或者致残人员在支付房租金、医疗费、子女上学费用等方面有实际困难的", "由其单位给予补助", .assignment⟩
theorem rule_3fee857051a3_22 (e : Evidence) :
    applyRule check_3fee857051a3_22 e = result check_3fee857051a3_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3fee857051a3_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3fee857051a3_22.response = .yes :=
  triggered_iff check_3fee857051a3_22 e
example : tests check_3fee857051a3_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十条（节选）　不符合规定标准的，不得使用。
分句明示条件·完整前件与禁止分支
-/
def check_480a04fad682_20 : Rule :=
  ⟨"不符合规定标准的", "不得使用", .ban⟩
theorem rule_480a04fad682_20 (e : Evidence) :
    applyRule check_480a04fad682_20 e = result check_480a04fad682_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_480a04fad682_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_480a04fad682_20.response = .yes :=
  triggered_iff check_480a04fad682_20 e
example : tests check_480a04fad682_20 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第三十八条（节选）　违反本条例第二十九条规定，情节轻微,尚未构成犯罪的，由集安市人民政府文物行政主管部门会同公安机关追缴文物；
分句明示条件·完整前件与指定办理分支
-/
def check_37f9f0266aea_38 : Rule :=
  ⟨"违反本条例第二十九条规定，情节轻微,尚未构成犯罪的", "由集安市人民政府文物行政主管部门会同公安机关追缴文物", .assignment⟩
theorem rule_37f9f0266aea_38 (e : Evidence) :
    applyRule check_37f9f0266aea_38 e = result check_37f9f0266aea_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_37f9f0266aea_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_37f9f0266aea_38.response = .yes :=
  triggered_iff check_37f9f0266aea_38 e
example : tests check_37f9f0266aea_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第四十九条（节选）　妨碍保护区管理人员执行公务，尚未构成犯罪的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_9c86af92abd7_49 : Rule :=
  ⟨"妨碍保护区管理人员执行公务，尚未构成犯罪的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚", .assignment⟩
theorem rule_9c86af92abd7_49 (e : Evidence) :
    applyRule check_9c86af92abd7_49 e = result check_9c86af92abd7_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c86af92abd7_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c86af92abd7_49.response = .yes :=
  triggered_iff check_9c86af92abd7_49 e
example : tests check_9c86af92abd7_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《长春经济技术开发区劳动管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f26a4b323c
原文节选
第二十二条（节选）　开发区内的企业违反本规定的，由开发区劳动管理部门视情节依法给予警告、责令改正，或者给予罚款；
分句明示条件·完整前件与指定办理分支
-/
def check_c55ebd8bb030_22 : Rule :=
  ⟨"开发区内的企业违反本规定的", "由开发区劳动管理部门视情节依法给予警告、责令改正，或者给予罚款", .assignment⟩
theorem rule_c55ebd8bb030_22 (e : Evidence) :
    applyRule check_c55ebd8bb030_22 e = result check_c55ebd8bb030_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c55ebd8bb030_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c55ebd8bb030_22.response = .yes :=
  triggered_iff check_c55ebd8bb030_22 e
example : tests check_c55ebd8bb030_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
