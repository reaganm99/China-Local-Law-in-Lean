import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
-/
/- 原文节选　第六条　市人民政府应当加强仙女湖水体保护工作，将其纳入国民经济和社会发展规划，制定仙女湖水体保护目标和计划，制定仙女湖湖体清淤规划，实行保护目标责任制和考核评价制度，将仙女湖水体保护目标完成情况作为对保护区范围内有关县(区)人民政府(管委会)及其负责人考核评价的内容。 -/
def norm_2b5c4e9dd3b9_6 : Norm := ⟨"市人民政府", "加强仙女湖水体保护工作，将其纳入国民经济和社会发展规划，制定仙女湖水体保护目标和计划，制定仙女湖湖体清淤规划，实行保护目标责任制和考核评价制度，将仙女湖水体保护目标完成情况作为对保护区范围内有关县(区)人民政府(管委会)及其负责人考核评价的内容", .require⟩
theorem cases_2b5c4e9dd3b9_6 : Cases norm_2b5c4e9dd3b9_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当建立仙女湖水体保护联席会议制度，协调解决仙女湖水体保护重大事项。 -/
def norm_2b5c4e9dd3b9_8 : Norm := ⟨"市人民政府", "建立仙女湖水体保护联席会议制度，协调解决仙女湖水体保护重大事项", .require⟩
theorem cases_2b5c4e9dd3b9_8 : Cases norm_2b5c4e9dd3b9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当组织开展仙女湖水体保护的宣传教育，鼓励和支持社会组织、公民个人开展仙女湖水体保护的相关工作，提高公众参与仙女湖水体保护的意识和能力。 -/
def norm_2b5c4e9dd3b9_9 : Norm := ⟨"各级人民政府", "组织开展仙女湖水体保护的宣传教育，鼓励和支持社会组织、公民个人开展仙女湖水体保护的相关工作，提高公众参与仙女湖水体保护的意识和能力", .require⟩
theorem cases_2b5c4e9dd3b9_9 : Cases norm_2b5c4e9dd3b9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立生态补偿机制，在保护区内采取生态保护措施，鼓励在保护区内种植水源涵养林和水土保持林，大力发展生态农业，鼓励施用生物肥料、有机肥料、生物农药。 -/
def norm_2b5c4e9dd3b9_17 : Norm := ⟨"市人民政府", "建立生态补偿机制，在保护区内采取生态保护措施，鼓励在保护区内种植水源涵养林和水土保持林，大力发展生态农业，鼓励施用生物肥料、有机肥料、生物农药", .require⟩
theorem cases_2b5c4e9dd3b9_17 : Cases norm_2b5c4e9dd3b9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水，防止污染环境。 -/
def norm_2b5c4e9dd3b9_20 : Norm := ⟨"排放工业废水的企业", "采取有效措施，收集和处理产生的全部废水，防止污染环境", .require⟩
theorem cases_2b5c4e9dd3b9_20 : Cases norm_2b5c4e9dd3b9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市环境保护主管部门应当实时监测仙女湖湖体和入湖河流水质状况，加强水质监测点建设。 -/
def norm_2b5c4e9dd3b9_24 : Norm := ⟨"市环境保护主管部门", "实时监测仙女湖湖体和入湖河流水质状况，加强水质监测点建设", .require⟩
theorem cases_2b5c4e9dd3b9_24 : Cases norm_2b5c4e9dd3b9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　仙女湖水体保护相关主管部门应当向社会公布污染和破坏仙女湖水体违法行为举报电话、网站，明确受理范围和职责。 -/
def norm_2b5c4e9dd3b9_26 : Norm := ⟨"仙女湖水体保护相关主管部门", "向社会公布污染和破坏仙女湖水体违法行为举报电话、网站，明确受理范围和职责", .require⟩
theorem cases_2b5c4e9dd3b9_26 : Cases norm_2b5c4e9dd3b9_26 .aligned .opposed := obligation _ _

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
-/
/- 原文节选　第七条　村（居）民委员会应当协助有关部门做好养犬管理工作，调解涉犬纠纷，开展依法养犬、文明养犬宣传教育，引导养犬人遵守养犬行为规范。 -/
def norm_c14790ea3bc6_7 : Norm := ⟨"村（居）民委员会", "协助有关部门做好养犬管理工作，调解涉犬纠纷，开展依法养犬、文明养犬宣传教育，引导养犬人遵守养犬行为规范", .require⟩
theorem cases_c14790ea3bc6_7 : Cases norm_c14790ea3bc6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农业农村主管部门应当确定并公布犬只狂犬病免疫接种点。 -/
def norm_c14790ea3bc6_13 : Norm := ⟨"农业农村主管部门", "确定并公布犬只狂犬病免疫接种点", .require⟩
theorem cases_c14790ea3bc6_13 : Cases norm_c14790ea3bc6_13 .aligned .opposed := obligation _ _

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
-/
/- 原文节选　第十六条　县级人民政府住房和城乡建设主管部门应当为农村村民住房建设无偿提供建筑设计通用示范图集。 -/
def norm_62e80ebdc2cd_16 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "为农村村民住房建设无偿提供建筑设计通用示范图集", .require⟩
theorem cases_62e80ebdc2cd_16 : Cases norm_62e80ebdc2cd_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　乡（镇）人民政府应当在建房施工现场设立规划公示牌，公示乡村建设规划许可证的编号及发证机关名称、建房户姓名、用地面积、四至范围、建筑面积、房屋层数、建筑高度、设计方案、附图及监督举报电话等，接受群众监督。 -/
def norm_62e80ebdc2cd_19 : Norm := ⟨"乡（镇）人民政府", "在建房施工现场设立规划公示牌，公示乡村建设规划许可证的编号及发证机关名称、建房户姓名、用地面积、四至范围、建筑面积、房屋层数、建筑高度、设计方案、附图及监督举报电话等，接受群众监督", .require⟩
theorem cases_62e80ebdc2cd_19 : Cases norm_62e80ebdc2cd_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府自然资源主管部门应当对农村房屋建设的规划实施和用地情况进行监督检查。 -/
def norm_62e80ebdc2cd_24 : Norm := ⟨"县级以上人民政府自然资源主管部门", "对农村房屋建设的规划实施和用地情况进行监督检查", .require⟩
theorem cases_62e80ebdc2cd_24 : Cases norm_62e80ebdc2cd_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当按照村庄规划，统筹和完善村庄水、电、路、地下管网、通信网络、厕所、垃圾收集等公共设施，做好与农村房屋建设的配套衔接。 -/
def norm_62e80ebdc2cd_25 : Norm := ⟨"各级人民政府", "按照村庄规划，统筹和完善村庄水、电、路、地下管网、通信网络、厕所、垃圾收集等公共设施，做好与农村房屋建设的配套衔接", .require⟩
theorem cases_62e80ebdc2cd_25 : Cases norm_62e80ebdc2cd_25 .aligned .opposed := obligation _ _

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
-/
/- 原文节选　第十条　供水单位应当加强供水水质管理，确保出厂水、管网水、管网末梢水的水质、水量、水压符合国家有关标准。 -/
def norm_869dfc596e89_10 : Norm := ⟨"供水单位", "加强供水水质管理，确保出厂水、管网水、管网末梢水的水质、水量、水压符合国家有关标准", .require⟩
theorem cases_869dfc596e89_10 : Cases norm_869dfc596e89_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供水单位应当保持不间断供水或者按照供水合同分时段向农村供水。 -/
def norm_869dfc596e89_17 : Norm := ⟨"供水单位", "保持不间断供水或者按照供水合同分时段向农村供水", .require⟩
theorem cases_869dfc596e89_17 : Cases norm_869dfc596e89_17 .aligned .opposed := obligation _ _

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
-/
/- 原文节选　第五条　市人民政府应当建立孔目江水体保护协调机制，统筹协调解决重大事项，全面实施河长制湖长制，督促市人民政府有关部门和县（区）人民政府按照职责分工负责孔目江水体保护相关工作。 -/
def norm_44f06a5d86ea_5 : Norm := ⟨"市人民政府", "建立孔目江水体保护协调机制，统筹协调解决重大事项，全面实施河长制湖长制，督促市人民政府有关部门和县（区）人民政府按照职责分工负责孔目江水体保护相关工作", .require⟩
theorem cases_44f06a5d86ea_5 : Cases norm_44f06a5d86ea_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当加强孔目江水体保护的宣传教育，鼓励和支持社会组织、公民开展孔目江水体保护的相关活动，提高公众保护意识。 -/
def norm_44f06a5d86ea_7 : Norm := ⟨"各级人民政府及有关部门", "加强孔目江水体保护的宣传教育，鼓励和支持社会组织、公民开展孔目江水体保护的相关活动，提高公众保护意识", .require⟩
theorem cases_44f06a5d86ea_7 : Cases norm_44f06a5d86ea_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　农业农村主管部门和有关部门应当加强农业面源污染防治工作，推广高效、低毒除草剂和有机肥的使用，实施化肥农药减量增效和农业生产废弃物的回收管理，促进农作物秸秆综合利用，加强畜禽粪污资源化利用、病死畜禽无害化处理以及农村厕所的管护改造，探索建立农业面源污染治理激励或者补偿机制。 -/
def norm_44f06a5d86ea_13 : Norm := ⟨"农业农村主管部门和有关部门", "加强农业面源污染防治工作，推广高效、低毒除草剂和有机肥的使用，实施化肥农药减量增效和农业生产废弃物的回收管理，促进农作物秸秆综合利用，加强畜禽粪污资源化利用、病死畜禽无害化处理以及农村厕所的管护改造，探索建立农业面源污染治理激励或者补偿机制", .require⟩
theorem cases_44f06a5d86ea_13 : Cases norm_44f06a5d86ea_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　林业主管部门应当会同有关部门组织实施孔目江流域森林、草地、湿地修复工作，加大退化天然林、草地和受损湿地修复力度。 -/
def norm_44f06a5d86ea_14 : Norm := ⟨"林业主管部门", "会同有关部门组织实施孔目江流域森林、草地、湿地修复工作，加大退化天然林、草地和受损湿地修复力度", .require⟩
theorem cases_44f06a5d86ea_14 : Cases norm_44f06a5d86ea_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　饮用水供水单位应当做好取水口的水质检测工作。 -/
def norm_44f06a5d86ea_20 : Norm := ⟨"饮用水供水单位", "做好取水口的水质检测工作", .require⟩
theorem cases_44f06a5d86ea_20 : Cases norm_44f06a5d86ea_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　农业农村主管部门和有关部门应当加强孔目江流域饮用水水源二级保护区内现有农产品基地种植项目的管理，探索建立生态补偿机制，依法推动种植户逐步退出。 -/
def norm_44f06a5d86ea_23 : Norm := ⟨"农业农村主管部门和有关部门", "加强孔目江流域饮用水水源二级保护区内现有农产品基地种植项目的管理，探索建立生态补偿机制，依法推动种植户逐步退出", .require⟩
theorem cases_44f06a5d86ea_23 : Cases norm_44f06a5d86ea_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　生态环境主管部门应当对孔目江干流断面实施水质自动监测，并定期公布监测结果。 -/
def norm_44f06a5d86ea_28 : Norm := ⟨"生态环境主管部门", "对孔目江干流断面实施水质自动监测，并定期公布监测结果", .require⟩
theorem cases_44f06a5d86ea_28 : Cases norm_44f06a5d86ea_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　水行政主管部门应当根据孔目江水资源状况，协调孔目江流域内水库、水闸等水利工程管理机构开闸放水，优先保障城乡居民生活用水，并统筹生态、农业、工业用水等需求。 -/
def norm_44f06a5d86ea_29 : Norm := ⟨"水行政主管部门", "根据孔目江水资源状况，协调孔目江流域内水库、水闸等水利工程管理机构开闸放水，优先保障城乡居民生活用水，并统筹生态、农业、工业用水等需求", .require⟩
theorem cases_44f06a5d86ea_29 : Cases norm_44f06a5d86ea_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　存在污染孔目江水体风险的企业事业单位应当制定应急预案，储备应急物资，定期进行演练。 -/
def norm_44f06a5d86ea_30 : Norm := ⟨"存在污染孔目江水体风险的企业事业单位", "制定应急预案，储备应急物资，定期进行演练", .require⟩
theorem cases_44f06a5d86ea_30 : Cases norm_44f06a5d86ea_30 .aligned .opposed := obligation _ _

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
-/
/- 原文节选　第七条　公民应当爱党爱国爱社会主义，遵守法律、法规，遵守社会公德、职业道德、家庭美德，提升个人品德，维护公序良俗。 -/
def norm_67b52c40a270_7 : Norm := ⟨"公民", "爱党爱国爱社会主义，遵守法律、法规，遵守社会公德、职业道德、家庭美德，提升个人品德，维护公序良俗", .require⟩
theorem cases_67b52c40a270_7 : Cases norm_67b52c40a270_7 .aligned .opposed := obligation _ _

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
-/
/- 原文节选　第六条　单位和个人应当积极参加爱国卫生活动。 -/
def norm_433548f44201_6 : Norm := ⟨"单位和个人", "积极参加爱国卫生活动", .require⟩
theorem cases_433548f44201_6 : Cases norm_433548f44201_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当按照国家和本省有关规定及标准，组织开展卫生创建等爱国卫生工作。 -/
def norm_433548f44201_7 : Norm := ⟨"各级人民政府", "按照国家和本省有关规定及标准，组织开展卫生创建等爱国卫生工作", .require⟩
theorem cases_433548f44201_7 : Cases norm_433548f44201_7 .aligned .opposed := obligation _ _

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
-/
/- 原文节选　第十三条　起草单位应当及时制定工作方案，成立地方性法规草案起草小组，拟定起草进度，落实工作经费，并报告有关的专门委员会或者常务委员会工作机构。 -/
def norm_f74f5f7998ea_13 : Norm := ⟨"起草单位", "及时制定工作方案，成立地方性法规草案起草小组，拟定起草进度，落实工作经费，并报告有关的专门委员会或者常务委员会工作机构", .require⟩
theorem cases_f74f5f7998ea_13 : Cases norm_f74f5f7998ea_13 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　常务委员会法制工作机构应当对地方性法规的解释要求进行审查，认为有必要作出解释的，研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。 -/
def norm_f74f5f7998ea_52 : Norm := ⟨"常务委员会法制工作机构", "对地方性法规的解释要求进行审查，认为有必要作出解释的，研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程", .require⟩
theorem cases_f74f5f7998ea_52 : Cases norm_f74f5f7998ea_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　常务委员会应当拓宽公民有序参与立法途径，发挥基层单位和公民在立法中的作用。 -/
def norm_f74f5f7998ea_57 : Norm := ⟨"常务委员会", "拓宽公民有序参与立法途径，发挥基层单位和公民在立法中的作用", .require⟩
theorem cases_f74f5f7998ea_57 : Cases norm_f74f5f7998ea_57 .aligned .opposed := obligation _ _

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
-/
/- 原文节选　第十五条　颐养之家设施管理者应当与入家老年人或者其赡养人、扶养人签订服务协议，明确服务内容、各自权利和义务、争议处理方式等，依法保障各方合法权益。 -/
def norm_0ea7872f2569_15 : Norm := ⟨"颐养之家设施管理者", "与入家老年人或者其赡养人、扶养人签订服务协议，明确服务内容、各自权利和义务、争议处理方式等，依法保障各方合法权益", .require⟩
theorem cases_0ea7872f2569_15 : Cases norm_0ea7872f2569_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　颐养之家设施管理者应当建立健全财务制度，加强财务管理，提高资金使用效率，降低运营成本，定期公布财务情况。 -/
def norm_0ea7872f2569_16 : Norm := ⟨"颐养之家设施管理者", "建立健全财务制度，加强财务管理，提高资金使用效率，降低运营成本，定期公布财务情况", .require⟩
theorem cases_0ea7872f2569_16 : Cases norm_0ea7872f2569_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　颐养之家设施管理者应当建立健全消防、食品卫生、安全值守、设施设备等管理制度，定期开展安全检查，及时消除安全隐患。 -/
def norm_0ea7872f2569_17 : Norm := ⟨"颐养之家设施管理者", "建立健全消防、食品卫生、安全值守、设施设备等管理制度，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_0ea7872f2569_17 : Cases norm_0ea7872f2569_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　颐养之家设施管理者应当定期对入家老年人的生活、活动场所和使用的物品进行清洁、消毒。 -/
def norm_0ea7872f2569_18 : Norm := ⟨"颐养之家设施管理者", "定期对入家老年人的生活、活动场所和使用的物品进行清洁、消毒", .require⟩
theorem cases_0ea7872f2569_18 : Cases norm_0ea7872f2569_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　颐养之家工作人员应当具有有效的健康证明，并每年进行一次健康检查。 -/
def norm_0ea7872f2569_20 : Norm := ⟨"颐养之家工作人员", "具有有效的健康证明，并每年进行一次健康检查", .require⟩
theorem cases_0ea7872f2569_20 : Cases norm_0ea7872f2569_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　基层医疗卫生机构应当为入家老年人建立健康档案，定期开展健康教育和健康检查等服务。 -/
def norm_0ea7872f2569_24 : Norm := ⟨"基层医疗卫生机构", "为入家老年人建立健康档案，定期开展健康教育和健康检查等服务", .require⟩
theorem cases_0ea7872f2569_24 : Cases norm_0ea7872f2569_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当自本条例施行之日起六个月内，制定相关实施办法。 -/
def norm_0ea7872f2569_29 : Norm := ⟨"市人民政府", "自本条例施行之日起六个月内，制定相关实施办法", .require⟩
theorem cases_0ea7872f2569_29 : Cases norm_0ea7872f2569_29 .aligned .opposed := obligation _ _

end LocalLaw.Duty
