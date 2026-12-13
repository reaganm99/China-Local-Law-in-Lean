import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第三十五条（节选）　展会的展期在3日以上的，主办方应当在展会前通知举办地管理专利工作的部门进驻。
在字限定与同案行为核对
-/
def check_8db0bf5a8a17_35 : Rule :=
  ⟨"展会的展期在3日以上的，主办方", false, .setting, "展会前", "通知", "举办地管理专利工作的部门进驻"⟩
theorem rule_8db0bf5a8a17_35 (e : Evidence) :
    review check_8db0bf5a8a17_35 e = .matched ↔ confirmed check_8db0bf5a8a17_35 e :=
  matched_iff check_8db0bf5a8a17_35 e
example : tests check_8db0bf5a8a17_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第二十六条（节选）　丽江市人民政府应当对丽江古城的经营活动进行指导和监督，
对字限定与同案行为核对
-/
def check_94c6a4fb732b_26 : Rule :=
  ⟨"丽江市人民政府", false, .regarding, "丽江古城的经营活动", "进行", "指导和监督"⟩
theorem rule_94c6a4fb732b_26 (e : Evidence) :
    review check_94c6a4fb732b_26 e = .matched ↔ confirmed check_94c6a4fb732b_26 e :=
  matched_iff check_94c6a4fb732b_26 e
example : tests check_94c6a4fb732b_26 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第十六条（节选）　禄劝县、武定县人民政府应当在保护区范围内组织建设城乡居民生活污水收集管网和集中处理设施，
在字限定与同案行为核对
-/
def check_59a511bca632_16 : Rule :=
  ⟨"禄劝县、武定县人民政府", false, .setting, "保护区范围内", "组织", "建设城乡居民生活污水收集管网和集中处理设施"⟩
theorem rule_59a511bca632_16 (e : Evidence) :
    review check_59a511bca632_16 e = .matched ↔ confirmed check_59a511bca632_16 e :=
  matched_iff check_59a511bca632_16 e
example : tests check_59a511bca632_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第九条（节选）　整改后，生产者必须向组织实施监督检查的技术监督管理部门申报复查。
向字限定与同案行为核对
-/
def check_a038fca6cae9_9 : Rule :=
  ⟨"整改后，生产者", false, .toward, "组织实施监督检查的技术监督管理部门", "申报", "复查"⟩
theorem rule_a038fca6cae9_9 (e : Evidence) :
    review check_a038fca6cae9_9 e = .matched ↔ confirmed check_a038fca6cae9_9 e :=
  matched_iff check_a038fca6cae9_9 e
example : tests check_a038fca6cae9_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十七条（节选）　常务委员会有关工作机构可以对省地方性法规有关具体问题的询问予以答复，
对字限定与同案行为核对
-/
def check_97c3cc85b930_67 : Rule :=
  ⟨"常务委员会有关工作机构", true, .regarding, "省地方性法规有关具体问题的询问", "予以", "答复"⟩
theorem rule_97c3cc85b930_67 (e : Evidence) :
    review check_97c3cc85b930_67 e = .matched ↔ confirmed check_97c3cc85b930_67 e :=
  matched_iff check_97c3cc85b930_67 e
example : tests check_97c3cc85b930_67 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第六十三条（节选）　省人民代表大会会议对议案和有关报告进行审议或者审查的时候，代表可以向有关机关提出询问。
向字限定与同案行为核对
-/
def check_b8a7c30951b7_63 : Rule :=
  ⟨"省人民代表大会会议对议案和有关报告进行审议或者审查的时候，代表", true, .toward, "有关机关", "提出", "询问"⟩
theorem rule_b8a7c30951b7_63 (e : Evidence) :
    review check_b8a7c30951b7_63 e = .matched ↔ confirmed check_b8a7c30951b7_63 e :=
  matched_iff check_b8a7c30951b7_63 e
example : tests check_b8a7c30951b7_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第二十三条（节选）　协商会议召开的5个工作日前，企业方应当为工资集体协商提供必要的条件，
为字限定与同案行为核对
-/
def check_0cffaca70271_23 : Rule :=
  ⟨"协商会议召开的5个工作日前，企业方", false, .forParty, "工资集体协商", "提供", "必要的条件"⟩
theorem rule_0cffaca70271_23 (e : Evidence) :
    review check_0cffaca70271_23 e = .matched ↔ confirmed check_0cffaca70271_23 e :=
  matched_iff check_0cffaca70271_23 e
example : tests check_0cffaca70271_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b882a384700a
原文节选
第十二条（节选）　社会保险机构应当为参加基本养老保险的从业人员建立个人帐户，
为字限定与同案行为核对
-/
def check_b22d08aeb300_12 : Rule :=
  ⟨"社会保险机构", false, .forParty, "参加基本养老保险的从业人员", "建立", "个人帐户"⟩
theorem rule_b22d08aeb300_12 (e : Evidence) :
    review check_b22d08aeb300_12 e = .matched ↔ confirmed check_b22d08aeb300_12 e :=
  matched_iff check_b22d08aeb300_12 e
example : tests check_b22d08aeb300_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第三十三条（节选）　被抽查单位对检验结果有异议的，有关农业农村主管部门应当对异议进行审查，
对字限定与同案行为核对
-/
def check_013ccef456ad_33 : Rule :=
  ⟨"被抽查单位对检验结果有异议的，有关农业农村主管部门", false, .regarding, "异议", "进行", "审查"⟩
theorem rule_013ccef456ad_33 (e : Evidence) :
    review check_013ccef456ad_33 e = .matched ↔ confirmed check_013ccef456ad_33 e :=
  matched_iff check_013ccef456ad_33 e
example : tests check_013ccef456ad_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三十三条（节选）　选举委员会应当在选举日的20日以前公布选民名单。
在字限定与同案行为核对
-/
def check_dbd3652ddcc7_33 : Rule :=
  ⟨"选举委员会", false, .setting, "选举日的20日以前", "公布", "选民名单"⟩
theorem rule_dbd3652ddcc7_33 (e : Evidence) :
    review check_dbd3652ddcc7_33 e = .matched ↔ confirmed check_dbd3652ddcc7_33 e :=
  matched_iff check_dbd3652ddcc7_33 e
example : tests check_dbd3652ddcc7_33 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第三十二条（节选）　水、电、气等公共事业的经营单位应当将外来投资企业的需求纳入同行业、同区域的计划安排。
将字限定与同案行为核对
-/
def check_29ddc9b31494_32 : Rule :=
  ⟨"水、电、气等公共事业的经营单位", false, .object, "外来投资企业的需求", "纳入", "同行业、同区域的计划安排"⟩
theorem rule_29ddc9b31494_32 (e : Evidence) :
    review check_29ddc9b31494_32 e = .matched ↔ confirmed check_29ddc9b31494_32 e :=
  matched_iff check_29ddc9b31494_32 e
example : tests check_29ddc9b31494_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第三十六条（节选）　油气销售站点应当对购买散装汽油、柴油和瓶装燃气实行登记制度，
对字限定与同案行为核对
-/
def check_476f89d34f92_36 : Rule :=
  ⟨"油气销售站点", false, .regarding, "购买散装汽油、柴油和瓶装燃气", "实行", "登记制度"⟩
theorem rule_476f89d34f92_36 (e : Evidence) :
    review check_476f89d34f92_36 e = .matched ↔ confirmed check_476f89d34f92_36 e :=
  matched_iff check_476f89d34f92_36 e
example : tests check_476f89d34f92_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十八条（节选）　对执法检查中发现的具体问题，执法检查组不直接处理，但可以与受检查单位进行沟通，
与字限定与同案行为核对
-/
def check_3bc990566fe4_38 : Rule :=
  ⟨"对执法检查中发现的具体问题，执法检查组不直接处理，但", true, .withParty, "受检查单位", "进行", "沟通"⟩
theorem rule_3bc990566fe4_38 (e : Evidence) :
    review check_3bc990566fe4_38 e = .matched ↔ confirmed check_3bc990566fe4_38 e :=
  matched_iff check_3bc990566fe4_38 e
example : tests check_3bc990566fe4_38 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第三条（节选）　政府、社会、学校和家庭应当对未成年人进行理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育，
对字限定与同案行为核对
-/
def check_56303d26da9f_3 : Rule :=
  ⟨"政府、社会、学校和家庭", false, .regarding, "未成年人", "进行", "理想教育、道德教育、科学教育、文化教育、法治教育、国家安全教育、健康教育、劳动教育"⟩
theorem rule_56303d26da9f_3 (e : Evidence) :
    review check_56303d26da9f_3 e = .matched ↔ confirmed check_56303d26da9f_3 e :=
  matched_iff check_56303d26da9f_3 e
example : tests check_56303d26da9f_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第十四条（节选）　不具有公开募捐资格的组织或者个人基于慈善目的，可以与具有公开募捐资格的慈善组织合作，
与字限定与同案行为核对
-/
def check_df51939f6279_14 : Rule :=
  ⟨"不具有公开募捐资格的组织或者个人基于慈善目的，", true, .withParty, "具有公开募捐资格的慈善组织", "合作", ""⟩
theorem rule_df51939f6279_14 (e : Evidence) :
    review check_df51939f6279_14 e = .matched ↔ confirmed check_df51939f6279_14 e :=
  matched_iff check_df51939f6279_14 e
example : tests check_df51939f6279_14 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十条（节选）　水工程所有者、经营管理者应当对水工程进行定期检查、维修和养护，
对字限定与同案行为核对
-/
def check_a6530fa5b52f_20 : Rule :=
  ⟨"水工程所有者、经营管理者", false, .regarding, "水工程", "进行", "定期检查、维修和养护"⟩
theorem rule_a6530fa5b52f_20 (e : Evidence) :
    review check_a6530fa5b52f_20 e = .matched ↔ confirmed check_a6530fa5b52f_20 e :=
  matched_iff check_a6530fa5b52f_20 e
example : tests check_a6530fa5b52f_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第三十七条（节选）　绿化工程应当在建设主体工程竣工后2个月内完成；
在字限定与同案行为核对
-/
def check_1b5e79f708cb_37 : Rule :=
  ⟨"绿化工程", false, .setting, "建设主体工程竣工后2个月内", "完成", ""⟩
theorem rule_1b5e79f708cb_37 (e : Evidence) :
    review check_1b5e79f708cb_37 e = .matched ↔ confirmed check_1b5e79f708cb_37 e :=
  matched_iff check_1b5e79f708cb_37 e
example : tests check_1b5e79f708cb_37 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第十二条（节选）　其它行业主管部门应当向社会公众宣传本行业、本部门工作的法律、法规和行政规章。
向字限定与同案行为核对
-/
def check_1b19e59470e3_12 : Rule :=
  ⟨"其它行业主管部门", false, .toward, "社会公众", "宣传", "本行业、本部门工作的法律、法规和行政规章"⟩
theorem rule_1b19e59470e3_12 (e : Evidence) :
    review check_1b19e59470e3_12 e = .matched ↔ confirmed check_1b19e59470e3_12 e :=
  matched_iff check_1b19e59470e3_12 e
example : tests check_1b19e59470e3_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十七条（节选）　省、市、县人民政府应当与四川省同级人民政府建立健全泸沽湖流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，
与字限定与同案行为核对
-/
def check_73344a18beca_67 : Rule :=
  ⟨"省、市、县人民政府", false, .withParty, "四川省同级人民政府", "建立", "健全泸沽湖流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统"⟩
theorem rule_73344a18beca_67 (e : Evidence) :
    review check_73344a18beca_67 e = .matched ↔ confirmed check_73344a18beca_67 e :=
  matched_iff check_73344a18beca_67 e
example : tests check_73344a18beca_67 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十九条（节选）　泸沽湖管理机构应当与凉山彝族自治州人民政府泸沽湖管理机构建立日常沟通机制，
与字限定与同案行为核对
-/
def check_73344a18beca_69 : Rule :=
  ⟨"泸沽湖管理机构", false, .withParty, "凉山彝族自治州人民政府泸沽湖管理机构", "建立", "日常沟通机制"⟩
theorem rule_73344a18beca_69 (e : Evidence) :
    review check_73344a18beca_69 e = .matched ↔ confirmed check_73344a18beca_69 e :=
  matched_iff check_73344a18beca_69 e
example : tests check_73344a18beca_69 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第七十条（节选）　省、市、县人民代表大会常务委员会应当与四川省同级人民代表大会常务委员会协同开展法律监督和工作监督，
与字限定与同案行为核对
-/
def check_73344a18beca_70 : Rule :=
  ⟨"省、市、县人民代表大会常务委员会", false, .withParty, "四川省同级人民代表大会常务委员会协同", "开展", "法律监督和工作监督"⟩
theorem rule_73344a18beca_70 (e : Evidence) :
    review check_73344a18beca_70 e = .matched ↔ confirmed check_73344a18beca_70 e :=
  matched_iff check_73344a18beca_70 e
example : tests check_73344a18beca_70 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第七十一条（节选）　省、市、县、镇人民政府和有关方面应当与四川省有关方面共同加强生态环境保护法律法规的宣传教育，
与字限定与同案行为核对
-/
def check_73344a18beca_71 : Rule :=
  ⟨"省、市、县、镇人民政府和有关方面", false, .withParty, "四川省有关方面", "共同", "加强生态环境保护法律法规的宣传教育"⟩
theorem rule_73344a18beca_71 (e : Evidence) :
    review check_73344a18beca_71 e = .matched ↔ confirmed check_73344a18beca_71 e :=
  matched_iff check_73344a18beca_71 e
example : tests check_73344a18beca_71 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十四条（节选）　县级以上财政、环境保护行政主管部门根据排污费征收使用的有关管理办法，应当将征收的排污费用于支持企业的清洁生产。
将字限定与同案行为核对
-/
def check_a63e96a1814e_14 : Rule :=
  ⟨"县级以上财政、环境保护行政主管部门根据排污费征收使用的有关管理办法，", false, .object, "征收的排污费", "用于", "支持企业的清洁生产"⟩
theorem rule_a63e96a1814e_14 (e : Evidence) :
    review check_a63e96a1814e_14 e = .matched ↔ confirmed check_a63e96a1814e_14 e :=
  matched_iff check_a63e96a1814e_14 e
example : tests check_a63e96a1814e_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四十一条（节选）　产生、收集厨余垃圾的单位和其他生产经营者，应当将厨余垃圾交由具备相应资质条件的单位进行无害化处理。
将字限定与同案行为核对
-/
def check_d6c95ee6fdca_41 : Rule :=
  ⟨"产生、收集厨余垃圾的单位和其他生产经营者，", false, .object, "厨余垃圾", "交由", "具备相应资质条件的单位进行无害化处理"⟩
theorem rule_d6c95ee6fdca_41 (e : Evidence) :
    review check_d6c95ee6fdca_41 e = .matched ↔ confirmed check_d6c95ee6fdca_41 e :=
  matched_iff check_d6c95ee6fdca_41 e
example : tests check_d6c95ee6fdca_41 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第二十九条（节选）　管道燃气经营企业和瓶装燃气经营者应当与用户签订供用气合同并依照合同提供服务，
与字限定与同案行为核对
-/
def check_945afbc0a546_29 : Rule :=
  ⟨"管道燃气经营企业和瓶装燃气经营者", false, .withParty, "用户", "签订", "供用气合同并依照合同提供服务"⟩
theorem rule_945afbc0a546_29 (e : Evidence) :
    review check_945afbc0a546_29 e = .matched ↔ confirmed check_945afbc0a546_29 e :=
  matched_iff check_945afbc0a546_29 e
example : tests check_945afbc0a546_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第十一条（节选）　省人民政府、昆明市人民政府、曲靖市人民政府、昭通市人民政府和牛栏江流域县（市、区）人民政府应当将牛栏江流域保护经费纳入本级财政预算予以保障。
将字限定与同案行为核对
-/
def check_2acda9c27ecf_11 : Rule :=
  ⟨"省人民政府、昆明市人民政府、曲靖市人民政府、昭通市人民政府和牛栏江流域县（市、区）人民政府", false, .object, "牛栏江流域保护经费", "纳入", "本级财政预算予以保障"⟩
theorem rule_2acda9c27ecf_11 (e : Evidence) :
    review check_2acda9c27ecf_11 e = .matched ↔ confirmed check_2acda9c27ecf_11 e :=
  matched_iff check_2acda9c27ecf_11 e
example : tests check_2acda9c27ecf_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第三十五条（节选）　本条例施行前欠缴社会保险费的单位和个人，应当向地方税务机关缴纳所欠的社会保险费和滞纳金；
向字限定与同案行为核对
-/
def check_86cf78450574_35 : Rule :=
  ⟨"本条例施行前欠缴社会保险费的单位和个人，", false, .toward, "地方税务机关", "缴纳", "所欠的社会保险费和滞纳金"⟩
theorem rule_86cf78450574_35 (e : Evidence) :
    review check_86cf78450574_35 e = .matched ↔ confirmed check_86cf78450574_35 e :=
  matched_iff check_86cf78450574_35 e
example : tests check_86cf78450574_35 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第四十七条（节选）　住房城乡建设、自然资源、市场监管、交通等部门应当为居住建筑适老化改造、加装电梯、建设社区步行路网、清除小区步行道路障碍物等提供便利，
为字限定与同案行为核对
-/
def check_7f478852bd49_47 : Rule :=
  ⟨"住房城乡建设、自然资源、市场监管、交通等部门", false, .forParty, "居住建筑适老化改造、加装电梯、建设社区步行路网、清除小区步行道路障碍物等", "提供", "便利"⟩
theorem rule_7f478852bd49_47 (e : Evidence) :
    review check_7f478852bd49_47 e = .matched ↔ confirmed check_7f478852bd49_47 e :=
  matched_iff check_7f478852bd49_47 e
example : tests check_7f478852bd49_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第五十六条（节选）　赤水河流域省、市、县级司法机关应当与邻省同级司法机关协同建立健全赤水河流域保护司法工作协作机制，
与字限定与同案行为核对
-/
def check_b8ffb56a6d1d_56 : Rule :=
  ⟨"赤水河流域省、市、县级司法机关", false, .withParty, "邻省同级司法机关协同", "建立", "健全赤水河流域保护司法工作协作机制"⟩
theorem rule_b8ffb56a6d1d_56 (e : Evidence) :
    review check_b8ffb56a6d1d_56 e = .matched ↔ confirmed check_b8ffb56a6d1d_56 e :=
  matched_iff check_b8ffb56a6d1d_56 e
example : tests check_b8ffb56a6d1d_56 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十二条（节选）　必要时，可以对出境入境的交通工具载运的货物进行检查。
对字限定与同案行为核对
-/
def check_7c834a18e29e_12 : Rule :=
  ⟨"必要时，", true, .regarding, "出境入境的交通工具载运的货物", "进行", "检查"⟩
theorem rule_7c834a18e29e_12 (e : Evidence) :
    review check_7c834a18e29e_12 e = .matched ↔ confirmed check_7c834a18e29e_12 e :=
  matched_iff check_7c834a18e29e_12 e
example : tests check_7c834a18e29e_12 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第十二条（节选）　国家机关、人民团体、社会组织、企业事业单位、村（居）民委员会、学校和家庭等应当对未成年人加强社会主义核心价值观教育，
对字限定与同案行为核对
-/
def check_ad2cf94bfbcd_12 : Rule :=
  ⟨"国家机关、人民团体、社会组织、企业事业单位、村（居）民委员会、学校和家庭等", false, .regarding, "未成年人", "加强", "社会主义核心价值观教育"⟩
theorem rule_ad2cf94bfbcd_12 (e : Evidence) :
    review check_ad2cf94bfbcd_12 e = .matched ↔ confirmed check_ad2cf94bfbcd_12 e :=
  matched_iff check_ad2cf94bfbcd_12 e
example : tests check_ad2cf94bfbcd_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第二十条（节选）　风景名胜区内的建设项目竣工验收前，建设单位应当向风景名胜区管理机构报送建设项目有关文件和资料，
向字限定与同案行为核对
-/
def check_4527826d65d0_20 : Rule :=
  ⟨"风景名胜区内的建设项目竣工验收前，建设单位", false, .toward, "风景名胜区管理机构", "报送", "建设项目有关文件和资料"⟩
theorem rule_4527826d65d0_20 (e : Evidence) :
    review check_4527826d65d0_20 e = .matched ↔ confirmed check_4527826d65d0_20 e :=
  matched_iff check_4527826d65d0_20 e
example : tests check_4527826d65d0_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第三十六条（节选）　经营者应当在合同约定的期限、区域和范围内开展经营活动，
在字限定与同案行为核对
-/
def check_4527826d65d0_36 : Rule :=
  ⟨"经营者", false, .setting, "合同约定的期限、区域和范围内", "开展", "经营活动"⟩
theorem rule_4527826d65d0_36 (e : Evidence) :
    review check_4527826d65d0_36 e = .matched ↔ confirmed check_4527826d65d0_36 e :=
  matched_iff check_4527826d65d0_36 e
example : tests check_4527826d65d0_36 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
