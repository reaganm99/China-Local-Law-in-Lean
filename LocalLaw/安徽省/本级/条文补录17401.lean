import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安徽省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4a2bb8cb0959
原文节选
第十六条（节选）　主席团第一次会议由省人民代表大会常务委员会主任召集并主持，会议推选主席团常务主席后，由主席团常务主席主持。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_718df954bca4_16 : Rule :=
  ⟨"主席团第一次会议由省人民代表大会常务委员会主任召集并主持，会议推选主席团常务主席后", "由主席团常务主席主持", .assignment⟩
theorem rule_718df954bca4_16 (e : Evidence) :
    applyRule check_718df954bca4_16 e = result check_718df954bca4_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_718df954bca4_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_718df954bca4_16.response = .yes :=
  triggered_iff check_718df954bca4_16 e
example : tests check_718df954bca4_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第三十九条（节选）　违反本条例规定，阻碍辅警履职或者对辅警及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ef64308d471f_39 : Rule :=
  ⟨"违反本条例规定，阻碍辅警履职或者对辅警及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为，构成违反治安管理行为的", "由公安机关依法给予治安管理处罚", .assignment⟩
theorem rule_ef64308d471f_39 (e : Evidence) :
    applyRule check_ef64308d471f_39 e = result check_ef64308d471f_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef64308d471f_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef64308d471f_39.response = .yes :=
  triggered_iff check_ef64308d471f_39 e
example : tests check_ef64308d471f_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第三十五条（节选）　选举日前，由选民推选出监票人和计票人。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_8238333422ae_35 : Rule :=
  ⟨"选举日前", "由选民推选出监票人和计票人", .assignment⟩
theorem rule_8238333422ae_35 (e : Evidence) :
    applyRule check_8238333422ae_35 e = result check_8238333422ae_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8238333422ae_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8238333422ae_35.response = .yes :=
  triggered_iff check_8238333422ae_35 e
example : tests check_8238333422ae_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第九条（节选）　连续使用不满二十年，或者虽满二十年但在二十年期满之前原所有者曾向现使用者或有关部门提出异议要求归还，经查证属实的，由县级人民政府依法确定土地所有权。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a790cf29f769_9 : Rule :=
  ⟨"连续使用不满二十年，或者虽满二十年但在二十年期满之前原所有者曾向现使用者或有关部门提出异议要求归还，经查证属实的", "由县级人民政府依法确定土地所有权", .assignment⟩
theorem rule_a790cf29f769_9 (e : Evidence) :
    applyRule check_a790cf29f769_9 e = result check_a790cf29f769_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a790cf29f769_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a790cf29f769_9.response = .yes :=
  triggered_iff check_a790cf29f769_9 e
example : tests check_a790cf29f769_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第三十五条（节选）　非居民燃气用户与燃气经营企业另有约定的，从其约定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_5a97323663a8_35 : Rule :=
  ⟨"非居民燃气用户与燃气经营企业另有约定的", "从其约定", .referral⟩
theorem rule_5a97323663a8_35 (e : Evidence) :
    applyRule check_5a97323663a8_35 e = result check_5a97323663a8_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a97323663a8_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a97323663a8_35.response = .yes :=
  triggered_iff check_5a97323663a8_35 e
example : tests check_5a97323663a8_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第五十条（节选）　违反本条例规定，学生不遵守所在学校安全管理制度或者实施欺凌、故意伤害等行为的，由学校根据具体情节和危害程度给予批评教育、教育惩戒或者纪律处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1e50f183f091_50 : Rule :=
  ⟨"违反本条例规定，学生不遵守所在学校安全管理制度或者实施欺凌、故意伤害等行为的", "由学校根据具体情节和危害程度给予批评教育、教育惩戒或者纪律处分", .assignment⟩
theorem rule_1e50f183f091_50 (e : Evidence) :
    applyRule check_1e50f183f091_50 e = result check_1e50f183f091_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e50f183f091_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e50f183f091_50.response = .yes :=
  triggered_iff check_1e50f183f091_50 e
example : tests check_1e50f183f091_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283636787610
原文节选
第三十四条（节选）　对拒绝协助或者阻碍代表依法执行代表职务的，对代表依法执行代表职务进行打击报复的，由本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会监督有关机关和组织依据《代表法》第四十四条规定处理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_18ed021294cb_34 : Rule :=
  ⟨"对拒绝协助或者阻碍代表依法执行代表职务的，对代表依法执行代表职务进行打击报复的", "由本级人民代表大会常务委员会或者乡、民族乡、镇人民代表大会监督有关机关和组织依据《代表法》第四十四条规定处理", .assignment⟩
theorem rule_18ed021294cb_34 (e : Evidence) :
    applyRule check_18ed021294cb_34 e = result check_18ed021294cb_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_18ed021294cb_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_18ed021294cb_34.response = .yes :=
  triggered_iff check_18ed021294cb_34 e
example : tests check_18ed021294cb_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十四条（节选）　拒不改正的，人民政府应当依法处理，并将处理结果书面通知工会。
条件或办理时点对应的完整前件与应办分支
-/
def check_62a0a78be093_44 : Rule :=
  ⟨"拒不改正的", "人民政府应当依法处理，并将处理结果书面通知工会", .duty⟩
theorem rule_62a0a78be093_44 (e : Evidence) :
    applyRule check_62a0a78be093_44 e = result check_62a0a78be093_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_62a0a78be093_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_62a0a78be093_44.response = .yes :=
  triggered_iff check_62a0a78be093_44 e
example : tests check_62a0a78be093_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第二十九条（节选）　情节严重的，由工商行政管理机关吊销营业执照。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a387c888d0f2_29 : Rule :=
  ⟨"情节严重的", "由工商行政管理机关吊销营业执照", .assignment⟩
theorem rule_a387c888d0f2_29 (e : Evidence) :
    applyRule check_a387c888d0f2_29 e = result check_a387c888d0f2_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a387c888d0f2_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a387c888d0f2_29.response = .yes :=
  triggered_iff check_a387c888d0f2_29 e
example : tests check_a387c888d0f2_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827a2ed6a64
原文节选
第五十二条（节选）　逾期仍未除治的，由林业行政主管部门依法组织代为除治，费用由林业生产经营者或者管护单位承担。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_60c97001bf12_52 : Rule :=
  ⟨"逾期仍未除治的", "由林业行政主管部门依法组织代为除治，费用由林业生产经营者或者管护单位承担", .assignment⟩
theorem rule_60c97001bf12_52 (e : Evidence) :
    applyRule check_60c97001bf12_52 e = result check_60c97001bf12_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60c97001bf12_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60c97001bf12_52.response = .yes :=
  triggered_iff check_60c97001bf12_52 e
example : tests check_60c97001bf12_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第三十一条（节选）　擅自通过传播媒体向社会公开发布气象预报、灾害性天气警报和带有预报结论或者意见的材料，构成谎报险情造成混乱的，由公安机关依照《中华人民共和国治安管理处罚法》处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_76b96af48ee4_31 : Rule :=
  ⟨"擅自通过传播媒体向社会公开发布气象预报、灾害性天气警报和带有预报结论或者意见的材料，构成谎报险情造成混乱的", "由公安机关依照《中华人民共和国治安管理处罚法》处罚", .assignment⟩
theorem rule_76b96af48ee4_31 (e : Evidence) :
    applyRule check_76b96af48ee4_31 e = result check_76b96af48ee4_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76b96af48ee4_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76b96af48ee4_31.response = .yes :=
  triggered_iff check_76b96af48ee4_31 e
example : tests check_76b96af48ee4_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834a96f74b3
原文节选
第七条（节选）　消费者在购买、使用商品或者接受服务时，有权要求经营者提供商品的价格、产地、生产者、用途、性能、规格、等级、主要成份、生产日期、有效期限、检验合格证明、使用方法说明书、售后服务，或者服务的内容、规格、费用、标准等情况。
条件或办理时点对应的完整前件与行权分支
-/
def check_eb3019d1c5c5_7 : Rule :=
  ⟨"消费者在购买、使用商品或者接受服务时", "有权要求经营者提供商品的价格、产地、生产者、用途、性能、规格、等级、主要成份、生产日期、有效期限、检验合格证明、使用方法说明书、售后服务，或者服务的内容、规格、费用、标准等情况", .right⟩
theorem rule_eb3019d1c5c5_7 (e : Evidence) :
    applyRule check_eb3019d1c5c5_7 e = result check_eb3019d1c5c5_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb3019d1c5c5_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb3019d1c5c5_7.response = .yes :=
  triggered_iff check_eb3019d1c5c5_7 e
example : tests check_eb3019d1c5c5_7 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第二十五条（节选）　未成立业主委员会的，应当及时告知全体业主，并报乡（镇）人民政府、街道办事处；
条件或办理时点对应的完整前件与应办分支
-/
def check_797aea3f5e44_25 : Rule :=
  ⟨"未成立业主委员会的", "应当及时告知全体业主，并报乡（镇）人民政府、街道办事处", .duty⟩
theorem rule_797aea3f5e44_25 (e : Evidence) :
    applyRule check_797aea3f5e44_25 e = result check_797aea3f5e44_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_797aea3f5e44_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_797aea3f5e44_25.response = .yes :=
  triggered_iff check_797aea3f5e44_25 e
example : tests check_797aea3f5e44_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c7849bd606b7
原文节选
第四十六条（节选）　依法被扣留的电动自行车，当事人提供被扣留车辆合法证明、补办相应手续或者接受相应处罚的，公安机关交通管理部门应当及时返还；
条件或办理时点对应的完整前件与应办分支
-/
def check_8b0b2a698710_46 : Rule :=
  ⟨"依法被扣留的电动自行车，当事人提供被扣留车辆合法证明、补办相应手续或者接受相应处罚的", "公安机关交通管理部门应当及时返还", .duty⟩
theorem rule_8b0b2a698710_46 (e : Evidence) :
    applyRule check_8b0b2a698710_46 e = result check_8b0b2a698710_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b0b2a698710_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b0b2a698710_46.response = .yes :=
  triggered_iff check_8b0b2a698710_46 e
example : tests check_8b0b2a698710_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第十八条（节选）　国家另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ba9d82092c0d_18 : Rule :=
  ⟨"国家另有规定的", "从其规定", .referral⟩
theorem rule_ba9d82092c0d_18 (e : Evidence) :
    applyRule check_ba9d82092c0d_18 e = result check_ba9d82092c0d_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ba9d82092c0d_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ba9d82092c0d_18.response = .yes :=
  triggered_iff check_ba9d82092c0d_18 e
example : tests check_ba9d82092c0d_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第四十一条（节选）　人民检察院对强制隔离戒毒场所执行强制隔离戒毒的工作进行监督，发现有违法行为的，应当通知强制隔离戒毒场所或者其主管部门纠正，并依法进行调查和处理。
条件或办理时点对应的完整前件与应办分支
-/
def check_5438c35b5889_41 : Rule :=
  ⟨"人民检察院对强制隔离戒毒场所执行强制隔离戒毒的工作进行监督，发现有违法行为的", "应当通知强制隔离戒毒场所或者其主管部门纠正，并依法进行调查和处理", .duty⟩
theorem rule_5438c35b5889_41 (e : Evidence) :
    applyRule check_5438c35b5889_41 e = result check_5438c35b5889_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5438c35b5889_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5438c35b5889_41.response = .yes :=
  triggered_iff check_5438c35b5889_41 e
example : tests check_5438c35b5889_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第四十三条（节选）　强制隔离戒毒人员所外就医期间，由户籍地或者现居住地公安派出所参照对社区戒毒人员的管理方式进行管理。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_5438c35b5889_43 : Rule :=
  ⟨"强制隔离戒毒人员所外就医期间", "由户籍地或者现居住地公安派出所参照对社区戒毒人员的管理方式进行管理", .assignment⟩
theorem rule_5438c35b5889_43 (e : Evidence) :
    applyRule check_5438c35b5889_43 e = result check_5438c35b5889_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5438c35b5889_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5438c35b5889_43.response = .yes :=
  triggered_iff check_5438c35b5889_43 e
example : tests check_5438c35b5889_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省预防接种管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761cf16e294816
原文节选
第十六条（节选）　需要在跨设区的市范围内或者全省范围内进行群体性预防接种的，由省人民政府卫生健康主管部门报经省人民政府决定，并报国务院卫生健康主管部门备案。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_03ed492b3fcc_16 : Rule :=
  ⟨"需要在跨设区的市范围内或者全省范围内进行群体性预防接种的", "由省人民政府卫生健康主管部门报经省人民政府决定，并报国务院卫生健康主管部门备案", .assignment⟩
theorem rule_03ed492b3fcc_16 (e : Evidence) :
    applyRule check_03ed492b3fcc_16 e = result check_03ed492b3fcc_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03ed492b3fcc_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03ed492b3fcc_16.response = .yes :=
  triggered_iff check_03ed492b3fcc_16 e
example : tests check_03ed492b3fcc_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
