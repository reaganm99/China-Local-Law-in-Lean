import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第二十六条（节选）　公民、法人或者其他组织逾期不申请复议，不向人民法院提起诉讼，又不履行处理决定的，由做出处理决定的机关申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_4ad3348aae31_26 : Rule :=
  ⟨"公民、法人或者其他组织逾期不申请复议，不向人民法院提起诉讼，又不履行处理决定的", "由做出处理决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_4ad3348aae31_26 (e : Evidence) :
    applyRule check_4ad3348aae31_26 e = result check_4ad3348aae31_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4ad3348aae31_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4ad3348aae31_26.response = .yes :=
  triggered_iff check_4ad3348aae31_26 e
example : tests check_4ad3348aae31_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第五十四条（节选）　主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的，每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟，经会议主持人许可，发言时间可适当延长。
分句明示条件·完整前件与可选分支
-/
def check_39dd36ea59f5_54 : Rule :=
  ⟨"主席团成员和代表团团长或者代表团推选的代表在主席团每次会议上发言的", "每人可以就同一议题发言两次，第一次不超过十五分钟，第二次不超过十分钟，经会议主持人许可，发言时间可适当延长", .option⟩
theorem rule_39dd36ea59f5_54 (e : Evidence) :
    applyRule check_39dd36ea59f5_54 e = result check_39dd36ea59f5_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39dd36ea59f5_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39dd36ea59f5_54.response = .yes :=
  triggered_iff check_39dd36ea59f5_54 e
example : tests check_39dd36ea59f5_54 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十二条（节选）　对经公证的以给付为内容并载明债务人愿意接受强制执行承诺的调解协议，债务人不履行或者履行不适当的，债权人可以依法向有管辖权的人民法院申请执行。
分句明示条件·完整前件与可选分支
-/
def check_5f75d21c9deb_42 : Rule :=
  ⟨"对经公证的以给付为内容并载明债务人愿意接受强制执行承诺的调解协议，债务人不履行或者履行不适当的", "债权人可以依法向有管辖权的人民法院申请执行", .option⟩
theorem rule_5f75d21c9deb_42 (e : Evidence) :
    applyRule check_5f75d21c9deb_42 e = result check_5f75d21c9deb_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5f75d21c9deb_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5f75d21c9deb_42.response = .yes :=
  triggered_iff check_5f75d21c9deb_42 e
example : tests check_5f75d21c9deb_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第三十条（节选）　企业违反本条例规定被处以二万元以上罚款的，有权要求举行听证。
分句明示条件·完整前件与行权分支
-/
def check_2ad3164c83ee_30 : Rule :=
  ⟨"企业违反本条例规定被处以二万元以上罚款的", "有权要求举行听证", .right⟩
theorem rule_2ad3164c83ee_30 (e : Evidence) :
    applyRule check_2ad3164c83ee_30 e = result check_2ad3164c83ee_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2ad3164c83ee_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2ad3164c83ee_30.response = .yes :=
  triggered_iff check_2ad3164c83ee_30 e
example : tests check_2ad3164c83ee_30 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第五十一条（节选）　依照本条例规定，作出吊销营业执照以及五万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_5ca6a00e416d_51 : Rule :=
  ⟨"依照本条例规定，作出吊销营业执照以及五万元以上罚款处罚决定的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_5ca6a00e416d_51 (e : Evidence) :
    applyRule check_5ca6a00e416d_51 e = result check_5ca6a00e416d_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5ca6a00e416d_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5ca6a00e416d_51.response = .yes :=
  triggered_iff check_5ca6a00e416d_51 e
example : tests check_5ca6a00e416d_51 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第二十条（节选）　已批准注册的保健用品，因企业终止生产、自行歇业六个月以上，或者调出保健用品类别目录的，由省食品药品监督管理部门注销保健用品生产批准证书。
分句明示条件·完整前件与指定办理分支
-/
def check_96f5d98f296a_20 : Rule :=
  ⟨"已批准注册的保健用品，因企业终止生产、自行歇业六个月以上，或者调出保健用品类别目录的", "由省食品药品监督管理部门注销保健用品生产批准证书", .assignment⟩
theorem rule_96f5d98f296a_20 (e : Evidence) :
    applyRule check_96f5d98f296a_20 e = result check_96f5d98f296a_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96f5d98f296a_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96f5d98f296a_20.response = .yes :=
  triggered_iff check_96f5d98f296a_20 e
example : tests check_96f5d98f296a_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十六条（节选）　〔企业信用信息共享〕有关机关和组织通过公共信用信息交换平台查询共享企业信用信息，但因履行职责需要查询企业股权结构信息、主要经营管理者信息、资产负债信息、损益信息的，应当经查询单位负责人批准后，按照公共信用信息工作机构规定的程序查询。
分句明示条件·完整前件与应办分支
-/
def check_dc5012fa6e24_26 : Rule :=
  ⟨"〔企业信用信息共享〕有关机关和组织通过公共信用信息交换平台查询共享企业信用信息，但因履行职责需要查询企业股权结构信息、主要经营管理者信息、资产负债信息、损益信息的", "应当经查询单位负责人批准后，按照公共信用信息工作机构规定的程序查询", .duty⟩
theorem rule_dc5012fa6e24_26 (e : Evidence) :
    applyRule check_dc5012fa6e24_26 e = result check_dc5012fa6e24_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc5012fa6e24_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc5012fa6e24_26.response = .yes :=
  triggered_iff check_dc5012fa6e24_26 e
example : tests check_dc5012fa6e24_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第五十二条（节选）　依照本条例规定作出一万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_4856bd18d1e6_52 : Rule :=
  ⟨"依照本条例规定作出一万元以上罚款处罚决定的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_4856bd18d1e6_52 (e : Evidence) :
    applyRule check_4856bd18d1e6_52 e = result check_4856bd18d1e6_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4856bd18d1e6_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4856bd18d1e6_52.response = .yes :=
  triggered_iff check_4856bd18d1e6_52 e
example : tests check_4856bd18d1e6_52 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第四十四条（节选）　依据国务院《风景名胜区条例》、《陕西省风景名胜区管理条例》和本条例规定，对个人作出五千元以上罚款，对单位作出五万元以上罚款处罚决定的，应当告知当事人有要求听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_c4b4f35d218b_44 : Rule :=
  ⟨"依据国务院《风景名胜区条例》、《陕西省风景名胜区管理条例》和本条例规定，对个人作出五千元以上罚款，对单位作出五万元以上罚款处罚决定的", "应当告知当事人有要求听证的权利", .duty⟩
theorem rule_c4b4f35d218b_44 (e : Evidence) :
    applyRule check_c4b4f35d218b_44 e = result check_c4b4f35d218b_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c4b4f35d218b_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c4b4f35d218b_44.response = .yes :=
  triggered_iff check_c4b4f35d218b_44 e
example : tests check_c4b4f35d218b_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十六条（节选）　确因保护需要，无法按照标准和规范设置的，由市、县（区）人民政府应急管理部门、消防救援机构会同历史文化名城名镇名村保护主管部门制订相应的安全保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_d3e0ed22b841_36 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的", "由市、县（区）人民政府应急管理部门、消防救援机构会同历史文化名城名镇名村保护主管部门制订相应的安全保障方案", .assignment⟩
theorem rule_d3e0ed22b841_36 (e : Evidence) :
    applyRule check_d3e0ed22b841_36 e = result check_d3e0ed22b841_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3e0ed22b841_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3e0ed22b841_36.response = .yes :=
  triggered_iff check_d3e0ed22b841_36 e
example : tests check_d3e0ed22b841_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十八条（节选）　历史文化街区、名镇、名村、历史地段在保护发展过程中涉及居民大规模搬迁的，按照国家相关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_d3e0ed22b841_38 : Rule :=
  ⟨"历史文化街区、名镇、名村、历史地段在保护发展过程中涉及居民大规模搬迁的", "按照国家相关规定执行", .referral⟩
theorem rule_d3e0ed22b841_38 (e : Evidence) :
    applyRule check_d3e0ed22b841_38 e = result check_d3e0ed22b841_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3e0ed22b841_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3e0ed22b841_38.response = .yes :=
  triggered_iff check_d3e0ed22b841_38 e
example : tests check_d3e0ed22b841_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第六十一条（节选）　依照本条例规定，对个人作出五万元以上、对单位作出二十万元以上的罚款或者没收相当数额违法所得、非法财物处罚的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_6f3bf14badb0_61 : Rule :=
  ⟨"依照本条例规定，对个人作出五万元以上、对单位作出二十万元以上的罚款或者没收相当数额违法所得、非法财物处罚的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_6f3bf14badb0_61 (e : Evidence) :
    applyRule check_6f3bf14badb0_61 e = result check_6f3bf14badb0_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6f3bf14badb0_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6f3bf14badb0_61.response = .yes :=
  triggered_iff check_6f3bf14badb0_61 e
example : tests check_6f3bf14badb0_61 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省地方病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a5036874b5
原文节选
第二十七条（节选）　单位和个人对依照本条例作出的行政处罚不服的，可以依法申请行政复议和行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_b07df037f05a_27 : Rule :=
  ⟨"单位和个人对依照本条例作出的行政处罚不服的", "可以依法申请行政复议和行政诉讼", .option⟩
theorem rule_b07df037f05a_27 (e : Evidence) :
    applyRule check_b07df037f05a_27 e = result check_b07df037f05a_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b07df037f05a_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b07df037f05a_27.response = .yes :=
  triggered_iff check_b07df037f05a_27 e
example : tests check_b07df037f05a_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十八条（节选）　停车泊位与停车需求矛盾突出的住宅小区，其周边道路具备夜间等时段性停车条件的，住宅小区物业服务企业或者业主委员会可以提出夜间临时停车申请，经所在地城市公共空间主管部门或者公安交通管理部门同意后，设置夜间临时停车场，并明示停车时段、区域和管理规定。
分句明示条件·完整前件与可选分支
-/
def check_36bb073df22f_28 : Rule :=
  ⟨"停车泊位与停车需求矛盾突出的住宅小区，其周边道路具备夜间等时段性停车条件的", "住宅小区物业服务企业或者业主委员会可以提出夜间临时停车申请，经所在地城市公共空间主管部门或者公安交通管理部门同意后，设置夜间临时停车场，并明示停车时段、区域和管理规定", .option⟩
theorem rule_36bb073df22f_28 (e : Evidence) :
    applyRule check_36bb073df22f_28 e = result check_36bb073df22f_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_36bb073df22f_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_36bb073df22f_28.response = .yes :=
  triggered_iff check_36bb073df22f_28 e
example : tests check_36bb073df22f_28 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第六十一条（节选）　城乡规划、住房城乡建设主管部门依据本条例的规定，作出五万元以上罚款处罚决定的，应当告知当事人有要求听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_9243aba48f93_61 : Rule :=
  ⟨"城乡规划、住房城乡建设主管部门依据本条例的规定，作出五万元以上罚款处罚决定的", "应当告知当事人有要求听证的权利", .duty⟩
theorem rule_9243aba48f93_61 (e : Evidence) :
    applyRule check_9243aba48f93_61 e = result check_9243aba48f93_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9243aba48f93_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9243aba48f93_61.response = .yes :=
  triggered_iff check_9243aba48f93_61 e
example : tests check_9243aba48f93_61 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a537db8
原文节选
第三十五条（节选）　经出租人同意，承租人将租赁房屋的部分或者全部转租的，应向市、县房产管理部门办理登记备案手续。
分句明示条件·完整前件与应办分支
-/
def check_08a127f5685d_35 : Rule :=
  ⟨"经出租人同意，承租人将租赁房屋的部分或者全部转租的", "应向市、县房产管理部门办理登记备案手续", .duty⟩
theorem rule_08a127f5685d_35 (e : Evidence) :
    applyRule check_08a127f5685d_35 e = result check_08a127f5685d_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_08a127f5685d_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_08a127f5685d_35.response = .yes :=
  triggered_iff check_08a127f5685d_35 e
example : tests check_08a127f5685d_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第四十九条（节选）　当事人对依照本条例做出的行政处罚不服的，可以依法申请行政复议或者提起行政诉讼；
分句明示条件·完整前件与可选分支
-/
def check_2445d4f8a228_49 : Rule :=
  ⟨"当事人对依照本条例做出的行政处罚不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_2445d4f8a228_49 (e : Evidence) :
    applyRule check_2445d4f8a228_49 e = result check_2445d4f8a228_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2445d4f8a228_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2445d4f8a228_49.response = .yes :=
  triggered_iff check_2445d4f8a228_49 e
example : tests check_2445d4f8a228_49 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第六十八条（节选）　依照本条例规定，对个人作出一万元以上、对单位作出十万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_580eaeaf8397_68 : Rule :=
  ⟨"依照本条例规定，对个人作出一万元以上、对单位作出十万元以上罚款处罚决定的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_580eaeaf8397_68 (e : Evidence) :
    applyRule check_580eaeaf8397_68 e = result check_580eaeaf8397_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_580eaeaf8397_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_580eaeaf8397_68.response = .yes :=
  triggered_iff check_580eaeaf8397_68 e
example : tests check_580eaeaf8397_68 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第六十五条（节选）　行政机关作出责令停产停业，对单位处十万元以上罚款、对个人处三万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_a97f9804cb12_65 : Rule :=
  ⟨"行政机关作出责令停产停业，对单位处十万元以上罚款、对个人处三万元以上罚款处罚决定的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_a97f9804cb12_65 (e : Evidence) :
    applyRule check_a97f9804cb12_65 e = result check_a97f9804cb12_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a97f9804cb12_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a97f9804cb12_65.response = .yes :=
  triggered_iff check_a97f9804cb12_65 e
example : tests check_a97f9804cb12_65 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五十条（节选）　常务委员会对职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会进行调查。
分句明示条件·完整前件与可选分支
-/
def check_221747cf4789_50 : Rule :=
  ⟨"常务委员会对职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会进行调查", .option⟩
theorem rule_221747cf4789_50 (e : Evidence) :
    applyRule check_221747cf4789_50 e = result check_221747cf4789_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_221747cf4789_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_221747cf4789_50.response = .yes :=
  triggered_iff check_221747cf4789_50 e
example : tests check_221747cf4789_50 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第十条（节选）　国土空间规划确需修改的，由原规划组织编制机关按照规定的权限和程序修改，报原批准机关批准。
分句明示条件·完整前件与指定办理分支
-/
def check_1882bff3fd14_10 : Rule :=
  ⟨"国土空间规划确需修改的", "由原规划组织编制机关按照规定的权限和程序修改，报原批准机关批准", .assignment⟩
theorem rule_1882bff3fd14_10 (e : Evidence) :
    applyRule check_1882bff3fd14_10 e = result check_1882bff3fd14_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1882bff3fd14_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1882bff3fd14_10.response = .yes :=
  triggered_iff check_1882bff3fd14_10 e
example : tests check_1882bff3fd14_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第四十五条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_9bcc500c60e1_45 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_9bcc500c60e1_45 (e : Evidence) :
    applyRule check_9bcc500c60e1_45 e = result check_9bcc500c60e1_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9bcc500c60e1_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9bcc500c60e1_45.response = .yes :=
  triggered_iff check_9bcc500c60e1_45 e
example : tests check_9bcc500c60e1_45 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e8fa1fd0363
原文节选
第十九条（节选）　在本省引种备案的主要农作物、主要林木品种被原品种审定机构撤销审定的，根据撤销审定公告要求，引种人自公告发布之日起停止生产、广告，自公告发布一个生产周期后停止推广、销售或者立即停止推广、销售。
分句明示条件·完整前件与适用依据分支
-/
def check_ca61f025824a_19 : Rule :=
  ⟨"在本省引种备案的主要农作物、主要林木品种被原品种审定机构撤销审定的", "根据撤销审定公告要求，引种人自公告发布之日起停止生产、广告，自公告发布一个生产周期后停止推广、销售或者立即停止推广、销售", .referral⟩
theorem rule_ca61f025824a_19 (e : Evidence) :
    applyRule check_ca61f025824a_19 e = result check_ca61f025824a_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca61f025824a_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca61f025824a_19.response = .yes :=
  triggered_iff check_ca61f025824a_19 e
example : tests check_ca61f025824a_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第二十一条（节选）　统计机构、统计人员和其他人员泄露国家秘密的，按照《中华人民共和国保守国家秘密法》有关规定处理；
分句明示条件·完整前件与适用依据分支
-/
def check_6130e969ab9d_21 : Rule :=
  ⟨"统计机构、统计人员和其他人员泄露国家秘密的", "按照《中华人民共和国保守国家秘密法》有关规定处理", .referral⟩
theorem rule_6130e969ab9d_21 (e : Evidence) :
    applyRule check_6130e969ab9d_21 e = result check_6130e969ab9d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6130e969ab9d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6130e969ab9d_21.response = .yes :=
  triggered_iff check_6130e969ab9d_21 e
example : tests check_6130e969ab9d_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第五十三条（节选）　草原行政主管部门依据《中华人民共和国草原法》和本条例的规定，对个人作出五千元以上、对单位作出三万元以上的罚款或者没收相当数额违法所得处罚的，应当告知当事人有要求听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_f7d01ea47b07_53 : Rule :=
  ⟨"草原行政主管部门依据《中华人民共和国草原法》和本条例的规定，对个人作出五千元以上、对单位作出三万元以上的罚款或者没收相当数额违法所得处罚的", "应当告知当事人有要求听证的权利", .duty⟩
theorem rule_f7d01ea47b07_53 (e : Evidence) :
    applyRule check_f7d01ea47b07_53 e = result check_f7d01ea47b07_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7d01ea47b07_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7d01ea47b07_53.response = .yes :=
  triggered_iff check_f7d01ea47b07_53 e
example : tests check_f7d01ea47b07_53 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九十条（节选）　饮酒后驾驶机动车的，由县级以上公安机关交通管理部门处暂扣六个月机动车驾驶证，并处一千元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_d4eb0b0ee6bd_90 : Rule :=
  ⟨"饮酒后驾驶机动车的", "由县级以上公安机关交通管理部门处暂扣六个月机动车驾驶证，并处一千元罚款", .assignment⟩
theorem rule_d4eb0b0ee6bd_90 (e : Evidence) :
    applyRule check_d4eb0b0ee6bd_90 e = result check_d4eb0b0ee6bd_90.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4eb0b0ee6bd_90.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4eb0b0ee6bd_90.response = .yes :=
  triggered_iff check_d4eb0b0ee6bd_90 e
example : tests check_d4eb0b0ee6bd_90 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第九十八条（节选）　机动车维修企业未如实向县级以上公安机关交通管理部门提供承修机动车登记资料的，由县级以上公安机关交通管理部门处五百元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_d4eb0b0ee6bd_98 : Rule :=
  ⟨"机动车维修企业未如实向县级以上公安机关交通管理部门提供承修机动车登记资料的", "由县级以上公安机关交通管理部门处五百元罚款", .assignment⟩
theorem rule_d4eb0b0ee6bd_98 (e : Evidence) :
    applyRule check_d4eb0b0ee6bd_98 e = result check_d4eb0b0ee6bd_98.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d4eb0b0ee6bd_98.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d4eb0b0ee6bd_98.response = .yes :=
  triggered_iff check_d4eb0b0ee6bd_98 e
example : tests check_d4eb0b0ee6bd_98 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第二十二条（节选）　违反本办法第二十一条规定，不听制止的，人民警察现场负责人有权命令解散；
分句明示条件·完整前件与行权分支
-/
def check_a67d45cffd37_22 : Rule :=
  ⟨"违反本办法第二十一条规定，不听制止的", "人民警察现场负责人有权命令解散", .right⟩
theorem rule_a67d45cffd37_22 (e : Evidence) :
    applyRule check_a67d45cffd37_22 e = result check_a67d45cffd37_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a67d45cffd37_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a67d45cffd37_22.response = .yes :=
  triggered_iff check_a67d45cffd37_22 e
example : tests check_a67d45cffd37_22 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第二十六条（节选）　未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的，经专门教育指导委员会评估同意，教育部门会同公安机关可以决定对其进行专门矫治教育。
分句明示条件·完整前件与可选分支
-/
def check_77f92a76a749_26 : Rule :=
  ⟨"未成年人实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的", "经专门教育指导委员会评估同意，教育部门会同公安机关可以决定对其进行专门矫治教育", .option⟩
theorem rule_77f92a76a749_26 (e : Evidence) :
    applyRule check_77f92a76a749_26 e = result check_77f92a76a749_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_77f92a76a749_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_77f92a76a749_26.response = .yes :=
  triggered_iff check_77f92a76a749_26 e
example : tests check_77f92a76a749_26 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第二十五条（节选）　违反本条例第十八条规定，新建、扩建黏土实心砖生产企业的，由县级以上人民政府予以取缔；
分句明示条件·完整前件与指定办理分支
-/
def check_0dc05f45e9b9_25 : Rule :=
  ⟨"违反本条例第十八条规定，新建、扩建黏土实心砖生产企业的", "由县级以上人民政府予以取缔", .assignment⟩
theorem rule_0dc05f45e9b9_25 (e : Evidence) :
    applyRule check_0dc05f45e9b9_25 e = result check_0dc05f45e9b9_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0dc05f45e9b9_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0dc05f45e9b9_25.response = .yes :=
  triggered_iff check_0dc05f45e9b9_25 e
example : tests check_0dc05f45e9b9_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第二十八条（节选）　建设行政主管部门依据本条例的规定，做出五万元以上罚款处罚决定的，应当告知当事人有要求听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_0dc05f45e9b9_28 : Rule :=
  ⟨"建设行政主管部门依据本条例的规定，做出五万元以上罚款处罚决定的", "应当告知当事人有要求听证的权利", .duty⟩
theorem rule_0dc05f45e9b9_28 (e : Evidence) :
    applyRule check_0dc05f45e9b9_28 e = result check_0dc05f45e9b9_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0dc05f45e9b9_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0dc05f45e9b9_28.response = .yes :=
  triggered_iff check_0dc05f45e9b9_28 e
example : tests check_0dc05f45e9b9_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省林业有害生物防治检疫条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768a635e2f1b42
原文节选
第五十七条（节选）　依照本条例规定，对单位处五万元以上、对个人处五千元以上罚款处罚的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_c71534bd0c83_57 : Rule :=
  ⟨"依照本条例规定，对单位处五万元以上、对个人处五千元以上罚款处罚的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_c71534bd0c83_57 (e : Evidence) :
    applyRule check_c71534bd0c83_57 e = result check_c71534bd0c83_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c71534bd0c83_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c71534bd0c83_57.response = .yes :=
  triggered_iff check_c71534bd0c83_57 e
example : tests check_c71534bd0c83_57 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第五十二条（节选）　依照本条例规定，作出责令停业整顿、吊销资质证书或者十万元以上罚款的处罚决定的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_60dc079f50f2_52 : Rule :=
  ⟨"依照本条例规定，作出责令停业整顿、吊销资质证书或者十万元以上罚款的处罚决定的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_60dc079f50f2_52 (e : Evidence) :
    applyRule check_60dc079f50f2_52 e = result check_60dc079f50f2_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_60dc079f50f2_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_60dc079f50f2_52.response = .yes :=
  triggered_iff check_60dc079f50f2_52 e
example : tests check_60dc079f50f2_52 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第二十七条（节选）　未经设计审核或者设计审核不合格的，不得施工；
分句明示条件·完整前件与禁止分支
-/
def check_b8f78d49542e_27 : Rule :=
  ⟨"未经设计审核或者设计审核不合格的", "不得施工", .ban⟩
theorem rule_b8f78d49542e_27 (e : Evidence) :
    applyRule check_b8f78d49542e_27 e = result check_b8f78d49542e_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8f78d49542e_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8f78d49542e_27.response = .yes :=
  triggered_iff check_b8f78d49542e_27 e
example : tests check_b8f78d49542e_27 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第四十七条（节选）　县级以上气象主管机构依据本条例规定，作出三万元以上处罚决定的，应当告知当事人有要求听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_12e4d23439a2_47 : Rule :=
  ⟨"县级以上气象主管机构依据本条例规定，作出三万元以上处罚决定的", "应当告知当事人有要求听证的权利", .duty⟩
theorem rule_12e4d23439a2_47 (e : Evidence) :
    applyRule check_12e4d23439a2_47 e = result check_12e4d23439a2_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12e4d23439a2_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12e4d23439a2_47.response = .yes :=
  triggered_iff check_12e4d23439a2_47 e
example : tests check_12e4d23439a2_47 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a342975b74144
原文节选
第四十条（节选）　依照本条例对单位作出三万元以上罚款、对个人作出五千元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_11747e6df200_40 : Rule :=
  ⟨"依照本条例对单位作出三万元以上罚款、对个人作出五千元以上罚款处罚决定的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_11747e6df200_40 (e : Evidence) :
    applyRule check_11747e6df200_40 e = result check_11747e6df200_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_11747e6df200_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_11747e6df200_40.response = .yes :=
  triggered_iff check_11747e6df200_40 e
example : tests check_11747e6df200_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省测绘成果管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed8de1112953
原文节选
第四十四条（节选）　测绘地理信息主管部门依照本条例规定对个人作出五万元以上、对单位作出二十万元以上的罚款或者没收相当数额违法所得、非法财物处罚的，应当告知当事人有要求听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_089c427b2d2f_44 : Rule :=
  ⟨"测绘地理信息主管部门依照本条例规定对个人作出五万元以上、对单位作出二十万元以上的罚款或者没收相当数额违法所得、非法财物处罚的", "应当告知当事人有要求听证的权利", .duty⟩
theorem rule_089c427b2d2f_44 (e : Evidence) :
    applyRule check_089c427b2d2f_44 e = result check_089c427b2d2f_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_089c427b2d2f_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_089c427b2d2f_44.response = .yes :=
  triggered_iff check_089c427b2d2f_44 e
example : tests check_089c427b2d2f_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fe9cfc54b7de2
原文节选
第七十八条（节选）　经营者强迫、变相强迫消费者购买商品或者接受服务的，由公安机关依照《中华人民共和国治安管理处罚法》第四十六条规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_79513a30ca8f_78 : Rule :=
  ⟨"经营者强迫、变相强迫消费者购买商品或者接受服务的", "由公安机关依照《中华人民共和国治安管理处罚法》第四十六条规定予以处罚", .assignment⟩
theorem rule_79513a30ca8f_78 (e : Evidence) :
    applyRule check_79513a30ca8f_78 e = result check_79513a30ca8f_78.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_79513a30ca8f_78.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_79513a30ca8f_78.response = .yes :=
  triggered_iff check_79513a30ca8f_78 e
example : tests check_79513a30ca8f_78 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第五条（节选）　对新兴行业、领域的消防工作管理职责不明确的，由县级以上人民政府按照业务相近的原则确定管理部门，并向社会公布。
分句明示条件·完整前件与指定办理分支
-/
def check_a983eb2c3aed_5 : Rule :=
  ⟨"对新兴行业、领域的消防工作管理职责不明确的", "由县级以上人民政府按照业务相近的原则确定管理部门，并向社会公布", .assignment⟩
theorem rule_a983eb2c3aed_5 (e : Evidence) :
    applyRule check_a983eb2c3aed_5 e = result check_a983eb2c3aed_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a983eb2c3aed_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a983eb2c3aed_5.response = .yes :=
  triggered_iff check_a983eb2c3aed_5 e
example : tests check_a983eb2c3aed_5 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百一十二条（节选）　依据本条例规定对单位作出五十万元以上、对个人作出五万元以上罚款处罚决定的，当事人有权要求听证。
分句明示条件·完整前件与行权分支
-/
def check_872bf1468634_112 : Rule :=
  ⟨"依据本条例规定对单位作出五十万元以上、对个人作出五万元以上罚款处罚决定的", "当事人有权要求听证", .right⟩
theorem rule_872bf1468634_112 (e : Evidence) :
    applyRule check_872bf1468634_112 e = result check_872bf1468634_112.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_872bf1468634_112.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_872bf1468634_112.response = .yes :=
  triggered_iff check_872bf1468634_112 e
example : tests check_872bf1468634_112 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第三条（节选）　法律、行政法规对燃气的安全生产、运输、消防和特种设备的管理另有规定的，依据其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_5a07a741cbbe_3 : Rule :=
  ⟨"法律、行政法规对燃气的安全生产、运输、消防和特种设备的管理另有规定的", "依据其规定", .referral⟩
theorem rule_5a07a741cbbe_3 (e : Evidence) :
    applyRule check_5a07a741cbbe_3 e = result check_5a07a741cbbe_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a07a741cbbe_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a07a741cbbe_3.response = .yes :=
  triggered_iff check_5a07a741cbbe_3 e
example : tests check_5a07a741cbbe_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第三十五条（节选）　单位和个人对依据本条例做出的行政处罚不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定申请复议和提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_ac633ebc2004_35 : Rule :=
  ⟨"单位和个人对依据本条例做出的行政处罚不服的", "可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定申请复议和提起行政诉讼", .option⟩
theorem rule_ac633ebc2004_35 (e : Evidence) :
    applyRule check_ac633ebc2004_35 e = result check_ac633ebc2004_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ac633ebc2004_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ac633ebc2004_35.response = .yes :=
  triggered_iff check_ac633ebc2004_35 e
example : tests check_ac633ebc2004_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第二十二条（节选）　启用停用一年以上特种设备的，使用单位应当到该特种设备登记机关办理启用手续，并申请进行检验检测，检验合格后方可继续使用。
分句明示条件·完整前件与应办分支
-/
def check_0d63188a0bfd_22 : Rule :=
  ⟨"启用停用一年以上特种设备的", "使用单位应当到该特种设备登记机关办理启用手续，并申请进行检验检测，检验合格后方可继续使用", .duty⟩
theorem rule_0d63188a0bfd_22 (e : Evidence) :
    applyRule check_0d63188a0bfd_22 e = result check_0d63188a0bfd_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d63188a0bfd_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d63188a0bfd_22.response = .yes :=
  triggered_iff check_0d63188a0bfd_22 e
example : tests check_0d63188a0bfd_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第四十五条（节选）　依据国务院《特种设备安全监察条例》和本条例规定对单位做出十万元以上罚款、对个人做出二万元以上罚款处罚决定的，应当告知当事人有要求听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_0d63188a0bfd_45 : Rule :=
  ⟨"依据国务院《特种设备安全监察条例》和本条例规定对单位做出十万元以上罚款、对个人做出二万元以上罚款处罚决定的", "应当告知当事人有要求听证的权利", .duty⟩
theorem rule_0d63188a0bfd_45 (e : Evidence) :
    applyRule check_0d63188a0bfd_45 e = result check_0d63188a0bfd_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0d63188a0bfd_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0d63188a0bfd_45.response = .yes :=
  triggered_iff check_0d63188a0bfd_45 e
example : tests check_0d63188a0bfd_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d64f9b154d
原文节选
第十八条（节选）　电力企业发现在电力设施保护区内修建危及电力设施安全的建筑物、构筑物以及其他危及电力设施安全行为的，有权要求当事人停止作业、恢复原状、消除危险，并报电力行政主管部门依法处理。
分句明示条件·完整前件与行权分支
-/
def check_4fd6db380f87_18 : Rule :=
  ⟨"电力企业发现在电力设施保护区内修建危及电力设施安全的建筑物、构筑物以及其他危及电力设施安全行为的", "有权要求当事人停止作业、恢复原状、消除危险，并报电力行政主管部门依法处理", .right⟩
theorem rule_4fd6db380f87_18 (e : Evidence) :
    applyRule check_4fd6db380f87_18 e = result check_4fd6db380f87_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fd6db380f87_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fd6db380f87_18.response = .yes :=
  triggered_iff check_4fd6db380f87_18 e
example : tests check_4fd6db380f87_18 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第五十九条（节选）　知识产权主管部门、负有知识产权保护职责的部门在查处知识产权侵权案件时，当事人达成和解协议或者调解协议并实际履行，且不损害社会公共利益和第三方合法权益的，可以依法从轻、减轻处罚。
分句明示条件·完整前件与可选分支
-/
def check_4c67cd539f8b_59 : Rule :=
  ⟨"知识产权主管部门、负有知识产权保护职责的部门在查处知识产权侵权案件时，当事人达成和解协议或者调解协议并实际履行，且不损害社会公共利益和第三方合法权益的", "可以依法从轻、减轻处罚", .option⟩
theorem rule_4c67cd539f8b_59 (e : Evidence) :
    applyRule check_4c67cd539f8b_59 e = result check_4c67cd539f8b_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c67cd539f8b_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c67cd539f8b_59.response = .yes :=
  triggered_iff check_4c67cd539f8b_59 e
example : tests check_4c67cd539f8b_59 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第六十条（节选）　专利代理机构、专利代理师违反国务院《专利代理条例》规定，由省知识产权主管部门实施行政处罚的，省知识产权主管部门可以委托设区的市知识产权主管部门或者市场监督管理部门实施。
分句明示条件·完整前件与可选分支
-/
def check_4c67cd539f8b_60 : Rule :=
  ⟨"专利代理机构、专利代理师违反国务院《专利代理条例》规定，由省知识产权主管部门实施行政处罚的", "省知识产权主管部门可以委托设区的市知识产权主管部门或者市场监督管理部门实施", .option⟩
theorem rule_4c67cd539f8b_60 (e : Evidence) :
    applyRule check_4c67cd539f8b_60 e = result check_4c67cd539f8b_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4c67cd539f8b_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4c67cd539f8b_60.response = .yes :=
  triggered_iff check_4c67cd539f8b_60 e
example : tests check_4c67cd539f8b_60 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第三十六条（节选）　依据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》和本条例规定，作出吊销资质证书以及对个人作出一万元以上罚款、对单位作出三十万元以上罚款处罚决定的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_e26d9d33de57_36 : Rule :=
  ⟨"依据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》和本条例规定，作出吊销资质证书以及对个人作出一万元以上罚款、对单位作出三十万元以上罚款处罚决定的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_e26d9d33de57_36 (e : Evidence) :
    applyRule check_e26d9d33de57_36 e = result check_e26d9d33de57_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e26d9d33de57_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e26d9d33de57_36.response = .yes :=
  triggered_iff check_e26d9d33de57_36 e
example : tests check_e26d9d33de57_36 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第六十条（节选）　依照本条例规定，处以吊销勘查许可证、采矿许可证，罚款三万元以上的，当事人有权要求听证。
分句明示条件·完整前件与行权分支
-/
def check_eca64a133a9b_60 : Rule :=
  ⟨"依照本条例规定，处以吊销勘查许可证、采矿许可证，罚款三万元以上的", "当事人有权要求听证", .right⟩
theorem rule_eca64a133a9b_60 (e : Evidence) :
    applyRule check_eca64a133a9b_60 e = result check_eca64a133a9b_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eca64a133a9b_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eca64a133a9b_60.response = .yes :=
  triggered_iff check_eca64a133a9b_60 e
example : tests check_eca64a133a9b_60 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十七条（节选）　公民同违法犯罪行为作斗争而负伤、致残的，由负伤致残人员所在单位或者当地人民政府负责安排医疗、劳动和生活。
分句明示条件·完整前件与指定办理分支
-/
def check_ef23a25d815c_27 : Rule :=
  ⟨"公民同违法犯罪行为作斗争而负伤、致残的", "由负伤致残人员所在单位或者当地人民政府负责安排医疗、劳动和生活", .assignment⟩
theorem rule_ef23a25d815c_27 (e : Evidence) :
    applyRule check_ef23a25d815c_27 e = result check_ef23a25d815c_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef23a25d815c_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef23a25d815c_27.response = .yes :=
  triggered_iff check_ef23a25d815c_27 e
example : tests check_ef23a25d815c_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128914f2d47f8
原文节选
第二十条（节选）　实施相关管理或者服务有其他经费来源的，审核收费标准时应当考虑相应的扣除因素。
分句明示条件·完整前件与应办分支
-/
def check_3a6329e2eed0_20 : Rule :=
  ⟨"实施相关管理或者服务有其他经费来源的", "审核收费标准时应当考虑相应的扣除因素", .duty⟩
theorem rule_3a6329e2eed0_20 (e : Evidence) :
    applyRule check_3a6329e2eed0_20 e = result check_3a6329e2eed0_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a6329e2eed0_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a6329e2eed0_20.response = .yes :=
  triggered_iff check_3a6329e2eed0_20 e
example : tests check_3a6329e2eed0_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第四十七条（节选）　依照本条例规定，对当事人做出处一万元以上罚款处罚决定的，当事人有权要求举行听证。
分句明示条件·完整前件与行权分支
-/
def check_8f2b8b2069c3_47 : Rule :=
  ⟨"依照本条例规定，对当事人做出处一万元以上罚款处罚决定的", "当事人有权要求举行听证", .right⟩
theorem rule_8f2b8b2069c3_47 (e : Evidence) :
    applyRule check_8f2b8b2069c3_47 e = result check_8f2b8b2069c3_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f2b8b2069c3_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f2b8b2069c3_47.response = .yes :=
  triggered_iff check_8f2b8b2069c3_47 e
example : tests check_8f2b8b2069c3_47 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第四十九条（节选）　行政管理部门依据本条例作出吊销《计量认证合格证书》、资质确认证书，以及对个人二万元以上罚款或者对法人、其他组织五万元以上罚款处罚决定的，应当告知当事人有要求听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_de5a51cdc7f9_49 : Rule :=
  ⟨"行政管理部门依据本条例作出吊销《计量认证合格证书》、资质确认证书，以及对个人二万元以上罚款或者对法人、其他组织五万元以上罚款处罚决定的", "应当告知当事人有要求听证的权利", .duty⟩
theorem rule_de5a51cdc7f9_49 (e : Evidence) :
    applyRule check_de5a51cdc7f9_49 e = result check_de5a51cdc7f9_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de5a51cdc7f9_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de5a51cdc7f9_49.response = .yes :=
  triggered_iff check_de5a51cdc7f9_49 e
example : tests check_de5a51cdc7f9_49 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第六十二条（节选）　当事人对行政机关依照本条例规定作出的行政处罚、不予行政许可或者采取行政强制措施决定不服的，可以依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_24bcf4fbd2f5_62 : Rule :=
  ⟨"当事人对行政机关依照本条例规定作出的行政处罚、不予行政许可或者采取行政强制措施决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_24bcf4fbd2f5_62 (e : Evidence) :
    applyRule check_24bcf4fbd2f5_62 e = result check_24bcf4fbd2f5_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_24bcf4fbd2f5_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_24bcf4fbd2f5_62.response = .yes :=
  triggered_iff check_24bcf4fbd2f5_62 e
example : tests check_24bcf4fbd2f5_62 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
