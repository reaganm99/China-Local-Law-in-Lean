import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三条（节选）　自贸试验区应当坚持新发展理念，突出先行先试，以制度创新为核心，以可复制可推广为基本要求，加快建设贯通南北、连接东西的现代立体交通体系和现代物流体系，成为服务“一带一路”建设的现代综合交通枢纽、全面改革开放试验田和内陆开放型经济示范区。
明确要求的主语或事项与履行记录
-/
def check_47349151b751_3 : Rule :=
  ⟨"自贸试验区", .subject, "应当坚持新发展理念，突出先行先试，以制度创新为核心，以可复制可推广为基本要求，加快建设贯通南北、连接东西的现代立体交通体系和现代物流体系，成为服务“一带一路”建设的现代综合交通枢纽、全面改革开放试验田和内陆开放型经济示范区"⟩
theorem rule_47349151b751_3 (e : Evidence) :
    review check_47349151b751_3 e = .supports ↔ e.scope check_47349151b751_3.lead = .yes ∧
      e.subject check_47349151b751_3.lead = .yes ∧ frameMatches check_47349151b751_3 e = .yes ∧ e.excepted = .no ∧
      found check_47349151b751_3 e true = true ∧ found check_47349151b751_3 e false = false :=
  support_iff check_47349151b751_3 e
set_option maxRecDepth 4096 in
example : tests check_47349151b751_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十七条（节选）　自贸试验区应当按照风险可控、服务实体经济的原则，根据“一带一路”建设、多式联运和跨境电子商务、国际贸易的需要，扩大金融领域对外开放，通过跨境金融结算、跨境人民币业务等金融创新，发展金融新业态，推动人民币国际化和贸易发展。
明确要求的主语或事项与履行记录
-/
def check_47349151b751_27 : Rule :=
  ⟨"自贸试验区", .subject, "应当按照风险可控、服务实体经济的原则，根据“一带一路”建设、多式联运和跨境电子商务、国际贸易的需要，扩大金融领域对外开放，通过跨境金融结算、跨境人民币业务等金融创新，发展金融新业态，推动人民币国际化和贸易发展"⟩
theorem rule_47349151b751_27 (e : Evidence) :
    review check_47349151b751_27 e = .supports ↔ e.scope check_47349151b751_27.lead = .yes ∧
      e.subject check_47349151b751_27.lead = .yes ∧ frameMatches check_47349151b751_27 e = .yes ∧ e.excepted = .no ∧
      found check_47349151b751_27 e true = true ∧ found check_47349151b751_27 e false = false :=
  support_iff check_47349151b751_27 e
example : tests check_47349151b751_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十八条（节选）　自贸试验区应当发展以一单制为核心的便捷国际多式联运模式，建设承载一单制电子标签赋码及信息汇集、共享、监测等功能的公共服务平台或者综合信息服务平台,采取一站托运、一次收费、一单到底的联运服务模式,实现不同运输方式、不同企业间多式联运信息以及政府公共信息开放共享和互联互通。
明确要求的主语或事项与履行记录
-/
def check_47349151b751_38 : Rule :=
  ⟨"自贸试验区", .subject, "应当发展以一单制为核心的便捷国际多式联运模式，建设承载一单制电子标签赋码及信息汇集、共享、监测等功能的公共服务平台或者综合信息服务平台,采取一站托运、一次收费、一单到底的联运服务模式,实现不同运输方式、不同企业间多式联运信息以及政府公共信息开放共享和互联互通"⟩
theorem rule_47349151b751_38 (e : Evidence) :
    review check_47349151b751_38 e = .supports ↔ e.scope check_47349151b751_38.lead = .yes ∧
      e.subject check_47349151b751_38.lead = .yes ∧ frameMatches check_47349151b751_38 e = .yes ∧ e.excepted = .no ∧
      found check_47349151b751_38 e true = true ∧ found check_47349151b751_38 e false = false :=
  support_iff check_47349151b751_38 e
set_option maxRecDepth 4096 in
example : tests check_47349151b751_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十一条（节选）　自贸试验区应当加强与“一带一路”沿线国家和地区自贸园区合作，探索建立双方口岸之间以信息互换、监管互认、执法互助为基本内容的合作机制。
明确要求的主语或事项与履行记录
-/
def check_47349151b751_41 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强与“一带一路”沿线国家和地区自贸园区合作，探索建立双方口岸之间以信息互换、监管互认、执法互助为基本内容的合作机制"⟩
theorem rule_47349151b751_41 (e : Evidence) :
    review check_47349151b751_41 e = .supports ↔ e.scope check_47349151b751_41.lead = .yes ∧
      e.subject check_47349151b751_41.lead = .yes ∧ frameMatches check_47349151b751_41 e = .yes ∧ e.excepted = .no ∧
      found check_47349151b751_41 e true = true ∧ found check_47349151b751_41 e false = false :=
  support_iff check_47349151b751_41 e
example : tests check_47349151b751_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十条（节选）　省人大常委会任免的省人大常委会副秘书长，办事机构和工作机构主任、副主任，省人大常委会代表资格审查委员会主任委员、副主任委员，省人民代表大会专门委员会的副主任委员，省人民政府组成人员，省监察委员会副主任、委员，省高级人民法院副院长、济源中级人民法院院长、郑州铁路运输中级法院院长，省人民检察院副检察长、省人民检察院分院检察长，批准任免的设区的市、济源市人民检察院检察长应当逐人表决。
明确要求的主语或事项与履行记录
-/
def check_a3d9d05d8c08_40 : Rule :=
  ⟨"省人大常委会任免的省人大常委会副秘书长，办事机构和工作机构主任、副主任，省人大常委会代表资格审查委员会主任委员、副主任委员，省人民代表大会专门委员会的副主任委员，省人民政府组成人员，省监察委员会副主任、委员，省高级人民法院副院长、济源中级人民法院院长、郑州铁路运输中级法院院长，省人民检察院副检察长、省人民检察院分院检察长，批准任免的设区的市、济源市人民检察院检察长", .subject, "应当逐人表决"⟩
theorem rule_a3d9d05d8c08_40 (e : Evidence) :
    review check_a3d9d05d8c08_40 e = .supports ↔ e.scope check_a3d9d05d8c08_40.lead = .yes ∧
      e.subject check_a3d9d05d8c08_40.lead = .yes ∧ frameMatches check_a3d9d05d8c08_40 e = .yes ∧ e.excepted = .no ∧
      found check_a3d9d05d8c08_40 e true = true ∧ found check_a3d9d05d8c08_40 e false = false :=
  support_iff check_a3d9d05d8c08_40 e
example : tests check_a3d9d05d8c08_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第八条（节选）　城市的广场、公园、主要道路、治安复杂区域的路段和路口，地下人行通道、过街天桥、隧道、地铁、大型桥梁，以及乡镇的主要街道、治安复杂区域的路段和路口等，应当安装相应的技防系统。
明确要求的主语或事项与履行记录
-/
def check_c5560bdb8e23_8 : Rule :=
  ⟨"城市的广场、公园、主要道路、治安复杂区域的路段和路口，地下人行通道、过街天桥、隧道、地铁、大型桥梁，以及乡镇的主要街道、治安复杂区域的路段和路口等，", .subject, "应当安装相应的技防系统"⟩
theorem rule_c5560bdb8e23_8 (e : Evidence) :
    review check_c5560bdb8e23_8 e = .supports ↔ e.scope check_c5560bdb8e23_8.lead = .yes ∧
      e.subject check_c5560bdb8e23_8.lead = .yes ∧ frameMatches check_c5560bdb8e23_8 e = .yes ∧ e.excepted = .no ∧
      found check_c5560bdb8e23_8 e true = true ∧ found check_c5560bdb8e23_8 e false = false :=
  support_iff check_c5560bdb8e23_8 e
example : tests check_c5560bdb8e23_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省公共安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842e3a2025f
原文节选
第十九条（节选）　使用技防系统的单位及其工作人员，对涉及的国家秘密、商业秘密、公民隐私以及用户明确要求保密的资料、信息、技术等，应当保守秘密。
明确要求的主语或事项与履行记录
-/
def check_c5560bdb8e23_19 : Rule :=
  ⟨"使用技防系统的单位及其工作人员，对涉及的国家秘密、商业秘密、公民隐私以及用户明确要求保密的资料、信息、技术等，", .subject, "应当保守秘密"⟩
theorem rule_c5560bdb8e23_19 (e : Evidence) :
    review check_c5560bdb8e23_19 e = .supports ↔ e.scope check_c5560bdb8e23_19.lead = .yes ∧
      e.subject check_c5560bdb8e23_19.lead = .yes ∧ frameMatches check_c5560bdb8e23_19 e = .yes ∧ e.excepted = .no ∧
      found check_c5560bdb8e23_19 e true = true ∧ found check_c5560bdb8e23_19 e false = false :=
  support_iff check_c5560bdb8e23_19 e
example : tests check_c5560bdb8e23_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第四十八条（节选）　县级以上人民政府卫生健康、民政部门应当整合中医医疗、康复、养老和护理资源，根据老年人体质和健康状况，提供中医养生保健、疾病防治等健康指导，推动中医医院与老年护理院、康复机构等开展合作，推动二级以上中医医院开设老年医学科，增加老年服务资源，提供具有中医药特色的健康养老服务。
明确要求的主语或事项与履行记录
-/
def check_6c7ad6bbc85f_48 : Rule :=
  ⟨"县级以上人民政府卫生健康、民政部门", .subject, "应当整合中医医疗、康复、养老和护理资源，根据老年人体质和健康状况，提供中医养生保健、疾病防治等健康指导，推动中医医院与老年护理院、康复机构等开展合作，推动二级以上中医医院开设老年医学科，增加老年服务资源，提供具有中医药特色的健康养老服务"⟩
theorem rule_6c7ad6bbc85f_48 (e : Evidence) :
    review check_6c7ad6bbc85f_48 e = .supports ↔ e.scope check_6c7ad6bbc85f_48.lead = .yes ∧
      e.subject check_6c7ad6bbc85f_48.lead = .yes ∧ frameMatches check_6c7ad6bbc85f_48 e = .yes ∧ e.excepted = .no ∧
      found check_6c7ad6bbc85f_48 e true = true ∧ found check_6c7ad6bbc85f_48 e false = false :=
  support_iff check_6c7ad6bbc85f_48 e
set_option maxRecDepth 4096 in
example : tests check_6c7ad6bbc85f_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第二条（节选）　经营者以外的组织和个人，从事与市场竞争有关活动，也必须遵守本条例。
明确要求的主语或事项与履行记录
-/
def check_3f887d66067d_2 : Rule :=
  ⟨"经营者以外的组织和个人，从事与市场竞争有关活动，也", .subject, "必须遵守本条例"⟩
theorem rule_3f887d66067d_2 (e : Evidence) :
    review check_3f887d66067d_2 e = .supports ↔ e.scope check_3f887d66067d_2.lead = .yes ∧
      e.subject check_3f887d66067d_2.lead = .yes ∧ frameMatches check_3f887d66067d_2 e = .yes ∧ e.excepted = .no ∧
      found check_3f887d66067d_2 e true = true ∧ found check_3f887d66067d_2 e false = false :=
  support_iff check_3f887d66067d_2 e
example : tests check_3f887d66067d_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第三十五条（节选）　公民应当遵守诊疗制度和医疗卫生服务秩序，尊重医疗卫生人员，依法享有知情同意权和隐私权。
明确要求的主语或事项与履行记录
-/
def check_d03b0556b916_35 : Rule :=
  ⟨"公民", .subject, "应当遵守诊疗制度和医疗卫生服务秩序，尊重医疗卫生人员，依法享有知情同意权和隐私权"⟩
theorem rule_d03b0556b916_35 (e : Evidence) :
    review check_d03b0556b916_35 e = .supports ↔ e.scope check_d03b0556b916_35.lead = .yes ∧
      e.subject check_d03b0556b916_35.lead = .yes ∧ frameMatches check_d03b0556b916_35 e = .yes ∧ e.excepted = .no ∧
      found check_d03b0556b916_35 e true = true ∧ found check_d03b0556b916_35 e false = false :=
  support_iff check_d03b0556b916_35 e
example : tests check_d03b0556b916_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第十九条（节选）　生产经营单位新建、改建、扩建工程项目（以下统称建设项目）的安全设施,必须与主体工程同时设计、同时施工、同时投入生产和使用。
明确要求的主语或事项与履行记录
-/
def check_7112b0c8b543_19 : Rule :=
  ⟨"生产经营单位新建、改建、扩建工程项目（以下统称建设项目）的安全设施,", .subject, "必须与主体工程同时设计、同时施工、同时投入生产和使用"⟩
theorem rule_7112b0c8b543_19 (e : Evidence) :
    review check_7112b0c8b543_19 e = .supports ↔ e.scope check_7112b0c8b543_19.lead = .yes ∧
      e.subject check_7112b0c8b543_19.lead = .yes ∧ frameMatches check_7112b0c8b543_19 e = .yes ∧ e.excepted = .no ∧
      found check_7112b0c8b543_19 e true = true ∧ found check_7112b0c8b543_19 e false = false :=
  support_iff check_7112b0c8b543_19 e
example : tests check_7112b0c8b543_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843d5c20351
原文节选
第十六条（节选）　确定发生疫病时，应当迅速采取控制、扑灭措施，并及时逐级上报。
明确要求的办理场合与履行记录
-/
def check_7cfaf9c5b680_16 : Rule :=
  ⟨"确定发生疫病时，", .event, "应当迅速采取控制、扑灭措施，并及时逐级上报"⟩
theorem rule_7cfaf9c5b680_16 (e : Evidence) :
    review check_7cfaf9c5b680_16 e = .supports ↔ e.scope check_7cfaf9c5b680_16.lead = .yes ∧
      e.subject check_7cfaf9c5b680_16.lead = .yes ∧ frameMatches check_7cfaf9c5b680_16 e = .yes ∧ e.excepted = .no ∧
      found check_7cfaf9c5b680_16 e true = true ∧ found check_7cfaf9c5b680_16 e false = false :=
  support_iff check_7cfaf9c5b680_16 e
example : tests check_7cfaf9c5b680_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第四条（节选）　矿山企业（包括个体采矿）应当严格按照《矿山安全法》和本办法的规定，结合矿山生产，采取切实有效的措施，杜绝事故发生，保证安全生产。
明确要求的主语或事项与履行记录
-/
def check_6ecc53321c72_4 : Rule :=
  ⟨"矿山企业（包括个体采矿）", .subject, "应当严格按照《矿山安全法》和本办法的规定，结合矿山生产，采取切实有效的措施，杜绝事故发生，保证安全生产"⟩
theorem rule_6ecc53321c72_4 (e : Evidence) :
    review check_6ecc53321c72_4 e = .supports ↔ e.scope check_6ecc53321c72_4.lead = .yes ∧
      e.subject check_6ecc53321c72_4.lead = .yes ∧ frameMatches check_6ecc53321c72_4 e = .yes ∧ e.excepted = .no ∧
      found check_6ecc53321c72_4 e true = true ∧ found check_6ecc53321c72_4 e false = false :=
  support_iff check_6ecc53321c72_4 e
example : tests check_6ecc53321c72_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第八条（节选）　矿山建设工程（包括新建、改建、扩建和技术改造，下同）必须有保障生产安全、预防事故和职业危害的安全设施。
明确要求的主语或事项与履行记录
-/
def check_6ecc53321c72_8 : Rule :=
  ⟨"矿山建设工程（包括新建、改建、扩建和技术改造，下同）", .subject, "必须有保障生产安全、预防事故和职业危害的安全设施"⟩
theorem rule_6ecc53321c72_8 (e : Evidence) :
    review check_6ecc53321c72_8 e = .supports ↔ e.scope check_6ecc53321c72_8.lead = .yes ∧
      e.subject check_6ecc53321c72_8.lead = .yes ∧ frameMatches check_6ecc53321c72_8 e = .yes ∧ e.excepted = .no ∧
      found check_6ecc53321c72_8 e true = true ∧ found check_6ecc53321c72_8 e false = false :=
  support_iff check_6ecc53321c72_8 e
example : tests check_6ecc53321c72_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第二十八条（节选）　给当事人造成损失的，应当依法赔偿；
明确要求的前件与履行记录
-/
def check_1dfc8830a085_28 : Rule :=
  ⟨"给当事人造成损失的，", .condition, "应当依法赔偿"⟩
theorem rule_1dfc8830a085_28 (e : Evidence) :
    review check_1dfc8830a085_28 e = .supports ↔ e.scope check_1dfc8830a085_28.lead = .yes ∧
      e.subject check_1dfc8830a085_28.lead = .yes ∧ frameMatches check_1dfc8830a085_28 e = .yes ∧ e.excepted = .no ∧
      found check_1dfc8830a085_28 e true = true ∧ found check_1dfc8830a085_28 e false = false :=
  support_iff check_1dfc8830a085_28 e
example : tests check_1dfc8830a085_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第十五条（节选）　各级广播、电视台站和当地人民政府指定的报纸应当安排专门的时间或者版面，每天播发或刊登公众气象预报或者灾害性天气警报。
明确要求的主语或事项与履行记录
-/
def check_62eec632d8a4_15 : Rule :=
  ⟨"各级广播、电视台站和当地人民政府指定的报纸", .subject, "应当安排专门的时间或者版面，每天播发或刊登公众气象预报或者灾害性天气警报"⟩
theorem rule_62eec632d8a4_15 (e : Evidence) :
    review check_62eec632d8a4_15 e = .supports ↔ e.scope check_62eec632d8a4_15.lead = .yes ∧
      e.subject check_62eec632d8a4_15.lead = .yes ∧ frameMatches check_62eec632d8a4_15 e = .yes ∧ e.excepted = .no ∧
      found check_62eec632d8a4_15 e true = true ∧ found check_62eec632d8a4_15 e false = false :=
  support_iff check_62eec632d8a4_15 e
example : tests check_62eec632d8a4_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37e4ad6c0753
原文节选
第二十条（节选）　高层建筑、电力设施、计算机设备和网络系统、易燃易爆物资仓储场所，以及其他需要防雷的建筑物、构筑物和设施，必须按照国家和本省有关防雷技术要求采取防雷措施。
明确要求的主语或事项与履行记录
-/
def check_62eec632d8a4_20 : Rule :=
  ⟨"高层建筑、电力设施、计算机设备和网络系统、易燃易爆物资仓储场所，以及其他需要防雷的建筑物、构筑物和设施，", .subject, "必须按照国家和本省有关防雷技术要求采取防雷措施"⟩
theorem rule_62eec632d8a4_20 (e : Evidence) :
    review check_62eec632d8a4_20 e = .supports ↔ e.scope check_62eec632d8a4_20.lead = .yes ∧
      e.subject check_62eec632d8a4_20.lead = .yes ∧ frameMatches check_62eec632d8a4_20 e = .yes ∧ e.excepted = .no ∧
      found check_62eec632d8a4_20 e true = true ∧ found check_62eec632d8a4_20 e false = false :=
  support_iff check_62eec632d8a4_20 e
example : tests check_62eec632d8a4_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第二十五条（节选）　各级气象主管机构及其所属的气象台站应当提高气象灾害预报、警报的准确性、及时性和服务水平。
明确要求的主语或事项与履行记录
-/
def check_c040931188e8_25 : Rule :=
  ⟨"各级气象主管机构及其所属的气象台站", .subject, "应当提高气象灾害预报、警报的准确性、及时性和服务水平"⟩
theorem rule_c040931188e8_25 (e : Evidence) :
    review check_c040931188e8_25 e = .supports ↔ e.scope check_c040931188e8_25.lead = .yes ∧
      e.subject check_c040931188e8_25.lead = .yes ∧ frameMatches check_c040931188e8_25 e = .yes ∧ e.excepted = .no ∧
      found check_c040931188e8_25 e true = true ∧ found check_c040931188e8_25 e false = false :=
  support_iff check_c040931188e8_25 e
example : tests check_c040931188e8_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736bf334430053
原文节选
第三十二条（节选）　广播、电视、报纸、信息网络等媒体应当准确、及时地向社会传播气象灾害的发生、发展和应急处置情况。
明确要求的主语或事项与履行记录
-/
def check_c040931188e8_32 : Rule :=
  ⟨"广播、电视、报纸、信息网络等媒体", .subject, "应当准确、及时地向社会传播气象灾害的发生、发展和应急处置情况"⟩
theorem rule_c040931188e8_32 (e : Evidence) :
    review check_c040931188e8_32 e = .supports ↔ e.scope check_c040931188e8_32.lead = .yes ∧
      e.subject check_c040931188e8_32.lead = .yes ∧ frameMatches check_c040931188e8_32 e = .yes ∧ e.excepted = .no ∧
      found check_c040931188e8_32 e true = true ∧ found check_c040931188e8_32 e false = false :=
  support_iff check_c040931188e8_32 e
example : tests check_c040931188e8_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第十六条（节选）　城镇污水集中处理设施的运营单位，也应当取得排污许可证。
明确要求的主语或事项与履行记录
-/
def check_59572cad7cb7_16 : Rule :=
  ⟨"城镇污水集中处理设施的运营单位，也", .subject, "应当取得排污许可证"⟩
theorem rule_59572cad7cb7_16 (e : Evidence) :
    review check_59572cad7cb7_16 e = .supports ↔ e.scope check_59572cad7cb7_16.lead = .yes ∧
      e.subject check_59572cad7cb7_16.lead = .yes ∧ frameMatches check_59572cad7cb7_16 e = .yes ∧ e.excepted = .no ∧
      found check_59572cad7cb7_16 e true = true ∧ found check_59572cad7cb7_16 e false = false :=
  support_iff check_59572cad7cb7_16 e
example : tests check_59572cad7cb7_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第五十六条（节选）　对参加扑救火灾或者应急救援表现突出的人员，县级以上人民政府和有关部门应当给予表彰和奖励。
明确要求的主语或事项与履行记录
-/
def check_c61207ddad50_56 : Rule :=
  ⟨"对参加扑救火灾或者应急救援表现突出的人员，县级以上人民政府和有关部门", .subject, "应当给予表彰和奖励"⟩
theorem rule_c61207ddad50_56 (e : Evidence) :
    review check_c61207ddad50_56 e = .supports ↔ e.scope check_c61207ddad50_56.lead = .yes ∧
      e.subject check_c61207ddad50_56.lead = .yes ∧ frameMatches check_c61207ddad50_56 e = .yes ∧ e.excepted = .no ∧
      found check_c61207ddad50_56 e true = true ∧ found check_c61207ddad50_56 e false = false :=
  support_iff check_c61207ddad50_56 e
example : tests check_c61207ddad50_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第三十七条（节选）　给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予处分；
明确要求的前件与履行记录
-/
def check_0b11df94ac09_37 : Rule :=
  ⟨"给献血者健康造成损害的，", .condition, "应当依法赔偿，对直接负责的主管人员和其他直接责任人员，依法给予处分"⟩
theorem rule_0b11df94ac09_37 (e : Evidence) :
    review check_0b11df94ac09_37 e = .supports ↔ e.scope check_0b11df94ac09_37.lead = .yes ∧
      e.subject check_0b11df94ac09_37.lead = .yes ∧ frameMatches check_0b11df94ac09_37 e = .yes ∧ e.excepted = .no ∧
      found check_0b11df94ac09_37 e true = true ∧ found check_0b11df94ac09_37 e false = false :=
  support_iff check_0b11df94ac09_37 e
example : tests check_0b11df94ac09_37 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《河南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d95c2b1842
原文节选
第十七条（节选）　工会、共青团、妇联等人民团体应当结合自身特点，对其成员和联系的群众进行社会主义思想道德和法制教育，维护其合法权益，协助做好社会治安综合治理工作。
明确要求的主语或事项与履行记录
-/
def check_e3c15382db1c_17 : Rule :=
  ⟨"工会、共青团、妇联等人民团体", .subject, "应当结合自身特点，对其成员和联系的群众进行社会主义思想道德和法制教育，维护其合法权益，协助做好社会治安综合治理工作"⟩
theorem rule_e3c15382db1c_17 (e : Evidence) :
    review check_e3c15382db1c_17 e = .supports ↔ e.scope check_e3c15382db1c_17.lead = .yes ∧
      e.subject check_e3c15382db1c_17.lead = .yes ∧ frameMatches check_e3c15382db1c_17 e = .yes ∧ e.excepted = .no ∧
      found check_e3c15382db1c_17 e true = true ∧ found check_e3c15382db1c_17 e false = false :=
  support_iff check_e3c15382db1c_17 e
example : tests check_e3c15382db1c_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第四十八条（节选）　县级以上人民政府及其公安、民政、司法行政、卫生健康、城市管理等部门，应当加强对社区矫正对象、安置帮教对象、社区戒毒和社区康复人员、严重精神障碍患者、流浪乞讨人员等的服务和管理，落实教育矫正、安置帮教、职业培训、就业指导、困难帮扶、医疗救助、心理疏导等措施。
明确要求的主语或事项与履行记录
-/
def check_414b8e932f98_48 : Rule :=
  ⟨"县级以上人民政府及其公安、民政、司法行政、卫生健康、城市管理等部门，", .subject, "应当加强对社区矫正对象、安置帮教对象、社区戒毒和社区康复人员、严重精神障碍患者、流浪乞讨人员等的服务和管理，落实教育矫正、安置帮教、职业培训、就业指导、困难帮扶、医疗救助、心理疏导等措施"⟩
theorem rule_414b8e932f98_48 (e : Evidence) :
    review check_414b8e932f98_48 e = .supports ↔ e.scope check_414b8e932f98_48.lead = .yes ∧
      e.subject check_414b8e932f98_48.lead = .yes ∧ frameMatches check_414b8e932f98_48 e = .yes ∧ e.excepted = .no ∧
      found check_414b8e932f98_48 e true = true ∧ found check_414b8e932f98_48 e false = false :=
  support_iff check_414b8e932f98_48 e
example : tests check_414b8e932f98_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第二十六条（节选）　戒毒工作应当采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员。
明确要求的主语或事项与履行记录
-/
def check_cfdbd5f9f651_26 : Rule :=
  ⟨"戒毒工作", .subject, "应当采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等措施，建立戒毒治疗、心理矫治、康复指导、救助服务兼备的工作体系，帮助吸毒人员戒除毒瘾，教育和挽救吸毒人员"⟩
theorem rule_cfdbd5f9f651_26 (e : Evidence) :
    review check_cfdbd5f9f651_26 e = .supports ↔ e.scope check_cfdbd5f9f651_26.lead = .yes ∧
      e.subject check_cfdbd5f9f651_26.lead = .yes ∧ frameMatches check_cfdbd5f9f651_26 e = .yes ∧ e.excepted = .no ∧
      found check_cfdbd5f9f651_26 e true = true ∧ found check_cfdbd5f9f651_26 e false = false :=
  support_iff check_cfdbd5f9f651_26 e
example : tests check_cfdbd5f9f651_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第二十八条（节选）　科普工作者完成的科普作品和获得的科普奖励，应当按照有关规定作为评定专业技术职务的依据之一。
明确要求的主语或事项与履行记录
-/
def check_0f80bf35f19a_28 : Rule :=
  ⟨"科普工作者完成的科普作品和获得的科普奖励，", .subject, "应当按照有关规定作为评定专业技术职务的依据之一"⟩
theorem rule_0f80bf35f19a_28 (e : Evidence) :
    review check_0f80bf35f19a_28 e = .supports ↔ e.scope check_0f80bf35f19a_28.lead = .yes ∧
      e.subject check_0f80bf35f19a_28.lead = .yes ∧ frameMatches check_0f80bf35f19a_28 e = .yes ∧ e.excepted = .no ∧
      found check_0f80bf35f19a_28 e true = true ∧ found check_0f80bf35f19a_28 e false = false :=
  support_iff check_0f80bf35f19a_28 e
example : tests check_0f80bf35f19a_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第四条（节选）　小作坊、小经营店和小摊点应当依照法律、法规、食品安全标准和本条例规定从事生产经营活动，对其生产经营的食品安全负责，保证所生产经营的食品卫生、无毒、无害。
明确要求的主语或事项与履行记录
-/
def check_a3d89c95c867_4 : Rule :=
  ⟨"小作坊、小经营店和小摊点", .subject, "应当依照法律、法规、食品安全标准和本条例规定从事生产经营活动，对其生产经营的食品安全负责，保证所生产经营的食品卫生、无毒、无害"⟩
theorem rule_a3d89c95c867_4 (e : Evidence) :
    review check_a3d89c95c867_4 e = .supports ↔ e.scope check_a3d89c95c867_4.lead = .yes ∧
      e.subject check_a3d89c95c867_4.lead = .yes ∧ frameMatches check_a3d89c95c867_4 e = .yes ∧ e.excepted = .no ∧
      found check_a3d89c95c867_4 e true = true ∧ found check_a3d89c95c867_4 e false = false :=
  support_iff check_a3d89c95c867_4 e
example : tests check_a3d89c95c867_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文节选
第三条（节选）　当口罩出现脏污、损坏等情况时，应当及时更换。
明确要求的办理场合与履行记录
-/
def check_ff0cf9089b30_3 : Rule :=
  ⟨"当口罩出现脏污、损坏等情况时，", .event, "应当及时更换"⟩
theorem rule_ff0cf9089b30_3 (e : Evidence) :
    review check_ff0cf9089b30_3 e = .supports ↔ e.scope check_ff0cf9089b30_3.lead = .yes ∧
      e.subject check_ff0cf9089b30_3.lead = .yes ∧ frameMatches check_ff0cf9089b30_3 e = .yes ∧ e.excepted = .no ∧
      found check_ff0cf9089b30_3 e true = true ∧ found check_ff0cf9089b30_3 e false = false :=
  support_iff check_ff0cf9089b30_3 e
example : tests check_ff0cf9089b30_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第二十九条（节选）　高速公路发生突发事件，所在地县级以上人民政府应当会同省、设区的市交通运输主管部门、公安机关和高速公路经营者按照应急预案的要求，组织交通运输、公安、应急、卫生健康等部门及时开展应急救援工作。
明确要求的主语或事项与履行记录
-/
def check_36a9e4726305_29 : Rule :=
  ⟨"高速公路发生突发事件，所在地县级以上人民政府", .subject, "应当会同省、设区的市交通运输主管部门、公安机关和高速公路经营者按照应急预案的要求，组织交通运输、公安、应急、卫生健康等部门及时开展应急救援工作"⟩
theorem rule_36a9e4726305_29 (e : Evidence) :
    review check_36a9e4726305_29 e = .supports ↔ e.scope check_36a9e4726305_29.lead = .yes ∧
      e.subject check_36a9e4726305_29.lead = .yes ∧ frameMatches check_36a9e4726305_29 e = .yes ∧ e.excepted = .no ∧
      found check_36a9e4726305_29 e true = true ∧ found check_36a9e4726305_29 e false = false :=
  support_iff check_36a9e4726305_29 e
example : tests check_36a9e4726305_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
