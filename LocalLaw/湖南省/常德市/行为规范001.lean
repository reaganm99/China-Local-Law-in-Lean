import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《常德市促进合成生物制造产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855c3201998f9ab966142f
-/
/- 原文节选　第三条　市人民政府应当制定合成生物制造产业发展规划，推动合成生物制造产业市场化、差异化、特色化发展。 -/
def norm_3db92d1e9ae2_3 : Norm := ⟨"市人民政府", "制定合成生物制造产业发展规划，推动合成生物制造产业市场化、差异化、特色化发展", .require⟩
theorem cases_3db92d1e9ae2_3 : Cases norm_3db92d1e9ae2_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民政府应当组建科技创新决策咨询委员会等产业高端智库。 -/
def norm_3db92d1e9ae2_5 : Norm := ⟨"市人民政府", "组建科技创新决策咨询委员会等产业高端智库", .require⟩
theorem cases_3db92d1e9ae2_5 : Cases norm_3db92d1e9ae2_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当适时举办合成生物制造产业发展大会，申请承办国家级、省级合成生物制造领域创新创业大赛等赛会，组织开展合成生物制造产业科学普及、公益宣传、学术交流、产品展览等活动。 -/
def norm_3db92d1e9ae2_10 : Norm := ⟨"市人民政府", "适时举办合成生物制造产业发展大会，申请承办国家级、省级合成生物制造领域创新创业大赛等赛会，组织开展合成生物制造产业科学普及、公益宣传、学术交流、产品展览等活动", .require⟩
theorem cases_3db92d1e9ae2_10 : Cases norm_3db92d1e9ae2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当设立合成生物制造产业投资基金和政府专项资金，积极协调各类基金重点支持产业集聚发展、关键技术创新、企业主体引进培育、科技成果转化落地。 -/
def norm_3db92d1e9ae2_12 : Norm := ⟨"市人民政府", "设立合成生物制造产业投资基金和政府专项资金，积极协调各类基金重点支持产业集聚发展、关键技术创新、企业主体引进培育、科技成果转化落地", .require⟩
theorem cases_3db92d1e9ae2_12 : Cases norm_3db92d1e9ae2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当建立国际贸易风险预警和国际争端快速反应机制，及时妥善处置突发问题。 -/
def norm_3db92d1e9ae2_14 : Norm := ⟨"市人民政府", "建立国际贸易风险预警和国际争端快速反应机制，及时妥善处置突发问题", .require⟩
theorem cases_3db92d1e9ae2_14 : Cases norm_3db92d1e9ae2_14 .aligned .opposed := obligation _ _

/- 《常德市住宅小区物业服务监督若干规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
-/
/- 原文节选　第五条　业主委员会及其成员应当每年向业主大会报告工作情况，接受业主大会评议。 -/
def norm_205aa8142ac2_5 : Norm := ⟨"业主委员会及其成员", "每年向业主大会报告工作情况，接受业主大会评议", .require⟩
theorem cases_205aa8142ac2_5 : Cases norm_205aa8142ac2_5 .aligned .opposed := obligation _ _

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
-/
/- 原文节选　第八条　乡镇人民政府应当在本条例实施之日起一年内，根据本地地形地貌、人文习俗、山水田园分布等实际情况，依法组织编制本行政区域内的村庄规划。 -/
def norm_b4cd5f3e43f3_8 : Norm := ⟨"乡镇人民政府", "在本条例实施之日起一年内，根据本地地形地貌、人文习俗、山水田园分布等实际情况，依法组织编制本行政区域内的村庄规划", .require⟩
theorem cases_b4cd5f3e43f3_8 : Cases norm_b4cd5f3e43f3_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　乡镇人民政府应当在政府网站、办公场所、村级服务窗口公示农村村民住房建设审批事项的依据、条件、程序、期限、申请材料目录、申请表示范文本、免费建筑设计图以及年度用地计划等。 -/
def norm_b4cd5f3e43f3_12 : Norm := ⟨"乡镇人民政府", "在政府网站、办公场所、村级服务窗口公示农村村民住房建设审批事项的依据、条件、程序、期限、申请材料目录、申请表示范文本、免费建筑设计图以及年度用地计划等", .require⟩
theorem cases_b4cd5f3e43f3_12 : Cases norm_b4cd5f3e43f3_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　人力资源和社会保障部门应当会同住房和城乡建设部门定期组织对农村建筑工匠职业技能的免费培训。 -/
def norm_b4cd5f3e43f3_21 : Norm := ⟨"人力资源和社会保障部门", "会同住房和城乡建设部门定期组织对农村建筑工匠职业技能的免费培训", .require⟩
theorem cases_b4cd5f3e43f3_21 : Cases norm_b4cd5f3e43f3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农村村民应当按照农村宅基地批准书和乡村建设规划许可证载明的内容开工建设。 -/
def norm_b4cd5f3e43f3_23 : Norm := ⟨"农村村民", "按照农村宅基地批准书和乡村建设规划许可证载明的内容开工建设", .require⟩
theorem cases_b4cd5f3e43f3_23 : Cases norm_b4cd5f3e43f3_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　乡镇人民政府和村民委员会应当加强对农村村民建房的质量安全监督，及时制止不规范的施工行为，督促消除住房安全隐患。 -/
def norm_b4cd5f3e43f3_25 : Norm := ⟨"乡镇人民政府和村民委员会", "加强对农村村民建房的质量安全监督，及时制止不规范的施工行为，督促消除住房安全隐患", .require⟩
theorem cases_b4cd5f3e43f3_25 : Cases norm_b4cd5f3e43f3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府农业农村部门应当建立农村宅基地统计调查制度，逐步建立宅基地基础信息数据库和管理信息系统。 -/
def norm_b4cd5f3e43f3_29 : Norm := ⟨"县级以上人民政府农业农村部门", "建立农村宅基地统计调查制度，逐步建立宅基地基础信息数据库和管理信息系统", .require⟩
theorem cases_b4cd5f3e43f3_29 : Cases norm_b4cd5f3e43f3_29 .aligned .opposed := obligation _ _

/- 《常德市城市河湖环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0610792580516
-/
/- 原文节选　第十条　市人民政府自然资源规划部门应当会同生态环境、水行政、住房和城乡建设、林业等部门，依照相关技术标准划定城市蓝线。 -/
def norm_9be2a5f6bec0_10 : Norm := ⟨"市人民政府自然资源规划部门", "会同生态环境、水行政、住房和城乡建设、林业等部门，依照相关技术标准划定城市蓝线", .require⟩
theorem cases_9be2a5f6bec0_10 : Cases norm_9be2a5f6bec0_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　水行政部门应当会同有关部门分季节科学确定城市河湖控制水位，合理调控河湖水量，通过开闸放水、开渠引水等补水方式改善水动力条件，增强水体的自净能力，维护水体的生态功能。 -/
def norm_9be2a5f6bec0_22 : Norm := ⟨"水行政部门", "会同有关部门分季节科学确定城市河湖控制水位，合理调控河湖水量，通过开闸放水、开渠引水等补水方式改善水动力条件，增强水体的自净能力，维护水体的生态功能", .require⟩
theorem cases_9be2a5f6bec0_22 : Cases norm_9be2a5f6bec0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生态环境部门应当会同住房和城乡建设、水行政、城市管理、自然资源规划等部门开展巡查、现场检查和联合执法，对违法填占河湖、污染水体等行为依法予以处理。 -/
def norm_9be2a5f6bec0_23 : Norm := ⟨"生态环境部门", "会同住房和城乡建设、水行政、城市管理、自然资源规划等部门开展巡查、现场检查和联合执法，对违法填占河湖、污染水体等行为依法予以处理", .require⟩
theorem cases_9be2a5f6bec0_23 : Cases norm_9be2a5f6bec0_23 .aligned .opposed := obligation _ _

/- 《常德市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0610709ce45f0
-/
/- 原文节选　第四条　市人民政府应当定期组织大气污染来源及其变化趋势的分析，科学开展大气污染防治工作。 -/
def norm_cb3c27fdc79d_4 : Norm := ⟨"市人民政府", "定期组织大气污染来源及其变化趋势的分析，科学开展大气污染防治工作", .require⟩
theorem cases_cb3c27fdc79d_4 : Cases norm_cb3c27fdc79d_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　生态环境部门应当监督指导产生挥发性有机物废气的生产经营企业，调整工艺和时间，实行错峰生产。 -/
def norm_cb3c27fdc79d_7 : Norm := ⟨"生态环境部门", "监督指导产生挥发性有机物废气的生产经营企业，调整工艺和时间，实行错峰生产", .require⟩
theorem cases_cb3c27fdc79d_7 : Cases norm_cb3c27fdc79d_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　住房和城乡建设部门应当组织沥青搅拌企业加强沥青烟治理，指导混凝土搅拌企业实施封闭式作业。 -/
def norm_cb3c27fdc79d_9 : Norm := ⟨"住房和城乡建设部门", "组织沥青搅拌企业加强沥青烟治理，指导混凝土搅拌企业实施封闭式作业", .require⟩
theorem cases_cb3c27fdc79d_9 : Cases norm_cb3c27fdc79d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　住房和城乡建设部门应当监督指导城市和县城中心城区范围内的施工单位根据施工工期、规模设立在线监测和视频监控系统，并对施工围挡、物料堆放、场地硬化等进行规范管理。 -/
def norm_cb3c27fdc79d_10 : Norm := ⟨"住房和城乡建设部门", "监督指导城市和县城中心城区范围内的施工单位根据施工工期、规模设立在线监测和视频监控系统，并对施工围挡、物料堆放、场地硬化等进行规范管理", .require⟩
theorem cases_cb3c27fdc79d_10 : Cases norm_cb3c27fdc79d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　民政部门应当监督火葬场安装并正常使用除尘等污染防治设施，引导居民文明、绿色祭祀。 -/
def norm_cb3c27fdc79d_15 : Norm := ⟨"民政部门", "监督火葬场安装并正常使用除尘等污染防治设施，引导居民文明、绿色祭祀", .require⟩
theorem cases_cb3c27fdc79d_15 : Cases norm_cb3c27fdc79d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境部门应当向社会公开重点排污单位名录。 -/
def norm_cb3c27fdc79d_17 : Norm := ⟨"生态环境部门", "向社会公开重点排污单位名录", .require⟩
theorem cases_cb3c27fdc79d_17 : Cases norm_cb3c27fdc79d_17 .aligned .opposed := obligation _ _

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
-/
/- 原文节选　第七条　平安建设网格化服务管理组织协调机构应当建立、完善信息平台的建设、运行、应用和安全管理机制，严格落实信息系统安全管理责任。 -/
def norm_7474dc42e152_7 : Norm := ⟨"平安建设网格化服务管理组织协调机构", "建立、完善信息平台的建设、运行、应用和安全管理机制，严格落实信息系统安全管理责任", .require⟩
theorem cases_7474dc42e152_7 : Cases norm_7474dc42e152_7 .aligned .opposed := obligation _ _

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
-/
/- 原文节选　第九条　机关和企事业单位应当加强生活垃圾源头减量、分类投放、资源化利用、无害化处理等生活垃圾管理知识的宣传教育。 -/
def norm_b9067eec8956_9 : Norm := ⟨"机关和企事业单位", "加强生活垃圾源头减量、分类投放、资源化利用、无害化处理等生活垃圾管理知识的宣传教育", .require⟩
theorem cases_b9067eec8956_9 : Cases norm_b9067eec8956_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城市管理部门应当会同有关部门，组织编制生活垃圾治理专项规划，报市人民政府批准，向社会公布并组织实施。 -/
def norm_b9067eec8956_11 : Norm := ⟨"市城市管理部门", "会同有关部门，组织编制生活垃圾治理专项规划，报市人民政府批准，向社会公布并组织实施", .require⟩
theorem cases_b9067eec8956_11 : Cases norm_b9067eec8956_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市管理部门应当根据生活垃圾治理专项规划，会同有关部门制定、实施生活垃圾基础设施建设规范。 -/
def norm_b9067eec8956_12 : Norm := ⟨"城市管理部门", "根据生活垃圾治理专项规划，会同有关部门制定、实施生活垃圾基础设施建设规范", .require⟩
theorem cases_b9067eec8956_12 : Cases norm_b9067eec8956_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立健全跨区域处理生活垃圾机制。 -/
def norm_b9067eec8956_25 : Norm := ⟨"市人民政府", "建立健全跨区域处理生活垃圾机制", .require⟩
theorem cases_b9067eec8956_25 : Cases norm_b9067eec8956_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理部门应当会同农业农村、生态环境等部门建立健全生活垃圾执法联动机制。 -/
def norm_b9067eec8956_26 : Norm := ⟨"城市管理部门", "会同农业农村、生态环境等部门建立健全生活垃圾执法联动机制", .require⟩
theorem cases_b9067eec8956_26 : Cases norm_b9067eec8956_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市管理部门应当会同有关部门制定生活垃圾清扫、收集、运输和处理应急预案，建立应急处理系统，确保紧急或者特殊情况下生活垃圾管理的正常秩序。 -/
def norm_b9067eec8956_28 : Norm := ⟨"城市管理部门", "会同有关部门制定生活垃圾清扫、收集、运输和处理应急预案，建立应急处理系统，确保紧急或者特殊情况下生活垃圾管理的正常秩序", .require⟩
theorem cases_b9067eec8956_28 : Cases norm_b9067eec8956_28 .aligned .opposed := obligation _ _

/- 《常德市西洞庭湖国际重要湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061075dde050f
-/
/- 原文节选　第三条　市人民政府和汉寿县人民政府应当遵循保护优先、科学修复、合理利用、持续发展的原则，将西洞庭湖国际重要湿地的保护工作纳入国民经济和社会发展计划。 -/
def norm_721238442bfd_3 : Norm := ⟨"市人民政府和汉寿县人民政府", "遵循保护优先、科学修复、合理利用、持续发展的原则，将西洞庭湖国际重要湿地的保护工作纳入国民经济和社会发展计划", .require⟩
theorem cases_721238442bfd_3 : Cases norm_721238442bfd_3 .aligned .opposed := obligation _ _

/- 原文节选　第十条　汉寿县人民政府和湿地保护管理机构应当根据保护区总体规划，建设保护管理站、定位观测站、科研中心、科普宣教基地等基础设施。 -/
def norm_721238442bfd_10 : Norm := ⟨"汉寿县人民政府和湿地保护管理机构", "根据保护区总体规划，建设保护管理站、定位观测站、科研中心、科普宣教基地等基础设施", .require⟩
theorem cases_721238442bfd_10 : Cases norm_721238442bfd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　汉寿县人民政府应当根据洞庭湖保护规划和保护区总体规划，建设西洞庭湖环湖水系连通工程，疏浚河道，修复生态受损河面、岸线。 -/
def norm_721238442bfd_12 : Norm := ⟨"汉寿县人民政府", "根据洞庭湖保护规划和保护区总体规划，建设西洞庭湖环湖水系连通工程，疏浚河道，修复生态受损河面、岸线", .require⟩
theorem cases_721238442bfd_12 : Cases norm_721238442bfd_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　汉寿县人民政府应当统筹安排西洞庭湖国际重要湿地及其周边有关单位和居民生产生活污水集中处理及配套管网设施建设。 -/
def norm_721238442bfd_13 : Norm := ⟨"汉寿县人民政府", "统筹安排西洞庭湖国际重要湿地及其周边有关单位和居民生产生活污水集中处理及配套管网设施建设", .require⟩
theorem cases_721238442bfd_13 : Cases norm_721238442bfd_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　湿地保护管理机构应当加强湿地植被的保护和野生植物病虫害的监测、防治，做好粗梗水蕨、水蕨、野菱等国家和省重点保护植物的保护工作，维护、改善野生植物种群和分布区系。 -/
def norm_721238442bfd_14 : Norm := ⟨"湿地保护管理机构", "加强湿地植被的保护和野生植物病虫害的监测、防治，做好粗梗水蕨、水蕨、野菱等国家和省重点保护植物的保护工作，维护、改善野生植物种群和分布区系", .require⟩
theorem cases_721238442bfd_14 : Cases norm_721238442bfd_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　湿地保护管理机构应当加强对黑鹳、白鹤、东方白鹳、麋鹿、中华鲟等国家和省重点保护野生动物的保护。 -/
def norm_721238442bfd_15 : Norm := ⟨"湿地保护管理机构", "加强对黑鹳、白鹤、东方白鹳、麋鹿、中华鲟等国家和省重点保护野生动物的保护", .require⟩
theorem cases_721238442bfd_15 : Cases norm_721238442bfd_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　林业部门应当会同生态环境、农业农村、水行政等部门定期组织对湿地生态效益和生态功能进行评价，并向社会公布评价结果。 -/
def norm_721238442bfd_17 : Norm := ⟨"林业部门", "会同生态环境、农业农村、水行政等部门定期组织对湿地生态效益和生态功能进行评价，并向社会公布评价结果", .require⟩
theorem cases_721238442bfd_17 : Cases norm_721238442bfd_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府和汉寿县人民政府应当建立湿地生态保护补偿制度。 -/
def norm_721238442bfd_18 : Norm := ⟨"市人民政府和汉寿县人民政府", "建立湿地生态保护补偿制度", .require⟩
theorem cases_721238442bfd_18 : Cases norm_721238442bfd_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
