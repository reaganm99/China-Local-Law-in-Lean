import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第十条（节选）　常务委员会举行会议的十日前，由常务委员会办公厅将开会日期、地点、建议会议议程等事项，书面和电子邮件通知常务委员会组成人员和书面通知列席人员。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_f3694bfb8133_10 : Rule :=
  ⟨"常务委员会举行会议的十日前", "由常务委员会办公厅将开会日期、地点、建议会议议程等事项，书面和电子邮件通知常务委员会组成人员和书面通知列席人员", .assignment⟩
theorem rule_f3694bfb8133_10 (e : Evidence) :
    applyRule check_f3694bfb8133_10 e = result check_f3694bfb8133_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3694bfb8133_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3694bfb8133_10.response = .yes :=
  triggered_iff check_f3694bfb8133_10 e
example : tests check_f3694bfb8133_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第五十一条（节选）　违反本条例规定，体育健身场馆经营者进行虚假宣传的，以及擅自违反约定，停止服务、拒绝或者无故拖延退还预收款的，按照《中华人民共和国消费者权益保护法》《河北省消费者权益保护条例》等相关规定进行处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_0ddd2fef7141_51 : Rule :=
  ⟨"违反本条例规定，体育健身场馆经营者进行虚假宣传的，以及擅自违反约定，停止服务、拒绝或者无故拖延退还预收款的", "按照《中华人民共和国消费者权益保护法》《河北省消费者权益保护条例》等相关规定进行处罚", .referral⟩
theorem rule_0ddd2fef7141_51 (e : Evidence) :
    applyRule check_0ddd2fef7141_51 e = result check_0ddd2fef7141_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ddd2fef7141_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ddd2fef7141_51.response = .yes :=
  triggered_iff check_0ddd2fef7141_51 e
example : tests check_0ddd2fef7141_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第二十八条（节选）　特别优秀的辅警报考公安机关人民警察职位的，按照国家有关规定执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_b4cb86695b0f_28 : Rule :=
  ⟨"特别优秀的辅警报考公安机关人民警察职位的", "按照国家有关规定执行", .referral⟩
theorem rule_b4cb86695b0f_28 (e : Evidence) :
    applyRule check_b4cb86695b0f_28 e = result check_b4cb86695b0f_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b4cb86695b0f_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b4cb86695b0f_28.response = .yes :=
  triggered_iff check_b4cb86695b0f_28 e
example : tests check_b4cb86695b0f_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第二十九条（节选）　地质勘查项目完成后，由投资者或者其委托的地质勘查项目质量检验机构组织检查验收。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_edd9a7f1d50c_29 : Rule :=
  ⟨"地质勘查项目完成后", "由投资者或者其委托的地质勘查项目质量检验机构组织检查验收", .assignment⟩
theorem rule_edd9a7f1d50c_29 (e : Evidence) :
    applyRule check_edd9a7f1d50c_29 e = result check_edd9a7f1d50c_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_edd9a7f1d50c_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_edd9a7f1d50c_29.response = .yes :=
  triggered_iff check_edd9a7f1d50c_29 e
example : tests check_edd9a7f1d50c_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第三十条（节选）　重点行业、重点领域、重点场所生产经营单位在汛期、极端或者异常天气、重大节假日、大型活动期间，应当采取措施，加强安全巡查和应急值守、物资储备等。
条件或办理时点对应的完整前件与应办分支
-/
def check_16c5d607e5bb_30 : Rule :=
  ⟨"重点行业、重点领域、重点场所生产经营单位在汛期、极端或者异常天气、重大节假日、大型活动期间", "应当采取措施，加强安全巡查和应急值守、物资储备等", .duty⟩
theorem rule_16c5d607e5bb_30 (e : Evidence) :
    applyRule check_16c5d607e5bb_30 e = result check_16c5d607e5bb_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16c5d607e5bb_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16c5d607e5bb_30.response = .yes :=
  triggered_iff check_16c5d607e5bb_30 e
example : tests check_16c5d607e5bb_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第七十二条（节选）　情节严重的，由宗教事务部门建议有关宗教团体、宗教院校或者宗教活动场所暂停其主持教务活动或者取消其宗教教职人员身份，并追究有关宗教团体、宗教院校或者宗教活动场所负责人的责任；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_111af4b3a8ea_72 : Rule :=
  ⟨"情节严重的", "由宗教事务部门建议有关宗教团体、宗教院校或者宗教活动场所暂停其主持教务活动或者取消其宗教教职人员身份，并追究有关宗教团体、宗教院校或者宗教活动场所负责人的责任", .assignment⟩
theorem rule_111af4b3a8ea_72 (e : Evidence) :
    applyRule check_111af4b3a8ea_72 e = result check_111af4b3a8ea_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_111af4b3a8ea_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_111af4b3a8ea_72.response = .yes :=
  triggered_iff check_111af4b3a8ea_72 e
example : tests check_111af4b3a8ea_72 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第四十六条（节选）　情节严重的，由工商行政管理机关吊销营业执照。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8362e02d1fea_46 : Rule :=
  ⟨"情节严重的", "由工商行政管理机关吊销营业执照", .assignment⟩
theorem rule_8362e02d1fea_46 (e : Evidence) :
    applyRule check_8362e02d1fea_46 e = result check_8362e02d1fea_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8362e02d1fea_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8362e02d1fea_46.response = .yes :=
  triggered_iff check_8362e02d1fea_46 e
example : tests check_8362e02d1fea_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第五十三条（节选）　违反本条例规定，旅游景区擅自提高门票或者另行收费项目的价格，向旅游者强行出售联票、套票或者以有偿搭配其他产品、服务的方式售票的，或者有其他价格违法行为的，由有关主管部门依照有关法律、法规的规定予以处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a2d6edecef1c_53 : Rule :=
  ⟨"违反本条例规定，旅游景区擅自提高门票或者另行收费项目的价格，向旅游者强行出售联票、套票或者以有偿搭配其他产品、服务的方式售票的，或者有其他价格违法行为的", "由有关主管部门依照有关法律、法规的规定予以处罚", .assignment⟩
theorem rule_a2d6edecef1c_53 (e : Evidence) :
    applyRule check_a2d6edecef1c_53 e = result check_a2d6edecef1c_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a2d6edecef1c_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a2d6edecef1c_53.response = .yes :=
  triggered_iff check_a2d6edecef1c_53 e
example : tests check_a2d6edecef1c_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第四十条（节选）　村集体经济组织或者村民委员会支出现金违反本条例第十七条规定的，由县级人民政府农业行政主管部门对责任人员处以违法金额百分之十至百分之三十的罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_59bcded3f42a_40 : Rule :=
  ⟨"村集体经济组织或者村民委员会支出现金违反本条例第十七条规定的", "由县级人民政府农业行政主管部门对责任人员处以违法金额百分之十至百分之三十的罚款", .assignment⟩
theorem rule_59bcded3f42a_40 (e : Evidence) :
    applyRule check_59bcded3f42a_40 e = result check_59bcded3f42a_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_59bcded3f42a_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_59bcded3f42a_40.response = .yes :=
  triggered_iff check_59bcded3f42a_40 e
example : tests check_59bcded3f42a_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第四十四条（节选）　构成违反治安管理行为的，由公安机关依法给予处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4f4e48859405_44 : Rule :=
  ⟨"构成违反治安管理行为的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_4f4e48859405_44 (e : Evidence) :
    applyRule check_4f4e48859405_44 e = result check_4f4e48859405_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f4e48859405_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f4e48859405_44.response = .yes :=
  triggered_iff check_4f4e48859405_44 e
example : tests check_4f4e48859405_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第三十五条（节选）　违反本条例第二十六条、第二十九条规定的，按照《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》及《河北省水利工程管理条例》等有关法律、法规，给予处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_27b0267123e0_35 : Rule :=
  ⟨"违反本条例第二十六条、第二十九条规定的", "按照《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》及《河北省水利工程管理条例》等有关法律、法规，给予处罚", .referral⟩
theorem rule_27b0267123e0_35 (e : Evidence) :
    applyRule check_27b0267123e0_35 e = result check_27b0267123e0_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27b0267123e0_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27b0267123e0_35.response = .yes :=
  triggered_iff check_27b0267123e0_35 e
example : tests check_27b0267123e0_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第四十八条（节选）　保修期满后，按照国家和本省有关规定在住宅专项维修资金中列支。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_7f6d626aee9b_48 : Rule :=
  ⟨"保修期满后", "按照国家和本省有关规定在住宅专项维修资金中列支", .referral⟩
theorem rule_7f6d626aee9b_48 (e : Evidence) :
    applyRule check_7f6d626aee9b_48 e = result check_7f6d626aee9b_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7f6d626aee9b_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7f6d626aee9b_48.response = .yes :=
  triggered_iff check_7f6d626aee9b_48 e
example : tests check_7f6d626aee9b_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第四十六条（节选）　情节严重构成犯罪的，由司法机关对直接责任人员依法追究刑事责任。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_b5e7776a47e1_46 : Rule :=
  ⟨"情节严重构成犯罪的", "由司法机关对直接责任人员依法追究刑事责任", .assignment⟩
theorem rule_b5e7776a47e1_46 (e : Evidence) :
    applyRule check_b5e7776a47e1_46 e = result check_b5e7776a47e1_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5e7776a47e1_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5e7776a47e1_46.response = .yes :=
  triggered_iff check_b5e7776a47e1_46 e
example : tests check_b5e7776a47e1_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc22c2bbc0acf
原文节选
第三十九条（节选）　吸毒人员被依法决定强制隔离戒毒的，由作出决定的公安机关送交公安机关或者司法行政部门的强制隔离戒毒场所执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_4797477adf6c_39 : Rule :=
  ⟨"吸毒人员被依法决定强制隔离戒毒的", "由作出决定的公安机关送交公安机关或者司法行政部门的强制隔离戒毒场所执行", .assignment⟩
theorem rule_4797477adf6c_39 (e : Evidence) :
    applyRule check_4797477adf6c_39 e = result check_4797477adf6c_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4797477adf6c_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4797477adf6c_39.response = .yes :=
  triggered_iff check_4797477adf6c_39 e
example : tests check_4797477adf6c_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第十二条（节选）　法律、行政法规另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_e319d6a5d829_12 : Rule :=
  ⟨"法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_e319d6a5d829_12 (e : Evidence) :
    applyRule check_e319d6a5d829_12 e = result check_e319d6a5d829_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e319d6a5d829_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e319d6a5d829_12.response = .yes :=
  triggered_iff check_e319d6a5d829_12 e
example : tests check_e319d6a5d829_12 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
