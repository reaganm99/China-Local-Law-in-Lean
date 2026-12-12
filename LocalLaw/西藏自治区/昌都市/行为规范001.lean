import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用，统筹政府和其他各方力量有序参与立法活动。 -/
def norm_b1817d99a17d_10 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用，统筹政府和其他各方力量有序参与立法活动", .require⟩
theorem cases_b1817d99a17d_10 : Cases norm_b1817d99a17d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　常务委员会应当在每届第一年度制定立法规划，在每年第四季度制定下一年度的立法计划。 -/
def norm_b1817d99a17d_14 : Norm := ⟨"常务委员会", "在每届第一年度制定立法规划，在每年第四季度制定下一年度的立法计划", .require⟩
theorem cases_b1817d99a17d_14 : Cases norm_b1817d99a17d_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　常务委员会应当在自治区人民代表大会常务委员会会议举行前三十日，将报请批准地方性法规的文本、说明、报告以及论证、听证情况等有关资料报送自治区人民代表大会常务委员会。 -/
def norm_b1817d99a17d_48 : Norm := ⟨"常务委员会", "在自治区人民代表大会常务委员会会议举行前三十日，将报请批准地方性法规的文本、说明、报告以及论证、听证情况等有关资料报送自治区人民代表大会常务委员会", .require⟩
theorem cases_b1817d99a17d_48 : Cases norm_b1817d99a17d_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　法制工作委员会应当做好地方性法规的立法资料收集、立卷、归档和地方性法规汇编工作。 -/
def norm_b1817d99a17d_56 : Norm := ⟨"法制工作委员会", "做好地方性法规的立法资料收集、立卷、归档和地方性法规汇编工作", .require⟩
theorem cases_b1817d99a17d_56 : Cases norm_b1817d99a17d_56 .aligned .opposed := obligation _ _

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
-/
/- 原文节选　第二十一条　城市绿化主管部门应当依法对绿化工程的设计、施工、监理以及招标投标活动进行监督管理。 -/
def norm_31bf17b1427c_21 : Norm := ⟨"城市绿化主管部门", "依法对绿化工程的设计、施工、监理以及招标投标活动进行监督管理", .require⟩
theorem cases_31bf17b1427c_21 : Cases norm_31bf17b1427c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市绿化主管部门应当建立古树名木及古树后续资源的档案和标志，划定保护范围和标准，对城市古树名木和古树后续资源实行统一管理，分级养护。 -/
def norm_31bf17b1427c_24 : Norm := ⟨"城市绿化主管部门", "建立古树名木及古树后续资源的档案和标志，划定保护范围和标准，对城市古树名木和古树后续资源实行统一管理，分级养护", .require⟩
theorem cases_31bf17b1427c_24 : Cases norm_31bf17b1427c_24 .aligned .opposed := obligation _ _

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
-/
/- 原文节选　第九条　各级人民政府应当加强市容环境卫生基础设施建设，鼓励、支持开展市容环境卫生领域的科技创新，积极引进、推广、应用先进技术，提高市容环境卫生水平。 -/
def norm_aca150766727_9 : Norm := ⟨"各级人民政府", "加强市容环境卫生基础设施建设，鼓励、支持开展市容环境卫生领域的科技创新，积极引进、推广、应用先进技术，提高市容环境卫生水平", .require⟩
theorem cases_aca150766727_9 : Cases norm_aca150766727_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得占用城市道路、桥梁、人行天桥、地下人行通道、隧道及其他公共场所堆放物料、设摊经营、兜售物品。 -/
def norm_aca150766727_18 : Norm := ⟨"任何单位和个人", "占用城市道路、桥梁、人行天桥、地下人行通道、隧道及其他公共场所堆放物料、设摊经营、兜售物品", .forbid⟩
theorem cases_aca150766727_18 : Cases norm_aca150766727_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　各级人民政府应当在适当区域设置公共信息栏，满足公众获取信息需要，并负责日常管理和保洁。 -/
def norm_aca150766727_24 : Norm := ⟨"各级人民政府", "在适当区域设置公共信息栏，满足公众获取信息需要，并负责日常管理和保洁", .require⟩
theorem cases_aca150766727_24 : Cases norm_aca150766727_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府市容环境卫生主管部门应当会同有关部门，依据本市城市总体规划，组织编制夜景照明专项规划，报市人民政府批准后组织实施。 -/
def norm_aca150766727_25 : Norm := ⟨"市人民政府市容环境卫生主管部门", "会同有关部门，依据本市城市总体规划，组织编制夜景照明专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_aca150766727_25 : Cases norm_aca150766727_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　道路以及公共场所的清扫作业单位应当按照作业规范和环境卫生标准的要求，定时清扫，及时保洁。 -/
def norm_aca150766727_29 : Norm := ⟨"道路以及公共场所的清扫作业单位", "按照作业规范和环境卫生标准的要求，定时清扫，及时保洁", .require⟩
theorem cases_aca150766727_29 : Cases norm_aca150766727_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市容环境卫生主管部门应当在城区主要入城口设置车辆冲洗站，对入城影响市容的车辆提供冲洗服务。 -/
def norm_aca150766727_32 : Norm := ⟨"市容环境卫生主管部门", "在城区主要入城口设置车辆冲洗站，对入城影响市容的车辆提供冲洗服务", .require⟩
theorem cases_aca150766727_32 : Cases norm_aca150766727_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　排放油烟的餐饮业经营者应当按照市容标准安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_aca150766727_45 : Norm := ⟨"排放油烟的餐饮业经营者", "按照市容标准安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_aca150766727_45 : Cases norm_aca150766727_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市容环境卫生主管部门应当履行职责，接受市、县（区）人民政府的执法监督及检查。 -/
def norm_aca150766727_52 : Norm := ⟨"市容环境卫生主管部门", "履行职责，接受市、县（区）人民政府的执法监督及检查", .require⟩
theorem cases_aca150766727_52 : Cases norm_aca150766727_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市容环境卫生主管部门应当建立市容环境卫生责任考评制度。 -/
def norm_aca150766727_53 : Norm := ⟨"市容环境卫生主管部门", "建立市容环境卫生责任考评制度", .require⟩
theorem cases_aca150766727_53 : Cases norm_aca150766727_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　市容环境卫生主管部门应当加强对市容环境卫生工作的监督检查，并定期向社会公布监督检查结果。 -/
def norm_aca150766727_54 : Norm := ⟨"市容环境卫生主管部门", "加强对市容环境卫生工作的监督检查，并定期向社会公布监督检查结果", .require⟩
theorem cases_aca150766727_54 : Cases norm_aca150766727_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市容环境卫生主管部门应当会同人民政府法制机构对城市管理部门工作人员进行培训，提高人员工作能力和管理水平。 -/
def norm_aca150766727_55 : Norm := ⟨"市容环境卫生主管部门", "会同人民政府法制机构对城市管理部门工作人员进行培训，提高人员工作能力和管理水平", .require⟩
theorem cases_aca150766727_55 : Cases norm_aca150766727_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　市容环境卫生主管部门及其工作人员应当接受人大依法监督、政协民主监督、司法监督和行政监察监督。 -/
def norm_aca150766727_57 : Norm := ⟨"市容环境卫生主管部门及其工作人员", "接受人大依法监督、政协民主监督、司法监督和行政监察监督", .require⟩
theorem cases_aca150766727_57 : Cases norm_aca150766727_57 .aligned .opposed := obligation _ _

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
-/
/- 原文节选　第九条　公民应当铸牢中华民族共同体意识，维护平等、团结、互助、和谐的社会主义民族关系，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，继承和弘扬“两路精神”“老西藏精神”，促进各民族共同团结奋斗、共同繁荣发展。 -/
def norm_e4ea37d0610d_9 : Norm := ⟨"公民", "铸牢中华民族共同体意识，维护平等、团结、互助、和谐的社会主义民族关系，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，继承和弘扬“两路精神”“老西藏精神”，促进各民族共同团结奋斗、共同繁荣发展", .require⟩
theorem cases_e4ea37d0610d_9 : Cases norm_e4ea37d0610d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　共享交通工具运营单位应当科学合理投放运营车辆，加强车辆停放管理，及时修复、清理损坏和废弃车辆。 -/
def norm_e4ea37d0610d_24 : Norm := ⟨"共享交通工具运营单位", "科学合理投放运营车辆，加强车辆停放管理，及时修复、清理损坏和废弃车辆", .require⟩
theorem cases_e4ea37d0610d_24 : Cases norm_e4ea37d0610d_24 .aligned .opposed := obligation _ _

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
-/
/- 原文节选　第五条　各级人民政府应当把爱国卫生工作纳入国民经济和社会发展规划，统筹安排，分步实施，实行科学管理，逐步实现爱国卫生工作的制度化、规范化，使社会卫生水平的提高与经济、社会发展相协调。 -/
def norm_3f81fb051c07_5 : Norm := ⟨"各级人民政府", "把爱国卫生工作纳入国民经济和社会发展规划，统筹安排，分步实施，实行科学管理，逐步实现爱国卫生工作的制度化、规范化，使社会卫生水平的提高与经济、社会发展相协调", .require⟩
theorem cases_3f81fb051c07_5 : Cases norm_3f81fb051c07_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当将爱国卫生工作经费纳入同级政府财政预算，保障爱国卫生工作的顺利开展。 -/
def norm_3f81fb051c07_6 : Norm := ⟨"各级人民政府", "将爱国卫生工作经费纳入同级政府财政预算，保障爱国卫生工作的顺利开展", .require⟩
theorem cases_3f81fb051c07_6 : Cases norm_3f81fb051c07_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当建立、完善健康教育和健康促进工作网络，卫生健康等主管部门负责制定有关规划和计划，组织开展健康教育和健康促进活动。 -/
def norm_3f81fb051c07_18 : Norm := ⟨"各级人民政府", "建立、完善健康教育和健康促进工作网络，卫生健康等主管部门负责制定有关规划和计划，组织开展健康教育和健康促进活动", .require⟩
theorem cases_3f81fb051c07_18 : Cases norm_3f81fb051c07_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各单位应当进行吸烟有害健康的宣传教育，提倡全社会禁烟。 -/
def norm_3f81fb051c07_19 : Norm := ⟨"各单位", "进行吸烟有害健康的宣传教育，提倡全社会禁烟", .require⟩
theorem cases_3f81fb051c07_19 : Cases norm_3f81fb051c07_19 .aligned .opposed := obligation _ _

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
-/
/- 原文节选　第十三条　芒康县人民政府文化（文物）行政部门应当建立井盐晒制技艺的可持续保护、利用，以及保持其原有主要特征、功能、传统与活力的策略及保障机制。 -/
def norm_32a775fc5d39_13 : Norm := ⟨"芒康县人民政府文化（文物）行政部门", "建立井盐晒制技艺的可持续保护、利用，以及保持其原有主要特征、功能、传统与活力的策略及保障机制", .require⟩
theorem cases_32a775fc5d39_13 : Cases norm_32a775fc5d39_13 .aligned .opposed := obligation _ _

end LocalLaw.Duty
