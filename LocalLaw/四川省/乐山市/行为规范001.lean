import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
-/
/- 原文节选　第七条　公民应当遵守法律法规、公序良俗和市民文明公约、村规民约、居民公约、业主公约以及相关文明行为规范，弘扬传统美德，加强社会公德、职业道德、家庭美德、个人品德建设，践行社会主义核心价值观，积极参与文明行为促进工作，自觉抵制不文明行为。 -/
def norm_c7e8ba34d264_7 : Norm := ⟨"公民", "遵守法律法规、公序良俗和市民文明公约、村规民约、居民公约、业主公约以及相关文明行为规范，弘扬传统美德，加强社会公德、职业道德、家庭美德、个人品德建设，践行社会主义核心价值观，积极参与文明行为促进工作，自觉抵制不文明行为", .require⟩
theorem cases_c7e8ba34d264_7 : Cases norm_c7e8ba34d264_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当树立国家观念，弘扬爱国主义精神，铸牢中华民族共同体意识，贯彻总体国家安全观，维护国家统一、安全、荣誉和利益，保守国家秘密，维护国旗、国徽、国歌的尊严，尊崇英烈，拥军优属。 -/
def norm_c7e8ba34d264_8 : Norm := ⟨"公民", "树立国家观念，弘扬爱国主义精神，铸牢中华民族共同体意识，贯彻总体国家安全观，维护国家统一、安全、荣誉和利益，保守国家秘密，维护国旗、国徽、国歌的尊严，尊崇英烈，拥军优属", .require⟩
theorem cases_c7e8ba34d264_8 : Cases norm_c7e8ba34d264_8 .aligned .opposed := obligation _ _

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
-/
/- 原文节选　第四条　市人民政府应当加强对乐山大佛保护管理工作的领导，建立由市长担任召集人的联席会议制度，统筹协调解决重大事项、重大问题。 -/
def norm_97f6520b1cbd_4 : Norm := ⟨"市人民政府", "加强对乐山大佛保护管理工作的领导，建立由市长担任召集人的联席会议制度，统筹协调解决重大事项、重大问题", .require⟩
theorem cases_97f6520b1cbd_4 : Cases norm_97f6520b1cbd_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民政府应当建立健全乐山大佛生态环境和资源保护责任制、领导干部自然资源资产离任审计、生态环境损害责任追究、文物保护绩效考核等制度，落实生态保护红线、环境质量底线、资源利用上线和环境准入负面清单的要求，系统保护乐山大佛的山、水、林、田、湖、草，统筹推进世界遗产的保护利用传承。 -/
def norm_97f6520b1cbd_5 : Norm := ⟨"市人民政府", "建立健全乐山大佛生态环境和资源保护责任制、领导干部自然资源资产离任审计、生态环境损害责任追究、文物保护绩效考核等制度，落实生态保护红线、环境质量底线、资源利用上线和环境准入负面清单的要求，系统保护乐山大佛的山、水、林、田、湖、草，统筹推进世界遗产的保护利用传承", .require⟩
theorem cases_97f6520b1cbd_5 : Cases norm_97f6520b1cbd_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　乐山大佛保护管理机构应当公示游览线路，标示游览区域，设置安全警示等标识，及时发布旅游安全警示信息，建立健全突发事件应急处置机制。 -/
def norm_97f6520b1cbd_30 : Norm := ⟨"乐山大佛保护管理机构", "公示游览线路，标示游览区域，设置安全警示等标识，及时发布旅游安全警示信息，建立健全突发事件应急处置机制", .require⟩
theorem cases_97f6520b1cbd_30 : Cases norm_97f6520b1cbd_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当根据本条例制定具体实施办法。 -/
def norm_97f6520b1cbd_41 : Norm := ⟨"市人民政府", "根据本条例制定具体实施办法", .require⟩
theorem cases_97f6520b1cbd_41 : Cases norm_97f6520b1cbd_41 .aligned .opposed := obligation _ _

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
-/
/- 原文节选　第二十五条　市人民政府应当根据本条例制定具体实施办法。 -/
def norm_c5a493458b75_25 : Norm := ⟨"市人民政府", "根据本条例制定具体实施办法", .require⟩
theorem cases_c5a493458b75_25 : Cases norm_c5a493458b75_25 .aligned .opposed := obligation _ _

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
-/
/- 原文节选　第八条　夹江县人民政府应当组织编制东风堰遗产保护利用规划，报市人民政府批准并公布实施。 -/
def norm_62cc8d957b21_8 : Norm := ⟨"夹江县人民政府", "组织编制东风堰遗产保护利用规划，报市人民政府批准并公布实施", .require⟩
theorem cases_62cc8d957b21_8 : Cases norm_62cc8d957b21_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　夹江县人民政府应当建立东风堰遗产保护专家咨询制度。 -/
def norm_62cc8d957b21_10 : Norm := ⟨"夹江县人民政府", "建立东风堰遗产保护专家咨询制度", .require⟩
theorem cases_62cc8d957b21_10 : Cases norm_62cc8d957b21_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　夹江县人民政府应当组织开展东风堰灌区生态环境保护和修复，加强水质监测，防治面源污染，建设完善城乡生活垃圾、污水收集、转运和集中处理设施，推进渠道、河道沿线环境整治。 -/
def norm_62cc8d957b21_14 : Norm := ⟨"夹江县人民政府", "组织开展东风堰灌区生态环境保护和修复，加强水质监测，防治面源污染，建设完善城乡生活垃圾、污水收集、转运和集中处理设施，推进渠道、河道沿线环境整治", .require⟩
theorem cases_62cc8d957b21_14 : Cases norm_62cc8d957b21_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　东风堰遗产保护管理机构应当建立东风堰遗产保护数字化监测预警系统，对东风堰遗产保护利用规划实施情况和东风堰遗产安全状况进行监测，定期排查安全隐患、编制监测评估报告。 -/
def norm_62cc8d957b21_15 : Norm := ⟨"东风堰遗产保护管理机构", "建立东风堰遗产保护数字化监测预警系统，对东风堰遗产保护利用规划实施情况和东风堰遗产安全状况进行监测，定期排查安全隐患、编制监测评估报告", .require⟩
theorem cases_62cc8d957b21_15 : Cases norm_62cc8d957b21_15 .aligned .opposed := obligation _ _

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
-/
/- 原文节选　第十三条　市中区人民政府应当根据绿心保护规划要求对绿心范围内的居民、企业、养殖场等依法实施搬迁。 -/
def norm_d878293bde03_13 : Norm := ⟨"市中区人民政府", "根据绿心保护规划要求对绿心范围内的居民、企业、养殖场等依法实施搬迁", .require⟩
theorem cases_d878293bde03_13 : Cases norm_d878293bde03_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　水行政主管部门应当会同绿心管理机构对绿心范围内的水域、水工程采取生态护岸、防治水土流失、合理配置水资源等综合措施，改善水域水质。 -/
def norm_d878293bde03_17 : Norm := ⟨"水行政主管部门", "会同绿心管理机构对绿心范围内的水域、水工程采取生态护岸、防治水土流失、合理配置水资源等综合措施，改善水域水质", .require⟩
theorem cases_d878293bde03_17 : Cases norm_d878293bde03_17 .aligned .opposed := obligation _ _

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
-/
/- 原文节选　第四条　市人民政府应当加强对主城区规划建设管理工作的领导，统筹协调主城区规划建设管理工作中的重大事项，并将相关工作经费纳入同级预算。 -/
def norm_df4e2491fc71_4 : Norm := ⟨"市人民政府", "加强对主城区规划建设管理工作的领导，统筹协调主城区规划建设管理工作中的重大事项，并将相关工作经费纳入同级预算", .require⟩
theorem cases_df4e2491fc71_4 : Cases norm_df4e2491fc71_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府自然资源和规划主管部门应当对绿心、三江岸线、乐山大佛世界遗产地、嘉州古城、历史文化街区、重要商业街区等重点地区开展城市设计，提出建筑高度、体量、风格、色彩、屋顶、天际线等控制要求。 -/
def norm_df4e2491fc71_13 : Norm := ⟨"市人民政府自然资源和规划主管部门", "对绿心、三江岸线、乐山大佛世界遗产地、嘉州古城、历史文化街区、重要商业街区等重点地区开展城市设计，提出建筑高度、体量、风格、色彩、屋顶、天际线等控制要求", .require⟩
theorem cases_df4e2491fc71_13 : Cases norm_df4e2491fc71_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府住房城乡建设主管部门应当会同自然资源和规划等主管部门，依据国土空间总体规划和城市体检评估结果，编制城市更新专项规划，加强指导和监督检查。 -/
def norm_df4e2491fc71_19 : Norm := ⟨"市人民政府住房城乡建设主管部门", "会同自然资源和规划等主管部门，依据国土空间总体规划和城市体检评估结果，编制城市更新专项规划，加强指导和监督检查", .require⟩
theorem cases_df4e2491fc71_19 : Cases norm_df4e2491fc71_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府自然资源和规划主管部门应当会同住房城乡建设、公安、交通运输等主管部门编制主城区缓堵保畅专项规划并制定实施计划。 -/
def norm_df4e2491fc71_20 : Norm := ⟨"市人民政府自然资源和规划主管部门", "会同住房城乡建设、公安、交通运输等主管部门编制主城区缓堵保畅专项规划并制定实施计划", .require⟩
theorem cases_df4e2491fc71_20 : Cases norm_df4e2491fc71_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府住房城乡建设主管部门应当会同自然资源和规划、经济和信息化、交通运输、水行政等主管部门编制城市地下管线综合规划，定期开展地下管线普查，依托数字化城市管理系统建立地下管线综合管理信息系统。 -/
def norm_df4e2491fc71_21 : Norm := ⟨"市人民政府住房城乡建设主管部门", "会同自然资源和规划、经济和信息化、交通运输、水行政等主管部门编制城市地下管线综合规划，定期开展地下管线普查，依托数字化城市管理系统建立地下管线综合管理信息系统", .require⟩
theorem cases_df4e2491fc71_21 : Cases norm_df4e2491fc71_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当组织自然资源和规划、住房城乡建设主管部门统筹开展城市体检评估工作，对主城区城市发展阶段特征、规划实施效果、城市建设情况定期进行分析和评价。 -/
def norm_df4e2491fc71_23 : Norm := ⟨"市人民政府", "组织自然资源和规划、住房城乡建设主管部门统筹开展城市体检评估工作，对主城区城市发展阶段特征、规划实施效果、城市建设情况定期进行分析和评价", .require⟩
theorem cases_df4e2491fc71_23 : Cases norm_df4e2491fc71_23 .aligned .opposed := obligation _ _

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_30daabc5cd8f_4 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_30daabc5cd8f_4 : Cases norm_30daabc5cd8f_4 .aligned .opposed := obligation _ _

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
-/
/- 原文节选　第二十八条　排放油烟的餐饮服务经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，确保达标排放。 -/
def norm_2aaf9b5d74ea_28 : Norm := ⟨"排放油烟的餐饮服务经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，确保达标排放", .require⟩
theorem cases_2aaf9b5d74ea_28 : Cases norm_2aaf9b5d74ea_28 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民政府应当根据本条例制定具体实施办法。 -/
def norm_2aaf9b5d74ea_52 : Norm := ⟨"市人民政府", "根据本条例制定具体实施办法", .require⟩
theorem cases_2aaf9b5d74ea_52 : Cases norm_2aaf9b5d74ea_52 .aligned .opposed := obligation _ _

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当履行扬尘污染防治义务，采取有效措施，防止、减少扬尘污染，对所造成的损害依法承担责任。 -/
def norm_cedce146adaa_6 : Norm := ⟨"企业事业单位和其他生产经营者", "履行扬尘污染防治义务，采取有效措施，防止、减少扬尘污染，对所造成的损害依法承担责任", .require⟩
theorem cases_cedce146adaa_6 : Cases norm_cedce146adaa_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　工程建设单位应当将防治扬尘污染的费用列入工程造价，并在施工、监理等合同中明确施工单位扬尘污染防治责任。 -/
def norm_cedce146adaa_9 : Norm := ⟨"工程建设单位", "将防治扬尘污染的费用列入工程造价，并在施工、监理等合同中明确施工单位扬尘污染防治责任", .require⟩
theorem cases_cedce146adaa_9 : Cases norm_cedce146adaa_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　矿山开采企业应当加强精细化管理，采取集中收集处理和密闭、围挡、遮盖、清扫、洒水等措施防治扬尘污染。 -/
def norm_cedce146adaa_16 : Norm := ⟨"矿山开采企业", "加强精细化管理，采取集中收集处理和密闭、围挡、遮盖、清扫、洒水等措施防治扬尘污染", .require⟩
theorem cases_cedce146adaa_16 : Cases norm_cedce146adaa_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生态环境主管部门和其他负有扬尘污染防治监督管理职责的行政机关应当建立健全扬尘污染防治监督检查制度，通过现场检查、在线监测、视频监控等方式，及时发现并查处违法行为，做到严格规范公正文明执法。 -/
def norm_cedce146adaa_21 : Norm := ⟨"生态环境主管部门和其他负有扬尘污染防治监督管理职责的行政机关", "建立健全扬尘污染防治监督检查制度，通过现场检查、在线监测、视频监控等方式，及时发现并查处违法行为，做到严格规范公正文明执法", .require⟩
theorem cases_cedce146adaa_21 : Cases norm_cedce146adaa_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生态环境主管部门应当会同有关部门将扬尘污染防治纳入企业环境信用评价体系，建立守信联合激励和失信联合惩戒机制。 -/
def norm_cedce146adaa_22 : Norm := ⟨"生态环境主管部门", "会同有关部门将扬尘污染防治纳入企业环境信用评价体系，建立守信联合激励和失信联合惩戒机制", .require⟩
theorem cases_cedce146adaa_22 : Cases norm_cedce146adaa_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当根据本条例制定具体实施办法。 -/
def norm_cedce146adaa_36 : Norm := ⟨"市人民政府", "根据本条例制定具体实施办法", .require⟩
theorem cases_cedce146adaa_36 : Cases norm_cedce146adaa_36 .aligned .opposed := obligation _ _

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
-/
/- 原文节选　第十二条　市人民政府应当制定海绵城市建设指标豁免清单管理办法。 -/
def norm_0388459e1c40_12 : Norm := ⟨"市人民政府", "制定海绵城市建设指标豁免清单管理办法", .require⟩
theorem cases_0388459e1c40_12 : Cases norm_0388459e1c40_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当在项目建议书、可行性研究报告和设计招标文件等中明确海绵城市建设要求和内容。 -/
def norm_0388459e1c40_13 : Norm := ⟨"建设单位", "在项目建议书、可行性研究报告和设计招标文件等中明确海绵城市建设要求和内容", .require⟩
theorem cases_0388459e1c40_13 : Cases norm_0388459e1c40_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府住房城乡建设主管部门应当会同有关部门建设海绵城市信息化平台，实现海绵城市监测数据的融合运用，提升海绵城市建设管理的智慧化和信息化水平。 -/
def norm_0388459e1c40_20 : Norm := ⟨"市人民政府住房城乡建设主管部门", "会同有关部门建设海绵城市信息化平台，实现海绵城市监测数据的融合运用，提升海绵城市建设管理的智慧化和信息化水平", .require⟩
theorem cases_0388459e1c40_20 : Cases norm_0388459e1c40_20 .aligned .opposed := obligation _ _

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
-/
/- 原文节选　第十五条　县级人民政府应当对畜禽、水产养殖污染问题突出的区域，加强污染物溯源分析和对水质、土壤等监测，提出控制污染物排放、改善水质的具体措施。 -/
def norm_5e7772b01814_15 : Norm := ⟨"县级人民政府", "对畜禽、水产养殖污染问题突出的区域，加强污染物溯源分析和对水质、土壤等监测，提出控制污染物排放、改善水质的具体措施", .require⟩
theorem cases_5e7772b01814_15 : Cases norm_5e7772b01814_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府应当结合本地实际，推广绿色、生态、清洁的畜禽、水产养殖废弃物综合利用和无害化处理技术、模式，建立和完善畜禽、水产养殖废弃物综合利用和无害化处理的社会服务体系。 -/
def norm_5e7772b01814_16 : Norm := ⟨"县级人民政府", "结合本地实际，推广绿色、生态、清洁的畜禽、水产养殖废弃物综合利用和无害化处理技术、模式，建立和完善畜禽、水产养殖废弃物综合利用和无害化处理的社会服务体系", .require⟩
theorem cases_5e7772b01814_16 : Cases norm_5e7772b01814_16 .aligned .opposed := obligation _ _

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
-/
/- 原文节选　第四条　乐山市人民政府应当加强对峨眉山保护管理工作的领导，建立由市长担任召集人的联席会议制度，统筹协调解决重大事项、重大问题。 -/
def norm_6ddf28d3f5e0_4 : Norm := ⟨"乐山市人民政府", "加强对峨眉山保护管理工作的领导，建立由市长担任召集人的联席会议制度，统筹协调解决重大事项、重大问题", .require⟩
theorem cases_6ddf28d3f5e0_4 : Cases norm_6ddf28d3f5e0_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　乐山市人民政府应当建立健全峨眉山生态环境和资源保护责任制、领导干部自然资源资产离任审计、生态环境损害责任追究、文物保护绩效考核等制度，落实生态保护红线、环境质量底线、资源利用上线和环境准入负面清单的要求，系统保护峨眉山的山、水、林、田、湖、草，统筹推进世界遗产的保护利用传承。 -/
def norm_6ddf28d3f5e0_5 : Norm := ⟨"乐山市人民政府", "建立健全峨眉山生态环境和资源保护责任制、领导干部自然资源资产离任审计、生态环境损害责任追究、文物保护绩效考核等制度，落实生态保护红线、环境质量底线、资源利用上线和环境准入负面清单的要求，系统保护峨眉山的山、水、林、田、湖、草，统筹推进世界遗产的保护利用传承", .require⟩
theorem cases_6ddf28d3f5e0_5 : Cases norm_6ddf28d3f5e0_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　峨眉山保护管理机构应当会同有关部门从规划管控、生态修复等方面采取有效措施，保护峨眉山景观资源，保持峨眉山雄、秀、神、奇的独有特性。 -/
def norm_6ddf28d3f5e0_13 : Norm := ⟨"峨眉山保护管理机构", "会同有关部门从规划管控、生态修复等方面采取有效措施，保护峨眉山景观资源，保持峨眉山雄、秀、神、奇的独有特性", .require⟩
theorem cases_6ddf28d3f5e0_13 : Cases norm_6ddf28d3f5e0_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　峨眉山保护管理机构应当会同有关部门对峨眉山旅游安全风险进行监测评估，及时发布旅游安全警示信息。 -/
def norm_6ddf28d3f5e0_36 : Norm := ⟨"峨眉山保护管理机构", "会同有关部门对峨眉山旅游安全风险进行监测评估，及时发布旅游安全警示信息", .require⟩
theorem cases_6ddf28d3f5e0_36 : Cases norm_6ddf28d3f5e0_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　乐山市人民政府应当组织峨眉山市人民政府、峨眉山保护管理机构和应急管理等有关部门编制突发事件专项应急预案。 -/
def norm_6ddf28d3f5e0_37 : Norm := ⟨"乐山市人民政府", "组织峨眉山市人民政府、峨眉山保护管理机构和应急管理等有关部门编制突发事件专项应急预案", .require⟩
theorem cases_6ddf28d3f5e0_37 : Cases norm_6ddf28d3f5e0_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　乐山市人民政府应当根据本条例制定具体实施办法。 -/
def norm_6ddf28d3f5e0_48 : Norm := ⟨"乐山市人民政府", "根据本条例制定具体实施办法", .require⟩
theorem cases_6ddf28d3f5e0_48 : Cases norm_6ddf28d3f5e0_48 .aligned .opposed := obligation _ _

end LocalLaw.Duty
