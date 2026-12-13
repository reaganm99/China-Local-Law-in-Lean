import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十九条（节选）　全省国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_b8a7c30951b7_49 : Rule :=
  ⟨"全省国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_b8a7c30951b7_49 (e : Evidence) :
    applyRule check_b8a7c30951b7_49 e = result check_b8a7c30951b7_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8a7c30951b7_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8a7c30951b7_49.response = .yes :=
  triggered_iff check_b8a7c30951b7_49 e
example : tests check_b8a7c30951b7_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第九条（节选）　有关部门和单位在组织实施利用财政资金设立的应用类、可以转化的基础类科技项目时，应当明确项目承担者的科技成果转化义务，并将科技成果转化和知识产权创造、运用作为立项和验收的内容和依据。
按条内指引核对完整前件与应办分支
-/
def check_063ba18f75c9_9 : Rule :=
  ⟨"有关部门和单位在组织实施利用财政资金设立的应用类、可以转化的基础类科技项目时", "应当明确项目承担者的科技成果转化义务，并将科技成果转化和知识产权创造、运用作为立项和验收的内容和依据", .duty⟩
theorem rule_063ba18f75c9_9 (e : Evidence) :
    applyRule check_063ba18f75c9_9 e = result check_063ba18f75c9_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_063ba18f75c9_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_063ba18f75c9_9.response = .yes :=
  triggered_iff check_063ba18f75c9_9 e
example : tests check_063ba18f75c9_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第八条（节选）　实行牌证管理的农业机械应当在农机监理机构规定的期限内接受检验，未经检验或者检验不合格的，不得使用。
按条内指引核对完整前件与禁止分支
-/
def check_20cb3e65ad13_8 : Rule :=
  ⟨"实行牌证管理的农业机械应当在农机监理机构规定的期限内接受检验，未经检验或者检验不合格的", "不得使用", .ban⟩
theorem rule_20cb3e65ad13_8 (e : Evidence) :
    applyRule check_20cb3e65ad13_8 e = result check_20cb3e65ad13_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20cb3e65ad13_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20cb3e65ad13_8.response = .yes :=
  triggered_iff check_20cb3e65ad13_8 e
example : tests check_20cb3e65ad13_8 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第二十一条（节选）　违反本条例规定，有下列行为之一的，由农业行政主管部门根据不同情节处以警告或者300元以上3000元以下的罚款；
按条内指引核对完整前件与指定办理分支
-/
def check_5daa6db1bd0f_21 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由农业行政主管部门根据不同情节处以警告或者300元以上3000元以下的罚款", .assignment⟩
theorem rule_5daa6db1bd0f_21 (e : Evidence) :
    applyRule check_5daa6db1bd0f_21 e = result check_5daa6db1bd0f_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5daa6db1bd0f_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5daa6db1bd0f_21.response = .yes :=
  triggered_iff check_5daa6db1bd0f_21 e
example : tests check_5daa6db1bd0f_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第二十九条（节选）　农村公路养护作业用地、砂石料场以及因养护需要挖砂、采石、取土、取水应当依法办理相关手续的，由县（市、区）人民政府统筹协调解决，乡（镇）人民政府应当给予支持和协助。
按条内指引核对完整前件与指定办理分支
-/
def check_d68e3d3cfcfe_29 : Rule :=
  ⟨"农村公路养护作业用地、砂石料场以及因养护需要挖砂、采石、取土、取水应当依法办理相关手续的", "由县（市、区）人民政府统筹协调解决，乡（镇）人民政府应当给予支持和协助", .assignment⟩
theorem rule_d68e3d3cfcfe_29 (e : Evidence) :
    applyRule check_d68e3d3cfcfe_29 e = result check_d68e3d3cfcfe_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d68e3d3cfcfe_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d68e3d3cfcfe_29.response = .yes :=
  triggered_iff check_d68e3d3cfcfe_29 e
example : tests check_d68e3d3cfcfe_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第六十八条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_dbd3652ddcc7_68 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_dbd3652ddcc7_68 (e : Evidence) :
    applyRule check_dbd3652ddcc7_68 e = result check_dbd3652ddcc7_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dbd3652ddcc7_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dbd3652ddcc7_68.response = .yes :=
  triggered_iff check_dbd3652ddcc7_68 e
example : tests check_dbd3652ddcc7_68 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第四十六条（节选）　单位或者个人有下列情形之一的，由有关部门对直接责任人员依法给予处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_f8a63c1ff232_46 : Rule :=
  ⟨"单位或者个人有下列情形之一的", "由有关部门对直接责任人员依法给予处罚", .assignment⟩
theorem rule_f8a63c1ff232_46 (e : Evidence) :
    applyRule check_f8a63c1ff232_46 e = result check_f8a63c1ff232_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f8a63c1ff232_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f8a63c1ff232_46.response = .yes :=
  triggered_iff check_f8a63c1ff232_46 e
example : tests check_f8a63c1ff232_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第三十九条（节选）　科学技术行政主管部门及其工作人员，有下列情形之一的，由其上级行政机关或者监察机关责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_401aef5601ea_39 : Rule :=
  ⟨"科学技术行政主管部门及其工作人员，有下列情形之一的", "由其上级行政机关或者监察机关责令改正", .assignment⟩
theorem rule_401aef5601ea_39 (e : Evidence) :
    applyRule check_401aef5601ea_39 e = result check_401aef5601ea_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_401aef5601ea_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_401aef5601ea_39.response = .yes :=
  triggered_iff check_401aef5601ea_39 e
example : tests check_401aef5601ea_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十六条（节选）　违反本条例规定，伪造、涂改、转让、出借、出租资质证书和设计图签的，或者单位分立或合并后，未按规定重新申办资质证书而从事业务活动的，由县级以上住房城乡建设行政主管部门分别予以警告、责令限期改正、停工、没收违法所得、降低资质等级、吊销资质证书，可并处工程合同价款百分之四以下的罚款。
按条内指引核对完整前件与指定办理分支
-/
def check_5ef6de54a6c4_36 : Rule :=
  ⟨"违反本条例规定，伪造、涂改、转让、出借、出租资质证书和设计图签的，或者单位分立或合并后，未按规定重新申办资质证书而从事业务活动的", "由县级以上住房城乡建设行政主管部门分别予以警告、责令限期改正、停工、没收违法所得、降低资质等级、吊销资质证书，可并处工程合同价款百分之四以下的罚款", .assignment⟩
theorem rule_5ef6de54a6c4_36 (e : Evidence) :
    applyRule check_5ef6de54a6c4_36 e = result check_5ef6de54a6c4_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ef6de54a6c4_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ef6de54a6c4_36.response = .yes :=
  triggered_iff check_5ef6de54a6c4_36 e
example : tests check_5ef6de54a6c4_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88631f54656
原文节选
第三十四条（节选）　对属于建设工程整体设计范围的消防、通信、防雷、人防、供配电、安全、卫生、环保等专业设计内容，应当整体设计，纳入建设工程勘察设计质量管理范围统一审查，对于依法必须专业审查的，由住房城乡建设行政主管部门统一受理后分送有关专业部门审查。
按条内指引核对完整前件与指定办理分支
-/
def check_15849bb47fa9_34 : Rule :=
  ⟨"对属于建设工程整体设计范围的消防、通信、防雷、人防、供配电、安全、卫生、环保等专业设计内容，应当整体设计，纳入建设工程勘察设计质量管理范围统一审查，对于依法必须专业审查的", "由住房城乡建设行政主管部门统一受理后分送有关专业部门审查", .assignment⟩
theorem rule_15849bb47fa9_34 (e : Evidence) :
    applyRule check_15849bb47fa9_34 e = result check_15849bb47fa9_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_15849bb47fa9_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_15849bb47fa9_34.response = .yes :=
  triggered_iff check_15849bb47fa9_34 e
example : tests check_15849bb47fa9_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三十一条（节选）　依法可以缓征的正在全日制高等学校就学的学生，本人自愿应征并且符合条件的，按城镇户口批准服现役，原就学的学校应当保留其学籍，退伍后准其复学；
按条内指引核对完整前件与应办分支
-/
def check_4cf538d97d2c_31 : Rule :=
  ⟨"依法可以缓征的正在全日制高等学校就学的学生，本人自愿应征并且符合条件的", "按城镇户口批准服现役，原就学的学校应当保留其学籍，退伍后准其复学", .duty⟩
theorem rule_4cf538d97d2c_31 (e : Evidence) :
    applyRule check_4cf538d97d2c_31 e = result check_4cf538d97d2c_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cf538d97d2c_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cf538d97d2c_31.response = .yes :=
  triggered_iff check_4cf538d97d2c_31 e
example : tests check_4cf538d97d2c_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十八条（节选）　执行国家或者上级部门的计划而研究、开发的技术成果，应当按照计划推广，上级主管部门在成果鉴定半年后尚未组织实施的，研究开发单位可以自行转让或者实施，并报计划下达部门备案，收入归研究开发单位。
按条内指引核对完整前件与可选分支
-/
def check_082ac1a05497_18 : Rule :=
  ⟨"执行国家或者上级部门的计划而研究、开发的技术成果，应当按照计划推广，上级主管部门在成果鉴定半年后尚未组织实施的", "研究开发单位可以自行转让或者实施，并报计划下达部门备案，收入归研究开发单位", .option⟩
theorem rule_082ac1a05497_18 (e : Evidence) :
    applyRule check_082ac1a05497_18 e = result check_082ac1a05497_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_082ac1a05497_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_082ac1a05497_18.response = .yes :=
  triggered_iff check_082ac1a05497_18 e
example : tests check_082ac1a05497_18 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第三十条（节选）　在技术贸易中偷漏国家税收的，泄露国家秘密的，刊播、制作、张贴虚假广告的，虚报、瞒报、拒报统计资料的，由有关主管部门依据有关法律、法规的规定处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_082ac1a05497_30 : Rule :=
  ⟨"在技术贸易中偷漏国家税收的，泄露国家秘密的，刊播、制作、张贴虚假广告的，虚报、瞒报、拒报统计资料的", "由有关主管部门依据有关法律、法规的规定处罚", .assignment⟩
theorem rule_082ac1a05497_30 (e : Evidence) :
    applyRule check_082ac1a05497_30 e = result check_082ac1a05497_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_082ac1a05497_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_082ac1a05497_30.response = .yes :=
  triggered_iff check_082ac1a05497_30 e
example : tests check_082ac1a05497_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第三十二条（节选）　依法应当进行招标项目的投标被否决的，招标人应当重新进行招标。
按条内指引核对完整前件与应办分支
-/
def check_9f542fa7761f_32 : Rule :=
  ⟨"依法应当进行招标项目的投标被否决的", "招标人应当重新进行招标", .duty⟩
theorem rule_9f542fa7761f_32 (e : Evidence) :
    applyRule check_9f542fa7761f_32 e = result check_9f542fa7761f_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f542fa7761f_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f542fa7761f_32.response = .yes :=
  triggered_iff check_9f542fa7761f_32 e
example : tests check_9f542fa7761f_32 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第三十九条（节选）　工程建设项目合同因故未履行完毕的，未履行部分达到必须招标规模标准的，应当重新招标。
按条内指引核对完整前件与应办分支
-/
def check_9f542fa7761f_39 : Rule :=
  ⟨"工程建设项目合同因故未履行完毕的，未履行部分达到必须招标规模标准的", "应当重新招标", .duty⟩
theorem rule_9f542fa7761f_39 (e : Evidence) :
    applyRule check_9f542fa7761f_39 e = result check_9f542fa7761f_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f542fa7761f_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f542fa7761f_39.response = .yes :=
  triggered_iff check_9f542fa7761f_39 e
example : tests check_9f542fa7761f_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第二十一条（节选）　违反第十六条规定的，由公安机关依法处理，构成犯罪的依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_bd7f344690f6_21 : Rule :=
  ⟨"违反第十六条规定的", "由公安机关依法处理，构成犯罪的依法追究刑事责任", .assignment⟩
theorem rule_bd7f344690f6_21 (e : Evidence) :
    applyRule check_bd7f344690f6_21 e = result check_bd7f344690f6_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd7f344690f6_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd7f344690f6_21.response = .yes :=
  triggered_iff check_bd7f344690f6_21 e
example : tests check_bd7f344690f6_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第十五条（节选）　职能可以由现有机构承担或者不应当由国家机关承担的，不得设置议事协调机构。
按条内指引核对完整前件与禁止分支
-/
def check_9e3bf129cc3b_15 : Rule :=
  ⟨"职能可以由现有机构承担或者不应当由国家机关承担的", "不得设置议事协调机构", .ban⟩
theorem rule_9e3bf129cc3b_15 (e : Evidence) :
    applyRule check_9e3bf129cc3b_15 e = result check_9e3bf129cc3b_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9e3bf129cc3b_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9e3bf129cc3b_15.response = .yes :=
  triggered_iff check_9e3bf129cc3b_15 e
example : tests check_9e3bf129cc3b_15 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第三十三条（节选）　不符合安全卫生标准的食物不得出售，已售出的，经营者应当按消费者的要求退换。
按条内指引核对完整前件与应办分支
-/
def check_213c6e873c81_33 : Rule :=
  ⟨"不符合安全卫生标准的食物不得出售，已售出的", "经营者应当按消费者的要求退换", .duty⟩
theorem rule_213c6e873c81_33 (e : Evidence) :
    applyRule check_213c6e873c81_33 e = result check_213c6e873c81_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_213c6e873c81_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_213c6e873c81_33.response = .yes :=
  triggered_iff check_213c6e873c81_33 e
example : tests check_213c6e873c81_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第七十一条（节选）　企业事业单位和其他生产经营者违法排放、倾倒、处置污染物、废弃物或者其他物质，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的，可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为。
按条内指引核对完整前件与可选分支
-/
def check_7c44ac69deaa_71 : Rule :=
  ⟨"企业事业单位和其他生产经营者违法排放、倾倒、处置污染物、废弃物或者其他物质，受到罚款处罚，被责令改正的，依法作出处罚决定的部门或者机构应当组织复查，发现其继续实施该违法行为、拒不改正或者拒绝、阻挠复查的", "可以自责令改正之日的次日起，按照原罚款数额按日连续处罚，并及时采取措施制止违法行为", .option⟩
theorem rule_7c44ac69deaa_71 (e : Evidence) :
    applyRule check_7c44ac69deaa_71 e = result check_7c44ac69deaa_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c44ac69deaa_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c44ac69deaa_71.response = .yes :=
  triggered_iff check_7c44ac69deaa_71 e
example : tests check_7c44ac69deaa_71 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五十四条（节选）　有关单位、组织有下列情形之一的，由其主管部门责令改正。
按条内指引核对完整前件与指定办理分支
-/
def check_7f478852bd49_54 : Rule :=
  ⟨"有关单位、组织有下列情形之一的", "由其主管部门责令改正", .assignment⟩
theorem rule_7f478852bd49_54 (e : Evidence) :
    applyRule check_7f478852bd49_54 e = result check_7f478852bd49_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f478852bd49_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f478852bd49_54.response = .yes :=
  triggered_iff check_7f478852bd49_54 e
example : tests check_7f478852bd49_54 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第八条（节选）　从事国家和省规定应当持证上岗工种的在岗人员，在本条例施行前未取得职业资格证书的，应当申请职业技能鉴定，取得职业资格证书。
按条内指引核对完整前件与应办分支
-/
def check_e4a7f96d9fec_8 : Rule :=
  ⟨"从事国家和省规定应当持证上岗工种的在岗人员，在本条例施行前未取得职业资格证书的", "应当申请职业技能鉴定，取得职业资格证书", .duty⟩
theorem rule_e4a7f96d9fec_8 (e : Evidence) :
    applyRule check_e4a7f96d9fec_8 e = result check_e4a7f96d9fec_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4a7f96d9fec_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4a7f96d9fec_8.response = .yes :=
  triggered_iff check_e4a7f96d9fec_8 e
example : tests check_e4a7f96d9fec_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
