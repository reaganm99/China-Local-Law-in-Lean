import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《四川省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128224611642f
原文节选
第二条（节选）　本条例所称专业技术人员，是指在企业、事业单位专业技术岗位和管理岗位上工作的人员。
定义的属类与限定语核对
-/
def check_0330694142d5_2 : Rule :=
  ⟨"专业技术人员", "在企业、事业单位专业技术岗位和管理岗位上工作", "人员", []⟩
theorem rule_0330694142d5_2 (e : Evidence) :
    review check_0330694142d5_2 e = .matched ↔ fits check_0330694142d5_2 e :=
  matched_iff check_0330694142d5_2 e
example : tests check_0330694142d5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二条（节选）　本条例所称企业技术创新是指企业研制、开发新技术、新工艺、新材料，并提供新产品、新装备或者新服务，进而实现其市场价值的活动。
定义的属类与限定语核对
-/
def check_6672fb9fa0a5_2 : Rule :=
  ⟨"企业技术创新", "企业研制、开发新技术、新工艺、新材料，并提供新产品、新装备或者新服务，进而实现其市场价值", "活动", []⟩
theorem rule_6672fb9fa0a5_2 (e : Evidence) :
    review check_6672fb9fa0a5_2 e = .matched ↔ fits check_6672fb9fa0a5_2 e :=
  matched_iff check_6672fb9fa0a5_2 e
example : tests check_6672fb9fa0a5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128834c5a3bda
原文节选
第十九条（节选）　本条例所称企业，是指依法在工商行政管理机关登记注册的企业。
定义的属类与限定语核对
-/
def check_7cfa0f38d60f_19 : Rule :=
  ⟨"企业", "依法在工商行政管理机关登记注册", "企业", []⟩
theorem rule_7cfa0f38d60f_19 (e : Evidence) :
    review check_7cfa0f38d60f_19 e = .matched ↔ fits check_7cfa0f38d60f_19 e :=
  matched_iff check_7cfa0f38d60f_19 e
example : tests check_7cfa0f38d60f_19 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第二条（节选）　本条例所称内部审计，是指对本单位及所属单位财政收支、财务收支、经济活动、内部控制、风险管理等，独立、客观地实施监督，作出评价，提出建议，以促进单位完善治理、实现目标的活动。
定义的属类与限定语核对
-/
def check_d6cd9254226c_2 : Rule :=
  ⟨"内部审计", "对本单位及所属单位财政收支、财务收支、经济活动、内部控制、风险管理等，独立、客观地实施监督，作出评价，提出建议，以促进单位完善治理、实现目标", "活动", []⟩
theorem rule_d6cd9254226c_2 (e : Evidence) :
    review check_d6cd9254226c_2 e = .matched ↔ fits check_d6cd9254226c_2 e :=
  matched_iff check_d6cd9254226c_2 e
example : tests check_d6cd9254226c_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9b050e82861
原文节选
第五十二条（节选）　本条例所称农业机械化，是指运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业生产技术水平和经济效益、社会效益、生态效益的过程。
定义的属类与限定语核对
-/
def check_bd4995be051a_52 : Rule :=
  ⟨"农业机械化", "运用先进适用的农业机械装备农业，改善农业生产经营条件，不断提高农业生产技术水平和经济效益、社会效益、生态效益", "过程", []⟩
theorem rule_bd4995be051a_52 (e : Evidence) :
    review check_bd4995be051a_52 e = .matched ↔ fits check_bd4995be051a_52 e :=
  matched_iff check_bd4995be051a_52 e
example : tests check_bd4995be051a_52 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f1c5c6082
原文节选
第二条（节选）　本条例所称农村扶贫开发，是指地方各级人民政府和社会各界通过政策、资金、物资、智力、服务等方式，帮助扶贫对象改善生产生活条件、增强发展能力，实现脱贫致富的活动。
定义的属类与限定语核对
-/
def check_e3cbfb10407a_2 : Rule :=
  ⟨"农村扶贫开发", "地方各级人民政府和社会各界通过政策、资金、物资、智力、服务等方式，帮助扶贫对象改善生产生活条件、增强发展能力，实现脱贫致富", "活动", []⟩
theorem rule_e3cbfb10407a_2 (e : Evidence) :
    review check_e3cbfb10407a_2 e = .matched ↔ fits check_e3cbfb10407a_2 e :=
  matched_iff check_e3cbfb10407a_2 e
example : tests check_e3cbfb10407a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第三条（节选）　本条例所称农村集体经济组织，是指以集体所有的土地为基本生产资料，实行家庭承包经营为基础、统分结合双层经营体制的经济组织。
定义的属类与限定语核对
-/
def check_54a20cbc41e7_3 : Rule :=
  ⟨"农村集体经济组织", "以集体所有的土地为基本生产资料，实行家庭承包经营为基础、统分结合双层经营体制", "经济组织", []⟩
theorem rule_54a20cbc41e7_3 (e : Evidence) :
    review check_54a20cbc41e7_3 e = .matched ↔ fits check_54a20cbc41e7_3 e :=
  matched_iff check_54a20cbc41e7_3 e
example : tests check_54a20cbc41e7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d45a7c44678
原文节选
第三条（节选）　本条例所称城乡环境综合治理，是指政府领导、部门协作、公众参与，对城镇和乡村的容貌秩序、环境卫生、设施建设、公共服务和绿化生态等进行规范和管理的活动。
定义的属类与限定语核对
-/
def check_3b3cf57934b0_3 : Rule :=
  ⟨"城乡环境综合治理", "政府领导、部门协作、公众参与，对城镇和乡村的容貌秩序、环境卫生、设施建设、公共服务和绿化生态等进行规范和管理", "活动", []⟩
theorem rule_3b3cf57934b0_3 (e : Evidence) :
    review check_3b3cf57934b0_3 e = .matched ↔ fits check_3b3cf57934b0_3 e :=
  matched_iff check_3b3cf57934b0_3 e
example : tests check_3b3cf57934b0_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第二条（节选）　本条例所称城市管理综合行政执法，是指经省人民政府依据国家法律、行政法规和国务院有关规定，决定由市、县的城市管理综合行政执法部门，依法集中行使有关行政管理部门在城市管理领域全部或者部分行政处罚权，对有关违法行为统一实施行政执法的行为。
定义的属类与限定语核对
-/
def check_4e3d0b87b23a_2 : Rule :=
  ⟨"城市管理综合行政执法", "经省人民政府依据国家法律、行政法规和国务院有关规定，决定由市、县的城市管理综合行政执法部门，依法集中行使有关行政管理部门在城市管理领域全部或者部分行政处罚权，对有关违法行为统一实施行政执法", "行为", []⟩
theorem rule_4e3d0b87b23a_2 (e : Evidence) :
    review check_4e3d0b87b23a_2 e = .matched ↔ fits check_4e3d0b87b23a_2 e :=
  matched_iff check_4e3d0b87b23a_2 e
example : tests check_4e3d0b87b23a_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第三十七条（节选）　本条例所称建设工程勘察，是指根据建设工程的要求，查明、分析、评价建设场地的地质地理环境特征和岩土工程条件，编制建设工程勘察文件的活动。
定义的属类与限定语核对
-/
def check_0173abf23bc5_37 : Rule :=
  ⟨"建设工程勘察", "根据建设工程的要求，查明、分析、评价建设场地的地质地理环境特征和岩土工程条件，编制建设工程勘察文件", "活动", []⟩
theorem rule_0173abf23bc5_37 (e : Evidence) :
    review check_0173abf23bc5_37 e = .matched ↔ fits check_0173abf23bc5_37 e :=
  matched_iff check_0173abf23bc5_37 e
example : tests check_0173abf23bc5_37 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第二条（节选）　本条例所称志愿服务，是指不以获取报酬为目的，自愿以智力、体力、技能等为他人和社会提供帮助和服务的公益性活动。
定义的属类与限定语核对
-/
def check_1daca8618902_2 : Rule :=
  ⟨"志愿服务", "不以获取报酬为目的，自愿以智力、体力、技能等为他人和社会提供帮助和服务", "公益性活动", []⟩
theorem rule_1daca8618902_2 (e : Evidence) :
    review check_1daca8618902_2 e = .matched ↔ fits check_1daca8618902_2 e :=
  matched_iff check_1daca8618902_2 e
example : tests check_1daca8618902_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第三条（节选）　本条例所称机关运行保障，是指对机关运行所需经费、资产、能源、服务等资源要素进行统筹配置和监督管理，为机关履行职责提供保障的行政活动。
定义的属类与限定语核对
-/
def check_95d83ec817d1_3 : Rule :=
  ⟨"机关运行保障", "对机关运行所需经费、资产、能源、服务等资源要素进行统筹配置和监督管理，为机关履行职责提供保障", "行政活动", []⟩
theorem rule_95d83ec817d1_3 (e : Evidence) :
    review check_95d83ec817d1_3 e = .matched ↔ fits check_95d83ec817d1_3 e :=
  matched_iff check_95d83ec817d1_3 e
example : tests check_95d83ec817d1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第三条（节选）　本条例所称村镇规划区，是指村、集镇建成区和因村镇建设及发展需要实行规划控制的区域。
定义的属类与限定语核对
-/
def check_2ae89507143a_3 : Rule :=
  ⟨"村镇规划区", "村、集镇建成区和因村镇建设及发展需要实行规划控制", "区域", []⟩
theorem rule_2ae89507143a_3 (e : Evidence) :
    review check_2ae89507143a_3 e = .matched ↔ fits check_2ae89507143a_3 e :=
  matched_iff check_2ae89507143a_3 e
example : tests check_2ae89507143a_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c95f94882
原文节选
第二条（节选）　本条例所称森林公园，是指以森林资源为依托，具有一定规模和质量的森林风景资源和开展森林旅游的环境条件，按程序申报批准的区域。
定义的属类与限定语核对
-/
def check_ff6dbec764d2_2 : Rule :=
  ⟨"森林公园", "以森林资源为依托，具有一定规模和质量的森林风景资源和开展森林旅游的环境条件，按程序申报批准", "区域", []⟩
theorem rule_ff6dbec764d2_2 (e : Evidence) :
    review check_ff6dbec764d2_2 e = .matched ↔ fits check_ff6dbec764d2_2 e :=
  matched_iff check_ff6dbec764d2_2 e
example : tests check_ff6dbec764d2_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三条（节选）　本条例所称河湖长制，是指按照行政区域设立总河长，在相应河湖设立河长、湖长（以下统称河湖长），由其组织领导本行政区域或者责任河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作，监督政府相关部门履行法定职责，协调解决突出问题的工作制度。
定义的属类与限定语核对
-/
def check_f73a5d331b4b_3 : Rule :=
  ⟨"河湖长制", "按照行政区域设立总河长，在相应河湖设立河长、湖长（以下统称河湖长），由其组织领导本行政区域或者责任河湖的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复等工作，监督政府相关部门履行法定职责，协调解决突出问题", "工作制度", []⟩
theorem rule_f73a5d331b4b_3 (e : Evidence) :
    review check_f73a5d331b4b_3 e = .matched ↔ fits check_f73a5d331b4b_3 e :=
  matched_iff check_f73a5d331b4b_3 e
example : tests check_f73a5d331b4b_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第二条（节选）　本条例所称消费者，是指为生活需要、提高生活水平而购买、使用商品或者接受服务的自然人。
定义的属类与限定语核对
-/
def check_4ba3cd5029e6_2 : Rule :=
  ⟨"消费者", "为生活需要、提高生活水平而购买、使用商品或者接受服务", "自然人", []⟩
theorem rule_4ba3cd5029e6_2 (e : Evidence) :
    review check_4ba3cd5029e6_2 e = .matched ↔ fits check_4ba3cd5029e6_2 e :=
  matched_iff check_4ba3cd5029e6_2 e
example : tests check_4ba3cd5029e6_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第二条（节选）　本条例所称物业管理，是指业主通过选聘物业服务人或者自行管理等方式，对物业服务区域内的建筑物及其附属设施进行维修、养护、管理，维护物业服务区域内的环境卫生和秩序的活动。
定义的属类与限定语核对
-/
def check_c3961b007c34_2 : Rule :=
  ⟨"物业管理", "业主通过选聘物业服务人或者自行管理等方式，对物业服务区域内的建筑物及其附属设施进行维修、养护、管理，维护物业服务区域内的环境卫生和秩序", "活动", []⟩
theorem rule_c3961b007c34_2 (e : Evidence) :
    review check_c3961b007c34_2 e = .matched ↔ fits check_c3961b007c34_2 e :=
  matched_iff check_c3961b007c34_2 e
example : tests check_c3961b007c34_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第四十三条（节选）　本条例所称电信业务经营者，是指依法获得电信业务经营许可，从事电信业务经营活动的企业法人。
定义的属类与限定语核对
-/
def check_6a83c535926b_43 : Rule :=
  ⟨"电信业务经营者", "依法获得电信业务经营许可，从事电信业务经营活动", "企业法人", []⟩
theorem rule_6a83c535926b_43 (e : Evidence) :
    review check_6a83c535926b_43 e = .matched ↔ fits check_6a83c535926b_43 e :=
  matched_iff check_6a83c535926b_43 e
example : tests check_6a83c535926b_43 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第二条（节选）　本条例所称科普，是指采用公众易于理解、接受和参与的方式，普及自然科学和社会科学知识，传播科学思想，弘扬科学精神，倡导科学方法，提高科学素质和人文素养，推广科学技术知识应用的活动。
定义的属类与限定语核对
-/
def check_25cf2ed37aa3_2 : Rule :=
  ⟨"科普", "采用公众易于理解、接受和参与的方式，普及自然科学和社会科学知识，传播科学思想，弘扬科学精神，倡导科学方法，提高科学素质和人文素养，推广科学技术知识应用", "活动", []⟩
theorem rule_25cf2ed37aa3_2 (e : Evidence) :
    review check_25cf2ed37aa3_2 e = .matched ↔ fits check_25cf2ed37aa3_2 e :=
  matched_iff check_25cf2ed37aa3_2 e
example : tests check_25cf2ed37aa3_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二条（节选）　本条例所称自然保护区，是指在本省行政区域内县级以上人民政府以自然保护为目的，依法划出一定面积的陆地、水域予以特殊保护和管理的区域。
定义的属类与限定语核对
-/
def check_b90efb018fd0_2 : Rule :=
  ⟨"自然保护区", "在本省行政区域内县级以上人民政府以自然保护为目的，依法划出一定面积的陆地、水域予以特殊保护和管理", "区域", []⟩
theorem rule_b90efb018fd0_2 (e : Evidence) :
    review check_b90efb018fd0_2 e = .matched ↔ fits check_b90efb018fd0_2 e :=
  matched_iff check_b90efb018fd0_2 e
example : tests check_b90efb018fd0_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
