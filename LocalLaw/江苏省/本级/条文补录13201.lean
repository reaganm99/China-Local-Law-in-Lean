import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第八十七条（节选）　街道办事处履行乡村振兴促进相关职责的，适用本条例关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_5137605e8517_87 : Rule :=
  ⟨"街道办事处履行乡村振兴促进相关职责的", "适用本条例关于乡镇人民政府的规定", .referral⟩
theorem rule_5137605e8517_87 (e : Evidence) :
    applyRule check_5137605e8517_87 e = result check_5137605e8517_87.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5137605e8517_87.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5137605e8517_87.response = .yes :=
  triggered_iff check_5137605e8517_87 e
example : tests check_5137605e8517_87 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第二十一条（节选）　夫妻双方为归侨或者香港特别行政区、澳门特别行政区、台湾地区居民，在本省定居，夫妻双方所生育的子女不在内地定居的，执行本条例规定时，不计入生育的子女数。
完整前件与适用依据分支
-/
def check_eb2e8e50a99c_21 : Rule :=
  ⟨"夫妻双方为归侨或者香港特别行政区、澳门特别行政区、台湾地区居民，在本省定居，夫妻双方所生育的子女不在内地定居的", "执行本条例规定时，不计入生育的子女数", .referral⟩
theorem rule_eb2e8e50a99c_21 (e : Evidence) :
    applyRule check_eb2e8e50a99c_21 e = result check_eb2e8e50a99c_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb2e8e50a99c_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb2e8e50a99c_21.response = .yes :=
  triggered_iff check_eb2e8e50a99c_21 e
example : tests check_eb2e8e50a99c_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b71fc8bca4533
原文节选
第十条（节选）　利用本单位的物质技术条件所完成的科技成果，单位与科技成果完成人以协议形式对科技成果的有关权益归属作出约定的，从其约定。
完整前件与适用依据分支
-/
def check_dffa907e08c8_10 : Rule :=
  ⟨"利用本单位的物质技术条件所完成的科技成果，单位与科技成果完成人以协议形式对科技成果的有关权益归属作出约定的", "从其约定", .referral⟩
theorem rule_dffa907e08c8_10 (e : Evidence) :
    applyRule check_dffa907e08c8_10 e = result check_dffa907e08c8_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dffa907e08c8_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dffa907e08c8_10.response = .yes :=
  triggered_iff check_dffa907e08c8_10 e
example : tests check_dffa907e08c8_10 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二条（节选）　法律、法规对宜兴陶瓷高质量发展中涉及的文物、非物质文化遗产、档案、历史文化名城名镇名村、传统工艺美术保护等另有规定的，还应当依照其规定执行。
完整前件与应办分支
-/
def check_31fb58e69907_2 : Rule :=
  ⟨"法律、法规对宜兴陶瓷高质量发展中涉及的文物、非物质文化遗产、档案、历史文化名城名镇名村、传统工艺美术保护等另有规定的", "还应当依照其规定执行", .duty⟩
theorem rule_31fb58e69907_2 (e : Evidence) :
    applyRule check_31fb58e69907_2 e = result check_31fb58e69907_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_31fb58e69907_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_31fb58e69907_2.response = .yes :=
  triggered_iff check_31fb58e69907_2 e
example : tests check_31fb58e69907_2 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd25b062899
原文节选
第十三条（节选）　未达到成活率要求的，由承担管护责任者或者有关责任单位予以补植。
完整前件与指定办理分支
-/
def check_b451e5b27fff_13 : Rule :=
  ⟨"未达到成活率要求的", "由承担管护责任者或者有关责任单位予以补植", .assignment⟩
theorem rule_b451e5b27fff_13 (e : Evidence) :
    applyRule check_b451e5b27fff_13 e = result check_b451e5b27fff_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b451e5b27fff_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b451e5b27fff_13.response = .yes :=
  triggered_iff check_b451e5b27fff_13 e
example : tests check_b451e5b27fff_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第三十三条（节选）　因国土空间规划调整或者城市建设造成农村城市化、公路街道化的，由有关县（市、区）交通运输主管部门、乡镇人民政府与城市道路管理部门协商后，将相应路段整体或者行车道以外部分移交城市道路管理部门管理。
完整前件与指定办理分支
-/
def check_d1053381eeca_33 : Rule :=
  ⟨"因国土空间规划调整或者城市建设造成农村城市化、公路街道化的", "由有关县（市、区）交通运输主管部门、乡镇人民政府与城市道路管理部门协商后，将相应路段整体或者行车道以外部分移交城市道路管理部门管理", .assignment⟩
theorem rule_d1053381eeca_33 (e : Evidence) :
    applyRule check_d1053381eeca_33 e = result check_d1053381eeca_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d1053381eeca_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d1053381eeca_33.response = .yes :=
  triggered_iff check_d1053381eeca_33 e
example : tests check_d1053381eeca_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e76b192696
原文节选
第五十二条（节选）　按照本条例登记的鉴定人和鉴定机构在诉讼活动之外开展鉴定活动的，参照本条例有关规定执行。
完整前件与适用依据分支
-/
def check_8fa0cd95c18d_52 : Rule :=
  ⟨"按照本条例登记的鉴定人和鉴定机构在诉讼活动之外开展鉴定活动的", "参照本条例有关规定执行", .referral⟩
theorem rule_8fa0cd95c18d_52 (e : Evidence) :
    applyRule check_8fa0cd95c18d_52 e = result check_8fa0cd95c18d_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8fa0cd95c18d_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8fa0cd95c18d_52.response = .yes :=
  triggered_iff check_8fa0cd95c18d_52 e
example : tests check_8fa0cd95c18d_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第七十一条（节选）　为保障选民和代表自由行使选举权和被选举权，在选举过程中，对有违法行为的，依照选举法第五十八条的规定处理。
完整前件与适用依据分支
-/
def check_85a0262c198f_71 : Rule :=
  ⟨"为保障选民和代表自由行使选举权和被选举权，在选举过程中，对有违法行为的", "依照选举法第五十八条的规定处理", .referral⟩
theorem rule_85a0262c198f_71 (e : Evidence) :
    applyRule check_85a0262c198f_71 e = result check_85a0262c198f_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85a0262c198f_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85a0262c198f_71.response = .yes :=
  triggered_iff check_85a0262c198f_71 e
example : tests check_85a0262c198f_71 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第八十一条（节选）　街道办事处履行土地管理相关职责的，适用本条例关于乡（镇）人民政府的有关规定。
完整前件与适用依据分支
-/
def check_9ab3ca9b6267_81 : Rule :=
  ⟨"街道办事处履行土地管理相关职责的", "适用本条例关于乡（镇）人民政府的有关规定", .referral⟩
theorem rule_9ab3ca9b6267_81 (e : Evidence) :
    applyRule check_9ab3ca9b6267_81 e = result check_9ab3ca9b6267_81.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ab3ca9b6267_81.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ab3ca9b6267_81.response = .yes :=
  triggered_iff check_9ab3ca9b6267_81 e
example : tests check_9ab3ca9b6267_81 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第五十一条（节选）　县级教育行政部门发现学校有违法行为，依法应予处理而不作处理的，由同级人民政府对直接负责的主管人员和其他直接责任人员依法给予处分。
完整前件与指定办理分支
-/
def check_d8eb20f487d2_51 : Rule :=
  ⟨"县级教育行政部门发现学校有违法行为，依法应予处理而不作处理的", "由同级人民政府对直接负责的主管人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_d8eb20f487d2_51 (e : Evidence) :
    applyRule check_d8eb20f487d2_51 e = result check_d8eb20f487d2_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d8eb20f487d2_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d8eb20f487d2_51.response = .yes :=
  triggered_iff check_d8eb20f487d2_51 e
example : tests check_d8eb20f487d2_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第四十条（节选）　职工因参加工会活动或者工会工作人员因履行《工会法》和本办法规定的职责被解除劳动合同，经人力资源社会保障部门处理恢复工作的，按照解除劳动合同前正常工作期间的标准补发应得的劳动报酬和福利待遇。
完整前件与适用依据分支
-/
def check_7c677d2a6b44_40 : Rule :=
  ⟨"职工因参加工会活动或者工会工作人员因履行《工会法》和本办法规定的职责被解除劳动合同，经人力资源社会保障部门处理恢复工作的", "按照解除劳动合同前正常工作期间的标准补发应得的劳动报酬和福利待遇", .referral⟩
theorem rule_7c677d2a6b44_40 (e : Evidence) :
    applyRule check_7c677d2a6b44_40 e = result check_7c677d2a6b44_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7c677d2a6b44_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7c677d2a6b44_40.response = .yes :=
  triggered_iff check_7c677d2a6b44_40 e
example : tests check_7c677d2a6b44_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第二十九条（节选）　行政执法部门对行政执法人员疏于管理，造成严重后果的，对其主要负责人应当给予处分。
完整前件与应办分支
-/
def check_afb0a8326d07_29 : Rule :=
  ⟨"行政执法部门对行政执法人员疏于管理，造成严重后果的", "对其主要负责人应当给予处分", .duty⟩
theorem rule_afb0a8326d07_29 (e : Evidence) :
    applyRule check_afb0a8326d07_29 e = result check_afb0a8326d07_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_afb0a8326d07_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_afb0a8326d07_29.response = .yes :=
  triggered_iff check_afb0a8326d07_29 e
example : tests check_afb0a8326d07_29 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第五条（节选）　县级以上地方人民政府对招标投标活动指导、协调、监督、管理职责分工另有规定的，按照其规定执行。
完整前件与适用依据分支
-/
def check_1f012bf1d8d5_5 : Rule :=
  ⟨"县级以上地方人民政府对招标投标活动指导、协调、监督、管理职责分工另有规定的", "按照其规定执行", .referral⟩
theorem rule_1f012bf1d8d5_5 (e : Evidence) :
    applyRule check_1f012bf1d8d5_5 e = result check_1f012bf1d8d5_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1f012bf1d8d5_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1f012bf1d8d5_5.response = .yes :=
  triggered_iff check_1f012bf1d8d5_5 e
example : tests check_1f012bf1d8d5_5 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb39ceb47df
原文节选
第二十四条（节选）　在用机动车和非道路移动机械排放黑烟等明显可视污染物的，按照国家有关标准判定排放不合格。
完整前件与适用依据分支
-/
def check_8efdf5b0b9d4_24 : Rule :=
  ⟨"在用机动车和非道路移动机械排放黑烟等明显可视污染物的", "按照国家有关标准判定排放不合格", .referral⟩
theorem rule_8efdf5b0b9d4_24 (e : Evidence) :
    applyRule check_8efdf5b0b9d4_24 e = result check_8efdf5b0b9d4_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8efdf5b0b9d4_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8efdf5b0b9d4_24.response = .yes :=
  triggered_iff check_8efdf5b0b9d4_24 e
example : tests check_8efdf5b0b9d4_24 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca6d0db560d7c
原文节选
第十六条（节选）　逝者生前约定丧事承办人的，从其约定。
完整前件与适用依据分支
-/
def check_13b1277af2ef_16 : Rule :=
  ⟨"逝者生前约定丧事承办人的", "从其约定", .referral⟩
theorem rule_13b1277af2ef_16 (e : Evidence) :
    applyRule check_13b1277af2ef_16 e = result check_13b1277af2ef_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13b1277af2ef_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13b1277af2ef_16.response = .yes :=
  triggered_iff check_13b1277af2ef_16 e
example : tests check_13b1277af2ef_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二条（节选）　法律、法规对红色资源保护利用中涉及的英雄烈士、文物、非物质文化遗产、档案、历史文化名城名镇名村保护等另有规定的，还应当依照其规定执行。
完整前件与应办分支
-/
def check_0b778cd6cc46_2 : Rule :=
  ⟨"法律、法规对红色资源保护利用中涉及的英雄烈士、文物、非物质文化遗产、档案、历史文化名城名镇名村保护等另有规定的", "还应当依照其规定执行", .duty⟩
theorem rule_0b778cd6cc46_2 (e : Evidence) :
    applyRule check_0b778cd6cc46_2 e = result check_0b778cd6cc46_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0b778cd6cc46_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0b778cd6cc46_2.response = .yes :=
  triggered_iff check_0b778cd6cc46_2 e
example : tests check_0b778cd6cc46_2 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第二条（节选）　从事客运经营提供校车服务的，还应当遵守校车安全管理法律、法规。
完整前件与应办分支
-/
def check_11c787d5efb1_2 : Rule :=
  ⟨"从事客运经营提供校车服务的", "还应当遵守校车安全管理法律、法规", .duty⟩
theorem rule_11c787d5efb1_2 (e : Evidence) :
    applyRule check_11c787d5efb1_2 e = result check_11c787d5efb1_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11c787d5efb1_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11c787d5efb1_2.response = .yes :=
  triggered_iff check_11c787d5efb1_2 e
example : tests check_11c787d5efb1_2 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用《中华人民共和国文物保护法》和《江苏省文物保护条例》的有关规定。
完整前件与适用依据分支
-/
def check_3790a84de09f_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用《中华人民共和国文物保护法》和《江苏省文物保护条例》的有关规定", .referral⟩
theorem rule_3790a84de09f_3 (e : Evidence) :
    applyRule check_3790a84de09f_3 e = result check_3790a84de09f_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3790a84de09f_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3790a84de09f_3.response = .yes :=
  triggered_iff check_3790a84de09f_3 e
example : tests check_3790a84de09f_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
