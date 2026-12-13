import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第二十九条（节选）　展会的展期在3日以上的，举办方应当在展会前通知举办地专利管理部门。
在字限定与同案行为核对
-/
def check_51601a62dbff_29 : Rule :=
  ⟨"展会的展期在3日以上的，举办方", false, .setting, "展会前", "通知", "举办地专利管理部门"⟩
theorem rule_51601a62dbff_29 (e : Evidence) :
    review check_51601a62dbff_29 e = .matched ↔ confirmed check_51601a62dbff_29 e :=
  matched_iff check_51601a62dbff_29 e
example : tests check_51601a62dbff_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第五十五条（节选）　乌江流域县级以上人民政府应当对石漠化的土地因地制宜采取综合治理措施，
对字限定与同案行为核对
-/
def check_560d0390d2af_55 : Rule :=
  ⟨"乌江流域县级以上人民政府", false, .regarding, "石漠化的土地因地制宜", "采取", "综合治理措施"⟩
theorem rule_560d0390d2af_55 (e : Evidence) :
    review check_560d0390d2af_55 e = .matched ↔ confirmed check_560d0390d2af_55 e :=
  matched_iff check_560d0390d2af_55 e
example : tests check_560d0390d2af_55 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十条（节选）　主席团应当为本级人民代表大会代表执行代表职务提供服务保障，
为字限定与同案行为核对
-/
def check_4e7888ee4e7a_20 : Rule :=
  ⟨"主席团", false, .forParty, "本级人民代表大会代表执行代表职务", "提供", "服务保障"⟩
theorem rule_4e7888ee4e7a_20 (e : Evidence) :
    review check_4e7888ee4e7a_20 e = .matched ↔ confirmed check_4e7888ee4e7a_20 e :=
  matched_iff check_4e7888ee4e7a_20 e
example : tests check_4e7888ee4e7a_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十六条（节选）　建设单位在交通建设工程交工验收时应当对施工单位、监理单位的工程质量安全情况和合同执行情况进行评价。
对字限定与同案行为核对
-/
def check_847767d81c15_16 : Rule :=
  ⟨"建设单位在交通建设工程交工验收时", false, .regarding, "施工单位、监理单位的工程质量安全情况和合同执行情况", "进行", "评价"⟩
theorem rule_847767d81c15_16 (e : Evidence) :
    review check_847767d81c15_16 e = .matched ↔ confirmed check_847767d81c15_16 e :=
  matched_iff check_847767d81c15_16 e
example : tests check_847767d81c15_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第四十三条（节选）　施工单位应当对工程建设使用的建筑材料、构配件、设备等分阶段进行检验，
对字限定与同案行为核对
-/
def check_847767d81c15_43 : Rule :=
  ⟨"施工单位", false, .regarding, "工程建设使用的建筑材料、构配件、设备等分阶段", "进行", "检验"⟩
theorem rule_847767d81c15_43 (e : Evidence) :
    review check_847767d81c15_43 e = .matched ↔ confirmed check_847767d81c15_43 e :=
  matched_iff check_847767d81c15_43 e
example : tests check_847767d81c15_43 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第五十条（节选）　人民调解委员会的设立单位或者设立组织应当为人民调解委员会提供办公条件和必要的工作经费。
为字限定与同案行为核对
-/
def check_b073536c1d8f_50 : Rule :=
  ⟨"人民调解委员会的设立单位或者设立组织", false, .forParty, "人民调解委员会", "提供", "办公条件和必要的工作经费"⟩
theorem rule_b073536c1d8f_50 (e : Evidence) :
    review check_b073536c1d8f_50 e = .matched ↔ confirmed check_b073536c1d8f_50 e :=
  matched_iff check_b073536c1d8f_50 e
example : tests check_b073536c1d8f_50 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第十九条（节选）　项目实施主体应当在传统村落所在地公开保护和发展项目的建设规模、内容、投资额、资金来源、施工单位等项目情况，
在字限定与同案行为核对
-/
def check_bc7c48a1e45f_19 : Rule :=
  ⟨"项目实施主体", false, .setting, "传统村落所在地", "公开", "保护和发展项目的建设规模、内容、投资额、资金来源、施工单位等项目情况"⟩
theorem rule_bc7c48a1e45f_19 (e : Evidence) :
    review check_bc7c48a1e45f_19 e = .matched ↔ confirmed check_bc7c48a1e45f_19 e :=
  matched_iff check_bc7c48a1e45f_19 e
example : tests check_bc7c48a1e45f_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第二十二条（节选）　财政资金设立的研究开发机构、高等院校应当将科技成果转化、技术咨询、技术服务、技术知识产权创造和运用、创新创业成效等作为职称评聘、岗位管理和考核评价的重要依据。
将字限定与同案行为核对
-/
def check_cbe903034ad2_22 : Rule :=
  ⟨"财政资金设立的研究开发机构、高等院校", false, .object, "科技成果转化、技术咨询、技术服务、技术知识产权创造和运用、创新创业成效等", "作为", "职称评聘、岗位管理和考核评价的重要依据"⟩
theorem rule_cbe903034ad2_22 (e : Evidence) :
    review check_cbe903034ad2_22 e = .matched ↔ confirmed check_cbe903034ad2_22 e :=
  matched_iff check_cbe903034ad2_22 e
example : tests check_cbe903034ad2_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第二十三条（节选）　县级以上人民政府有关部门和工会、共青团、妇联、残联等人民团体应当为外来务工人员及其子女参与阅读提供条件。
为字限定与同案行为核对
-/
def check_7fc973665ef2_23 : Rule :=
  ⟨"县级以上人民政府有关部门和工会、共青团、妇联、残联等人民团体", false, .forParty, "外来务工人员及其子女参与阅读", "提供", "条件"⟩
theorem rule_7fc973665ef2_23 (e : Evidence) :
    review check_7fc973665ef2_23 e = .matched ↔ confirmed check_7fc973665ef2_23 e :=
  matched_iff check_7fc973665ef2_23 e
example : tests check_7fc973665ef2_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第三十三条（节选）　公共图书馆应当为用户提供必要的数字服务空间和设施设备，
为字限定与同案行为核对
-/
def check_3b1abaed1961_33 : Rule :=
  ⟨"公共图书馆", false, .forParty, "用户", "提供", "必要的数字服务空间和设施设备"⟩
theorem rule_3b1abaed1961_33 (e : Evidence) :
    review check_3b1abaed1961_33 e = .matched ↔ confirmed check_3b1abaed1961_33 e :=
  matched_iff check_3b1abaed1961_33 e
example : tests check_3b1abaed1961_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第七十三条（节选）　养老服务组织应当在醒目位置公示服务项目、收费标准。
在字限定与同案行为核对
-/
def check_452161a4cf5b_73 : Rule :=
  ⟨"养老服务组织", false, .setting, "醒目位置", "公示", "服务项目、收费标准"⟩
theorem rule_452161a4cf5b_73 (e : Evidence) :
    review check_452161a4cf5b_73 e = .matched ↔ confirmed check_452161a4cf5b_73 e :=
  matched_iff check_452161a4cf5b_73 e
example : tests check_452161a4cf5b_73 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第十条（节选）　必要时可以在选区内设立选举工作小组，
在字限定与同案行为核对
-/
def check_e5d95655f0a8_10 : Rule :=
  ⟨"必要时", true, .setting, "选区内", "设立", "选举工作小组"⟩
theorem rule_e5d95655f0a8_10 (e : Evidence) :
    review check_e5d95655f0a8_10 e = .matched ↔ confirmed check_e5d95655f0a8_10 e :=
  matched_iff check_e5d95655f0a8_10 e
example : tests check_e5d95655f0a8_10 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第五十二条（节选）　县级以上人民政府、监察委员会、人民法院、人民检察院，可以向本级人民代表大会常务委员会提出对本条例第五十一条所列国家机关工作人员的撤职案。
向字限定与同案行为核对
-/
def check_dd21c7ed0347_52 : Rule :=
  ⟨"县级以上人民政府、监察委员会、人民法院、人民检察院，", true, .toward, "本级人民代表大会常务委员会", "提出", "对本条例第五十一条所列国家机关工作人员的撤职案"⟩
theorem rule_dd21c7ed0347_52 (e : Evidence) :
    review check_dd21c7ed0347_52 e = .matched ↔ confirmed check_dd21c7ed0347_52 e :=
  matched_iff check_dd21c7ed0347_52 e
example : tests check_dd21c7ed0347_52 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
原文节选
第六条（节选）　其他有关行政主管部门应当在职责范围内提供合同指导服务。
在字限定与同案行为核对
-/
def check_a9fce0a19e17_6 : Rule :=
  ⟨"其他有关行政主管部门", false, .setting, "职责范围内", "提供", "合同指导服务"⟩
theorem rule_a9fce0a19e17_6 (e : Evidence) :
    review check_a9fce0a19e17_6 e = .matched ↔ confirmed check_a9fce0a19e17_6 e :=
  matched_iff check_a9fce0a19e17_6 e
example : tests check_a9fce0a19e17_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第十九条（节选）　省人民政府、省人民代表大会各专门委员会可以向省人民代表大会常务委员会提出法规案，
向字限定与同案行为核对
-/
def check_3f94a88eb82f_19 : Rule :=
  ⟨"省人民政府、省人民代表大会各专门委员会", true, .toward, "省人民代表大会常务委员会", "提出", "法规案"⟩
theorem rule_3f94a88eb82f_19 (e : Evidence) :
    review check_3f94a88eb82f_19 e = .matched ↔ confirmed check_3f94a88eb82f_19 e :=
  matched_iff check_3f94a88eb82f_19 e
example : tests check_3f94a88eb82f_19 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第三十二条（节选）　房地产开发企业和房地产经纪机构收取买受人缴纳的定金，应当与买受人签订书面定金协议。
与字限定与同案行为核对
-/
def check_ccc6e08697fc_32 : Rule :=
  ⟨"房地产开发企业和房地产经纪机构收取买受人缴纳的定金，", false, .withParty, "买受人", "签订", "书面定金协议"⟩
theorem rule_ccc6e08697fc_32 (e : Evidence) :
    review check_ccc6e08697fc_32 e = .matched ↔ confirmed check_ccc6e08697fc_32 e :=
  matched_iff check_ccc6e08697fc_32 e
example : tests check_ccc6e08697fc_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第七条（节选）　对涉及公众大气环境权益的经济建设重大决策，或者可能对大气环境产生重大影响的建设项目，应当在作出决策前进行论证和大气环境风险评估，
在字限定与同案行为核对
-/
def check_af8aece8f9ad_7 : Rule :=
  ⟨"对涉及公众大气环境权益的经济建设重大决策，或者可能对大气环境产生重大影响的建设项目，", false, .setting, "作出决策前", "进行", "论证和大气环境风险评估"⟩
theorem rule_af8aece8f9ad_7 (e : Evidence) :
    review check_af8aece8f9ad_7 e = .matched ↔ confirmed check_af8aece8f9ad_7 e :=
  matched_iff check_af8aece8f9ad_7 e
example : tests check_af8aece8f9ad_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十四条（节选）　建设单位应当将防治扬尘污染的费用列入工程概算，
将字限定与同案行为核对
-/
def check_af8aece8f9ad_54 : Rule :=
  ⟨"建设单位", false, .object, "防治扬尘污染的费用", "列入", "工程概算"⟩
theorem rule_af8aece8f9ad_54 (e : Evidence) :
    review check_af8aece8f9ad_54 e = .matched ↔ confirmed check_af8aece8f9ad_54 e :=
  matched_iff check_af8aece8f9ad_54 e
example : tests check_af8aece8f9ad_54 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十五条（节选）　代表在审议报告、议案时，可以向本级有关国家机关提出询问，
向字限定与同案行为核对
-/
def check_e614d2d8eabb_15 : Rule :=
  ⟨"代表在审议报告、议案时，", true, .toward, "本级有关国家机关", "提出", "询问"⟩
theorem rule_e614d2d8eabb_15 (e : Evidence) :
    review check_e614d2d8eabb_15 e = .matched ↔ confirmed check_e614d2d8eabb_15 e :=
  matched_iff check_e614d2d8eabb_15 e
example : tests check_e614d2d8eabb_15 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第三十八条（节选）　上级国家机关调整或者变更民族自治地方行政区划、行政区域界线及地名，应当与民族自治地方的自治机关及民族代表人士充分协商，
与字限定与同案行为核对
-/
def check_3c5c2a096c79_38 : Rule :=
  ⟨"上级国家机关调整或者变更民族自治地方行政区划、行政区域界线及地名，", false, .withParty, "民族自治地方的自治机关及民族代表人士充分", "协商", ""⟩
theorem rule_3c5c2a096c79_38 (e : Evidence) :
    review check_3c5c2a096c79_38 e = .matched ↔ confirmed check_3c5c2a096c79_38 e :=
  matched_iff check_3c5c2a096c79_38 e
example : tests check_3c5c2a096c79_38 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第二十条（节选）　县、乡公共就业服务机构应当对进城就业农村劳动者、回乡创业人员实行动态管理，
对字限定与同案行为核对
-/
def check_4517c8e3a9c4_20 : Rule :=
  ⟨"县、乡公共就业服务机构", false, .regarding, "进城就业农村劳动者、回乡创业人员", "实行", "动态管理"⟩
theorem rule_4517c8e3a9c4_20 (e : Evidence) :
    review check_4517c8e3a9c4_20 e = .matched ↔ confirmed check_4517c8e3a9c4_20 e :=
  matched_iff check_4517c8e3a9c4_20 e
example : tests check_4517c8e3a9c4_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十三条（节选）　招标人应当在招标文件中载明投标有效期，
在字限定与同案行为核对
-/
def check_f3c80488bb5b_13 : Rule :=
  ⟨"招标人", false, .setting, "招标文件中", "载明", "投标有效期"⟩
theorem rule_f3c80488bb5b_13 (e : Evidence) :
    review check_f3c80488bb5b_13 e = .matched ↔ confirmed check_f3c80488bb5b_13 e :=
  matched_iff check_f3c80488bb5b_13 e
example : tests check_f3c80488bb5b_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第五条（节选）　各级人民政府领导本行政区域的政务服务工作,应当将政务服务建设纳入本行政区域国民经济和社会发展规划,完善政务服务政策措施,健全政务服务工作机制,及时协调、解决政务服务工作的重大问题。
将字限定与同案行为核对
-/
def check_8c04426c8c57_5 : Rule :=
  ⟨"各级人民政府领导本行政区域的政务服务工作,", false, .object, "政务服务建设", "纳入", "本行政区域国民经济和社会发展规划,完善政务服务政策措施,健全政务服务工作机制,及时协调、解决政务服务工作的重大问题"⟩
theorem rule_8c04426c8c57_5 (e : Evidence) :
    review check_8c04426c8c57_5 e = .matched ↔ confirmed check_8c04426c8c57_5 e :=
  matched_iff check_8c04426c8c57_5 e
example : tests check_8c04426c8c57_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第四十七条（节选）　各级政务服务中心应当为申请人提供咨询、指导、磋商、并联审批等定制服务。
为字限定与同案行为核对
-/
def check_8c04426c8c57_47 : Rule :=
  ⟨"各级政务服务中心", false, .forParty, "申请人", "提供", "咨询、指导、磋商、并联审批等定制服务"⟩
theorem rule_8c04426c8c57_47 (e : Evidence) :
    review check_8c04426c8c57_47 e = .matched ↔ confirmed check_8c04426c8c57_47 e :=
  matched_iff check_8c04426c8c57_47 e
example : tests check_8c04426c8c57_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第七条（节选）　省、市州人民政府应当在财政预算中安排旅游发展专项资金，
在字限定与同案行为核对
-/
def check_c368abf7ef45_7 : Rule :=
  ⟨"省、市州人民政府", false, .setting, "财政预算中", "安排", "旅游发展专项资金"⟩
theorem rule_c368abf7ef45_7 (e : Evidence) :
    review check_c368abf7ef45_7 e = .matched ↔ confirmed check_c368abf7ef45_7 e :=
  matched_iff check_c368abf7ef45_7 e
example : tests check_c368abf7ef45_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第六十九条（节选）　未成年犯管教所应当对服刑在教未成年人开展职业技能培训，
对字限定与同案行为核对
-/
def check_89d8fa268aac_69 : Rule :=
  ⟨"未成年犯管教所", false, .regarding, "服刑在教未成年人", "开展", "职业技能培训"⟩
theorem rule_89d8fa268aac_69 (e : Evidence) :
    review check_89d8fa268aac_69 e = .matched ↔ confirmed check_89d8fa268aac_69 e :=
  matched_iff check_89d8fa268aac_69 e
example : tests check_89d8fa268aac_69 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第六条（节选）　国家机关、企业事业单位、人民团体、社会组织、村（居）民委员会和个人应当为家庭教育提供支持。
为字限定与同案行为核对
-/
def check_fa3cc8e38677_6 : Rule :=
  ⟨"国家机关、企业事业单位、人民团体、社会组织、村（居）民委员会和个人", false, .forParty, "家庭教育", "提供", "支持"⟩
theorem rule_fa3cc8e38677_6 (e : Evidence) :
    review check_fa3cc8e38677_6 e = .matched ↔ confirmed check_fa3cc8e38677_6 e :=
  matched_iff check_fa3cc8e38677_6 e
example : tests check_fa3cc8e38677_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第十二条（节选）　申请设立省级森林公园，申请人应当向县级人民政府林业行政主管部门提出申请报告，
向字限定与同案行为核对
-/
def check_3449659e2555_12 : Rule :=
  ⟨"申请设立省级森林公园，申请人", false, .toward, "县级人民政府林业行政主管部门", "提出", "申请报告"⟩
theorem rule_3449659e2555_12 (e : Evidence) :
    review check_3449659e2555_12 e = .matched ↔ confirmed check_3449659e2555_12 e :=
  matched_iff check_3449659e2555_12 e
example : tests check_3449659e2555_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第四十八条（节选）　各级人民政府和有关部门应当为残疾人信息无障碍交流创造条件，
为字限定与同案行为核对
-/
def check_0cb752a9e8f6_48 : Rule :=
  ⟨"各级人民政府和有关部门", false, .forParty, "残疾人信息无障碍交流", "创造", "条件"⟩
theorem rule_0cb752a9e8f6_48 (e : Evidence) :
    review check_0cb752a9e8f6_48 e = .matched ↔ confirmed check_0cb752a9e8f6_48 e :=
  matched_iff check_0cb752a9e8f6_48 e
example : tests check_0cb752a9e8f6_48 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第二十五条（节选）　有关部门根据行业规划新建气象台站、新增大型气象仪器设备，应当与气象主管机构共同论证。
与字限定与同案行为核对
-/
def check_f284913e1242_25 : Rule :=
  ⟨"有关部门根据行业规划新建气象台站、新增大型气象仪器设备，", false, .withParty, "气象主管机构", "共同", "论证"⟩
theorem rule_f284913e1242_25 (e : Evidence) :
    review check_f284913e1242_25 e = .matched ↔ confirmed check_f284913e1242_25 e :=
  matched_iff check_f284913e1242_25 e
example : tests check_f284913e1242_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第三十三条（节选）　建设、使用Ⅱ类工业固体废物储存、处置场所、垃圾填埋场或者贮存液体化学原料、油类等地下工程设施的单位，应当对地下工程采取有效措施防止渗漏，
对字限定与同案行为核对
-/
def check_065fd24002b8_33 : Rule :=
  ⟨"建设、使用Ⅱ类工业固体废物储存、处置场所、垃圾填埋场或者贮存液体化学原料、油类等地下工程设施的单位，", false, .regarding, "地下工程", "采取", "有效措施防止渗漏"⟩
theorem rule_065fd24002b8_33 (e : Evidence) :
    review check_065fd24002b8_33 e = .matched ↔ confirmed check_065fd24002b8_33 e :=
  matched_iff check_065fd24002b8_33 e
example : tests check_065fd24002b8_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第三十五条（节选）　洗染业经营者，应当与消费者共同确认洗染前的物品状况并在服务单据中注明，
与字限定与同案行为核对
-/
def check_e89378e5bdcf_35 : Rule :=
  ⟨"洗染业经营者，", false, .withParty, "消费者", "共同", "确认洗染前的物品状况并在服务单据中注明"⟩
theorem rule_e89378e5bdcf_35 (e : Evidence) :
    review check_e89378e5bdcf_35 e = .matched ↔ confirmed check_e89378e5bdcf_35 e :=
  matched_iff check_e89378e5bdcf_35 e
example : tests check_e89378e5bdcf_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第三十七条（节选）　职业介绍、婚姻介绍、房屋租售、出境出国、家政等中介服务经营者，应当与消费者订立合同，
与字限定与同案行为核对
-/
def check_e89378e5bdcf_37 : Rule :=
  ⟨"职业介绍、婚姻介绍、房屋租售、出境出国、家政等中介服务经营者，", false, .withParty, "消费者", "订立", "合同"⟩
theorem rule_e89378e5bdcf_37 (e : Evidence) :
    review check_e89378e5bdcf_37 e = .matched ↔ confirmed check_e89378e5bdcf_37 e :=
  matched_iff check_e89378e5bdcf_37 e
example : tests check_e89378e5bdcf_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第十三条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当对本单位工作人员进行禁毒教育，
对字限定与同案行为核对
-/
def check_e776f1680922_13 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织，", false, .regarding, "本单位工作人员", "进行", "禁毒教育"⟩
theorem rule_e776f1680922_13 (e : Evidence) :
    review check_e776f1680922_13 e = .matched ↔ confirmed check_e776f1680922_13 e :=
  matched_iff check_e776f1680922_13 e
example : tests check_e776f1680922_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d597631493
原文节选
第二十五条（节选）　公园、机场、车站、码头和商场等各类公共场所的经营单位，应当在所管理范围内开展科普宣传。
在字限定与同案行为核对
-/
def check_6256590e2fc5_25 : Rule :=
  ⟨"公园、机场、车站、码头和商场等各类公共场所的经营单位，", false, .setting, "所管理范围内", "开展", "科普宣传"⟩
theorem rule_6256590e2fc5_25 (e : Evidence) :
    review check_6256590e2fc5_25 e = .matched ↔ confirmed check_6256590e2fc5_25 e :=
  matched_iff check_6256590e2fc5_25 e
example : tests check_6256590e2fc5_25 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第十一条（节选）　需要开展水资源论证的规划和项目，应当将节约用水评价作为水资源论证的内容，
将字限定与同案行为核对
-/
def check_ee156d4894e9_11 : Rule :=
  ⟨"需要开展水资源论证的规划和项目，", false, .object, "节约用水评价", "作为", "水资源论证的内容"⟩
theorem rule_ee156d4894e9_11 (e : Evidence) :
    review check_ee156d4894e9_11 e = .matched ↔ confirmed check_ee156d4894e9_11 e :=
  matched_iff check_ee156d4894e9_11 e
example : tests check_ee156d4894e9_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adf4c915ed5
原文节选
第二十四条（节选）　建设单位组织建设项目竣工验收时，应当对建筑节能强制性标准的执行情况进行查验，
对字限定与同案行为核对
-/
def check_ff441e9bcb99_24 : Rule :=
  ⟨"建设单位组织建设项目竣工验收时，", false, .regarding, "建筑节能强制性标准的执行情况", "进行", "查验"⟩
theorem rule_ff441e9bcb99_24 (e : Evidence) :
    review check_ff441e9bcb99_24 e = .matched ↔ confirmed check_ff441e9bcb99_24 e :=
  matched_iff check_ff441e9bcb99_24 e
example : tests check_ff441e9bcb99_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cdce3f0de6
原文节选
第十七条（节选）　国家机关、社会团体、企业事业单位和基层组织，应当对本系统、本部门、本单位的见义勇为人员给予表彰和奖励。
对字限定与同案行为核对
-/
def check_fd11b7e61055_17 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和基层组织，", false, .regarding, "本系统、本部门、本单位的见义勇为人员", "给予", "表彰和奖励"⟩
theorem rule_fd11b7e61055_17 (e : Evidence) :
    review check_fd11b7e61055_17 e = .matched ↔ confirmed check_fd11b7e61055_17 e :=
  matched_iff check_fd11b7e61055_17 e
example : tests check_fd11b7e61055_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第三十二条（节选）　机场、码头、较大的车站应当为邮政企业提供装卸、转运邮件作业场所和邮政车辆出入通道，
为字限定与同案行为核对
-/
def check_9f258ebe6e1e_32 : Rule :=
  ⟨"机场、码头、较大的车站", false, .forParty, "邮政企业", "提供", "装卸、转运邮件作业场所和邮政车辆出入通道"⟩
theorem rule_9f258ebe6e1e_32 (e : Evidence) :
    review check_9f258ebe6e1e_32 e = .matched ↔ confirmed check_9f258ebe6e1e_32 e :=
  matched_iff check_9f258ebe6e1e_32 e
example : tests check_9f258ebe6e1e_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b11d604a61f61
原文节选
第四十六条（节选）　邮政管理部门应当对邮政企业和快递企业的有关寄递业务和服务质量实行监督管理，
对字限定与同案行为核对
-/
def check_9f258ebe6e1e_46 : Rule :=
  ⟨"邮政管理部门", false, .regarding, "邮政企业和快递企业的有关寄递业务和服务质量", "实行", "监督管理"⟩
theorem rule_9f258ebe6e1e_46 (e : Evidence) :
    review check_9f258ebe6e1e_46 e = .matched ↔ confirmed check_9f258ebe6e1e_46 e :=
  matched_iff check_9f258ebe6e1e_46 e
example : tests check_9f258ebe6e1e_46 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cd0b830da3
原文节选
第二十条（节选）　对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，可以向县级教育行政部门提出申请，
向字限定与同案行为核对
-/
def check_6cdc7d1cd61b_20 : Rule :=
  ⟨"对有严重不良行为的未成年人，未成年人的父母或者其他监护人、所在学校无力管教或者管教无效的，", true, .toward, "县级教育行政部门", "提出", "申请"⟩
theorem rule_6cdc7d1cd61b_20 (e : Evidence) :
    review check_6cdc7d1cd61b_20 e = .matched ↔ confirmed check_6cdc7d1cd61b_20 e :=
  matched_iff check_6cdc7d1cd61b_20 e
example : tests check_6cdc7d1cd61b_20 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第二十二条（节选）　食用农产品销售者应当对其销售的食用农产品质量安全负责。
对字限定与同案行为核对
-/
def check_fe71c29d6ed8_22 : Rule :=
  ⟨"食用农产品销售者", false, .regarding, "其销售的食用农产品质量安全", "负责", ""⟩
theorem rule_fe71c29d6ed8_22 (e : Evidence) :
    review check_fe71c29d6ed8_22 e = .matched ↔ confirmed check_fe71c29d6ed8_22 e :=
  matched_iff check_fe71c29d6ed8_22 e
example : tests check_fe71c29d6ed8_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
