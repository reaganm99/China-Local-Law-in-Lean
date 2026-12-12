import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第十一条（节选）　学校教职工应当遵守职业道德规范和工作纪律，不得侮辱、殴打、体罚或者变相体罚学生。
义务与禁止
-/
def check_0db562e02bfe_11 : Branch := ⟨.db, "", "学校教职工", "遵守职业道德规范和工作纪律", "侮辱、殴打、体罚或者变相体罚学生"⟩
theorem rule_0db562e02bfe_11 (e) :
    evaluate check_0db562e02bfe_11 e = .opposed ↔ Violated check_0db562e02bfe_11 e :=
  conflict_iff _ _
example : tests check_0db562e02bfe_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第十二条（节选）　学校不得组织学生参加抢险等可能危及学生人身安全的危险性活动，不得组织学生参加商业性活动。
两项禁止
-/
def check_0db562e02bfe_12 : Branch := ⟨.bb, "", "学校", "组织学生参加抢险等可能危及学生人身安全的危险性活动", "组织学生参加商业性活动"⟩
theorem rule_0db562e02bfe_12 (e) :
    evaluate check_0db562e02bfe_12 e = .opposed ↔ Violated check_0db562e02bfe_12 e :=
  conflict_iff _ _
example : tests check_0db562e02bfe_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第十七条（节选）　属于重大伤亡事故的，教育行政部门应当按照有关规定及时逐级上报。
分句条件义务
-/
def check_0db562e02bfe_17 : Branch := ⟨.d, "属于重大伤亡事故的", "教育行政部门", "按照有关规定及时逐级上报", ""⟩
theorem rule_0db562e02bfe_17 (e) :
    evaluate check_0db562e02bfe_17 e = .opposed ↔ Violated check_0db562e02bfe_17 e :=
  conflict_iff _ _
example : tests check_0db562e02bfe_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第二十条（节选）　事故处理结束后，学校应当将事故处理结果书面报告教育行政部门；
分句条件义务
-/
def check_0db562e02bfe_20 : Branch := ⟨.d, "事故处理结束后", "学校", "将事故处理结果书面报告教育行政部门", ""⟩
theorem rule_0db562e02bfe_20 (e) :
    evaluate check_0db562e02bfe_20 e = .opposed ↔ Violated check_0db562e02bfe_20 e :=
  conflict_iff _ _
example : tests check_0db562e02bfe_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市中小学校学生安全防范和伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e14b478f
原文节选
第二十一条（节选）　过错方为两方以上的，应当按照过错大小，分别承担相应的责任。
分句条件义务
-/
def check_0db562e02bfe_21 : Branch := ⟨.d, "过错方为两方以上的", "", "按照过错大小，分别承担相应的责任", ""⟩
theorem rule_0db562e02bfe_21 (e) :
    evaluate check_0db562e02bfe_21 e = .opposed ↔ Violated check_0db562e02bfe_21 e :=
  conflict_iff _ _
example : tests check_0db562e02bfe_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第三十七条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_9a18f0e06cd7_37 : Branch := ⟨.d, "常务委员会会议审议法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_9a18f0e06cd7_37 (e) :
    evaluate check_9a18f0e06cd7_37 e = .opposed ↔ Violated check_9a18f0e06cd7_37 e :=
  conflict_iff _ _
example : tests check_9a18f0e06cd7_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第十四条（节选）　审查认为对拟任免人员情况需作补充说明的，提名机关应当及时报送补充说明材料。
分句条件义务
-/
def check_06b594e3f5ab_14 : Branch := ⟨.d, "审查认为对拟任免人员情况需作补充说明的", "提名机关", "及时报送补充说明材料", ""⟩
theorem rule_06b594e3f5ab_14 (e) :
    evaluate check_06b594e3f5ab_14 e = .opposed ↔ Violated check_06b594e3f5ab_14 e :=
  conflict_iff _ _
example : tests check_06b594e3f5ab_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175725471de42e9
原文节选
第二十八条（节选）　受警告、记过、记大过、降级处分的，原提名机关应当及时报市人大常委会备案。
分句条件义务
-/
def check_06b594e3f5ab_28 : Branch := ⟨.d, "受警告、记过、记大过、降级处分的", "原提名机关", "及时报市人大常委会备案", ""⟩
theorem rule_06b594e3f5ab_28 (e) :
    evaluate check_06b594e3f5ab_28 e = .opposed ↔ Violated check_06b594e3f5ab_28 e :=
  conflict_iff _ _
example : tests check_06b594e3f5ab_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804ceac4671
原文节选
第十六条（节选）　听证会开始前，工作人员应当向主持人报告陈述人到会情况，并宣布会场纪律。
条件下的两项义务
-/
def check_71a1000ee845_16 : Branch := ⟨.dd, "听证会开始前", "工作人员", "向主持人报告陈述人到会情况", "宣布会场纪律"⟩
theorem rule_71a1000ee845_16 (e) :
    evaluate check_71a1000ee845_16 e = .opposed ↔ Violated check_71a1000ee845_16 e :=
  conflict_iff _ _
example : tests check_71a1000ee845_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第八条（节选）　有关部门接到投诉、举报的，应当依法及时处理。
分句条件义务
-/
def check_a7b399073dfb_8 : Branch := ⟨.d, "有关部门接到投诉、举报的", "", "依法及时处理", ""⟩
theorem rule_a7b399073dfb_8 (e) :
    evaluate check_a7b399073dfb_8 e = .opposed ↔ Violated check_a7b399073dfb_8 e :=
  conflict_iff _ _
example : tests check_a7b399073dfb_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第三十二条（节选）　被委托的第三方专业机构应当依照相关法律、法规、标准规范和合同约定提供服务，不得单独或者联合申请人、施工单位以及其他人员通过弄虚作假等方式损害业主合法权益。
义务与禁止
-/
def check_a7b399073dfb_32 : Branch := ⟨.db, "", "被委托的第三方专业机构", "依照相关法律、法规、标准规范和合同约定提供服务", "单独或者联合申请人、施工单位以及其他人员通过弄虚作假等方式损害业主合法权益"⟩
theorem rule_a7b399073dfb_32 (e) :
    evaluate check_a7b399073dfb_32 e = .opposed ↔ Violated check_a7b399073dfb_32 e :=
  conflict_iff _ _
example : tests check_a7b399073dfb_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第八条（节选）　因城市建设需要占用学校场地的，应当就近按原面积补还。
分句条件义务
-/
def check_1979440c2432_8 : Branch := ⟨.d, "因城市建设需要占用学校场地的", "", "就近按原面积补还", ""⟩
theorem rule_1979440c2432_8 (e) :
    evaluate check_1979440c2432_8 e = .opposed ↔ Violated check_1979440c2432_8 e :=
  conflict_iff _ _
example : tests check_1979440c2432_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十七条（节选）　任何单位和个人应当维护防洪排涝设施安全，不得实施占用、拆卸、穿凿、挖掘、堵塞、填埋以及其他破坏防洪排涝设施的行为。
义务与禁止
-/
def check_7b43cc60864e_17 : Branch := ⟨.db, "", "任何单位和个人", "维护防洪排涝设施安全", "实施占用、拆卸、穿凿、挖掘、堵塞、填埋以及其他破坏防洪排涝设施的行为"⟩
theorem rule_7b43cc60864e_17 (e) :
    evaluate check_7b43cc60864e_17 e = .opposed ↔ Violated check_7b43cc60864e_17 e :=
  conflict_iff _ _
example : tests check_7b43cc60864e_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三十四条（节选）　建设单位在江河、湖泊新建、改建或者扩建排污口的，应当经生态环境主管部门同意；
分句条件义务
-/
def check_7b43cc60864e_34 : Branch := ⟨.d, "建设单位在江河、湖泊新建、改建或者扩建排污口的", "", "经生态环境主管部门同意", ""⟩
theorem rule_7b43cc60864e_34 (e) :
    evaluate check_7b43cc60864e_34 e = .opposed ↔ Violated check_7b43cc60864e_34 e :=
  conflict_iff _ _
example : tests check_7b43cc60864e_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市全日制民办教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805e9da4798
原文节选
第十三条（节选）　对不予许可的，应当书面说明理由。
分句条件义务
-/
def check_03b79c1e8901_13 : Branch := ⟨.d, "对不予许可的", "", "书面说明理由", ""⟩
theorem rule_03b79c1e8901_13 (e) :
    evaluate check_03b79c1e8901_13 e = .opposed ↔ Violated check_03b79c1e8901_13 e :=
  conflict_iff _ _
example : tests check_03b79c1e8901_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市农业技术推广若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128007e7041d4
原文节选
第十四条（节选）　未经上级农业行政主管部门的批准，不得擅自调动农业技术推广人员到其他专业不对口岗位工作，不得占用农业技术人员编制或者借用农业技术人员。
条件下的两项禁止
-/
def check_10ebe3a58610_14 : Branch := ⟨.bb, "未经上级农业行政主管部门的批准", "", "擅自调动农业技术推广人员到其他专业不对口岗位工作", "占用农业技术人员编制或者借用农业技术人员"⟩
theorem rule_10ebe3a58610_14 (e) :
    evaluate check_10ebe3a58610_14 e = .opposed ↔ Violated check_10ebe3a58610_14 e :=
  conflict_iff _ _
example : tests check_10ebe3a58610_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第二十九条（节选）　新建、改建建筑物、构筑物时，应当在高度、体量、色彩等方面与历史风貌相协调；
分句条件义务
-/
def check_25f57fdafde8_29 : Branch := ⟨.d, "新建、改建建筑物、构筑物时", "", "在高度、体量、色彩等方面与历史风貌相协调", ""⟩
theorem rule_25f57fdafde8_29 (e) :
    evaluate check_25f57fdafde8_29 e = .opposed ↔ Violated check_25f57fdafde8_29 e :=
  conflict_iff _ _
example : tests check_25f57fdafde8_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十四条（节选）　在地下文物埋藏区进行工程建设的，应当根据法定程序组织考古调查、勘探或者发掘，所需费用由建设单位列入工程预算。
分句条件义务
-/
def check_25f57fdafde8_34 : Branch := ⟨.d, "在地下文物埋藏区进行工程建设的", "", "根据法定程序组织考古调查、勘探或者发掘，所需费用由建设单位列入工程预算", ""⟩
theorem rule_25f57fdafde8_34 (e) :
    evaluate check_25f57fdafde8_34 e = .opposed ↔ Violated check_25f57fdafde8_34 e :=
  conflict_iff _ _
example : tests check_25f57fdafde8_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第二十八条（节选）　移植或者修剪古树名木的，建设单位或者养护责任人应当按照批准的保护方案，委托具有古树名木保护经验或者能力的施工单位实施。
分句条件义务
-/
def check_b3096f3b2d62_28 : Branch := ⟨.d, "移植或者修剪古树名木的", "建设单位或者养护责任人", "按照批准的保护方案，委托具有古树名木保护经验或者能力的施工单位实施", ""⟩
theorem rule_b3096f3b2d62_28 (e) :
    evaluate check_b3096f3b2d62_28 e = .opposed ↔ Violated check_b3096f3b2d62_28 e :=
  conflict_iff _ _
example : tests check_b3096f3b2d62_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市古树名木保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67bc129369c9
原文节选
第二十九条（节选）　死亡的古树名木仍具有重要历史、文化、景观、科研等价值或者重要纪念意义的，养护责任人应当予以保留，不得擅自处理。
条件下的义务与禁止
-/
def check_b3096f3b2d62_29 : Branch := ⟨.db, "死亡的古树名木仍具有重要历史、文化、景观、科研等价值或者重要纪念意义的", "养护责任人", "予以保留", "擅自处理"⟩
theorem rule_b3096f3b2d62_29 (e) :
    evaluate check_b3096f3b2d62_29 e = .opposed ↔ Violated check_b3096f3b2d62_29 e :=
  conflict_iff _ _
example : tests check_b3096f3b2d62_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第十九条（节选）　附属绿化工程竣工后，建设单位应当在该项目的显著位置永久公示绿地平面图。
分句条件义务
-/
def check_29311054c9b5_19 : Branch := ⟨.d, "附属绿化工程竣工后", "建设单位", "在该项目的显著位置永久公示绿地平面图", ""⟩
theorem rule_29311054c9b5_19 (e) :
    evaluate check_29311054c9b5_19 e = .opposed ↔ Violated check_29311054c9b5_19 e :=
  conflict_iff _ _
example : tests check_29311054c9b5_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第二十二条（节选）　开发利用园林绿地地下空间的，应当符合国家有关建设规范，不得影响绿化植物正常生长和园林绿地使用功能。
条件下的义务与禁止
-/
def check_29311054c9b5_22 : Branch := ⟨.db, "开发利用园林绿地地下空间的", "", "符合国家有关建设规范", "影响绿化植物正常生长和园林绿地使用功能"⟩
theorem rule_29311054c9b5_22 (e) :
    evaluate check_29311054c9b5_22 e = .opposed ↔ Violated check_29311054c9b5_22 e :=
  conflict_iff _ _
example : tests check_29311054c9b5_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第三十条（节选）　从事公共园林绿化工程、树木移植砍伐、临时占用园林绿地、行道树大修剪等施工的，施工单位应当在施工现场显著位置设置公示牌进行公示，接受公众监督。
分句条件义务
-/
def check_29311054c9b5_30 : Branch := ⟨.d, "从事公共园林绿化工程、树木移植砍伐、临时占用园林绿地、行道树大修剪等施工的", "施工单位", "在施工现场显著位置设置公示牌进行公示，接受公众监督", ""⟩
theorem rule_29311054c9b5_30 (e) :
    evaluate check_29311054c9b5_30 e = .opposed ↔ Violated check_29311054c9b5_30 e :=
  conflict_iff _ _
example : tests check_29311054c9b5_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第二十一条（节选）　现有污染地下水或地表水的，必须限期治理。
分句条件义务
-/
def check_dd06532b5e90_21 : Branch := ⟨.d, "现有污染地下水或地表水的", "", "限期治理", ""⟩
theorem rule_dd06532b5e90_21 (e) :
    evaluate check_dd06532b5e90_21 e = .opposed ↔ Violated check_dd06532b5e90_21 e :=
  conflict_iff _ _
example : tests check_dd06532b5e90_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第二十四条（节选）　与地面建设工程同步开发利用地下空间的，应当与地面建设工程一并办理规划许可手续；
分句条件义务
-/
def check_563a7d952d40_24 : Branch := ⟨.d, "与地面建设工程同步开发利用地下空间的", "", "与地面建设工程一并办理规划许可手续", ""⟩
theorem rule_563a7d952d40_24 (e) :
    evaluate check_563a7d952d40_24 e = .opposed ↔ Violated check_563a7d952d40_24 e :=
  conflict_iff _ _
example : tests check_563a7d952d40_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第四十二条（节选）　城市总体规划、镇总体规划确需修改的，组织编制机关应当在修改前对原规划的实施情况进行总结，并向原审批机关报告；
条件下的两项义务
-/
def check_563a7d952d40_42 : Branch := ⟨.dd, "城市总体规划、镇总体规划确需修改的", "组织编制机关", "在修改前对原规划的实施情况进行总结", "向原审批机关报告"⟩
theorem rule_563a7d952d40_42 (e) :
    evaluate check_563a7d952d40_42 e = .opposed ↔ Violated check_563a7d952d40_42 e :=
  conflict_iff _ _
example : tests check_563a7d952d40_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第四十七条（节选）　在乡、村庄规划区内的，镇、乡人民政府应当依法查处；
分句条件义务
-/
def check_563a7d952d40_47 : Branch := ⟨.d, "在乡、村庄规划区内的", "镇、乡人民政府", "依法查处", ""⟩
theorem rule_563a7d952d40_47 (e) :
    evaluate check_563a7d952d40_47 e = .opposed ↔ Violated check_563a7d952d40_47 e :=
  conflict_iff _ _
example : tests check_563a7d952d40_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第八条（节选）　用户需增设消防旁通管的，应当向供水企业提出申请，建设和维护费用由用户承担。
分句条件义务
-/
def check_d57f67a8d2c5_8 : Branch := ⟨.d, "用户需增设消防旁通管的", "", "向供水企业提出申请，建设和维护费用由用户承担", ""⟩
theorem rule_d57f67a8d2c5_8 (e) :
    evaluate check_d57f67a8d2c5_8 e = .opposed ↔ Violated check_d57f67a8d2c5_8 e :=
  conflict_iff _ _
example : tests check_d57f67a8d2c5_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二十一条（节选）　本办法实施前未签订合同的，应当补签供用水合同。
分句条件义务
-/
def check_d57f67a8d2c5_21 : Branch := ⟨.d, "本办法实施前未签订合同的", "", "补签供用水合同", ""⟩
theorem rule_d57f67a8d2c5_21 (e) :
    evaluate check_d57f67a8d2c5_21 e = .opposed ↔ Violated check_d57f67a8d2c5_21 e :=
  conflict_iff _ _
example : tests check_d57f67a8d2c5_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二十八条（节选）　环卫、园林绿化、市政等部门需从城市公共供水管道取用自来水的，应当向供水企业申请专用取水点，并承担工程建设费用和用水费用。
条件下的两项义务
-/
def check_d57f67a8d2c5_28 : Branch := ⟨.dd, "环卫、园林绿化、市政等部门需从城市公共供水管道取用自来水的", "", "向供水企业申请专用取水点", "承担工程建设费用和用水费用"⟩
theorem rule_d57f67a8d2c5_28 (e) :
    evaluate check_d57f67a8d2c5_28 e = .opposed ↔ Violated check_d57f67a8d2c5_28 e :=
  conflict_iff _ _
example : tests check_d57f67a8d2c5_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十二条（节选）　任何单位和个人不得占用、出租公园用地，不得以合作、合资以及其他方式将公园用地改作他用。
两项禁止
-/
def check_db2744900f6b_12 : Branch := ⟨.bb, "", "任何单位和个人", "占用、出租公园用地", "以合作、合资以及其他方式将公园用地改作他用"⟩
theorem rule_db2744900f6b_12 (e) :
    evaluate check_db2744900f6b_12 e = .opposed ↔ Violated check_db2744900f6b_12 e :=
  conflict_iff _ _
example : tests check_db2744900f6b_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十四条（节选）　任何单位或者个人不得擅自改变公园内建筑物的规划用途，不得擅自新建、改建、扩建商业、服务设施。
两项禁止
-/
def check_db2744900f6b_14 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自改变公园内建筑物的规划用途", "擅自新建、改建、扩建商业、服务设施"⟩
theorem rule_db2744900f6b_14 (e) :
    evaluate check_db2744900f6b_14 e = .opposed ↔ Violated check_db2744900f6b_14 e :=
  conflict_iff _ _
example : tests check_db2744900f6b_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十六条（节选）　任何单位或者个人不得向公园倾倒垃圾或者排放污水，不得擅自围、填、堵公园水体。
两项禁止
-/
def check_db2744900f6b_16 : Branch := ⟨.bb, "", "任何单位或者个人", "向公园倾倒垃圾或者排放污水", "擅自围、填、堵公园水体"⟩
theorem rule_db2744900f6b_16 (e) :
    evaluate check_db2744900f6b_16 e = .opposed ↔ Violated check_db2744900f6b_16 e :=
  conflict_iff _ _
example : tests check_db2744900f6b_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第十五条（节选）　逾期未办理的，城市管理部门应当注销其养犬登记证。
分句条件义务
-/
def check_a9d12d9a9870_15 : Branch := ⟨.d, "逾期未办理的", "城市管理部门", "注销其养犬登记证", ""⟩
theorem rule_a9d12d9a9870_15 (e) :
    evaluate check_a9d12d9a9870_15 e = .opposed ↔ Violated check_a9d12d9a9870_15 e :=
  conflict_iff _ _
example : tests check_a9d12d9a9870_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
原文节选
第二十八条（节选）　携犬人不听从劝阻的，管理者或者经营者应当向公安机关报告。
分句条件义务
-/
def check_a9d12d9a9870_28 : Branch := ⟨.d, "携犬人不听从劝阻的", "管理者或者经营者", "向公安机关报告", ""⟩
theorem rule_a9d12d9a9870_28 (e) :
    evaluate check_a9d12d9a9870_28 e = .opposed ↔ Violated check_a9d12d9a9870_28 e :=
  conflict_iff _ _
example : tests check_a9d12d9a9870_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第十九条（节选）　在城市内河管理范围内实施景观照明工程、开展旅游休闲等活动的，应当符合城市内河专项规划的要求，并接受住房和城乡建设、文化和旅游等行政主管部门的监督管理。
条件下的两项义务
-/
def check_4b6be2c98b9b_19 : Branch := ⟨.dd, "在城市内河管理范围内实施景观照明工程、开展旅游休闲等活动的", "", "符合城市内河专项规划的要求", "接受住房和城乡建设、文化和旅游等行政主管部门的监督管理"⟩
theorem rule_4b6be2c98b9b_19 (e) :
    evaluate check_4b6be2c98b9b_19 e = .opposed ↔ Violated check_4b6be2c98b9b_19 e :=
  conflict_iff _ _
example : tests check_4b6be2c98b9b_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第九条（节选）　新建、改建、扩建工程项目需要排放污水的，必须配套建设排水设施，并与主体工程同时规划、同时设计施工、同时投入使用。
条件下的两项义务
-/
def check_148c18c0bd02_9 : Branch := ⟨.dd, "新建、改建、扩建工程项目需要排放污水的", "", "配套建设排水设施", "与主体工程同时规划、同时设计施工、同时投入使用"⟩
theorem rule_148c18c0bd02_9 (e) :
    evaluate check_148c18c0bd02_9 e = .opposed ↔ Violated check_148c18c0bd02_9 e :=
  conflict_iff _ _
example : tests check_148c18c0bd02_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十五条（节选）　达不到标准的，不得排放。
分句条件禁止
-/
def check_148c18c0bd02_15 : Branch := ⟨.b, "达不到标准的", "", "排放", ""⟩
theorem rule_148c18c0bd02_15 (e) :
    evaluate check_148c18c0bd02_15 e = .opposed ↔ Violated check_148c18c0bd02_15 e :=
  conflict_iff _ _
example : tests check_148c18c0bd02_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第十七条（节选）　因紧急原因需要临时改变排放水质、水量的，应当及时向城市排水设施行政主管部门报告，并做好相应的防范工作。
条件下的两项义务
-/
def check_148c18c0bd02_17 : Branch := ⟨.dd, "因紧急原因需要临时改变排放水质、水量的", "", "及时向城市排水设施行政主管部门报告", "做好相应的防范工作"⟩
theorem rule_148c18c0bd02_17 (e) :
    evaluate check_148c18c0bd02_17 e = .opposed ↔ Violated check_148c18c0bd02_17 e :=
  conflict_iff _ _
example : tests check_148c18c0bd02_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第七条（节选）　建设单位必须按照确定的设计方案进行建设，不得擅自改变用途、减少面积或降低标准。
义务与禁止
-/
def check_e974e3eb899a_7 : Branch := ⟨.db, "", "建设单位", "按照确定的设计方案进行建设", "擅自改变用途、减少面积或降低标准"⟩
theorem rule_e974e3eb899a_7 (e) :
    evaluate check_e974e3eb899a_7 e = .opposed ↔ Violated check_e974e3eb899a_7 e :=
  conflict_iff _ _
example : tests check_e974e3eb899a_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第三十条（节选）　无法加装专用烟道且无法采取其他油烟净化措施的，应当逐步退出。
分句条件义务
-/
def check_d6b2df6b6a33_30 : Branch := ⟨.d, "无法加装专用烟道且无法采取其他油烟净化措施的", "", "逐步退出", ""⟩
theorem rule_d6b2df6b6a33_30 (e) :
    evaluate check_d6b2df6b6a33_30 e = .opposed ↔ Violated check_d6b2df6b6a33_30 e :=
  conflict_iff _ _
example : tests check_d6b2df6b6a33_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市广播电视设施建设与管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286370282279
原文节选
第七条（节选）　广播电视线路与电力、通讯等线路平行或者交越的，新架设线路的单位应当事先与已有线路的单位协商,按照国家规定的技术规程执行,并采取安全防护措施。
分句条件义务
-/
def check_30e244866e2f_7 : Branch := ⟨.d, "广播电视线路与电力、通讯等线路平行或者交越的", "新架设线路的单位", "事先与已有线路的单位协商,按照国家规定的技术规程执行,并采取安全防护措施", ""⟩
theorem rule_30e244866e2f_7 (e) :
    evaluate check_30e244866e2f_7 e = .opposed ↔ Violated check_30e244866e2f_7 e :=
  conflict_iff _ _
example : tests check_30e244866e2f_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市建筑垃圾管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a18000eee00e35
原文节选
第七条（节选）　建筑垃圾运输企业取得准运证后增加的运输车辆符合第五条相关规定的，市市容环境卫生行政主管部门应当增加配发运输标识；
分句条件义务
-/
def check_f4ed72f05a64_7 : Branch := ⟨.d, "建筑垃圾运输企业取得准运证后增加的运输车辆符合第五条相关规定的", "市市容环境卫生行政主管部门", "增加配发运输标识", ""⟩
theorem rule_f4ed72f05a64_7 (e) :
    evaluate check_f4ed72f05a64_7 e = .opposed ↔ Violated check_f4ed72f05a64_7 e :=
  conflict_iff _ _
example : tests check_f4ed72f05a64_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第八条（节选）　任何单位和个人应当尊重志愿者和志愿服务组织，不得阻碍和干扰志愿服务活动。
义务与禁止
-/
def check_7493a0f21be0_8 : Branch := ⟨.db, "", "任何单位和个人", "尊重志愿者和志愿服务组织", "阻碍和干扰志愿服务活动"⟩
theorem rule_7493a0f21be0_8 (e) :
    evaluate check_7493a0f21be0_8 e = .opposed ↔ Violated check_7493a0f21be0_8 e :=
  conflict_iff _ _
example : tests check_7493a0f21be0_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280105d64276
原文节选
第二十三条（节选）　志愿服务组织在组织志愿服务活动时，应当公布志愿服务活动真实、准确、完整的信息，并告知志愿者注意事项。
条件下的两项义务
-/
def check_7493a0f21be0_23 : Branch := ⟨.dd, "志愿服务组织在组织志愿服务活动时", "", "公布志愿服务活动真实、准确、完整的信息", "告知志愿者注意事项"⟩
theorem rule_7493a0f21be0_23 (e) :
    evaluate check_7493a0f21be0_23 e = .opposed ↔ Violated check_7493a0f21be0_23 e :=
  conflict_iff _ _
example : tests check_7493a0f21be0_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第十八条（节选）　尚未确权发证的，应当按照第十六条的规定依法办理征用或者划拨土地手续。
分句条件义务
-/
def check_2a1923a44b40_18 : Branch := ⟨.d, "尚未确权发证的", "", "按照第十六条的规定依法办理征用或者划拨土地手续", ""⟩
theorem rule_2a1923a44b40_18 (e) :
    evaluate check_2a1923a44b40_18 e = .opposed ↔ Violated check_2a1923a44b40_18 e :=
  conflict_iff _ _
example : tests check_2a1923a44b40_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第二十四条（节选）　在水工程保护范围内进行施工或者在水工程保护范围以外施工影响水工程正常运行的，施工单位应当会同有管辖权的水行政主管部门共同制定相应的保护方案，并严格按照保护方案进行施工。
条件下的两项义务
-/
def check_2a1923a44b40_24 : Branch := ⟨.dd, "在水工程保护范围内进行施工或者在水工程保护范围以外施工影响水工程正常运行的", "施工单位", "会同有管辖权的水行政主管部门共同制定相应的保护方案", "严格按照保护方案进行施工"⟩
theorem rule_2a1923a44b40_24 (e) :
    evaluate check_2a1923a44b40_24 e = .opposed ↔ Violated check_2a1923a44b40_24 e :=
  conflict_iff _ _
example : tests check_2a1923a44b40_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第十条（节选）　高速客船在港口水域航行时，应当主动让清所有非高速船舶；
分句条件义务
-/
def check_229fb5a4feb6_10 : Branch := ⟨.d, "高速客船在港口水域航行时", "", "主动让清所有非高速船舶", ""⟩
theorem rule_229fb5a4feb6_10 (e) :
    evaluate check_229fb5a4feb6_10 e = .opposed ↔ Violated check_229fb5a4feb6_10 e :=
  conflict_iff _ _
example : tests check_229fb5a4feb6_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市海上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916f1005c64dfb
原文节选
第三十四条（节选）　海上搜救中心接到海上险情报告后，应当立即进行核实，并开展搜救行动。
条件下的两项义务
-/
def check_229fb5a4feb6_34 : Branch := ⟨.dd, "海上搜救中心接到海上险情报告后", "", "立即进行核实", "开展搜救行动"⟩
theorem rule_229fb5a4feb6_34 (e) :
    evaluate check_229fb5a4feb6_34 e = .opposed ↔ Violated check_229fb5a4feb6_34 e :=
  conflict_iff _ _
example : tests check_229fb5a4feb6_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第十条（节选）　确需改变的，应当征求消防救援机构和有关部门的意见，并按照程序办理。
条件下的两项义务
-/
def check_31bbeea1599a_10 : Branch := ⟨.dd, "确需改变的", "", "征求消防救援机构和有关部门的意见", "按照程序办理"⟩
theorem rule_31bbeea1599a_10 (e) :
    evaluate check_31bbeea1599a_10 e = .opposed ↔ Violated check_31bbeea1599a_10 e :=
  conflict_iff _ _
example : tests check_31bbeea1599a_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第十一条（节选）　项目竣工后，建设单位应当将市政消火栓设置资料报消防救援机构备案。
分句条件义务
-/
def check_31bbeea1599a_11 : Branch := ⟨.d, "项目竣工后", "建设单位", "将市政消火栓设置资料报消防救援机构备案", ""⟩
theorem rule_31bbeea1599a_11 (e) :
    evaluate check_31bbeea1599a_11 e = .opposed ↔ Violated check_31bbeea1599a_11 e :=
  conflict_iff _ _
example : tests check_31bbeea1599a_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第二十三条（节选）　任何单位和个人不得占用、堵塞、封闭建筑避难层（间）和避难走道，不得擅自改变避难层（间）的使用功能。
两项禁止
-/
def check_31bbeea1599a_23 : Branch := ⟨.bb, "", "任何单位和个人", "占用、堵塞、封闭建筑避难层（间）和避难走道", "擅自改变避难层（间）的使用功能"⟩
theorem rule_31bbeea1599a_23 (e) :
    evaluate check_31bbeea1599a_23 e = .opposed ↔ Violated check_31bbeea1599a_23 e :=
  conflict_iff _ _
example : tests check_31bbeea1599a_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十五条（节选）　市、县（市、区）人民政府及其有关部门应当严格执行湿地保护规划，不得违反湿地保护规划批准建设项目或者进行其他开发建设活动。
义务与禁止
-/
def check_39f63e2f1184_15 : Branch := ⟨.db, "", "市、县（市、区）人民政府及其有关部门", "严格执行湿地保护规划", "违反湿地保护规划批准建设项目或者进行其他开发建设活动"⟩
theorem rule_39f63e2f1184_15 (e) :
    evaluate check_39f63e2f1184_15 e = .opposed ↔ Violated check_39f63e2f1184_15 e :=
  conflict_iff _ _
example : tests check_39f63e2f1184_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十九条（节选）　市、县（市、区）人民政府不动产登记机构在办理自然资源权属登记时涉及湿地的，应当按照规定注明湿地的地理坐标、空间范围、类型、面积等信息，为湿地保护和管理提供依据。
分句条件义务
-/
def check_39f63e2f1184_19 : Branch := ⟨.d, "市、县（市、区）人民政府不动产登记机构在办理自然资源权属登记时涉及湿地的", "", "按照规定注明湿地的地理坐标、空间范围、类型、面积等信息，为湿地保护和管理提供依据", ""⟩
theorem rule_39f63e2f1184_19 (e) :
    evaluate check_39f63e2f1184_19 e = .opposed ↔ Violated check_39f63e2f1184_19 e :=
  conflict_iff _ _
example : tests check_39f63e2f1184_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第七条（节选）　在城市新区开发和旧区改建时，应当按照规划的要求，安排燃气设施建设用地；
分句条件义务
-/
def check_101afdfa5aa6_7 : Branch := ⟨.d, "在城市新区开发和旧区改建时", "", "按照规划的要求，安排燃气设施建设用地", ""⟩
theorem rule_101afdfa5aa6_7 (e) :
    evaluate check_101afdfa5aa6_7 e = .opposed ↔ Violated check_101afdfa5aa6_7 e :=
  conflict_iff _ _
example : tests check_101afdfa5aa6_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第十二条（节选）　整改后仍不合格的，不得从事燃气经营活动。
分句条件禁止
-/
def check_101afdfa5aa6_12 : Branch := ⟨.b, "整改后仍不合格的", "", "从事燃气经营活动", ""⟩
theorem rule_101afdfa5aa6_12 (e) :
    evaluate check_101afdfa5aa6_12 e = .opposed ↔ Violated check_101afdfa5aa6_12 e :=
  conflict_iff _ _
example : tests check_101afdfa5aa6_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第二十八条（节选）　规划、土地等部门审批建设项目时，不得占压燃气设施；
分句条件禁止
-/
def check_101afdfa5aa6_28 : Branch := ⟨.b, "规划、土地等部门审批建设项目时", "", "占压燃气设施", ""⟩
theorem rule_101afdfa5aa6_28 (e) :
    evaluate check_101afdfa5aa6_28 e = .opposed ↔ Violated check_101afdfa5aa6_28 e :=
  conflict_iff _ _
example : tests check_101afdfa5aa6_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十五条（节选）　移交完毕后，原物业服务企业应当及时退出该物业服务区域，不得以物业服务中的债权债务纠纷未解决等为由拒绝退出。
条件下的义务与禁止
-/
def check_e2cc5eec283e_35 : Branch := ⟨.db, "移交完毕后", "原物业服务企业", "及时退出该物业服务区域", "以物业服务中的债权债务纠纷未解决等为由拒绝退出"⟩
theorem rule_e2cc5eec283e_35 (e) :
    evaluate check_e2cc5eec283e_35 e = .opposed ↔ Violated check_e2cc5eec283e_35 e :=
  conflict_iff _ _
example : tests check_e2cc5eec283e_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市环境噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffbf4f846f7
原文节选
第十六条（节选）　产生环境噪声污染的，应当采取措施消除噪声污染。
分句条件义务
-/
def check_64e94754a8af_16 : Branch := ⟨.d, "产生环境噪声污染的", "", "采取措施消除噪声污染", ""⟩
theorem rule_64e94754a8af_16 (e) :
    evaluate check_64e94754a8af_16 e = .opposed ↔ Violated check_64e94754a8af_16 e :=
  conflict_iff _ _
example : tests check_64e94754a8af_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第十七条（节选）　生活垃圾分类收集、运输企业发现交付的生活垃圾不符合分类标准的，应当要求管理责任人改正；
分句条件义务
-/
def check_f7489d76a3d3_17 : Branch := ⟨.d, "生活垃圾分类收集、运输企业发现交付的生活垃圾不符合分类标准的", "", "要求管理责任人改正", ""⟩
theorem rule_f7489d76a3d3_17 (e) :
    evaluate check_f7489d76a3d3_17 e = .opposed ↔ Violated check_f7489d76a3d3_17 e :=
  conflict_iff _ _
example : tests check_f7489d76a3d3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市结核病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6b0b13718
原文节选
第十六条（节选）　对需要住院治疗的，应当及时将其转至市、县(市)区卫生行政主管部门指定的医疗保健机构。
分句条件义务
-/
def check_e0c2c02e092c_16 : Branch := ⟨.d, "对需要住院治疗的", "", "及时将其转至市、县(市)区卫生行政主管部门指定的医疗保健机构", ""⟩
theorem rule_e0c2c02e092c_16 (e) :
    evaluate check_e0c2c02e092c_16 e = .opposed ↔ Violated check_e0c2c02e092c_16 e :=
  conflict_iff _ _
example : tests check_e0c2c02e092c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市统计工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869e93e287e
原文节选
第十条（节选）　认为统计资料不实的，应当责成统计机构和统计人员核实订正；
分句条件义务
-/
def check_92a800910462_10 : Branch := ⟨.d, "认为统计资料不实的", "", "责成统计机构和统计人员核实订正", ""⟩
theorem rule_92a800910462_10 (e) :
    evaluate check_92a800910462_10 e = .opposed ↔ Violated check_92a800910462_10 e :=
  conflict_iff _ _
example : tests check_92a800910462_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第十六条（节选）　因轨道交通建设确需改造、迁移或者拆除相关市政公用设施、管线的，轨道交通建设单位应当与产权人协商，并征得设施、管线主管部门同意。
条件下的两项义务
-/
def check_c1c8ed7b74ac_16 : Branch := ⟨.dd, "因轨道交通建设确需改造、迁移或者拆除相关市政公用设施、管线的", "轨道交通建设单位", "与产权人协商", "征得设施、管线主管部门同意"⟩
theorem rule_c1c8ed7b74ac_16 (e) :
    evaluate check_c1c8ed7b74ac_16 e = .opposed ↔ Violated check_c1c8ed7b74ac_16 e :=
  conflict_iff _ _
example : tests check_c1c8ed7b74ac_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第二十条（节选）　轨道交通工程竣工后，应当按照相关规定进行验收；
分句条件义务
-/
def check_c1c8ed7b74ac_20 : Branch := ⟨.d, "轨道交通工程竣工后", "", "按照相关规定进行验收", ""⟩
theorem rule_c1c8ed7b74ac_20 (e) :
    evaluate check_c1c8ed7b74ac_20 e = .opposed ↔ Violated check_c1c8ed7b74ac_20 e :=
  conflict_iff _ _
example : tests check_c1c8ed7b74ac_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
