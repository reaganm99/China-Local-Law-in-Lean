import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第三条（节选）　自贸试验区建设和发展应当实施自贸试验区提升战略，
同一记录办理事项核对
-/
def check_113d7b3ae463_3 : Rule :=
  ⟨"自贸试验区建设和发展应当", false, .actApply, "自贸试验区提升战略"⟩
theorem rule_113d7b3ae463_3 (e : Evidence) :
    review check_113d7b3ae463_3 e = .matched ↔ backed check_113d7b3ae463_3 e :=
  matched_iff check_113d7b3ae463_3 e
example : tests check_113d7b3ae463_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《中国（黑龙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6050efd54c5d
原文节选
第二十一条（节选）　自贸试验区应当落实外商投资安全审查制度。
同一记录办理事项核对
-/
def check_113d7b3ae463_21 : Rule :=
  ⟨"自贸试验区应当", false, .actImplement, "外商投资安全审查制度"⟩
theorem rule_113d7b3ae463_21 (e : Evidence) :
    review check_113d7b3ae463_21 e = .matched ↔ backed check_113d7b3ae463_21 e :=
  matched_iff check_113d7b3ae463_21 e
example : tests check_113d7b3ae463_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第五十五条（节选）　各级人民政府应当健全城乡融合发展的体制机制和政策，
同一记录办理事项核对
-/
def check_2774f6746c99_55 : Rule :=
  ⟨"各级人民政府应当", false, .actStrengthen, "城乡融合发展的体制机制和政策"⟩
theorem rule_2774f6746c99_55 (e : Evidence) :
    review check_2774f6746c99_55 e = .matched ↔ backed check_2774f6746c99_55 e :=
  matched_iff check_2774f6746c99_55 e
example : tests check_2774f6746c99_55 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省五大连池世界地质公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf89b036558c
原文节选
第二十一条（节选）　各项旅游活动应当接受管委会的统一管理。
同一记录办理事项核对
-/
def check_c8471662bcb3_21 : Rule :=
  ⟨"各项旅游活动应当", false, .actUndergo, "管委会的统一管理"⟩
theorem rule_c8471662bcb3_21 (e : Evidence) :
    review check_c8471662bcb3_21 e = .matched ↔ backed check_c8471662bcb3_21 e :=
  matched_iff check_c8471662bcb3_21 e
example : tests check_c8471662bcb3_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第三十二条（节选）　提案人组织起草法规草案，应当邀请省人民代表大会有关专门委员会、常务委员会工作机构提前参与。
同一记录办理事项核对
-/
def check_56ec4f7d4708_32 : Rule :=
  ⟨"提案人组织起草法规草案，应当", false, .actInvite, "省人民代表大会有关专门委员会、常务委员会工作机构提前参与"⟩
theorem rule_56ec4f7d4708_32 (e : Evidence) :
    review check_56ec4f7d4708_32 e = .matched ↔ backed check_56ec4f7d4708_32 e :=
  matched_iff check_56ec4f7d4708_32 e
example : tests check_56ec4f7d4708_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第六十九条（节选）　法制委员会或者有关专门委员会审议法规案应当召开全体组成人员会议，
同一记录办理事项核对
-/
def check_56ec4f7d4708_69 : Rule :=
  ⟨"法制委员会或者有关专门委员会审议法规案应当", false, .actConvene, "全体组成人员会议"⟩
theorem rule_56ec4f7d4708_69 (e : Evidence) :
    review check_56ec4f7d4708_69 e = .matched ↔ backed check_56ec4f7d4708_69 e :=
  matched_iff check_56ec4f7d4708_69 e
example : tests check_56ec4f7d4708_69 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc95363b940f6
原文节选
第一百零二条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_56ec4f7d4708_102 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_56ec4f7d4708_102 (e : Evidence) :
    review check_56ec4f7d4708_102 e = .matched ↔ backed check_56ec4f7d4708_102 e :=
  matched_iff check_56ec4f7d4708_102 e
example : tests check_56ec4f7d4708_102 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494540f772ba
原文节选
第二条（节选）　常务委员会组成人员履行职责、开展工作，应当遵守本守则。
同一记录办理事项核对
-/
def check_f951edc41cab_2 : Rule :=
  ⟨"常务委员会组成人员履行职责、开展工作，应当", false, .actObserve, "本守则"⟩
theorem rule_f951edc41cab_2 (e : Evidence) :
    review check_f951edc41cab_2 e = .matched ↔ backed check_f951edc41cab_2 e :=
  matched_iff check_f951edc41cab_2 e
example : tests check_f951edc41cab_2 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894937b9952116
原文节选
第四十一条（节选）　常务委员会分组会议对议案或者有关的报告进行审议的时候，应当通知有关部门派人到会，
同一记录办理事项核对
-/
def check_7e6495edd671_41 : Rule :=
  ⟨"常务委员会分组会议对议案或者有关的报告进行审议的时候，应当", false, .actNotify, "有关部门派人到会"⟩
theorem rule_7e6495edd671_41 (e : Evidence) :
    review check_7e6495edd671_41 e = .matched ↔ backed check_7e6495edd671_41 e :=
  matched_iff check_7e6495edd671_41 e
example : tests check_7e6495edd671_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601c9e51f43f8
原文节选
第三十二条（节选）　列入会议议程的议案，提案人和省人民代表大会有关的专门委员会、省人民代表大会常务委员会有关的工作部门应当提供有关资料。
同一记录办理事项核对
-/
def check_812790524f39_32 : Rule :=
  ⟨"列入会议议程的议案，提案人和省人民代表大会有关的专门委员会、省人民代表大会常务委员会有关的工作部门应当", false, .actSupply, "有关资料"⟩
theorem rule_812790524f39_32 (e : Evidence) :
    review check_812790524f39_32 e = .matched ↔ backed check_812790524f39_32 e :=
  matched_iff check_812790524f39_32 e
example : tests check_812790524f39_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第六十条（节选）　县级以上人民政府和有关部门应当落实监管责任，
同一记录办理事项核对
-/
def check_d525f3e32ae3_60 : Rule :=
  ⟨"县级以上人民政府和有关部门应当", false, .actImplement, "监管责任"⟩
theorem rule_d525f3e32ae3_60 (e : Evidence) :
    review check_d525f3e32ae3_60 e = .matched ↔ backed check_d525f3e32ae3_60 e :=
  matched_iff check_d525f3e32ae3_60 e
example : tests check_d525f3e32ae3_60 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第十六条（节选）　乡镇和街道办事处应当建立体育指导站和体育健身活动点，
同一记录办理事项核对
-/
def check_bb38994544c2_16 : Rule :=
  ⟨"乡镇和街道办事处应当", false, .actBuild, "体育指导站和体育健身活动点"⟩
theorem rule_bb38994544c2_16 (e : Evidence) :
    review check_bb38994544c2_16 e = .matched ↔ backed check_bb38994544c2_16 e :=
  matched_iff check_bb38994544c2_16 e
example : tests check_bb38994544c2_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第三十八条（节选）　市场主体开展数据处理活动，应当落实数据管理主体责任，
同一记录办理事项核对
-/
def check_c60da1b0126d_38 : Rule :=
  ⟨"市场主体开展数据处理活动，应当", false, .actImplement, "数据管理主体责任"⟩
theorem rule_c60da1b0126d_38 (e : Evidence) :
    review check_c60da1b0126d_38 e = .matched ↔ backed check_c60da1b0126d_38 e :=
  matched_iff check_c60da1b0126d_38 e
example : tests check_c60da1b0126d_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《黑龙江省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0edfa476be
原文节选
第二十二条（节选）　现场搅拌混凝土、砂浆的施工单位，应当遵守环境保护和城市市容环境卫生相关规定，
同一记录办理事项核对
-/
def check_7511d632e827_22 : Rule :=
  ⟨"现场搅拌混凝土、砂浆的施工单位，应当", false, .actObserve, "环境保护和城市市容环境卫生相关规定"⟩
theorem rule_7511d632e827_22 (e : Evidence) :
    review check_7511d632e827_22 e = .matched ↔ backed check_7511d632e827_22 e :=
  matched_iff check_7511d632e827_22 e
example : tests check_7511d632e827_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第十九条（节选）　研究开发机构、高等学校和国有企业的主管部门以及财政、科学技术、教育、人力资源和社会保障等相关行政部门应当建立有利于促进科技成果转化的绩效考核评价体系，
同一记录办理事项核对
-/
def check_e2406d99cb28_19 : Rule :=
  ⟨"研究开发机构、高等学校和国有企业的主管部门以及财政、科学技术、教育、人力资源和社会保障等相关行政部门应当", false, .actBuild, "有利于促进科技成果转化的绩效考核评价体系"⟩
theorem rule_e2406d99cb28_19 (e : Evidence) :
    review check_e2406d99cb28_19 e = .matched ↔ backed check_e2406d99cb28_19 e :=
  matched_iff check_e2406d99cb28_19 e
example : tests check_e2406d99cb28_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889aeb04080
原文节选
第二十条（节选）　承担管护责任的单位或者个人应当落实管护措施。
同一记录办理事项核对
-/
def check_b4b01a578af5_20 : Rule :=
  ⟨"承担管护责任的单位或者个人应当", false, .actImplement, "管护措施"⟩
theorem rule_b4b01a578af5_20 (e : Evidence) :
    review check_b4b01a578af5_20 e = .matched ↔ backed check_b4b01a578af5_20 e :=
  matched_iff check_b4b01a578af5_20 e
example : tests check_b4b01a578af5_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《黑龙江省制止不正当价格行为和牟取暴利条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed00ef1d42bf7
原文节选
第四条（节选）　经营者的价格行为应当遵循公开、公平、公正和诚实信用的原则维护正常的价格秩序。
同一记录办理事项核对
-/
def check_5381e953ac77_4 : Rule :=
  ⟨"经营者的价格行为应当", false, .actFollow, "公开、公平、公正和诚实信用的原则维护正常的价格秩序"⟩
theorem rule_5381e953ac77_4 (e : Evidence) :
    review check_5381e953ac77_4 e = .matched ↔ backed check_5381e953ac77_4 e :=
  matched_iff check_5381e953ac77_4 e
example : tests check_5381e953ac77_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第二十四条（节选）　人力资源和社会保障行政部门查封、扣押有关单位的财物时，应当通知有关单位相关人员到场，
同一记录办理事项核对
-/
def check_87247e0a3ac6_24 : Rule :=
  ⟨"人力资源和社会保障行政部门查封、扣押有关单位的财物时，应当", false, .actNotify, "有关单位相关人员到场"⟩
theorem rule_87247e0a3ac6_24 (e : Evidence) :
    review check_87247e0a3ac6_24 e = .matched ↔ backed check_87247e0a3ac6_24 e :=
  matched_iff check_87247e0a3ac6_24 e
example : tests check_87247e0a3ac6_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十四条（节选）　历史文化建筑及其相互依存的周边环境和自然景观，以及历史文化街区和历史文化风貌区保护范围内的建（构）筑物，应当实施整体保护，
同一记录办理事项核对
-/
def check_6a7768162515_24 : Rule :=
  ⟨"历史文化建筑及其相互依存的周边环境和自然景观，以及历史文化街区和历史文化风貌区保护范围内的建（构）筑物，应当", false, .actApply, "整体保护"⟩
theorem rule_6a7768162515_24 (e : Evidence) :
    review check_6a7768162515_24 e = .matched ↔ backed check_6a7768162515_24 e :=
  matched_iff check_6a7768162515_24 e
example : tests check_6a7768162515_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第二十三条（节选）　供电企业应当设立用电检查机构，
同一记录办理事项核对
-/
def check_ad98c66443ab_23 : Rule :=
  ⟨"供电企业应当", false, .actCreate, "用电检查机构"⟩
theorem rule_ad98c66443ab_23 (e : Evidence) :
    review check_ad98c66443ab_23 e = .matched ↔ backed check_ad98c66443ab_23 e :=
  matched_iff check_ad98c66443ab_23 e
example : tests check_ad98c66443ab_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第十三条（节选）　机关、人民团体、企业事业组织、其他社会组织和公民，应当履行维护国家安全的责任和义务。
同一记录办理事项核对
-/
def check_1f71c0aa5ab6_13 : Rule :=
  ⟨"机关、人民团体、企业事业组织、其他社会组织和公民，应当", false, .actFulfill, "维护国家安全的责任和义务"⟩
theorem rule_1f71c0aa5ab6_13 (e : Evidence) :
    review check_1f71c0aa5ab6_13 e = .matched ↔ backed check_1f71c0aa5ab6_13 e :=
  matched_iff check_1f71c0aa5ab6_13 e
example : tests check_1f71c0aa5ab6_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b20006f8e188b
原文节选
第十四条（节选）　对专业性、技术性较强或者存在较大争议的事项，应当组织专家论证、评估，
同一记录办理事项核对
-/
def check_bfd7338bf585_14 : Rule :=
  ⟨"对专业性、技术性较强或者存在较大争议的事项，应当", false, .actOrganize, "专家论证、评估"⟩
theorem rule_bfd7338bf585_14 (e : Evidence) :
    review check_bfd7338bf585_14 e = .matched ↔ backed check_bfd7338bf585_14 e :=
  matched_iff check_bfd7338bf585_14 e
example : tests check_bfd7338bf585_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三条（节选）　新区应当遵循新发展理念，
同一记录办理事项核对
-/
def check_f25e31399f35_3 : Rule :=
  ⟨"新区应当", false, .actFollow, "新发展理念"⟩
theorem rule_f25e31399f35_3 (e : Evidence) :
    review check_f25e31399f35_3 e = .matched ↔ backed check_f25e31399f35_3 e :=
  matched_iff check_f25e31399f35_3 e
example : tests check_f25e31399f35_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
原文节选
第三十一条（节选）　新区管委会应当实施环境功能分区管控，
同一记录办理事项核对
-/
def check_f25e31399f35_31 : Rule :=
  ⟨"新区管委会应当", false, .actApply, "环境功能分区管控"⟩
theorem rule_f25e31399f35_31 (e : Evidence) :
    review check_f25e31399f35_31 e = .matched ↔ backed check_f25e31399f35_31 e :=
  matched_iff check_f25e31399f35_31 e
example : tests check_f25e31399f35_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第十六条（节选）　县级以上人民政府应当落实国家关于耕地保护补偿的有关规定，
同一记录办理事项核对
-/
def check_c35184502caf_16 : Rule :=
  ⟨"县级以上人民政府应当", false, .actImplement, "国家关于耕地保护补偿的有关规定"⟩
theorem rule_c35184502caf_16 (e : Evidence) :
    review check_c35184502caf_16 e = .matched ↔ backed check_c35184502caf_16 e :=
  matched_iff check_c35184502caf_16 e
example : tests check_c35184502caf_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第九条（节选）　代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当安排好本人的生产和工作，
同一记录办理事项核对
-/
def check_84ad85b43a94_9 : Rule :=
  ⟨"代表出席本级人民代表大会会议，参加闭会期间统一组织的履职活动，应当", false, .actArrange, "好本人的生产和工作"⟩
theorem rule_84ad85b43a94_9 (e : Evidence) :
    review check_84ad85b43a94_9 e = .matched ↔ backed check_84ad85b43a94_9 e :=
  matched_iff check_84ad85b43a94_9 e
example : tests check_84ad85b43a94_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第二十六条（节选）　代表小组应当建立健全制度，
同一记录办理事项核对
-/
def check_84ad85b43a94_26 : Rule :=
  ⟨"代表小组应当", false, .actBuildAndImprove, "制度"⟩
theorem rule_84ad85b43a94_26 (e : Evidence) :
    review check_84ad85b43a94_26 e = .matched ↔ backed check_84ad85b43a94_26 e :=
  matched_iff check_84ad85b43a94_26 e
example : tests check_84ad85b43a94_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第四十一条（节选）　县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团应当建立本级人民代表大会代表活动经费规范管理使用制度，
同一记录办理事项核对
-/
def check_84ad85b43a94_41 : Rule :=
  ⟨"县级以上的地方各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团应当", false, .actBuild, "本级人民代表大会代表活动经费规范管理使用制度"⟩
theorem rule_84ad85b43a94_41 (e : Evidence) :
    review check_84ad85b43a94_41 e = .matched ↔ backed check_84ad85b43a94_41 e :=
  matched_iff check_84ad85b43a94_41 e
example : tests check_84ad85b43a94_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第三十五条（节选）　城市、县城乡规划主管部门核发规划许可依据的建设项目批准文件被撤销、撤回或者土地使用权被收回的，相关部门应当告知城乡规划主管部门，
同一记录办理事项核对
-/
def check_2f5df1a2147b_35 : Rule :=
  ⟨"城市、县城乡规划主管部门核发规划许可依据的建设项目批准文件被撤销、撤回或者土地使用权被收回的，相关部门应当", false, .actInform, "城乡规划主管部门"⟩
theorem rule_2f5df1a2147b_35 (e : Evidence) :
    review check_2f5df1a2147b_35 e = .matched ↔ backed check_2f5df1a2147b_35 e :=
  matched_iff check_2f5df1a2147b_35 e
example : tests check_2f5df1a2147b_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第二十四条（节选）　对影响市容的设施、设备及堆放的物品，无法通知和确认其所有权人或者管理人的，城市市容环境卫生行政主管部门应当发布公告，
同一记录办理事项核对
-/
def check_0de4efdd2590_24 : Rule :=
  ⟨"对影响市容的设施、设备及堆放的物品，无法通知和确认其所有权人或者管理人的，城市市容环境卫生行政主管部门应当", false, .actIssue, "公告"⟩
theorem rule_0de4efdd2590_24 (e : Evidence) :
    review check_0de4efdd2590_24 e = .matched ↔ backed check_0de4efdd2590_24 e :=
  matched_iff check_0de4efdd2590_24 e
example : tests check_0de4efdd2590_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省实施《中华人民共和国防洪法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed42e3bdb3b6d
原文节选
第七条（节选）　规划保留区内现有与防洪无关的工矿工程设施及其他建筑物，当地人民政府应当制定外迁计划并组织实施。
同一记录办理事项核对
-/
def check_d2e42380659c_7 : Rule :=
  ⟨"规划保留区内现有与防洪无关的工矿工程设施及其他建筑物，当地人民政府应当", false, .actMake, "外迁计划并组织实施"⟩
theorem rule_d2e42380659c_7 (e : Evidence) :
    review check_d2e42380659c_7 e = .matched ↔ backed check_d2e42380659c_7 e :=
  matched_iff check_d2e42380659c_7 e
example : tests check_d2e42380659c_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第八条（节选）　全社会应当开展敬老、养老、助老宣传教育活动，
同一记录办理事项核对
-/
def check_fce799a30c2e_8 : Rule :=
  ⟨"全社会应当", false, .actCarryOut, "敬老、养老、助老宣传教育活动"⟩
theorem rule_fce799a30c2e_8 (e : Evidence) :
    review check_fce799a30c2e_8 e = .matched ↔ backed check_fce799a30c2e_8 e :=
  matched_iff check_fce799a30c2e_8 e
example : tests check_fce799a30c2e_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第四条（节选）　开展志愿服务，应当遵循自愿、无偿、平等、诚信、合法的原则，
同一记录办理事项核对
-/
def check_73d48fc7b4ed_4 : Rule :=
  ⟨"开展志愿服务，应当", false, .actFollow, "自愿、无偿、平等、诚信、合法的原则"⟩
theorem rule_73d48fc7b4ed_4 (e : Evidence) :
    review check_73d48fc7b4ed_4 e = .matched ↔ backed check_73d48fc7b4ed_4 e :=
  matched_iff check_73d48fc7b4ed_4 e
example : tests check_73d48fc7b4ed_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第二十六条（节选）　政府非税收入的收缴情况应当接受本级人民代表大会及其常务委员会的监督。
同一记录办理事项核对
-/
def check_c6a58f4084db_26 : Rule :=
  ⟨"政府非税收入的收缴情况应当", false, .actUndergo, "本级人民代表大会及其常务委员会的监督"⟩
theorem rule_c6a58f4084db_26 (e : Evidence) :
    review check_c6a58f4084db_26 e = .matched ↔ backed check_c6a58f4084db_26 e :=
  matched_iff check_c6a58f4084db_26 e
example : tests check_c6a58f4084db_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第三十八条（节选）　学校应当建立督导工作机制，
同一记录办理事项核对
-/
def check_48947e66ee34_38 : Rule :=
  ⟨"学校应当", false, .actBuild, "督导工作机制"⟩
theorem rule_48947e66ee34_38 (e : Evidence) :
    review check_48947e66ee34_38 e = .matched ↔ backed check_48947e66ee34_38 e :=
  matched_iff check_48947e66ee34_38 e
example : tests check_48947e66ee34_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第八十二条（节选）　县级以上人民政府及有关部门和处理数据的主体应当履行有关数字经济发展的安全责任，
同一记录办理事项核对
-/
def check_40d861e5aaf1_82 : Rule :=
  ⟨"县级以上人民政府及有关部门和处理数据的主体应当", false, .actFulfill, "有关数字经济发展的安全责任"⟩
theorem rule_40d861e5aaf1_82 (e : Evidence) :
    review check_40d861e5aaf1_82 e = .matched ↔ backed check_40d861e5aaf1_82 e :=
  matched_iff check_40d861e5aaf1_82 e
example : tests check_40d861e5aaf1_82 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第二十条（节选）　被约谈林长应当落实约谈提出的整改要求和整改措施并及时报告整改情况。
同一记录办理事项核对
-/
def check_08e2b34a6958_20 : Rule :=
  ⟨"被约谈林长应当", false, .actImplement, "约谈提出的整改要求和整改措施并及时报告整改情况"⟩
theorem rule_08e2b34a6958_20 (e : Evidence) :
    review check_08e2b34a6958_20 e = .matched ↔ backed check_08e2b34a6958_20 e :=
  matched_iff check_08e2b34a6958_20 e
example : tests check_08e2b34a6958_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第四十一条（节选）　机关、团体、企业事业单位和其他组织应当采取管理措施和技术手段保证电子档案来源可靠、程序规范、要素合规，
同一记录办理事项核对
-/
def check_ed81c7c294a7_41 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织应当", false, .actTake, "管理措施和技术手段保证电子档案来源可靠、程序规范、要素合规"⟩
theorem rule_ed81c7c294a7_41 (e : Evidence) :
    review check_ed81c7c294a7_41 e = .matched ↔ backed check_ed81c7c294a7_41 e :=
  matched_iff check_ed81c7c294a7_41 e
example : tests check_ed81c7c294a7_41 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省森林植物园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cac796435ce
原文节选
第十条（节选）　植物园应当开展本省及东北地区野生珍稀濒危植物迁地保护工作，
同一记录办理事项核对
-/
def check_8ee4c4ac4371_10 : Rule :=
  ⟨"植物园应当", false, .actCarryOut, "本省及东北地区野生珍稀濒危植物迁地保护工作"⟩
theorem rule_8ee4c4ac4371_10 (e : Evidence) :
    review check_8ee4c4ac4371_10 e = .matched ↔ backed check_8ee4c4ac4371_10 e :=
  matched_iff check_8ee4c4ac4371_10 e
example : tests check_8ee4c4ac4371_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第三十条（节选）　无行为能力人和限制行为能力人的监护人，应当履行监护职责，
同一记录办理事项核对
-/
def check_ca5fde6b4452_30 : Rule :=
  ⟨"无行为能力人和限制行为能力人的监护人，应当", false, .actFulfill, "监护职责"⟩
theorem rule_ca5fde6b4452_30 (e : Evidence) :
    review check_ca5fde6b4452_30 e = .matched ↔ backed check_ca5fde6b4452_30 e :=
  matched_iff check_ca5fde6b4452_30 e
example : tests check_ca5fde6b4452_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第十一条（节选）　县以上人民政府应当组织同级气象主管机构和农业、林业、水利、发展和改革等有关部门，
同一记录办理事项核对
-/
def check_3fdf289c8f88_11 : Rule :=
  ⟨"县以上人民政府应当", false, .actOrganize, "同级气象主管机构和农业、林业、水利、发展和改革等有关部门"⟩
theorem rule_3fdf289c8f88_11 (e : Evidence) :
    review check_3fdf289c8f88_11 e = .matched ↔ backed check_3fdf289c8f88_11 e :=
  matched_iff check_3fdf289c8f88_11 e
example : tests check_3fdf289c8f88_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第十六条（节选）　水利工程必须划定保护范围。
同一记录办理事项核对
-/
def check_8db6c6f9919e_16 : Rule :=
  ⟨"水利工程必须", false, .actDemarcate, "保护范围"⟩
theorem rule_8db6c6f9919e_16 (e : Evidence) :
    review check_8db6c6f9919e_16 e = .matched ↔ backed check_8db6c6f9919e_16 e :=
  matched_iff check_8db6c6f9919e_16 e
example : tests check_8db6c6f9919e_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f6b70d34b4
原文节选
第三十一条（节选）　灌溉、排水工程主管部门应当完善渠系配套工程设施，
同一记录办理事项核对
-/
def check_8db6c6f9919e_31 : Rule :=
  ⟨"灌溉、排水工程主管部门应当", false, .actImprove, "渠系配套工程设施"⟩
theorem rule_8db6c6f9919e_31 (e : Evidence) :
    review check_8db6c6f9919e_31 e = .matched ↔ backed check_8db6c6f9919e_31 e :=
  matched_iff check_8db6c6f9919e_31 e
example : tests check_8db6c6f9919e_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第三十四条（节选）　矿产资源开采区所在地的市、县级人民政府以及有关部门应当组织单位和个人，
同一记录办理事项核对
-/
def check_6a7349b3b443_34 : Rule :=
  ⟨"矿产资源开采区所在地的市、县级人民政府以及有关部门应当", false, .actOrganize, "单位和个人"⟩
theorem rule_6a7349b3b443_34 (e : Evidence) :
    review check_6a7349b3b443_34 e = .matched ↔ backed check_6a7349b3b443_34 e :=
  matched_iff check_6a7349b3b443_34 e
example : tests check_6a7349b3b443_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第四十四条（节选）　县级以上水行政主管部门应当开展水土保持日常监督检查，
同一记录办理事项核对
-/
def check_6a7349b3b443_44 : Rule :=
  ⟨"县级以上水行政主管部门应当", false, .actCarryOut, "水土保持日常监督检查"⟩
theorem rule_6a7349b3b443_44 (e : Evidence) :
    review check_6a7349b3b443_44 e = .matched ↔ backed check_6a7349b3b443_44 e :=
  matched_iff check_6a7349b3b443_44 e
example : tests check_6a7349b3b443_44 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第十条（节选）　因超过重点水污染物排放总量控制指标或者未完成水生态环境质量目标，被暂停审批新增重点水污染物排放总量建设项目生态环境影响报告书、生态环境影响报告表地区的人民政府，应当制定整改方案，
同一记录办理事项核对
-/
def check_2c25f6946a96_10 : Rule :=
  ⟨"因超过重点水污染物排放总量控制指标或者未完成水生态环境质量目标，被暂停审批新增重点水污染物排放总量建设项目生态环境影响报告书、生态环境影响报告表地区的人民政府，应当", false, .actMake, "整改方案"⟩
theorem rule_2c25f6946a96_10 (e : Evidence) :
    review check_2c25f6946a96_10 e = .matched ↔ backed check_2c25f6946a96_10 e :=
  matched_iff check_2c25f6946a96_10 e
example : tests check_2c25f6946a96_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第三十八条（节选）　有关设区的市级、县级人民政府应当组织开展饮用水水源保护区规范化建设，
同一记录办理事项核对
-/
def check_2c25f6946a96_38 : Rule :=
  ⟨"有关设区的市级、县级人民政府应当", false, .actOrganizeWork, "饮用水水源保护区规范化建设"⟩
theorem rule_2c25f6946a96_38 (e : Evidence) :
    review check_2c25f6946a96_38 e = .matched ↔ backed check_2c25f6946a96_38 e :=
  matched_iff check_2c25f6946a96_38 e
example : tests check_2c25f6946a96_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第十八条（节选）　各级各类学校均应按国家和省规定的教学计划开设健康教育课，托幼、儿少机构应当开展卫生保健常识教育。
同一记录办理事项核对
-/
def check_7ef417de5629_18 : Rule :=
  ⟨"各级各类学校均应按国家和省规定的教学计划开设健康教育课，托幼、儿少机构应当", false, .actCarryOut, "卫生保健常识教育"⟩
theorem rule_7ef417de5629_18 (e : Evidence) :
    review check_7ef417de5629_18 e = .matched ↔ backed check_7ef417de5629_18 e :=
  matched_iff check_7ef417de5629_18 e
example : tests check_7ef417de5629_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省石油天然气勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec04755a07600
原文节选
第二十四条（节选）　油气勘探开发单位对产生噪声的设备和装置应当采取消音、隔音、防震等有效措施。
同一记录办理事项核对
-/
def check_e1b3c5ba3ab0_24 : Rule :=
  ⟨"油气勘探开发单位对产生噪声的设备和装置应当", false, .actTake, "消音、隔音、防震等有效措施"⟩
theorem rule_e1b3c5ba3ab0_24 (e : Evidence) :
    review check_e1b3c5ba3ab0_24 e = .matched ↔ backed check_e1b3c5ba3ab0_24 e :=
  matched_iff check_e1b3c5ba3ab0_24 e
example : tests check_e1b3c5ba3ab0_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第十八条（节选）　公共信用信息补充目录应当明确信息对应的具体行为、提供单位、数据来源、性质分类、共享和开放属性、公示期限、更新周期等要素，
同一记录办理事项核对
-/
def check_2d20dc786b57_18 : Rule :=
  ⟨"公共信用信息补充目录应当", false, .actSpecify, "信息对应的具体行为、提供单位、数据来源、性质分类、共享和开放属性、公示期限、更新周期等要素"⟩
theorem rule_2d20dc786b57_18 (e : Evidence) :
    review check_2d20dc786b57_18 e = .matched ↔ backed check_2d20dc786b57_18 e :=
  matched_iff check_2d20dc786b57_18 e
example : tests check_2d20dc786b57_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第二十七条（节选）　律师、法律工作者和有关专家，可以接受各方当事人的共同委托，
同一记录可选事项核对
-/
def check_982cf178c284_27 : Rule :=
  ⟨"律师、法律工作者和有关专家，可以", true, .actUndergo, "各方当事人的共同委托"⟩
theorem rule_982cf178c284_27 (e : Evidence) :
    review check_982cf178c284_27 e = .matched ↔ backed check_982cf178c284_27 e :=
  matched_iff check_982cf178c284_27 e
example : tests check_982cf178c284_27 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十五条（节选）　各类矛盾纠纷化解组织应当履行告知义务，
同一记录办理事项核对
-/
def check_982cf178c284_45 : Rule :=
  ⟨"各类矛盾纠纷化解组织应当", false, .actFulfill, "告知义务"⟩
theorem rule_982cf178c284_45 (e : Evidence) :
    review check_982cf178c284_45 e = .matched ↔ backed check_982cf178c284_45 e :=
  matched_iff check_982cf178c284_45 e
example : tests check_982cf178c284_45 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第二十七条（节选）　利用财政性资金或者国有资本购置大型科学仪器设备、设施的单位，应当履行共享使用义务。
同一记录办理事项核对
-/
def check_93e5f2919bfa_27 : Rule :=
  ⟨"利用财政性资金或者国有资本购置大型科学仪器设备、设施的单位，应当", false, .actFulfill, "共享使用义务"⟩
theorem rule_93e5f2919bfa_27 (e : Evidence) :
    review check_93e5f2919bfa_27 e = .matched ↔ backed check_93e5f2919bfa_27 e :=
  matched_iff check_93e5f2919bfa_27 e
example : tests check_93e5f2919bfa_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第五十一条（节选）　省、市和有条件的县级人民政府应当安排科学技术资金，
同一记录办理事项核对
-/
def check_93e5f2919bfa_51 : Rule :=
  ⟨"省、市和有条件的县级人民政府应当", false, .actArrange, "科学技术资金"⟩
theorem rule_93e5f2919bfa_51 (e : Evidence) :
    review check_93e5f2919bfa_51 e = .matched ↔ backed check_93e5f2919bfa_51 e :=
  matched_iff check_93e5f2919bfa_51 e
example : tests check_93e5f2919bfa_51 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第四条（节选）　保障老年人的合法权益、发展老龄事业，应当遵循政府主导、社会参与、全民行动的原则，
同一记录办理事项核对
-/
def check_73a0691bbe17_4 : Rule :=
  ⟨"保障老年人的合法权益、发展老龄事业，应当", false, .actFollow, "政府主导、社会参与、全民行动的原则"⟩
theorem rule_73a0691bbe17_4 (e : Evidence) :
    review check_73a0691bbe17_4 e = .matched ↔ backed check_73a0691bbe17_4 e :=
  matched_iff check_73a0691bbe17_4 e
example : tests check_73a0691bbe17_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第十条（节选）　赡养人应当履行对老年人经济上供养、生活上照料和精神上慰藉的义务，
同一记录办理事项核对
-/
def check_73a0691bbe17_10 : Rule :=
  ⟨"赡养人应当", false, .actFulfill, "对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_73a0691bbe17_10 (e : Evidence) :
    review check_73a0691bbe17_10 e = .matched ↔ backed check_73a0691bbe17_10 e :=
  matched_iff check_73a0691bbe17_10 e
example : tests check_73a0691bbe17_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第四条（节选）　上述部门应当接受同级人民政府管理节能工作的部门的指导。
同一记录办理事项核对
-/
def check_bfb2189f743e_4 : Rule :=
  ⟨"上述部门应当", false, .actUndergo, "同级人民政府管理节能工作的部门的指导"⟩
theorem rule_bfb2189f743e_4 (e : Evidence) :
    review check_bfb2189f743e_4 e = .matched ↔ backed check_bfb2189f743e_4 e :=
  matched_iff check_bfb2189f743e_4 e
example : tests check_bfb2189f743e_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第八条（节选）　行政执法机关应当建立健全受理投诉、举报制度，
同一记录办理事项核对
-/
def check_ab04127999c6_8 : Rule :=
  ⟨"行政执法机关应当", false, .actBuildAndImprove, "受理投诉、举报制度"⟩
theorem rule_ab04127999c6_8 (e : Evidence) :
    review check_ab04127999c6_8 e = .matched ↔ backed check_ab04127999c6_8 e :=
  matched_iff check_ab04127999c6_8 e
example : tests check_ab04127999c6_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省规范行政许可条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb636e2b00
原文节选
第二十一条（节选）　县级以上人民政府应当建立联合办理行政许可制度，
同一记录办理事项核对
-/
def check_5c0b07f7e66c_21 : Rule :=
  ⟨"县级以上人民政府应当", false, .actBuild, "联合办理行政许可制度"⟩
theorem rule_5c0b07f7e66c_21 (e : Evidence) :
    review check_5c0b07f7e66c_21 e = .matched ↔ backed check_5c0b07f7e66c_21 e :=
  matched_iff check_5c0b07f7e66c_21 e
example : tests check_5c0b07f7e66c_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c9284c22344a8
原文节选
第二十条（节选）　因用人单位利润增长、劳动生产率提高或者当地人民政府发布的工资指导线提高等情形，用人单位或者职工一方可以提出增长工资的要求，
同一记录可选事项核对
-/
def check_13379cd1c1cf_20 : Rule :=
  ⟨"因用人单位利润增长、劳动生产率提高或者当地人民政府发布的工资指导线提高等情形，用人单位或者职工一方可以", true, .actPropose, "增长工资的要求"⟩
theorem rule_13379cd1c1cf_20 (e : Evidence) :
    review check_13379cd1c1cf_20 e = .matched ↔ backed check_13379cd1c1cf_20 e :=
  matched_iff check_13379cd1c1cf_20 e
example : tests check_13379cd1c1cf_20 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第九条（节选）　高速公路大中修工程的实施应当履行基本建设管理程序。
同一记录办理事项核对
-/
def check_41a05fc83c29_9 : Rule :=
  ⟨"高速公路大中修工程的实施应当", false, .actFulfill, "基本建设管理程序"⟩
theorem rule_41a05fc83c29_9 (e : Evidence) :
    review check_41a05fc83c29_9 e = .matched ↔ backed check_41a05fc83c29_9 e :=
  matched_iff check_41a05fc83c29_9 e
example : tests check_41a05fc83c29_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《黑龙江省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02ad2502e99
原文节选
第十二条（节选）　不同限速标志之间应当设置合理的提示性标志。
同一记录办理事项核对
-/
def check_41a05fc83c29_12 : Rule :=
  ⟨"不同限速标志之间应当", false, .actSetUp, "合理的提示性标志"⟩
theorem rule_41a05fc83c29_12 (e : Evidence) :
    review check_41a05fc83c29_12 e = .matched ↔ backed check_41a05fc83c29_12 e :=
  matched_iff check_41a05fc83c29_12 e
example : tests check_41a05fc83c29_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
