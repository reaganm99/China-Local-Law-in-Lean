import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五十六条（节选）　护林护草员、瞭望员，防火检查站、防火检查点未按照本条例第十七条、第三十六条规定履行职责的，依照前款规定予以处理。
按条内指引核对完整前件与适用依据分支
-/
def check_53829ec33b70_56 : Rule :=
  ⟨"护林护草员、瞭望员，防火检查站、防火检查点未按照本条例第十七条、第三十六条规定履行职责的", "依照前款规定予以处理", .referral⟩
theorem rule_53829ec33b70_56 (e : Evidence) :
    applyRule check_53829ec33b70_56 e = result check_53829ec33b70_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_53829ec33b70_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_53829ec33b70_56.response = .yes :=
  triggered_iff check_53829ec33b70_56 e
example : tests check_53829ec33b70_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第二十四条（节选）　在监督司法机关工作中，省人民代表大会代表、常务委员会组成人员及相关工作人员与监督事项有直接利害关系的，应当回避，存在滥用职权、以权谋私、徇私舞弊等违法行为的，应当依法追究相应责任。
按条内指引核对完整前件与应办分支
-/
def check_65abac0ec069_24 : Rule :=
  ⟨"在监督司法机关工作中，省人民代表大会代表、常务委员会组成人员及相关工作人员与监督事项有直接利害关系的，应当回避，存在滥用职权、以权谋私、徇私舞弊等违法行为的", "应当依法追究相应责任", .duty⟩
theorem rule_65abac0ec069_24 (e : Evidence) :
    applyRule check_65abac0ec069_24 e = result check_65abac0ec069_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65abac0ec069_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65abac0ec069_24.response = .yes :=
  triggered_iff check_65abac0ec069_24 e
example : tests check_65abac0ec069_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十二条（节选）　全省国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_e331197abdc3_42 : Rule :=
  ⟨"全省国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_e331197abdc3_42 (e : Evidence) :
    applyRule check_e331197abdc3_42 e = result check_e331197abdc3_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e331197abdc3_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e331197abdc3_42.response = .yes :=
  triggered_iff check_e331197abdc3_42 e
example : tests check_e331197abdc3_42 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四十六条（节选）　违反本条例规定，发包方有下列行为之一的，由县级人民政府农业、林业等农村土地承包管理部门，乡、镇人民政府责令限期改正。
按条内指引核对完整前件与指定办理分支
-/
def check_178af47c225c_46 : Rule :=
  ⟨"违反本条例规定，发包方有下列行为之一的", "由县级人民政府农业、林业等农村土地承包管理部门，乡、镇人民政府责令限期改正", .assignment⟩
theorem rule_178af47c225c_46 (e : Evidence) :
    applyRule check_178af47c225c_46 e = result check_178af47c225c_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_178af47c225c_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_178af47c225c_46.response = .yes :=
  triggered_iff check_178af47c225c_46 e
example : tests check_178af47c225c_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四十八条（节选）　依照法律、行政法规规定应当对违法改变土地用途的承包方或者土地流转受让方给予行政处罚或者作出其他处理决定，而有关行政管理部门不作为的，上级人民政府有关行政管理部门有权责令有关行政管理部门作出行政处理决定或者直接给予行政处罚，并给予有关行政管理部门的负责人行政处分。
按条内指引核对完整前件与行权分支
-/
def check_178af47c225c_48 : Rule :=
  ⟨"依照法律、行政法规规定应当对违法改变土地用途的承包方或者土地流转受让方给予行政处罚或者作出其他处理决定，而有关行政管理部门不作为的", "上级人民政府有关行政管理部门有权责令有关行政管理部门作出行政处理决定或者直接给予行政处罚，并给予有关行政管理部门的负责人行政处分", .right⟩
theorem rule_178af47c225c_48 (e : Evidence) :
    applyRule check_178af47c225c_48 e = result check_178af47c225c_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_178af47c225c_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_178af47c225c_48.response = .yes :=
  triggered_iff check_178af47c225c_48 e
example : tests check_178af47c225c_48 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五十五条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_8cc259167bfe_55 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_8cc259167bfe_55 (e : Evidence) :
    applyRule check_8cc259167bfe_55 e = result check_8cc259167bfe_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8cc259167bfe_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8cc259167bfe_55.response = .yes :=
  triggered_iff check_8cc259167bfe_55 e
example : tests check_8cc259167bfe_55 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第七十七条（节选）　各级人民政府及其有关部门有下列行为之一的，由监察机关或者上级部门责令改正，通报批评；
按条内指引核对完整前件与指定办理分支
-/
def check_0713ee63705a_77 : Rule :=
  ⟨"各级人民政府及其有关部门有下列行为之一的", "由监察机关或者上级部门责令改正，通报批评", .assignment⟩
theorem rule_0713ee63705a_77 (e : Evidence) :
    applyRule check_0713ee63705a_77 e = result check_0713ee63705a_77.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0713ee63705a_77.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0713ee63705a_77.response = .yes :=
  triggered_iff check_0713ee63705a_77 e
example : tests check_0713ee63705a_77 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第二十二条（节选）　核定公布为文物保护单位的纪念建筑物、古建筑或者代表性建筑，可以作为博物馆、纪念馆或者参观游览场所向社会开放的，其所有人或者管理人、使用人应当制定具体保护措施，并接受人民政府文物行政主管部门的指导和监督。
按条内指引核对完整前件与应办分支
-/
def check_b2b559d2d279_22 : Rule :=
  ⟨"核定公布为文物保护单位的纪念建筑物、古建筑或者代表性建筑，可以作为博物馆、纪念馆或者参观游览场所向社会开放的", "其所有人或者管理人、使用人应当制定具体保护措施，并接受人民政府文物行政主管部门的指导和监督", .duty⟩
theorem rule_b2b559d2d279_22 (e : Evidence) :
    applyRule check_b2b559d2d279_22 e = result check_b2b559d2d279_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b2b559d2d279_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b2b559d2d279_22.response = .yes :=
  triggered_iff check_b2b559d2d279_22 e
example : tests check_b2b559d2d279_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第二十七条（节选）　县级以上人民政府气象主管机构和其他有关部门的工作人员违反本办法规定，有下列行为之一的，由其所在单位或者上级主管机构对直接责任人员给予行政处分；
按条内指引核对完整前件与指定办理分支
-/
def check_39d6bb55eb58_27 : Rule :=
  ⟨"县级以上人民政府气象主管机构和其他有关部门的工作人员违反本办法规定，有下列行为之一的", "由其所在单位或者上级主管机构对直接责任人员给予行政处分", .assignment⟩
theorem rule_39d6bb55eb58_27 (e : Evidence) :
    applyRule check_39d6bb55eb58_27 e = result check_39d6bb55eb58_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39d6bb55eb58_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39d6bb55eb58_27.response = .yes :=
  triggered_iff check_39d6bb55eb58_27 e
example : tests check_39d6bb55eb58_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第八条（节选）　矿山建设单位和施工单位必须按照批准的设计文件施工，需要修改或者变更设计文件涉及安全设施的，必须经参加审查的劳动行政主管部门重新审查。
按条内指引核对完整前件与应办分支
-/
def check_c27ae4528192_8 : Rule :=
  ⟨"矿山建设单位和施工单位必须按照批准的设计文件施工，需要修改或者变更设计文件涉及安全设施的", "必须经参加审查的劳动行政主管部门重新审查", .duty⟩
theorem rule_c27ae4528192_8 (e : Evidence) :
    applyRule check_c27ae4528192_8 e = result check_c27ae4528192_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c27ae4528192_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c27ae4528192_8.response = .yes :=
  triggered_iff check_c27ae4528192_8 e
example : tests check_c27ae4528192_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第四十七条（节选）　当事人对行政处罚决定不服的，可依法申请复议或者提起诉讼，逾期不申请复议、也不向人民法院起诉、又不履行处罚决定的，作出处罚决定的机关可以申请人民法院强制执行或者依法强制执行。
按条内指引核对完整前件与可选分支
-/
def check_b963c3a0416f_47 : Rule :=
  ⟨"当事人对行政处罚决定不服的，可依法申请复议或者提起诉讼，逾期不申请复议、也不向人民法院起诉、又不履行处罚决定的", "作出处罚决定的机关可以申请人民法院强制执行或者依法强制执行", .option⟩
theorem rule_b963c3a0416f_47 (e : Evidence) :
    applyRule check_b963c3a0416f_47 e = result check_b963c3a0416f_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b963c3a0416f_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b963c3a0416f_47.response = .yes :=
  triggered_iff check_b963c3a0416f_47 e
example : tests check_b963c3a0416f_47 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746c5cf4530c54
原文节选
第二十五条（节选）　依法可以减缴或者免缴海域使用金的，申请人应当向批准用海的人民政府海洋行政主管部门提交海域使用金减免申请和有关证明材料；
按条内指引核对完整前件与应办分支
-/
def check_67c069c82dd8_25 : Rule :=
  ⟨"依法可以减缴或者免缴海域使用金的", "申请人应当向批准用海的人民政府海洋行政主管部门提交海域使用金减免申请和有关证明材料", .duty⟩
theorem rule_67c069c82dd8_25 (e : Evidence) :
    applyRule check_67c069c82dd8_25 e = result check_67c069c82dd8_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67c069c82dd8_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67c069c82dd8_25.response = .yes :=
  triggered_iff check_67c069c82dd8_25 e
example : tests check_67c069c82dd8_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第五十九条（节选）　经营者以合同、通知、声明、店堂告示、广告等方式作出承诺的，应当作为解决争议的依据，存在两种以上解释的，应当作出有利于消费者的解释。
按条内指引核对完整前件与应办分支
-/
def check_e832468b6ebf_59 : Rule :=
  ⟨"经营者以合同、通知、声明、店堂告示、广告等方式作出承诺的，应当作为解决争议的依据，存在两种以上解释的", "应当作出有利于消费者的解释", .duty⟩
theorem rule_e832468b6ebf_59 (e : Evidence) :
    applyRule check_e832468b6ebf_59 e = result check_e832468b6ebf_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e832468b6ebf_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e832468b6ebf_59.response = .yes :=
  triggered_iff check_e832468b6ebf_59 e
example : tests check_e832468b6ebf_59 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第五十三条（节选）　抢险抢修人员在处理燃气事故紧急情况时，对影响抢险抢修的有关设施在最大限度地减少损失的情况下可以拆除。
按条内指引核对完整前件与可选分支
-/
def check_b321c6bf1871_53 : Rule :=
  ⟨"抢险抢修人员在处理燃气事故紧急情况时", "对影响抢险抢修的有关设施在最大限度地减少损失的情况下可以拆除", .option⟩
theorem rule_b321c6bf1871_53 (e : Evidence) :
    applyRule check_b321c6bf1871_53 e = result check_b321c6bf1871_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b321c6bf1871_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b321c6bf1871_53.response = .yes :=
  triggered_iff check_b321c6bf1871_53 e
example : tests check_b321c6bf1871_53 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128772c41351b
原文节选
第十五条（节选）　公共场所或者公共交通工具内发生赌博活动，其直接责任人或者单位主要负责人具有前款情形的，除按照前款规定处罚外，公安机关应当责令单位限期整改。
按条内指引核对完整前件与应办分支
-/
def check_993d59fb52a0_15 : Rule :=
  ⟨"公共场所或者公共交通工具内发生赌博活动，其直接责任人或者单位主要负责人具有前款情形的", "除按照前款规定处罚外，公安机关应当责令单位限期整改", .duty⟩
theorem rule_993d59fb52a0_15 (e : Evidence) :
    applyRule check_993d59fb52a0_15 e = result check_993d59fb52a0_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_993d59fb52a0_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_993d59fb52a0_15.response = .yes :=
  triggered_iff check_993d59fb52a0_15 e
example : tests check_993d59fb52a0_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第十九条（节选）　操作人员应当持证上岗的，按照省计量行政主管部门的规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_e319d6a5d829_19 : Rule :=
  ⟨"操作人员应当持证上岗的", "按照省计量行政主管部门的规定执行", .referral⟩
theorem rule_e319d6a5d829_19 (e : Evidence) :
    applyRule check_e319d6a5d829_19 e = result check_e319d6a5d829_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e319d6a5d829_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e319d6a5d829_19.response = .yes :=
  triggered_iff check_e319d6a5d829_19 e
example : tests check_e319d6a5d829_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第六十一条（节选）　有关社会组织、机构及其工作人员虐待、歧视接受社会观护的未成年人，或者出具虚假社会调查、心理测评报告的，由民政、司法行政等部门对直接负责的主管人员或者其他直接责任人员依法给予处分，构成违反治安管理行为的，由公安机关依法予以治安管理处罚。
按条内指引核对完整前件与指定办理分支
-/
def check_b7359f663cf3_61 : Rule :=
  ⟨"有关社会组织、机构及其工作人员虐待、歧视接受社会观护的未成年人，或者出具虚假社会调查、心理测评报告的，由民政、司法行政等部门对直接负责的主管人员或者其他直接责任人员依法给予处分，构成违反治安管理行为的", "由公安机关依法予以治安管理处罚", .assignment⟩
theorem rule_b7359f663cf3_61 (e : Evidence) :
    applyRule check_b7359f663cf3_61 e = result check_b7359f663cf3_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b7359f663cf3_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b7359f663cf3_61.response = .yes :=
  triggered_iff check_b7359f663cf3_61 e
example : tests check_b7359f663cf3_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
