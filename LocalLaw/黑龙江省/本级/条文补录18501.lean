import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第三十四条（节选）　在地质公园范围内违反有关资源保护、规划、管理和利用等法律、法规规定，应当给予行政处罚的，由管委会依法行使相对集中处罚权。
按条内指引核对完整前件与指定办理分支
-/
def check_c8471662bcb3_34 : Rule :=
  ⟨"在地质公园范围内违反有关资源保护、规划、管理和利用等法律、法规规定，应当给予行政处罚的", "由管委会依法行使相对集中处罚权", .assignment⟩
theorem rule_c8471662bcb3_34 (e : Evidence) :
    applyRule check_c8471662bcb3_34 e = result check_c8471662bcb3_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8471662bcb3_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8471662bcb3_34.response = .yes :=
  triggered_iff check_c8471662bcb3_34 e
example : tests check_c8471662bcb3_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第七十五条（节选）　经常务委员会表决未获通过的法规案，如果提案人认为必须制定地方性法规的，可以按照本章规定的程序重新提出。
按条内指引核对完整前件与可选分支
-/
def check_56ec4f7d4708_75 : Rule :=
  ⟨"经常务委员会表决未获通过的法规案，如果提案人认为必须制定地方性法规的", "可以按照本章规定的程序重新提出", .option⟩
theorem rule_56ec4f7d4708_75 (e : Evidence) :
    applyRule check_56ec4f7d4708_75 e = result check_56ec4f7d4708_75.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_56ec4f7d4708_75.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_56ec4f7d4708_75.response = .yes :=
  triggered_iff check_56ec4f7d4708_75 e
example : tests check_56ec4f7d4708_75 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第五十八条（节选）　本规则第五十五条至第五十七条规定应当公布的内容涉及国家秘密、商业秘密和个人隐私的，应当按照有关保密法律、法规执行。
按条内指引核对完整前件与应办分支
-/
def check_7e6495edd671_58 : Rule :=
  ⟨"本规则第五十五条至第五十七条规定应当公布的内容涉及国家秘密、商业秘密和个人隐私的", "应当按照有关保密法律、法规执行", .duty⟩
theorem rule_7e6495edd671_58 (e : Evidence) :
    applyRule check_7e6495edd671_58 e = result check_7e6495edd671_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7e6495edd671_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7e6495edd671_58.response = .yes :=
  triggered_iff check_7e6495edd671_58 e
example : tests check_7e6495edd671_58 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第四十四条（节选）　国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_812790524f39_44 : Rule :=
  ⟨"国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_812790524f39_44 (e : Evidence) :
    applyRule check_812790524f39_44 e = result check_812790524f39_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_812790524f39_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_812790524f39_44.response = .yes :=
  triggered_iff check_812790524f39_44 e
example : tests check_812790524f39_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第十八条（节选）　工程监理机构和工程监理人员在实施监理过程中，发现应当使用散装水泥、预拌混凝土和预拌砂浆而未使用的，应当予以制止并向当地散装水泥管理机构或者有关管理部门报告。
按条内指引核对完整前件与应办分支
-/
def check_7511d632e827_18 : Rule :=
  ⟨"工程监理机构和工程监理人员在实施监理过程中，发现应当使用散装水泥、预拌混凝土和预拌砂浆而未使用的", "应当予以制止并向当地散装水泥管理机构或者有关管理部门报告", .duty⟩
theorem rule_7511d632e827_18 (e : Evidence) :
    applyRule check_7511d632e827_18 e = result check_7511d632e827_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7511d632e827_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7511d632e827_18.response = .yes :=
  triggered_iff check_7511d632e827_18 e
example : tests check_7511d632e827_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第五十八条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_187968d4aeae_58 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在单位给予处分", .duty⟩
theorem rule_187968d4aeae_58 (e : Evidence) :
    applyRule check_187968d4aeae_58 e = result check_187968d4aeae_58.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_187968d4aeae_58.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_187968d4aeae_58.response = .yes :=
  triggered_iff check_187968d4aeae_58 e
example : tests check_187968d4aeae_58 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第三十三条（节选）　备案审查工作机构、有关专门委员会、常务委员会工作机构均认为规范性文件存在本条例第二十八条、第二十九条所列情形，应当予以纠正的，备案审查工作机构可以与制定机关沟通，要求制定机关及时修改或者废止。
按条内指引核对完整前件与可选分支
-/
def check_f488c3c61add_33 : Rule :=
  ⟨"备案审查工作机构、有关专门委员会、常务委员会工作机构均认为规范性文件存在本条例第二十八条、第二十九条所列情形，应当予以纠正的", "备案审查工作机构可以与制定机关沟通，要求制定机关及时修改或者废止", .option⟩
theorem rule_f488c3c61add_33 (e : Evidence) :
    applyRule check_f488c3c61add_33 e = result check_f488c3c61add_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f488c3c61add_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f488c3c61add_33.response = .yes :=
  triggered_iff check_f488c3c61add_33 e
example : tests check_f488c3c61add_33 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
原文节选
第三十七条（节选）　人民代表大会常务委员会会议经过审议，认为规范性文件应当予以撤销的，应当作出撤销决定并向社会公布。
按条内指引核对完整前件与应办分支
-/
def check_f488c3c61add_37 : Rule :=
  ⟨"人民代表大会常务委员会会议经过审议，认为规范性文件应当予以撤销的", "应当作出撤销决定并向社会公布", .duty⟩
theorem rule_f488c3c61add_37 (e : Evidence) :
    applyRule check_f488c3c61add_37 e = result check_f488c3c61add_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f488c3c61add_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f488c3c61add_37.response = .yes :=
  triggered_iff check_f488c3c61add_37 e
example : tests check_f488c3c61add_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二十一条（节选）　县（市）、市（行署）失业保险基金不敷使用时，由上级劳动保障行政部门调剂，调剂后仍不敷使用时，由同级财政部门给予补贴。
按条内指引核对完整前件与指定办理分支
-/
def check_fe251720b6fc_21 : Rule :=
  ⟨"县（市）、市（行署）失业保险基金不敷使用时，由上级劳动保障行政部门调剂，调剂后仍不敷使用时", "由同级财政部门给予补贴", .assignment⟩
theorem rule_fe251720b6fc_21 (e : Evidence) :
    applyRule check_fe251720b6fc_21 e = result check_fe251720b6fc_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe251720b6fc_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe251720b6fc_21.response = .yes :=
  triggered_iff check_fe251720b6fc_21 e
example : tests check_fe251720b6fc_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
原文节选
第二十一条（节选）　用人单位违反本条例规定，侵害女职工合法权益，经县级以上人民政府人力资源和社会保障部门及相关部门责令改正，逾期不改的，由其记入社会保障守法诚信档案并向社会公布。
按条内指引核对完整前件与指定办理分支
-/
def check_5fdd8cd342ff_21 : Rule :=
  ⟨"用人单位违反本条例规定，侵害女职工合法权益，经县级以上人民政府人力资源和社会保障部门及相关部门责令改正，逾期不改的", "由其记入社会保障守法诚信档案并向社会公布", .assignment⟩
theorem rule_5fdd8cd342ff_21 (e : Evidence) :
    applyRule check_5fdd8cd342ff_21 e = result check_5fdd8cd342ff_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fdd8cd342ff_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fdd8cd342ff_21.response = .yes :=
  triggered_iff check_5fdd8cd342ff_21 e
example : tests check_5fdd8cd342ff_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
原文节选
第四十六条（节选）　违反本办法第三十条规定，商场、超市等商业经营单位指使保安人员或者其他工作人员搜查女性消费者身体的，由公安机关对单位处以10000元罚款，并依法追究直接责任人的法律责任。
按条内指引核对完整前件与指定办理分支
-/
def check_2e9ac0e0265f_46 : Rule :=
  ⟨"违反本办法第三十条规定，商场、超市等商业经营单位指使保安人员或者其他工作人员搜查女性消费者身体的", "由公安机关对单位处以10000元罚款，并依法追究直接责任人的法律责任", .assignment⟩
theorem rule_2e9ac0e0265f_46 (e : Evidence) :
    applyRule check_2e9ac0e0265f_46 e = result check_2e9ac0e0265f_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2e9ac0e0265f_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2e9ac0e0265f_46.response = .yes :=
  triggered_iff check_2e9ac0e0265f_46 e
example : tests check_2e9ac0e0265f_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十四条（节选）　归侨学生、归侨子女、华侨子女升学、就业的，按照下列规定给予照顾。
按条内指引核对完整前件与适用依据分支
-/
def check_4a7fc570db0b_14 : Rule :=
  ⟨"归侨学生、归侨子女、华侨子女升学、就业的", "按照下列规定给予照顾", .referral⟩
theorem rule_4a7fc570db0b_14 (e : Evidence) :
    applyRule check_4a7fc570db0b_14 e = result check_4a7fc570db0b_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a7fc570db0b_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a7fc570db0b_14.response = .yes :=
  triggered_iff check_4a7fc570db0b_14 e
example : tests check_4a7fc570db0b_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284ab4eb0992
原文节选
第三十七条（节选）　省或者市级科学技术行政部门及其工作人员，有下列情形之一的，由监察机关或者其他有关行政主管部门责令改正；
按条内指引核对完整前件与指定办理分支
-/
def check_ba49bb382bdf_37 : Rule :=
  ⟨"省或者市级科学技术行政部门及其工作人员，有下列情形之一的", "由监察机关或者其他有关行政主管部门责令改正", .assignment⟩
theorem rule_ba49bb382bdf_37 (e : Evidence) :
    applyRule check_ba49bb382bdf_37 e = result check_ba49bb382bdf_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba49bb382bdf_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba49bb382bdf_37.response = .yes :=
  triggered_iff check_ba49bb382bdf_37 e
example : tests check_ba49bb382bdf_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三十三条（节选）　必要时，经审计机关负责人批准，有权暂时封存被审计单位与违反国家规定的财政收支、财务收支有关的帐册资料。
按条内指引核对完整前件与行权分支
-/
def check_b8b5bce993c6_33 : Rule :=
  ⟨"必要时", "经审计机关负责人批准，有权暂时封存被审计单位与违反国家规定的财政收支、财务收支有关的帐册资料", .right⟩
theorem rule_b8b5bce993c6_33 (e : Evidence) :
    applyRule check_b8b5bce993c6_33 e = result check_b8b5bce993c6_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8b5bce993c6_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8b5bce993c6_33.response = .yes :=
  triggered_iff check_b8b5bce993c6_33 e
example : tests check_b8b5bce993c6_33 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第五十一条（节选）　其他法律、法规另有规定的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_b8b5bce993c6_51 : Rule :=
  ⟨"其他法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_b8b5bce993c6_51 (e : Evidence) :
    applyRule check_b8b5bce993c6_51 e = result check_b8b5bce993c6_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8b5bce993c6_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8b5bce993c6_51.response = .yes :=
  triggered_iff check_b8b5bce993c6_51 e
example : tests check_b8b5bce993c6_51 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第五十三条（节选）　违反本条例规定，志愿服务组织泄露志愿者有关信息、侵害志愿服务对象个人隐私的，由县级以上人民政府民政部门予以警告，责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_73d48fc7b4ed_53 : Rule :=
  ⟨"违反本条例规定，志愿服务组织泄露志愿者有关信息、侵害志愿服务对象个人隐私的", "由县级以上人民政府民政部门予以警告，责令限期改正", .assignment⟩
theorem rule_73d48fc7b4ed_53 (e : Evidence) :
    applyRule check_73d48fc7b4ed_53 e = result check_73d48fc7b4ed_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_73d48fc7b4ed_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_73d48fc7b4ed_53.response = .yes :=
  triggered_iff check_73d48fc7b4ed_53 e
example : tests check_73d48fc7b4ed_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第四十五条（节选）　在伊春市、大兴安岭地区违反森林防火有关规定依法应当给予行政处罚的，由市人民政府、地区行政公署确定的森林防火主管部门行使行政处罚权。
按条内指引核对完整前件与指定办理分支
-/
def check_ca5fde6b4452_45 : Rule :=
  ⟨"在伊春市、大兴安岭地区违反森林防火有关规定依法应当给予行政处罚的", "由市人民政府、地区行政公署确定的森林防火主管部门行使行政处罚权", .assignment⟩
theorem rule_ca5fde6b4452_45 (e : Evidence) :
    applyRule check_ca5fde6b4452_45 e = result check_ca5fde6b4452_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5fde6b4452_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5fde6b4452_45.response = .yes :=
  triggered_iff check_ca5fde6b4452_45 e
example : tests check_ca5fde6b4452_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b027a33faa
原文节选
第三十三条（节选）　气象主管机构和有关部门及其工作人员违反本条例规定，有下列行为之一的，由上级行政机关或者监察机关对单位负责人和直接责任人给予行政处分；
按条内指引核对完整前件与指定办理分支
-/
def check_4d08e0b01843_33 : Rule :=
  ⟨"气象主管机构和有关部门及其工作人员违反本条例规定，有下列行为之一的", "由上级行政机关或者监察机关对单位负责人和直接责任人给予行政处分", .assignment⟩
theorem rule_4d08e0b01843_33 (e : Evidence) :
    applyRule check_4d08e0b01843_33 e = result check_4d08e0b01843_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4d08e0b01843_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4d08e0b01843_33.response = .yes :=
  triggered_iff check_4d08e0b01843_33 e
example : tests check_4d08e0b01843_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第四十六条（节选）　有下列行为之一，尚不构成犯罪的，由公安机关依据有关法律、法规的规定予以处罚；
按条内指引核对完整前件与指定办理分支
-/
def check_6609f2a8cf6b_46 : Rule :=
  ⟨"有下列行为之一，尚不构成犯罪的", "由公安机关依据有关法律、法规的规定予以处罚", .assignment⟩
theorem rule_6609f2a8cf6b_46 (e : Evidence) :
    applyRule check_6609f2a8cf6b_46 e = result check_6609f2a8cf6b_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6609f2a8cf6b_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6609f2a8cf6b_46.response = .yes :=
  triggered_iff check_6609f2a8cf6b_46 e
example : tests check_6609f2a8cf6b_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第六十四条（节选）　当事人在纠纷化解过程中扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员和对方当事人的，纠纷化解工作人员可以终止纠纷化解工作，违反《中华人民共和国治安管理处罚法》的，由公安机关依法予以处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_982cf178c284_64 : Rule :=
  ⟨"当事人在纠纷化解过程中扰乱纠纷化解工作秩序，侮辱纠纷化解工作人员和对方当事人的，纠纷化解工作人员可以终止纠纷化解工作，违反《中华人民共和国治安管理处罚法》的", "由公安机关依法予以处罚", .assignment⟩
theorem rule_982cf178c284_64 (e : Evidence) :
    applyRule check_982cf178c284_64 e = result check_982cf178c284_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_982cf178c284_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_982cf178c284_64.response = .yes :=
  triggered_iff check_982cf178c284_64 e
example : tests check_982cf178c284_64 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第四十条（节选）　已经领取号牌、行驶证的非机动车所有权发生转移、车辆所有人的住所迁出登记地公安机关交通管理部门管辖区域的，应当到公安机关交通管理部门申请登记，并提交车辆所有人的身份证明。
按条内指引核对完整前件与应办分支
-/
def check_d3f68cd1e21b_40 : Rule :=
  ⟨"已经领取号牌、行驶证的非机动车所有权发生转移、车辆所有人的住所迁出登记地公安机关交通管理部门管辖区域的", "应当到公安机关交通管理部门申请登记，并提交车辆所有人的身份证明", .duty⟩
theorem rule_d3f68cd1e21b_40 (e : Evidence) :
    applyRule check_d3f68cd1e21b_40 e = result check_d3f68cd1e21b_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3f68cd1e21b_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3f68cd1e21b_40.response = .yes :=
  triggered_iff check_d3f68cd1e21b_40 e
example : tests check_d3f68cd1e21b_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第四十条（节选）　因履行、变更、解除集体合同发生争议，经协商解决不成的，争议双方可以向劳动争议仲裁机构提请仲裁，仲裁机构不予受理或者对仲裁裁决不服的，可以依法向人民法院提起诉讼。
按条内指引核对完整前件与可选分支
-/
def check_13379cd1c1cf_40 : Rule :=
  ⟨"因履行、变更、解除集体合同发生争议，经协商解决不成的，争议双方可以向劳动争议仲裁机构提请仲裁，仲裁机构不予受理或者对仲裁裁决不服的", "可以依法向人民法院提起诉讼", .option⟩
theorem rule_13379cd1c1cf_40 (e : Evidence) :
    applyRule check_13379cd1c1cf_40 e = result check_13379cd1c1cf_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13379cd1c1cf_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13379cd1c1cf_40.response = .yes :=
  triggered_iff check_13379cd1c1cf_40 e
example : tests check_13379cd1c1cf_40 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第四十一条（节选）　违反本条例规定，以歪曲、贬损等方式使用非物质文化遗产的，或者侵占、破坏已列入代表性项目名录的代表性项目相关资料、实物、建（构）筑物、场所的，由文化主管部门批评教育，责令改正或者赔偿损失。
按条内指引核对完整前件与指定办理分支
-/
def check_6ca64c738f2d_41 : Rule :=
  ⟨"违反本条例规定，以歪曲、贬损等方式使用非物质文化遗产的，或者侵占、破坏已列入代表性项目名录的代表性项目相关资料、实物、建（构）筑物、场所的", "由文化主管部门批评教育，责令改正或者赔偿损失", .assignment⟩
theorem rule_6ca64c738f2d_41 (e : Evidence) :
    applyRule check_6ca64c738f2d_41 e = result check_6ca64c738f2d_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ca64c738f2d_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ca64c738f2d_41.response = .yes :=
  triggered_iff check_6ca64c738f2d_41 e
example : tests check_6ca64c738f2d_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
