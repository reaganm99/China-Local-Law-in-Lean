import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第十四条（节选）　自贸试验区按照统筹管理、分级负责的原则，
并列原则分项复核
-/
def check_91637a509686_14 : Rule :=
  ⟨"自贸试验区", "按照", "统筹管理", "分级负责", []⟩
theorem rule_91637a509686_14 (e : Evidence) :
    review check_91637a509686_14 e = .met ↔ confirmed check_91637a509686_14 e :=
  met_iff check_91637a509686_14 e
example : tests check_91637a509686_14 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第二十二条（节选）　自贸试验区应当遵循市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_91637a509686_22 : Rule :=
  ⟨"自贸试验区应当", "遵循", "市场化", "法治化", ["国际化"]⟩
theorem rule_91637a509686_22 (e : Evidence) :
    review check_91637a509686_22 e = .met ↔ confirmed check_91637a509686_22 e :=
  met_iff check_91637a509686_22 e
example : tests check_91637a509686_22 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第四条（节选）　三江并流遗产地的保护和利用应当履行《保护世界文化和自然遗产公约》，遵循科学规划、有效保护、统一管理、合理利用的原则，
多项原则分项复核
-/
def check_66a9e790836c_4 : Rule :=
  ⟨"三江并流遗产地的保护和利用应当履行《保护世界文化和自然遗产公约》，", "遵循", "科学规划", "有效保护", ["统一管理", "合理利用"]⟩
theorem rule_66a9e790836c_4 (e : Evidence) :
    review check_66a9e790836c_4 e = .met ↔ confirmed check_66a9e790836c_4 e :=
  met_iff check_66a9e790836c_4 e
example : tests check_66a9e790836c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第四条（节选）　继续教育坚持理论联系实际、学用一致、按需施教、讲求实效的原则。
多项原则分项复核
-/
def check_8d91c83b2b61_4 : Rule :=
  ⟨"继续教育", "坚持", "理论联系实际", "学用一致", ["按需施教", "讲求实效"]⟩
theorem rule_8d91c83b2b61_4 (e : Evidence) :
    review check_8d91c83b2b61_4 e = .met ↔ confirmed check_8d91c83b2b61_4 e :=
  met_iff check_8d91c83b2b61_4 e
example : tests check_8d91c83b2b61_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62def152b
原文节选
第八条（节选）　个体工商户和私营企业可以按照自愿、有偿的原则，
并列原则分项复核
-/
def check_0ba4a75d5e8c_8 : Rule :=
  ⟨"个体工商户和私营企业可以", "按照", "自愿", "有偿", []⟩
theorem rule_0ba4a75d5e8c_8 (e : Evidence) :
    review check_0ba4a75d5e8c_8 e = .met ↔ confirmed check_0ba4a75d5e8c_8 e :=
  met_iff check_0ba4a75d5e8c_8 e
example : tests check_0ba4a75d5e8c_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第十五条（节选）　中小企业发展专项资金向小型微型企业倾斜，资金管理使用应当坚持公开、透明原则，
并列原则分项复核
-/
def check_4c7f832d92d2_15 : Rule :=
  ⟨"中小企业发展专项资金向小型微型企业倾斜，资金管理使用应当", "坚持", "公开", "透明", []⟩
theorem rule_4c7f832d92d2_15 (e : Evidence) :
    review check_4c7f832d92d2_15 e = .met ↔ confirmed check_4c7f832d92d2_15 e :=
  met_iff check_4c7f832d92d2_15 e
example : tests check_4c7f832d92d2_15 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第四十四条（节选）　县级人民政府和乡镇人民政府应当优化本行政区域内乡村发展布局，按照尊重农民意愿、方便群众生产生活、保持乡村功能和特色的原则，
多项原则分项复核
-/
def check_c42008274b45_44 : Rule :=
  ⟨"县级人民政府和乡镇人民政府应当优化本行政区域内乡村发展布局，", "按照", "尊重农民意愿", "方便群众生产生活", ["保持乡村功能和特色"]⟩
theorem rule_c42008274b45_44 (e : Evidence) :
    review check_c42008274b45_44 e = .met ↔ confirmed check_c42008274b45_44 e :=
  met_iff check_c42008274b45_44 e
example : tests check_c42008274b45_44 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第三条（节选）　云龙水库的保护遵循科学规划、统一管理、权责明确、分级负责、综合防治的原则。
多项原则分项复核
-/
def check_59a511bca632_3 : Rule :=
  ⟨"云龙水库的保护", "遵循", "科学规划", "统一管理", ["权责明确", "分级负责", "综合防治"]⟩
theorem rule_59a511bca632_3 (e : Evidence) :
    review check_59a511bca632_3 e = .met ↔ confirmed check_59a511bca632_3 e :=
  met_iff check_59a511bca632_3 e
example : tests check_59a511bca632_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四条（节选）　省人民代表大会遵循在中央的统一领导下、充分发挥地方的主动性积极性的原则，
并列原则分项复核
-/
def check_b8a7c30951b7_4 : Rule :=
  ⟨"省人民代表大会", "遵循", "在中央的统一领导下", "充分发挥地方的主动性积极性", []⟩
theorem rule_b8a7c30951b7_4 (e : Evidence) :
    review check_b8a7c30951b7_4 e = .met ↔ confirmed check_b8a7c30951b7_4 e :=
  met_iff check_b8a7c30951b7_4 e
example : tests check_b8a7c30951b7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第六条（节选）　村民委员会在当地人民政府指导下，按照村民自愿、民主决策、一事一议的原则，
多项原则分项复核
-/
def check_d68e3d3cfcfe_6 : Rule :=
  ⟨"村民委员会在当地人民政府指导下，", "按照", "村民自愿", "民主决策", ["一事一议"]⟩
theorem rule_d68e3d3cfcfe_6 (e : Evidence) :
    review check_d68e3d3cfcfe_6 e = .met ↔ confirmed check_d68e3d3cfcfe_6 e :=
  met_iff check_d68e3d3cfcfe_6 e
example : tests check_d68e3d3cfcfe_6 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第三条（节选）　农村扶贫开发应当坚持开发式扶贫方针，遵循政府主导、精准扶贫、自力更生、社会帮扶、合力推进的原则。
多项原则分项复核
-/
def check_ec6f9c60497f_3 : Rule :=
  ⟨"农村扶贫开发应当坚持开发式扶贫方针，", "遵循", "政府主导", "精准扶贫", ["自力更生", "社会帮扶", "合力推进"]⟩
theorem rule_ec6f9c60497f_3 (e : Evidence) :
    review check_ec6f9c60497f_3 e = .met ↔ confirmed check_ec6f9c60497f_3 e :=
  met_iff check_ec6f9c60497f_3 e
example : tests check_ec6f9c60497f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第三条（节选）　劳动就业实行劳动者自主择业、市场调节就业和政府促进就业的方针以及城乡兼顾、统一管理的原则。
多项原则分项复核
-/
def check_1a799242c1e6_3 : Rule :=
  ⟨"劳动就业", "实行", "劳动者自主择业", "市场调节就业和政府促进就业的方针以及城乡兼顾", ["统一管理"]⟩
theorem rule_1a799242c1e6_3 (e : Evidence) :
    review check_1a799242c1e6_3 e = .met ↔ confirmed check_1a799242c1e6_3 e :=
  met_iff check_1a799242c1e6_3 e
example : tests check_1a799242c1e6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第四条（节选）　历史文化名城、名镇、名村、名街的保护坚持统筹规划、科学管理、保护为主、合理利用的原则。
多项原则分项复核
-/
def check_de6d0d43c97f_4 : Rule :=
  ⟨"历史文化名城、名镇、名村、名街的保护", "坚持", "统筹规划", "科学管理", ["保护为主", "合理利用"]⟩
theorem rule_de6d0d43c97f_4 (e : Evidence) :
    review check_de6d0d43c97f_4 e = .met ↔ confirmed check_de6d0d43c97f_4 e :=
  met_iff check_de6d0d43c97f_4 e
example : tests check_de6d0d43c97f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省国家公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e587482496
原文节选
第四条（节选）　国家公园管理遵循科学规划、严格保护、适度利用、共享发展的原则，
多项原则分项复核
-/
def check_2a1f5f75a109_4 : Rule :=
  ⟨"国家公园管理", "遵循", "科学规划", "严格保护", ["适度利用", "共享发展"]⟩
theorem rule_2a1f5f75a109_4 (e : Evidence) :
    review check_2a1f5f75a109_4 e = .met ↔ confirmed check_2a1f5f75a109_4 e :=
  met_iff check_2a1f5f75a109_4 e
example : tests check_2a1f5f75a109_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第五条（节选）　地热水资源管理遵循统一规划、加强保护、合理开发、综合利用、有偿使用的原则。
多项原则分项复核
-/
def check_edc736bcaab6_5 : Rule :=
  ⟨"地热水资源管理", "遵循", "统一规划", "加强保护", ["合理开发", "综合利用", "有偿使用"]⟩
theorem rule_edc736bcaab6_5 (e : Evidence) :
    review check_edc736bcaab6_5 e = .met ↔ confirmed check_edc736bcaab6_5 e :=
  met_iff check_edc736bcaab6_5 e
example : tests check_edc736bcaab6_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第五条（节选）　宗教事务管理坚持保护合法、制止非法、遏制极端、抵御渗透、打击犯罪的原则。
多项原则分项复核
-/
def check_e4e4c62831a2_5 : Rule :=
  ⟨"宗教事务管理", "坚持", "保护合法", "制止非法", ["遏制极端", "抵御渗透", "打击犯罪"]⟩
theorem rule_e4e4c62831a2_5 (e : Evidence) :
    review check_e4e4c62831a2_5 e = .met ↔ confirmed check_e4e4c62831a2_5 e :=
  met_iff check_e4e4c62831a2_5 e
example : tests check_e4e4c62831a2_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第三条（节选）　少数民族语言文字工作应当坚持实事求是、分类指导、积极稳妥、科学保护的原则，
多项原则分项复核
-/
def check_8eb53944d164_3 : Rule :=
  ⟨"少数民族语言文字工作应当", "坚持", "实事求是", "分类指导", ["积极稳妥", "科学保护"]⟩
theorem rule_8eb53944d164_3 (e : Evidence) :
    review check_8eb53944d164_3 e = .met ↔ confirmed check_8eb53944d164_3 e :=
  met_iff check_8eb53944d164_3 e
example : tests check_8eb53944d164_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第四条（节选）　征兵工作坚持公开、公平、公正原则，
多项原则分项复核
-/
def check_4cf538d97d2c_4 : Rule :=
  ⟨"征兵工作", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_4cf538d97d2c_4 (e : Evidence) :
    review check_4cf538d97d2c_4 e = .met ↔ confirmed check_4cf538d97d2c_4 e :=
  met_iff check_4cf538d97d2c_4 e
example : tests check_4cf538d97d2c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第三条（节选）　招标投标活动遵循公开、公平、公正和诚信的原则。
多项原则分项复核
-/
def check_9f542fa7761f_3 : Rule :=
  ⟨"招标投标活动", "遵循", "公开", "公平", ["公正和诚信"]⟩
theorem rule_9f542fa7761f_3 (e : Evidence) :
    review check_9f542fa7761f_3 e = .met ↔ confirmed check_9f542fa7761f_3 e :=
  met_iff check_9f542fa7761f_3 e
example : tests check_9f542fa7761f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第三条（节选）　无线电电磁环境保护坚持统一规划、分级保护、预防为主、综合治理的原则。
多项原则分项复核
-/
def check_7de1530649c5_3 : Rule :=
  ⟨"无线电电磁环境保护", "坚持", "统一规划", "分级保护", ["预防为主", "综合治理"]⟩
theorem rule_7de1530649c5_3 (e : Evidence) :
    review check_7de1530649c5_3 e = .met ↔ confirmed check_7de1530649c5_3 e :=
  met_iff check_7de1530649c5_3 e
example : tests check_7de1530649c5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第四条（节选）　保护区的保护和管理坚持严格保护、规范管理、科学利用、可持续发展和以人为本的原则。
多项原则分项复核
-/
def check_073a43434952_4 : Rule :=
  ⟨"保护区的保护和管理", "坚持", "严格保护", "规范管理", ["科学利用", "可持续发展和以人为本"]⟩
theorem rule_073a43434952_4 (e : Evidence) :
    review check_073a43434952_4 e = .met ↔ confirmed check_073a43434952_4 e :=
  met_iff check_073a43434952_4 e
example : tests check_073a43434952_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第三条（节选）　水库保护坚持以人为本、科学规划、合理利用、综合防治和可持续发展的原则。
多项原则分项复核
-/
def check_bd7f344690f6_3 : Rule :=
  ⟨"水库保护", "坚持", "以人为本", "科学规划", ["合理利用", "综合防治和可持续发展"]⟩
theorem rule_bd7f344690f6_3 (e : Evidence) :
    review check_bd7f344690f6_3 e = .met ↔ confirmed check_bd7f344690f6_3 e :=
  met_iff check_bd7f344690f6_3 e
example : tests check_bd7f344690f6_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三条（节选）　国家机构编制管理应当适应经济社会全面协调和可持续发展的需要，遵循依法、精简、统一、效能的原则。
多项原则分项复核
-/
def check_9e3bf129cc3b_3 : Rule :=
  ⟨"国家机构编制管理应当适应经济社会全面协调和可持续发展的需要，", "遵循", "依法", "精简", ["统一", "效能"]⟩
theorem rule_9e3bf129cc3b_3 (e : Evidence) :
    review check_9e3bf129cc3b_3 e = .met ↔ confirmed check_9e3bf129cc3b_3 e :=
  met_iff check_9e3bf129cc3b_3 e
example : tests check_9e3bf129cc3b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第二条（节选）　村民委员会的选举，应当依法进行，坚持公开、公平、公正的原则。
多项原则分项复核
-/
def check_b17795a7fa49_2 : Rule :=
  ⟨"村民委员会的选举，应当依法进行，", "坚持", "公开", "公平", ["公正"]⟩
theorem rule_b17795a7fa49_2 (e : Evidence) :
    review check_b17795a7fa49_2 e = .met ↔ confirmed check_b17795a7fa49_2 e :=
  met_iff check_b17795a7fa49_2 e
example : tests check_b17795a7fa49_2 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第四条（节选）　林地管理遵循统一规划、分类管理、严格保护、科学合理开发利用的原则。
多项原则分项复核
-/
def check_728fa0ad8392_4 : Rule :=
  ⟨"林地管理", "遵循", "统一规划", "分类管理", ["严格保护", "科学合理开发利用"]⟩
theorem rule_728fa0ad8392_4 (e : Evidence) :
    review check_728fa0ad8392_4 e = .met ↔ confirmed check_728fa0ad8392_4 e :=
  met_iff check_728fa0ad8392_4 e
example : tests check_728fa0ad8392_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四条（节选）　档案工作实行统一领导、分级管理的原则，
并列原则分项复核
-/
def check_771023c484ae_4 : Rule :=
  ⟨"档案工作", "实行", "统一领导", "分级管理", []⟩
theorem rule_771023c484ae_4 (e : Evidence) :
    review check_771023c484ae_4 e = .met ↔ confirmed check_771023c484ae_4 e :=
  met_iff check_771023c484ae_4 e
example : tests check_771023c484ae_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第八条（节选）　对商品林实行谁造林、谁经营、谁受益的原则。
多项原则分项复核
-/
def check_92400f06f3dc_8 : Rule :=
  ⟨"对商品林", "实行", "谁造林", "谁经营", ["谁受益"]⟩
theorem rule_92400f06f3dc_8 (e : Evidence) :
    review check_92400f06f3dc_8 e = .met ↔ confirmed check_92400f06f3dc_8 e :=
  met_iff check_92400f06f3dc_8 e
example : tests check_92400f06f3dc_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第四条（节选）　气候资源的保护和开发利用应当遵循自然生态规律，坚持保护优先、统筹规划、科学利用、合理开发、趋利避害的原则。
多项原则分项复核
-/
def check_4ee527aa9bcb_4 : Rule :=
  ⟨"气候资源的保护和开发利用应当遵循自然生态规律，", "坚持", "保护优先", "统筹规划", ["科学利用", "合理开发", "趋利避害"]⟩
theorem rule_4ee527aa9bcb_4 (e : Evidence) :
    review check_4ee527aa9bcb_4 e = .met ↔ confirmed check_4ee527aa9bcb_4 e :=
  met_iff check_4ee527aa9bcb_4 e
example : tests check_4ee527aa9bcb_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第三条（节选）　法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，培育和践行社会主义核心价值观，遵循公开、公平、公正的原则，
多项原则分项复核
-/
def check_88ed7bdd31cf_3 : Rule :=
  ⟨"法律援助工作坚持中国共产党领导，坚持以人民为中心，尊重和保障人权，培育和践行社会主义核心价值观，", "遵循", "公开", "公平", ["公正"]⟩
theorem rule_88ed7bdd31cf_3 (e : Evidence) :
    review check_88ed7bdd31cf_3 e = .met ↔ confirmed check_88ed7bdd31cf_3 e :=
  met_iff check_88ed7bdd31cf_3 e
example : tests check_88ed7bdd31cf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836ee857672
原文节选
第三条（节选）　流动人口服务管理工作遵循以人为本、公平对待、便民高效、合理引导和居住地属地管理的原则。
多项原则分项复核
-/
def check_9b5ad3b45515_3 : Rule :=
  ⟨"流动人口服务管理工作", "遵循", "以人为本", "公平对待", ["便民高效", "合理引导和居住地属地管理"]⟩
theorem rule_9b5ad3b45515_3 (e : Evidence) :
    review check_9b5ad3b45515_3 e = .met ↔ confirmed check_9b5ad3b45515_3 e :=
  met_iff check_9b5ad3b45515_3 e
example : tests check_9b5ad3b45515_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第四条（节选）　澄江化石地的保护坚持保护优先、科学规划、统一管理、合理利用的原则。
多项原则分项复核
-/
def check_f3783eef4937_4 : Rule :=
  ⟨"澄江化石地的保护", "坚持", "保护优先", "科学规划", ["统一管理", "合理利用"]⟩
theorem rule_f3783eef4937_4 (e : Evidence) :
    review check_f3783eef4937_4 e = .met ↔ confirmed check_f3783eef4937_4 e :=
  met_iff check_f3783eef4937_4 e
example : tests check_f3783eef4937_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第三条（节选）　牛栏江流域保护和管理，遵循科学规划、保护优先、防治结合、综合利用的原则。
多项原则分项复核
-/
def check_2acda9c27ecf_3 : Rule :=
  ⟨"牛栏江流域保护和管理，", "遵循", "科学规划", "保护优先", ["防治结合", "综合利用"]⟩
theorem rule_2acda9c27ecf_3 (e : Evidence) :
    review check_2acda9c27ecf_3 e = .met ↔ confirmed check_2acda9c27ecf_3 e :=
  met_iff check_2acda9c27ecf_3 e
example : tests check_2acda9c27ecf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第三条（节选）　城市管理应当树立服务人民的理念，提倡和鼓励公众参与，坚持以人为本、科学规划、综合管理、社会监督的原则，
多项原则分项复核
-/
def check_b9e686adc1df_3 : Rule :=
  ⟨"城市管理应当树立服务人民的理念，提倡和鼓励公众参与，", "坚持", "以人为本", "科学规划", ["综合管理", "社会监督"]⟩
theorem rule_b9e686adc1df_3 (e : Evidence) :
    review check_b9e686adc1df_3 e = .met ↔ confirmed check_b9e686adc1df_3 e :=
  met_iff check_b9e686adc1df_3 e
example : tests check_b9e686adc1df_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第三条（节选）　艾滋病防治工作坚持预防为主、防治结合的方针，实施政府组织领导、部门各负其责、全社会共同参与的工作机制，坚持综合治理、突出重点、分类指导的原则。
多项原则分项复核
-/
def check_e18947a3f914_3 : Rule :=
  ⟨"艾滋病防治工作坚持预防为主、防治结合的方针，实施政府组织领导、部门各负其责、全社会共同参与的工作机制，", "坚持", "综合治理", "突出重点", ["分类指导"]⟩
theorem rule_e18947a3f914_3 (e : Evidence) :
    review check_e18947a3f914_3 e = .met ↔ confirmed check_e18947a3f914_3 e :=
  met_iff check_e18947a3f914_3 e
example : tests check_e18947a3f914_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第三条（节选）　野生植物保护遵循保护优先、积极发展、合理利用的原则。
多项原则分项复核
-/
def check_e51433ff7a1e_3 : Rule :=
  ⟨"野生植物保护", "遵循", "保护优先", "积极发展", ["合理利用"]⟩
theorem rule_e51433ff7a1e_3 (e : Evidence) :
    review check_e51433ff7a1e_3 e = .met ↔ confirmed check_e51433ff7a1e_3 e :=
  met_iff check_e51433ff7a1e_3 e
example : tests check_e51433ff7a1e_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第三条（节选）　预算审查监督坚持依法实施、公开透明、聚焦重点、注重实效的原则，
多项原则分项复核
-/
def check_e7cdf2e70fbc_3 : Rule :=
  ⟨"预算审查监督", "坚持", "依法实施", "公开透明", ["聚焦重点", "注重实效"]⟩
theorem rule_e7cdf2e70fbc_3 (e : Evidence) :
    review check_e7cdf2e70fbc_3 e = .met ↔ confirmed check_e7cdf2e70fbc_3 e :=
  met_iff check_e7cdf2e70fbc_3 e
example : tests check_e7cdf2e70fbc_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
