import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十五条（节选）　自贸试验区按照风险可控、服务实体经济的原则，
并列原则分项复核
-/
def check_ad3144615eaa_35 : Rule :=
  ⟨"自贸试验区", "按照", "风险可控", "服务实体经济", []⟩
theorem rule_ad3144615eaa_35 (e : Evidence) :
    review check_ad3144615eaa_35 e = .met ↔ confirmed check_ad3144615eaa_35 e :=
  met_iff check_ad3144615eaa_35 e
example : tests check_ad3144615eaa_35 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第十一条（节选）　中小企业发展专项资金向小型微型企业倾斜，资金管理使用坚持公开、透明的原则，
并列原则分项复核
-/
def check_34ba5e16deec_11 : Rule :=
  ⟨"中小企业发展专项资金向小型微型企业倾斜，资金管理使用", "坚持", "公开", "透明", []⟩
theorem rule_34ba5e16deec_11 (e : Evidence) :
    review check_34ba5e16deec_11 e = .met ↔ confirmed check_34ba5e16deec_11 e :=
  met_iff check_34ba5e16deec_11 e
example : tests check_34ba5e16deec_11 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第四十一条（节选）　征收土地涉及农村村民住宅，应当按照先补偿后搬迁、居住条件有改善的原则，
并列原则分项复核
-/
def check_151546df6503_41 : Rule :=
  ⟨"征收土地涉及农村村民住宅，应当", "按照", "先补偿后搬迁", "居住条件有改善", []⟩
theorem rule_151546df6503_41 (e : Evidence) :
    review check_151546df6503_41 e = .met ↔ confirmed check_151546df6503_41 e :=
  met_iff check_151546df6503_41 e
example : tests check_151546df6503_41 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第十条（节选）　编制水土保持规划应当在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上，遵循统筹协调、综合防治、分类指导、突出重点的原则。
多项原则分项复核
-/
def check_6442fbee8fb4_10 : Rule :=
  ⟨"编制水土保持规划应当在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上，", "遵循", "统筹协调", "综合防治", ["分类指导", "突出重点"]⟩
theorem rule_6442fbee8fb4_10 (e : Evidence) :
    review check_6442fbee8fb4_10 e = .met ↔ confirmed check_6442fbee8fb4_10 e :=
  met_iff check_6442fbee8fb4_10 e
example : tests check_6442fbee8fb4_10 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第三条（节选）　继续教育以传授先进理论、知识、技术和技能为主要内容，坚持学用结合、按需施教、注重实效、保证质量的原则。
多项原则分项复核
-/
def check_0330694142d5_3 : Rule :=
  ⟨"继续教育以传授先进理论、知识、技术和技能为主要内容，", "坚持", "学用结合", "按需施教", ["注重实效", "保证质量"]⟩
theorem rule_0330694142d5_3 (e : Evidence) :
    review check_0330694142d5_3 e = .met ↔ confirmed check_0330694142d5_3 e :=
  met_iff check_0330694142d5_3 e
example : tests check_0330694142d5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288657783df3
原文节选
第三条（节选）　专利工作遵循激励创造、有效运用、依法保护、科学管理的原则。
多项原则分项复核
-/
def check_f1f6318e690d_3 : Rule :=
  ⟨"专利工作", "遵循", "激励创造", "有效运用", ["依法保护", "科学管理"]⟩
theorem rule_f1f6318e690d_3 (e : Evidence) :
    review check_f1f6318e690d_3 e = .met ↔ confirmed check_f1f6318e690d_3 e :=
  met_iff check_f1f6318e690d_3 e
example : tests check_f1f6318e690d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第三条（节选）　优化营商环境应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_09cb5b8524e2_3 : Rule :=
  ⟨"优化营商环境应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_09cb5b8524e2_3 (e : Evidence) :
    review check_09cb5b8524e2_3 e = .met ↔ confirmed check_09cb5b8524e2_3 e :=
  met_iff check_09cb5b8524e2_3 e
example : tests check_09cb5b8524e2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第三条（节选）　传统村落的保护应当坚持政府引导、村民自主、社会参与，遵循规划先行、整体保护、活态传承、合理利用、促进发展的原则。
多项原则分项复核
-/
def check_2faf9ab3acd2_3 : Rule :=
  ⟨"传统村落的保护应当坚持政府引导、村民自主、社会参与，", "遵循", "规划先行", "整体保护", ["活态传承", "合理利用", "促进发展"]⟩
theorem rule_2faf9ab3acd2_3 (e : Evidence) :
    review check_2faf9ab3acd2_3 e = .met ↔ confirmed check_2faf9ab3acd2_3 e :=
  met_iff check_2faf9ab3acd2_3 e
example : tests check_2faf9ab3acd2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第四条（节选）　公共法律服务应当坚持党委领导、政府主导、部门协同、社会参与，遵循公共性、均等性、便利性、可持续性的原则，
多项原则分项复核
-/
def check_711c07427cd1_4 : Rule :=
  ⟨"公共法律服务应当坚持党委领导、政府主导、部门协同、社会参与，", "遵循", "公共性", "均等性", ["便利性", "可持续性"]⟩
theorem rule_711c07427cd1_4 (e : Evidence) :
    review check_711c07427cd1_4 e = .met ↔ confirmed check_711c07427cd1_4 e :=
  met_iff check_711c07427cd1_4 e
example : tests check_711c07427cd1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省公墓管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b1c365d4
原文节选
第五条（节选）　公墓建设应坚持统一规划、合理布局、节约土地、保护环境和方便群众的原则。
多项原则分项复核
-/
def check_1c5f20a953df_5 : Rule :=
  ⟨"公墓建设应", "坚持", "统一规划", "合理布局", ["节约土地", "保护环境和方便群众"]⟩
theorem rule_1c5f20a953df_5 (e : Evidence) :
    review check_1c5f20a953df_5 e = .met ↔ confirmed check_1c5f20a953df_5 e :=
  met_iff check_1c5f20a953df_5 e
example : tests check_1c5f20a953df_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第三条（节选）　内部审计工作应当坚持中国共产党的领导，遵循依法、独立、客观、公正的原则。
多项原则分项复核
-/
def check_d6cd9254226c_3 : Rule :=
  ⟨"内部审计工作应当坚持中国共产党的领导，", "遵循", "依法", "独立", ["客观", "公正"]⟩
theorem rule_d6cd9254226c_3 (e : Evidence) :
    review check_d6cd9254226c_3 e = .met ↔ confirmed check_d6cd9254226c_3 e :=
  met_iff check_d6cd9254226c_3 e
example : tests check_d6cd9254226c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第三条（节选）　农村扶贫开发应当坚持开发式扶贫方针，遵循实事求是、因地制宜、分类指导、精准扶贫的原则，
多项原则分项复核
-/
def check_e3cbfb10407a_3 : Rule :=
  ⟨"农村扶贫开发应当坚持开发式扶贫方针，", "遵循", "实事求是", "因地制宜", ["分类指导", "精准扶贫"]⟩
theorem rule_e3cbfb10407a_3 (e : Evidence) :
    review check_e3cbfb10407a_3 e = .met ↔ confirmed check_e3cbfb10407a_3 e :=
  met_iff check_e3cbfb10407a_3 e
example : tests check_e3cbfb10407a_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省劳动和社会保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656aecbb620808
原文节选
第四条（节选）　劳动和社会保障监察遵循合法、公开、公正的原则，
多项原则分项复核
-/
def check_30f10677ce82_4 : Rule :=
  ⟨"劳动和社会保障监察", "遵循", "合法", "公开", ["公正"]⟩
theorem rule_30f10677ce82_4 (e : Evidence) :
    review check_30f10677ce82_4 e = .met ↔ confirmed check_30f10677ce82_4 e :=
  met_iff check_30f10677ce82_4 e
example : tests check_30f10677ce82_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第四条（节选）　地方金融监督管理工作应当遵循积极稳妥、安全审慎原则，
并列原则分项复核
-/
def check_11fdf6b33132_4 : Rule :=
  ⟨"地方金融监督管理工作应当", "遵循", "积极稳妥", "安全审慎", []⟩
theorem rule_11fdf6b33132_4 (e : Evidence) :
    review check_11fdf6b33132_4 e = .met ↔ confirmed check_11fdf6b33132_4 e :=
  met_iff check_11fdf6b33132_4 e
example : tests check_11fdf6b33132_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a292fe12a0006
原文节选
第十八条（节选）　农民专业合作社开展信用互助业务，应当坚持社员制、封闭性原则，
并列原则分项复核
-/
def check_11fdf6b33132_18 : Rule :=
  ⟨"农民专业合作社开展信用互助业务，应当", "坚持", "社员制", "封闭性", []⟩
theorem rule_11fdf6b33132_18 (e : Evidence) :
    review check_11fdf6b33132_18 e = .met ↔ confirmed check_11fdf6b33132_18 e :=
  met_iff check_11fdf6b33132_18 e
example : tests check_11fdf6b33132_18 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第四条（节选）　地质灾害防治工作坚持人民至上、生命至上、预防为主、避让优先、统筹规划、突出重点、综合治理的原则。
多项原则分项复核
-/
def check_8e7ec063d542_4 : Rule :=
  ⟨"地质灾害防治工作", "坚持", "人民至上", "生命至上", ["预防为主", "避让优先", "统筹规划", "突出重点", "综合治理"]⟩
theorem rule_8e7ec063d542_4 (e : Evidence) :
    review check_8e7ec063d542_4 e = .met ↔ confirmed check_8e7ec063d542_4 e :=
  met_iff check_8e7ec063d542_4 e
example : tests check_8e7ec063d542_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287f9eb239a7
原文节选
第四条（节选）　地质环境管理实行保护和利用相结合的方针，坚持谁利用谁保护、谁破坏谁治理的原则。
并列原则分项复核
-/
def check_875e9e82cd67_4 : Rule :=
  ⟨"地质环境管理实行保护和利用相结合的方针，", "坚持", "谁利用谁保护", "谁破坏谁治理", []⟩
theorem rule_875e9e82cd67_4 (e : Evidence) :
    review check_875e9e82cd67_4 e = .met ↔ confirmed check_875e9e82cd67_4 e :=
  met_iff check_875e9e82cd67_4 e
example : tests check_875e9e82cd67_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第三条（节选）　居民委员会选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合，坚持公平、公正和公开的原则。
并列原则分项复核
-/
def check_460ad363fe79_3 : Rule :=
  ⟨"居民委员会选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合，", "坚持", "公平", "公正和公开", []⟩
theorem rule_460ad363fe79_3 (e : Evidence) :
    review check_460ad363fe79_3 e = .met ↔ confirmed check_460ad363fe79_3 e :=
  met_iff check_460ad363fe79_3 e
example : tests check_460ad363fe79_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第五条（节选）　行使城市管理相对集中行政处罚权，应当遵循合法、合理、公正、公开原则，
多项原则分项复核
-/
def check_4e3d0b87b23a_5 : Rule :=
  ⟨"行使城市管理相对集中行政处罚权，应当", "遵循", "合法", "合理", ["公正", "公开"]⟩
theorem rule_4e3d0b87b23a_5 (e : Evidence) :
    review check_4e3d0b87b23a_5 e = .met ↔ confirmed check_4e3d0b87b23a_5 e :=
  met_iff check_4e3d0b87b23a_5 e
example : tests check_4e3d0b87b23a_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第三条（节选）　大中型水利水电工程移民工作遵循开发性移民方针，坚持以人为本、科学合理、规范有序的原则，
多项原则分项复核
-/
def check_eec87d4dc73c_3 : Rule :=
  ⟨"大中型水利水电工程移民工作遵循开发性移民方针，", "坚持", "以人为本", "科学合理", ["规范有序"]⟩
theorem rule_eec87d4dc73c_3 (e : Evidence) :
    review check_eec87d4dc73c_3 e = .met ↔ confirmed check_eec87d4dc73c_3 e :=
  met_iff check_eec87d4dc73c_3 e
example : tests check_eec87d4dc73c_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第三十一条（节选）　对大熊猫国家公园内集体所有土地及其附属资源，在符合大熊猫国家公园规划和生态保护要求、维护产权人权益等前提下，管理机构可以按照依法、自愿、有偿的原则，
多项原则分项复核
-/
def check_a918762fe453_31 : Rule :=
  ⟨"对大熊猫国家公园内集体所有土地及其附属资源，在符合大熊猫国家公园规划和生态保护要求、维护产权人权益等前提下，管理机构可以", "按照", "依法", "自愿", ["有偿"]⟩
theorem rule_a918762fe453_31 (e : Evidence) :
    review check_a918762fe453_31 e = .met ↔ confirmed check_a918762fe453_31 e :=
  met_iff check_a918762fe453_31 e
example : tests check_a918762fe453_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第四条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_41b71eea06fb_4 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_41b71eea06fb_4 (e : Evidence) :
    review check_41b71eea06fb_4 e = .met ↔ confirmed check_41b71eea06fb_4 e :=
  met_iff check_41b71eea06fb_4 e
example : tests check_41b71eea06fb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9b90b3c502b
原文节选
第三条（节选）　开发区工作应当坚持中国共产党的领导，完整准确全面贯彻新发展理念，融入和服务新发展格局，坚持改革创新、发展导向、规划引领、集聚集约、特色发展、绿色低碳的原则，
多项原则分项复核
-/
def check_5a1f24bec953_3 : Rule :=
  ⟨"开发区工作应当坚持中国共产党的领导，完整准确全面贯彻新发展理念，融入和服务新发展格局，", "坚持", "改革创新", "发展导向", ["规划引领", "集聚集约", "特色发展", "绿色低碳"]⟩
theorem rule_5a1f24bec953_3 (e : Evidence) :
    review check_5a1f24bec953_3 e = .met ↔ confirmed check_5a1f24bec953_3 e :=
  met_iff check_5a1f24bec953_3 e
example : tests check_5a1f24bec953_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省政务服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823df2a6606
原文节选
第五条（节选）　政务服务遵循依法、公开、便民、高效的原则。
多项原则分项复核
-/
def check_30b9508c6962_5 : Rule :=
  ⟨"政务服务", "遵循", "依法", "公开", ["便民", "高效"]⟩
theorem rule_30b9508c6962_5 (e : Evidence) :
    review check_30b9508c6962_5 e = .met ↔ confirmed check_30b9508c6962_5 e :=
  met_iff check_30b9508c6962_5 e
example : tests check_30b9508c6962_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第五十七条（节选）　县级以上地方人民政府统一负责旅游安全工作，按照政府主导、属地管理、部门联动的原则，
多项原则分项复核
-/
def check_c49cfdfca5ba_57 : Rule :=
  ⟨"县级以上地方人民政府统一负责旅游安全工作，", "按照", "政府主导", "属地管理", ["部门联动"]⟩
theorem rule_c49cfdfca5ba_57 (e : Evidence) :
    review check_c49cfdfca5ba_57 e = .met ↔ confirmed check_c49cfdfca5ba_57 e :=
  met_iff check_c49cfdfca5ba_57 e
example : tests check_c49cfdfca5ba_57 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第四条（节选）　机关运行保障工作遵循依法保障、绿色节俭、安全有序、务实高效、公开透明、权责一致的原则，
多项原则分项复核
-/
def check_95d83ec817d1_4 : Rule :=
  ⟨"机关运行保障工作", "遵循", "依法保障", "绿色节俭", ["安全有序", "务实高效", "公开透明", "权责一致"]⟩
theorem rule_95d83ec817d1_4 (e : Evidence) :
    review check_95d83ec817d1_4 e = .met ↔ confirmed check_95d83ec817d1_4 e :=
  met_iff check_95d83ec817d1_4 e
example : tests check_95d83ec817d1_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第三条（节选）　村民委员会选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合，坚持公平、公正和公开的原则。
并列原则分项复核
-/
def check_68b2532774be_3 : Rule :=
  ⟨"村民委员会选举工作坚持中国共产党的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合，", "坚持", "公平", "公正和公开", []⟩
theorem rule_68b2532774be_3 (e : Evidence) :
    review check_68b2532774be_3 e = .met ↔ confirmed check_68b2532774be_3 e :=
  met_iff check_68b2532774be_3 e
example : tests check_68b2532774be_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第三条（节选）　村镇供水坚持安全卫生、节约利用、统筹兼顾的原则，
多项原则分项复核
-/
def check_1bf635de57c3_3 : Rule :=
  ⟨"村镇供水", "坚持", "安全卫生", "节约利用", ["统筹兼顾"]⟩
theorem rule_1bf635de57c3_3 (e : Evidence) :
    review check_1bf635de57c3_3 e = .met ↔ confirmed check_1bf635de57c3_3 e :=
  met_iff check_1bf635de57c3_3 e
example : tests check_1bf635de57c3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第九条（节选）　编制村镇供水规划应当符合城乡规划并与土地利用总体规划和其他专项规划相衔接，坚持因地制宜、突出重点、分类发展的原则，
多项原则分项复核
-/
def check_1bf635de57c3_9 : Rule :=
  ⟨"编制村镇供水规划应当符合城乡规划并与土地利用总体规划和其他专项规划相衔接，", "坚持", "因地制宜", "突出重点", ["分类发展"]⟩
theorem rule_1bf635de57c3_9 (e : Evidence) :
    review check_1bf635de57c3_9 e = .met ↔ confirmed check_1bf635de57c3_9 e :=
  met_iff check_1bf635de57c3_9 e
example : tests check_1bf635de57c3_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第四条（节选）　村镇规划建设管理坚持合理布局、节约用地的原则，
并列原则分项复核
-/
def check_2ae89507143a_4 : Rule :=
  ⟨"村镇规划建设管理", "坚持", "合理布局", "节约用地", []⟩
theorem rule_2ae89507143a_4 (e : Evidence) :
    review check_2ae89507143a_4 e = .met ↔ confirmed check_2ae89507143a_4 e :=
  met_iff check_2ae89507143a_4 e
example : tests check_2ae89507143a_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第二十四条（节选）　村镇建筑设计应当贯彻安全、适用、经济和美观的原则，
多项原则分项复核
-/
def check_2ae89507143a_24 : Rule :=
  ⟨"村镇建筑设计应当", "贯彻", "安全", "适用", ["经济和美观"]⟩
theorem rule_2ae89507143a_24 (e : Evidence) :
    review check_2ae89507143a_24 e = .met ↔ confirmed check_2ae89507143a_24 e :=
  met_iff check_2ae89507143a_24 e
example : tests check_2ae89507143a_24 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三条（节选）　档案工作应当坚持中国共产党的领导，健全党领导档案工作的体制机制，实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_0228fd29d47e_3 : Rule :=
  ⟨"档案工作应当坚持中国共产党的领导，健全党领导档案工作的体制机制，", "实行", "统一领导", "分级管理", []⟩
theorem rule_0228fd29d47e_3 (e : Evidence) :
    review check_0228fd29d47e_3 e = .met ↔ confirmed check_0228fd29d47e_3 e :=
  met_iff check_0228fd29d47e_3 e
example : tests check_0228fd29d47e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第四条（节选）　实施河湖长制坚持生态优先、绿色发展、河湖长领导、部门联动、分级负责、系统治理、强化监督、严格考核的原则。
多项原则分项复核
-/
def check_f73a5d331b4b_4 : Rule :=
  ⟨"实施河湖长制", "坚持", "生态优先", "绿色发展", ["河湖长领导", "部门联动", "分级负责", "系统治理", "强化监督", "严格考核"]⟩
theorem rule_f73a5d331b4b_4 (e : Evidence) :
    review check_f73a5d331b4b_4 e = .met ↔ confirmed check_f73a5d331b4b_4 e :=
  met_iff check_f73a5d331b4b_4 e
example : tests check_f73a5d331b4b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第三条（节选）　涉及国家安全事项的建设项目管理工作应当坚持中国共产党的领导，坚持总体国家安全观，统筹发展和安全，遵循依法管理、积极防范、突出重点、便利高效的原则。
多项原则分项复核
-/
def check_728a3ac85c09_3 : Rule :=
  ⟨"涉及国家安全事项的建设项目管理工作应当坚持中国共产党的领导，坚持总体国家安全观，统筹发展和安全，", "遵循", "依法管理", "积极防范", ["突出重点", "便利高效"]⟩
theorem rule_728a3ac85c09_3 (e : Evidence) :
    review check_728a3ac85c09_3 e = .met ↔ confirmed check_728a3ac85c09_3 e :=
  met_iff check_728a3ac85c09_3 e
example : tests check_728a3ac85c09_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第三条（节选）　红色资源保护传承必须坚持中国共产党的领导，坚持尊重史实、科学认定、分类保护、分级管理、合理利用、强化教育、永续传承的原则，
多项原则分项复核
-/
def check_0896c3aaf8a9_3 : Rule :=
  ⟨"红色资源保护传承必须坚持中国共产党的领导，", "坚持", "尊重史实", "科学认定", ["分类保护", "分级管理", "合理利用", "强化教育", "永续传承"]⟩
theorem rule_0896c3aaf8a9_3 (e : Evidence) :
    review check_0896c3aaf8a9_3 e = .met ↔ confirmed check_0896c3aaf8a9_3 e :=
  met_iff check_0896c3aaf8a9_3 e
example : tests check_0896c3aaf8a9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三条（节选）　辐射污染防治坚持科学规划、严格管理、防治结合、安全第一的原则。
多项原则分项复核
-/
def check_a693e8884dc3_3 : Rule :=
  ⟨"辐射污染防治", "坚持", "科学规划", "严格管理", ["防治结合", "安全第一"]⟩
theorem rule_a693e8884dc3_3 (e : Evidence) :
    review check_a693e8884dc3_3 e = .met ↔ confirmed check_a693e8884dc3_3 e :=
  met_iff check_a693e8884dc3_3 e
example : tests check_a693e8884dc3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三条（节选）　风景名胜区管理实行科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_176ca4b79cef_3 : Rule :=
  ⟨"风景名胜区管理", "实行", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_176ca4b79cef_3 (e : Evidence) :
    review check_176ca4b79cef_3 e = .met ↔ confirmed check_176ca4b79cef_3 e :=
  met_iff check_176ca4b79cef_3 e
example : tests check_176ca4b79cef_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
