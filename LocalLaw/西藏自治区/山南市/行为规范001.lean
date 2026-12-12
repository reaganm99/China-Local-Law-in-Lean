import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
-/
/- 原文节选　第四条　县级以上人民政府应当将农牧区人居环境治理工作纳入国民经济和社会发展规划，建立农牧区人居环境治理多元投入机制，加大对农牧区人居环境治理的财政投入。 -/
def norm_f82f8e034892_4 : Norm := ⟨"县级以上人民政府", "将农牧区人居环境治理工作纳入国民经济和社会发展规划，建立农牧区人居环境治理多元投入机制，加大对农牧区人居环境治理的财政投入", .require⟩
theorem cases_f82f8e034892_4 : Cases norm_f82f8e034892_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强农牧区户用卫生厕所改造工作，提高改厕质量，引导农牧民正确使用和管护，提高农牧区户用卫生厕所普及率。 -/
def norm_f82f8e034892_12 : Norm := ⟨"各级人民政府", "加强农牧区户用卫生厕所改造工作，提高改厕质量，引导农牧民正确使用和管护，提高农牧区户用卫生厕所普及率", .require⟩
theorem cases_f82f8e034892_12 : Cases norm_f82f8e034892_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当加强农牧区生活垃圾污染环境的防治，推行户分类、村收集、乡转运、县处理的模式及机制，鼓励农牧区生活垃圾源头减量、分类处置、可再生资源回收利用。 -/
def norm_f82f8e034892_16 : Norm := ⟨"各级人民政府", "加强农牧区生活垃圾污染环境的防治，推行户分类、村收集、乡转运、县处理的模式及机制，鼓励农牧区生活垃圾源头减量、分类处置、可再生资源回收利用", .require⟩
theorem cases_f82f8e034892_16 : Cases norm_f82f8e034892_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当组织开展新时代文明实践活动，加强农牧区精神文明建设，推进移风易俗，树立农牧民新风貌，引导农牧民形成共建共享美丽人居环境的文明乡风。 -/
def norm_f82f8e034892_18 : Norm := ⟨"各级人民政府", "组织开展新时代文明实践活动，加强农牧区精神文明建设，推进移风易俗，树立农牧民新风貌，引导农牧民形成共建共享美丽人居环境的文明乡风", .require⟩
theorem cases_f82f8e034892_18 : Cases norm_f82f8e034892_18 .aligned .opposed := obligation _ _

/- 《山南市发挥村规民约和居民公约基层治理作用若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8ce74881fcf
-/
/- 原文节选　第五条　各级人民政府应当将指导规范村规民约、居民公约工作作为加强基层社会治理的重要内容，加强组织领导，研究解决有关问题，推动工作落实。 -/
def norm_0841deab69d1_5 : Norm := ⟨"各级人民政府", "将指导规范村规民约、居民公约工作作为加强基层社会治理的重要内容，加强组织领导，研究解决有关问题，推动工作落实", .require⟩
theorem cases_0841deab69d1_5 : Cases norm_0841deab69d1_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　村（居）民委员会应当及时以会议、广播、张榜、印发、微信、短信等方式公布村规民约、居民公约，开展经常性宣传教育。 -/
def norm_0841deab69d1_8 : Norm := ⟨"村（居）民委员会", "及时以会议、广播、张榜、印发、微信、短信等方式公布村规民约、居民公约，开展经常性宣传教育", .require⟩
theorem cases_0841deab69d1_8 : Cases norm_0841deab69d1_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　村（居）务监督委员会应当监督村规民约、居民公约执行情况，定期向村（居）民会议或者村（居）民代表会议报告，提出奖惩等工作建议。 -/
def norm_0841deab69d1_9 : Norm := ⟨"村（居）务监督委员会", "监督村规民约、居民公约执行情况，定期向村（居）民会议或者村（居）民代表会议报告，提出奖惩等工作建议", .require⟩
theorem cases_0841deab69d1_9 : Cases norm_0841deab69d1_9 .aligned .opposed := obligation _ _

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
-/
/- 原文节选　第十一条　各级人民政府应当强化源头治理和系统治理，加强网格化管理，深化双联户工作，建设平安和谐社区。 -/
def norm_22bdd2e2cd33_11 : Norm := ⟨"各级人民政府", "强化源头治理和系统治理，加强网格化管理，深化双联户工作，建设平安和谐社区", .require⟩
theorem cases_22bdd2e2cd33_11 : Cases norm_22bdd2e2cd33_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县（区）人民政府应当编制乡村人居环境治理规划和方案。 -/
def norm_22bdd2e2cd33_18 : Norm := ⟨"县（区）人民政府", "编制乡村人居环境治理规划和方案", .require⟩
theorem cases_22bdd2e2cd33_18 : Cases norm_22bdd2e2cd33_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县（区）人民政府有关部门应当根据经济条件、地理位置等实际情况，确定乡村生活垃圾收集、转运、处置模式，推进乡村生活垃圾就地分类减量和可再生资源回收利用。 -/
def norm_22bdd2e2cd33_20 : Norm := ⟨"县（区）人民政府有关部门", "根据经济条件、地理位置等实际情况，确定乡村生活垃圾收集、转运、处置模式，推进乡村生活垃圾就地分类减量和可再生资源回收利用", .require⟩
theorem cases_22bdd2e2cd33_20 : Cases norm_22bdd2e2cd33_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县（区）人民政府应当推进乡村厕所改造工作，制定年度工作计划，并组织实施。 -/
def norm_22bdd2e2cd33_21 : Norm := ⟨"县（区）人民政府", "推进乡村厕所改造工作，制定年度工作计划，并组织实施", .require⟩
theorem cases_22bdd2e2cd33_21 : Cases norm_22bdd2e2cd33_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　村（居）民委员会应当组织村（居）民开展清洁整治和公益卫生活动，保持乡村的清洁卫生。 -/
def norm_22bdd2e2cd33_22 : Norm := ⟨"村（居）民委员会", "组织村（居）民开展清洁整治和公益卫生活动，保持乡村的清洁卫生", .require⟩
theorem cases_22bdd2e2cd33_22 : Cases norm_22bdd2e2cd33_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县（区）人民政府应当统筹城市生活服务网点建设改造，完善网点布局，着力引导社会力量发展托幼、养老等服务。 -/
def norm_22bdd2e2cd33_26 : Norm := ⟨"县（区）人民政府", "统筹城市生活服务网点建设改造，完善网点布局，着力引导社会力量发展托幼、养老等服务", .require⟩
theorem cases_22bdd2e2cd33_26 : Cases norm_22bdd2e2cd33_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当加强统筹规划，细化政策措施，加强财力物力保障，制定社区治理权责清单，并实行动态调整。 -/
def norm_22bdd2e2cd33_28 : Norm := ⟨"市人民政府", "加强统筹规划，细化政策措施，加强财力物力保障，制定社区治理权责清单，并实行动态调整", .require⟩
theorem cases_22bdd2e2cd33_28 : Cases norm_22bdd2e2cd33_28 .aligned .opposed := obligation _ _

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
-/
/- 原文节选　第二十五条　林业和草原主管部门应当依法做好种苗产地检疫、调运检疫和复检工作。 -/
def norm_97f37fe3d4c7_25 : Norm := ⟨"林业和草原主管部门", "依法做好种苗产地检疫、调运检疫和复检工作", .require⟩
theorem cases_97f37fe3d4c7_25 : Cases norm_97f37fe3d4c7_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　林业和草原主管部门应当根据绿化造林规划，鼓励和支持苗木产业发展，培育乡土树草花种，选育引进适应本地区自然条件、对人体无害的植物品种，建立良种苗木和草种生产基地，满足绿化需要。 -/
def norm_97f37fe3d4c7_34 : Norm := ⟨"林业和草原主管部门", "根据绿化造林规划，鼓励和支持苗木产业发展，培育乡土树草花种，选育引进适应本地区自然条件、对人体无害的植物品种，建立良种苗木和草种生产基地，满足绿化需要", .require⟩
theorem cases_97f37fe3d4c7_34 : Cases norm_97f37fe3d4c7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　水行政主管部门应当合理配置和开发水资源，提高水资源利用率，保障绿化用水，推广、利用节水技术，建设配套水源工程和小型蓄水节水设施。 -/
def norm_97f37fe3d4c7_36 : Norm := ⟨"水行政主管部门", "合理配置和开发水资源，提高水资源利用率，保障绿化用水，推广、利用节水技术，建设配套水源工程和小型蓄水节水设施", .require⟩
theorem cases_97f37fe3d4c7_36 : Cases norm_97f37fe3d4c7_36 .aligned .opposed := obligation _ _

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
-/
/- 原文节选　第七条　各级人民政府及有关部门应当加强宣传教育，增强公众社会公德意识，提高公众文明素质，营造人人参与城市管理、人人维护城市形象的社会氛围。 -/
def norm_45e070625b82_7 : Norm := ⟨"各级人民政府及有关部门", "加强宣传教育，增强公众社会公德意识，提高公众文明素质，营造人人参与城市管理、人人维护城市形象的社会氛围", .require⟩
theorem cases_45e070625b82_7 : Cases norm_45e070625b82_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得擅自占用城市道路及其他公共场所摆摊设点、流动经营。 -/
def norm_45e070625b82_18 : Norm := ⟨"任何单位和个人", "擅自占用城市道路及其他公共场所摆摊设点、流动经营", .forbid⟩
theorem cases_45e070625b82_18 : Cases norm_45e070625b82_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　任何单位和个人不得在公共场所拴养、遗弃、放养犬只等宠物。 -/
def norm_45e070625b82_24 : Norm := ⟨"任何单位和个人", "在公共场所拴养、遗弃、放养犬只等宠物", .forbid⟩
theorem cases_45e070625b82_24 : Cases norm_45e070625b82_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　工程施工单位应当编制建筑垃圾处置方案，采取污染防治措施，并报城市管理主管部门备案。 -/
def norm_45e070625b82_31 : Norm := ⟨"工程施工单位", "编制建筑垃圾处置方案，采取污染防治措施，并报城市管理主管部门备案", .require⟩
theorem cases_45e070625b82_31 : Cases norm_45e070625b82_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　排放油烟的餐饮服务业经营者应当安装与其经营规模相匹配的油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_45e070625b82_32 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装与其经营规模相匹配的油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_45e070625b82_32 : Cases norm_45e070625b82_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城市管理主管部门应当向社会公布投诉、举报电话及其他监督方式，及时受理和依法处理投诉、举报事项，并对投诉人、举报人信息予以保密。 -/
def norm_45e070625b82_43 : Norm := ⟨"城市管理主管部门", "向社会公布投诉、举报电话及其他监督方式，及时受理和依法处理投诉、举报事项，并对投诉人、举报人信息予以保密", .require⟩
theorem cases_45e070625b82_43 : Cases norm_45e070625b82_43 .aligned .opposed := obligation _ _

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
-/
/- 原文节选　第十五条　县级以上人民政府应当将涉及河湖管理和保护的相关部门列为河长制湖长制责任单位，并明确责任单位工作职责。 -/
def norm_cff69a0b8181_15 : Norm := ⟨"县级以上人民政府", "将涉及河湖管理和保护的相关部门列为河长制湖长制责任单位，并明确责任单位工作职责", .require⟩
theorem cases_cff69a0b8181_15 : Cases norm_cff69a0b8181_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上河长制湖长制工作机构应当建立河长制湖长制管理信息系统，实行河湖管理和保护信息共享，为河（湖）长实时提供信息。 -/
def norm_cff69a0b8181_17 : Norm := ⟨"县级以上河长制湖长制工作机构", "建立河长制湖长制管理信息系统，实行河湖管理和保护信息共享，为河（湖）长实时提供信息", .require⟩
theorem cases_cff69a0b8181_17 : Cases norm_cff69a0b8181_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上河长制湖长制工作机构应当向社会公布本级总河（湖）长、河（湖）长名单。 -/
def norm_cff69a0b8181_18 : Norm := ⟨"县级以上河长制湖长制工作机构", "向社会公布本级总河（湖）长、河（湖）长名单", .require⟩
theorem cases_cff69a0b8181_18 : Cases norm_cff69a0b8181_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上河长制湖长制工作机构应当对河长制湖长制工作责任单位和下级人民政府河长制湖长制工作贯彻实施情况、任务实施情况、整改落实情况等进行督查督办。 -/
def norm_cff69a0b8181_19 : Norm := ⟨"县级以上河长制湖长制工作机构", "对河长制湖长制工作责任单位和下级人民政府河长制湖长制工作贯彻实施情况、任务实施情况、整改落实情况等进行督查督办", .require⟩
theorem cases_cff69a0b8181_19 : Cases norm_cff69a0b8181_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上河长制湖长制工作机构应当根据工作需要，对河长制湖长制责任单位和下级人民政府河长制湖长制工作落实情况、重点任务推进落实情况、重点督办事项处理情况、危害河湖保护管理的重大突发性应急事件处置情况、河湖保护管理突出问题情况等进行通报。 -/
def norm_cff69a0b8181_20 : Norm := ⟨"县级以上河长制湖长制工作机构", "根据工作需要，对河长制湖长制责任单位和下级人民政府河长制湖长制工作落实情况、重点任务推进落实情况、重点督办事项处理情况、危害河湖保护管理的重大突发性应急事件处置情况、河湖保护管理突出问题情况等进行通报", .require⟩
theorem cases_cff69a0b8181_20 : Cases norm_cff69a0b8181_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上河长制湖长制工作机构应当每年组织相关责任单位对下级人民政府河长制湖长制工作开展情况进行考核，将考核结果以本级人民政府名义进行通报。 -/
def norm_cff69a0b8181_21 : Norm := ⟨"县级以上河长制湖长制工作机构", "每年组织相关责任单位对下级人民政府河长制湖长制工作开展情况进行考核，将考核结果以本级人民政府名义进行通报", .require⟩
theorem cases_cff69a0b8181_21 : Cases norm_cff69a0b8181_21 .aligned .opposed := obligation _ _

/- 《山南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fb7f0203652
-/
/- 原文节选　第十条　公民应当牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，旗帜鲜明反对分裂，争做神圣国土守护者、幸福家园建设者，维护祖国统一、民族团结和边境稳定。 -/
def norm_7e072be06668_10 : Norm := ⟨"公民", "牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，旗帜鲜明反对分裂，争做神圣国土守护者、幸福家园建设者，维护祖国统一、民族团结和边境稳定", .require⟩
theorem cases_7e072be06668_10 : Cases norm_7e072be06668_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公民应当践行社会主义核心价值观，遵守社会公德，坚守职业道德，培育家庭美德，树立良好个人品德，继承和弘扬“老西藏精神”“两路精神”。 -/
def norm_7e072be06668_11 : Norm := ⟨"公民", "践行社会主义核心价值观，遵守社会公德，坚守职业道德，培育家庭美德，树立良好个人品德，继承和弘扬“老西藏精神”“两路精神”", .require⟩
theorem cases_7e072be06668_11 : Cases norm_7e072be06668_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　教育行政部门和学校应当将文明行为培养纳入教育教学，将文明行为各项要求列入校纪、校规，加强师德师风建设，组织学生开展文明行为教育和实践活动，防止校园欺凌。 -/
def norm_7e072be06668_23 : Norm := ⟨"教育行政部门和学校", "将文明行为培养纳入教育教学，将文明行为各项要求列入校纪、校规，加强师德师风建设，组织学生开展文明行为教育和实践活动，防止校园欺凌", .require⟩
theorem cases_7e072be06668_23 : Cases norm_7e072be06668_23 .aligned .opposed := obligation _ _

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
-/
/- 原文节选　第三十二条　县级以上自然资源主管部门应当建立完善本行政区域内的矿山地质环境监测工作体系，加强对砂石料采矿权人履行矿山地质环境保护与土地复垦方案要求的情况进行监督检查。 -/
def norm_ad216f7c397d_32 : Norm := ⟨"县级以上自然资源主管部门", "建立完善本行政区域内的矿山地质环境监测工作体系，加强对砂石料采矿权人履行矿山地质环境保护与土地复垦方案要求的情况进行监督检查", .require⟩
theorem cases_ad216f7c397d_32 : Cases norm_ad216f7c397d_32 .aligned .opposed := obligation _ _

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当发挥在立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_c9885e79679d_6 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_c9885e79679d_6 : Cases norm_c9885e79679d_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　常务委员会应当制定本届人民代表大会及其常务委员会的立法规划和年度立法计划，统筹安排地方立法工作。 -/
def norm_c9885e79679d_7 : Norm := ⟨"常务委员会", "制定本届人民代表大会及其常务委员会的立法规划和年度立法计划，统筹安排地方立法工作", .require⟩
theorem cases_c9885e79679d_7 : Cases norm_c9885e79679d_7 .aligned .opposed := obligation _ _

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
-/
/- 原文节选　第八条　市人民政府应当统一编制羊卓雍错水域及岸线保护规划，实行岸线分区管理，强化岸线用途管制，采取有效措施，保持羊卓雍错岸线自然形态。 -/
def norm_0a781e34c219_8 : Norm := ⟨"市人民政府", "统一编制羊卓雍错水域及岸线保护规划，实行岸线分区管理，强化岸线用途管制，采取有效措施，保持羊卓雍错岸线自然形态", .require⟩
theorem cases_0a781e34c219_8 : Cases norm_0a781e34c219_8 .aligned .opposed := obligation _ _

/- 《山南市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878833953903c3
-/
/- 原文节选　第十三条　市人民政府生态环境主管部门应当科学布局水质监测断面，加强水质监测，监测信息及时向市人民政府报告。 -/
def norm_c45053ce1cc2_13 : Norm := ⟨"市人民政府生态环境主管部门", "科学布局水质监测断面，加强水质监测，监测信息及时向市人民政府报告", .require⟩
theorem cases_c45053ce1cc2_13 : Cases norm_c45053ce1cc2_13 .aligned .opposed := obligation _ _

/- 《山南市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8c5b2c31ddb
-/
/- 原文节选　第二十一条　生态环境主管部门应当开展饮用水水源地保护区和保护范围内环境安全隐患排查，加强执法监管和风险防范。 -/
def norm_aa2f5b14d9e3_21 : Norm := ⟨"生态环境主管部门", "开展饮用水水源地保护区和保护范围内环境安全隐患排查，加强执法监管和风险防范", .require⟩
theorem cases_aa2f5b14d9e3_21 : Cases norm_aa2f5b14d9e3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　水行政主管部门应当加强饮用水水源保护区和保护范围内饮用水资源利用、节约和保护工作，加大对农村饮用水工程建设的监督管理。 -/
def norm_aa2f5b14d9e3_22 : Norm := ⟨"水行政主管部门", "加强饮用水水源保护区和保护范围内饮用水资源利用、节约和保护工作，加大对农村饮用水工程建设的监督管理", .require⟩
theorem cases_aa2f5b14d9e3_22 : Cases norm_aa2f5b14d9e3_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农业农村主管部门应当加强饮用水水源保护区和保护范围内农药、化肥、农膜、畜禽粪便及其他农业废弃物使用、处置的监督管理。 -/
def norm_aa2f5b14d9e3_23 : Norm := ⟨"农业农村主管部门", "加强饮用水水源保护区和保护范围内农药、化肥、农膜、畜禽粪便及其他农业废弃物使用、处置的监督管理", .require⟩
theorem cases_aa2f5b14d9e3_23 : Cases norm_aa2f5b14d9e3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　林业和草原主管部门应当加强饮用水水源保护区和保护范围内湿地、林地、草原资源保护和监督管理。 -/
def norm_aa2f5b14d9e3_24 : Norm := ⟨"林业和草原主管部门", "加强饮用水水源保护区和保护范围内湿地、林地、草原资源保护和监督管理", .require⟩
theorem cases_aa2f5b14d9e3_24 : Cases norm_aa2f5b14d9e3_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　卫生健康主管部门应当加强饮用水水源卫生监督管理工作。 -/
def norm_aa2f5b14d9e3_25 : Norm := ⟨"卫生健康主管部门", "加强饮用水水源卫生监督管理工作", .require⟩
theorem cases_aa2f5b14d9e3_25 : Cases norm_aa2f5b14d9e3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　自然资源主管部门应当严格控制饮用水水源保护区和保护范围内建设用地，对地质环境状况进行监督管理。 -/
def norm_aa2f5b14d9e3_26 : Norm := ⟨"自然资源主管部门", "严格控制饮用水水源保护区和保护范围内建设用地，对地质环境状况进行监督管理", .require⟩
theorem cases_aa2f5b14d9e3_26 : Cases norm_aa2f5b14d9e3_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
