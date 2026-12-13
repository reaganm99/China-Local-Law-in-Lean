import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。首句定义不拆解句内各行为，部分条号另在本文件末尾列出已复核分支，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
-/
/- 原文节选　第五条　本市各级人民政府及其文化行政主管部门应当对为发展图书馆事业作出突出贡献或者成绩显著的单位和个人给予表彰或者奖励。 -/
def norm_f4d13b260f20_5 : Norm := ⟨"本市各级人民政府及其文化行政主管部门", "对为发展图书馆事业作出突出贡献或者成绩显著的单位和个人给予表彰或者奖励", .require⟩
theorem cases_f4d13b260f20_5 : Cases norm_f4d13b260f20_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　本市各级人民政府应当加强对图书馆事业的领导，统筹协调，将图书馆事业纳入国民经济和社会发展计划，为发展图书馆事业提供必要的条件和保障。 -/
def norm_f4d13b260f20_6 : Norm := ⟨"本市各级人民政府", "加强对图书馆事业的领导，统筹协调，将图书馆事业纳入国民经济和社会发展计划，为发展图书馆事业提供必要的条件和保障", .require⟩
theorem cases_f4d13b260f20_6 : Cases norm_f4d13b260f20_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　本市各级人民政府应当将公共图书馆的经费列入本级财政年度预算，并随着国民经济的发展逐步增加投入。 -/
def norm_f4d13b260f20_7 : Norm := ⟨"本市各级人民政府", "将公共图书馆的经费列入本级财政年度预算，并随着国民经济的发展逐步增加投入", .require⟩
theorem cases_f4d13b260f20_7 : Cases norm_f4d13b260f20_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市文化行政主管部门应当会同有关部门制定本市图书馆发展规划和图书馆信息网络建设方案，报市人民政府批准后组织实施。 -/
def norm_f4d13b260f20_8 : Norm := ⟨"市文化行政主管部门", "会同有关部门制定本市图书馆发展规划和图书馆信息网络建设方案，报市人民政府批准后组织实施", .require⟩
theorem cases_f4d13b260f20_8 : Cases norm_f4d13b260f20_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　文化行政主管部门应当促进图书馆行业组织建设。 -/
def norm_f4d13b260f20_15 : Norm := ⟨"文化行政主管部门", "促进图书馆行业组织建设", .require⟩
theorem cases_f4d13b260f20_15 : Cases norm_f4d13b260f20_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　本市各级人民政府应当根据本地区人口分布情况和经济、社会发展的需要，按照统筹规划、合理布局的原则，设置公共图书馆。 -/
def norm_f4d13b260f20_16 : Norm := ⟨"本市各级人民政府", "根据本地区人口分布情况和经济、社会发展的需要，按照统筹规划、合理布局的原则，设置公共图书馆", .require⟩
theorem cases_f4d13b260f20_16 : Cases norm_f4d13b260f20_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　图书馆的业务人员应当具备相应的专业知识和技能，经考核合格方可上岗。 -/
def norm_f4d13b260f20_19 : Norm := ⟨"图书馆的业务人员", "具备相应的专业知识和技能，经考核合格方可上岗", .require⟩
theorem cases_f4d13b260f20_19 : Cases norm_f4d13b260f20_19 .aligned .opposed := obligation _ _

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
-/
/- 原文节选　第十五条　市农业农村部门应当会同市园林绿化部门，制定农药、肥料等农业投入品的包装废弃物和农用薄膜回收网络的建设管理规范。 -/
def norm_d51425112e1d_15 : Norm := ⟨"市农业农村部门", "会同市园林绿化部门，制定农药、肥料等农业投入品的包装废弃物和农用薄膜回收网络的建设管理规范", .require⟩
theorem cases_d51425112e1d_15 : Cases norm_d51425112e1d_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区生态环境部门应当根据国家和本市有关规定，结合本区实际情况，制定本区土壤污染重点监管单位名录，向社会公开并适时更新。 -/
def norm_d51425112e1d_23 : Norm := ⟨"区生态环境部门", "根据国家和本市有关规定，结合本区实际情况，制定本区土壤污染重点监管单位名录，向社会公开并适时更新", .require⟩
theorem cases_d51425112e1d_23 : Cases norm_d51425112e1d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　本市各级人民政府及其有关部门应当加强对未利用地的保护。 -/
def norm_d51425112e1d_28 : Norm := ⟨"本市各级人民政府及其有关部门", "加强对未利用地的保护", .require⟩
theorem cases_d51425112e1d_28 : Cases norm_d51425112e1d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　区生态环境部门应当会同区经济和信息化部门每年对上一年度关停退出工业企业原址用地开展筛查，筛选可能存在较高土壤污染风险的地块。 -/
def norm_d51425112e1d_33 : Norm := ⟨"区生态环境部门", "会同区经济和信息化部门每年对上一年度关停退出工业企业原址用地开展筛查，筛选可能存在较高土壤污染风险的地块", .require⟩
theorem cases_d51425112e1d_33 : Cases norm_d51425112e1d_33 .aligned .opposed := obligation _ _

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
-/
/- 原文节选　第八条　市人民政府应当编制实施金融业发展规划，推动金融市场体系建设，完善金融基础设施，优化金融营商环境，培育金融人才，促进金融资源聚集和集约高效发展。 -/
def norm_29dd9e4fd8af_8 : Norm := ⟨"市人民政府", "编制实施金融业发展规划，推动金融市场体系建设，完善金融基础设施，优化金融营商环境，培育金融人才，促进金融资源聚集和集约高效发展", .require⟩
theorem cases_29dd9e4fd8af_8 : Cases norm_29dd9e4fd8af_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　地方金融组织应当使用经登记的名称。 -/
def norm_29dd9e4fd8af_15 : Norm := ⟨"地方金融组织", "使用经登记的名称", .require⟩
theorem cases_29dd9e4fd8af_15 : Cases norm_29dd9e4fd8af_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　地方金融组织应当按照国家规定的业务经营和监督管理规则开展金融业务活动，遵守法人治理、内部控制、风险防范、信息披露、资产质量等方面的规范。 -/
def norm_29dd9e4fd8af_16 : Norm := ⟨"地方金融组织", "按照国家规定的业务经营和监督管理规则开展金融业务活动，遵守法人治理、内部控制、风险防范、信息披露、资产质量等方面的规范", .require⟩
theorem cases_29dd9e4fd8af_16 : Cases norm_29dd9e4fd8af_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　地方金融组织不得超越经营范围或者采用虚假、欺诈、隐瞒、引人误解等方式开展营销宣传。 -/
def norm_29dd9e4fd8af_21 : Norm := ⟨"地方金融组织", "超越经营范围或者采用虚假、欺诈、隐瞒、引人误解等方式开展营销宣传", .forbid⟩
theorem cases_29dd9e4fd8af_21 : Cases norm_29dd9e4fd8af_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　市地方金融监督管理部门应当根据地方金融组织的经营范围、经营规模、管理水平、合规情况和风险状况等情况，对地方金融组织实行分级分类动态监督管理，并根据分级分类情况确定监督检查的方式、频次、范围和需要采取的监管措施。 -/
def norm_29dd9e4fd8af_24 : Norm := ⟨"市地方金融监督管理部门", "根据地方金融组织的经营范围、经营规模、管理水平、合规情况和风险状况等情况，对地方金融组织实行分级分类动态监督管理，并根据分级分类情况确定监督检查的方式、频次、范围和需要采取的监管措施", .require⟩
theorem cases_29dd9e4fd8af_24 : Cases norm_29dd9e4fd8af_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市地方金融监督管理部门应当加强对地方金融组织的行业指导，提供规范、便利、高效的政务服务，做好政策宣传解读和行业风险预警提示。 -/
def norm_29dd9e4fd8af_26 : Norm := ⟨"市地方金融监督管理部门", "加强对地方金融组织的行业指导，提供规范、便利、高效的政务服务，做好政策宣传解读和行业风险预警提示", .require⟩
theorem cases_29dd9e4fd8af_26 : Cases norm_29dd9e4fd8af_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市地方金融监督管理部门应当建立健全地方金融组织信息公示制度，以便于公众知晓的方式公布并及时更新地方金融组织设立、变更、终止等信息。 -/
def norm_29dd9e4fd8af_35 : Norm := ⟨"市地方金融监督管理部门", "建立健全地方金融组织信息公示制度，以便于公众知晓的方式公布并及时更新地方金融组织设立、变更、终止等信息", .require⟩
theorem cases_29dd9e4fd8af_35 : Cases norm_29dd9e4fd8af_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市地方金融监督管理部门应当建立健全地方金融组织及其从业人员的信用档案，依法将地方金融组织及其从业人员的信用信息向本市公共信用信息服务平台归集。 -/
def norm_29dd9e4fd8af_36 : Norm := ⟨"市地方金融监督管理部门", "建立健全地方金融组织及其从业人员的信用档案，依法将地方金融组织及其从业人员的信用信息向本市公共信用信息服务平台归集", .require⟩
theorem cases_29dd9e4fd8af_36 : Cases norm_29dd9e4fd8af_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市地方金融监督管理部门应当会同有关部门编制本市金融风险应急预案，明确金融风险种类、等级、组织指挥体系、处置机构及其职责、处置程序和应急措施等内容。 -/
def norm_29dd9e4fd8af_39 : Norm := ⟨"市地方金融监督管理部门", "会同有关部门编制本市金融风险应急预案，明确金融风险种类、等级、组织指挥体系、处置机构及其职责、处置程序和应急措施等内容", .require⟩
theorem cases_29dd9e4fd8af_39 : Cases norm_29dd9e4fd8af_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市地方金融监督管理部门应当建立并完善地方金融监管信息系统，综合利用现代信息技术手段，建立金融风险监测预警平台，并与国家非法金融活动风险防控平台对接，收集风险信息。 -/
def norm_29dd9e4fd8af_40 : Norm := ⟨"市地方金融监督管理部门", "建立并完善地方金融监管信息系统，综合利用现代信息技术手段，建立金融风险监测预警平台，并与国家非法金融活动风险防控平台对接，收集风险信息", .require⟩
theorem cases_29dd9e4fd8af_40 : Cases norm_29dd9e4fd8af_40 .aligned .opposed := obligation _ _

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
-/
/- 原文节选　第二十二条　市人民政府应当根据本市经济社会发展水平，制定近期建设规划，有计划、分步骤地组织实施城乡规划，引导城市健康有序地发展。 -/
def norm_6265f046b122_22 : Norm := ⟨"市人民政府", "根据本市经济社会发展水平，制定近期建设规划，有计划、分步骤地组织实施城乡规划，引导城市健康有序地发展", .require⟩
theorem cases_6265f046b122_22 : Cases norm_6265f046b122_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市规划自然资源主管部门应当依据近期建设规划，结合年度城市体检，组织编制规划年度实施计划，报市人民政府批准。 -/
def norm_6265f046b122_23 : Norm := ⟨"市规划自然资源主管部门", "依据近期建设规划，结合年度城市体检，组织编制规划年度实施计划，报市人民政府批准", .require⟩
theorem cases_6265f046b122_23 : Cases norm_6265f046b122_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市规划自然资源主管部门应当会同相关部门建立向社会开放的多规合一协同平台，依据控制性详细规划或者村庄规划，制定建设项目的规划综合实施方案，并予以公布。 -/
def norm_6265f046b122_31 : Norm := ⟨"市规划自然资源主管部门", "会同相关部门建立向社会开放的多规合一协同平台，依据控制性详细规划或者村庄规划，制定建设项目的规划综合实施方案，并予以公布", .require⟩
theorem cases_6265f046b122_31 : Cases norm_6265f046b122_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　重大城乡基础设施的建设单位应当在建设工程设计方案的基础上组织编制建设工程扩大初步设计方案。 -/
def norm_6265f046b122_32 : Norm := ⟨"重大城乡基础设施的建设单位", "在建设工程设计方案的基础上组织编制建设工程扩大初步设计方案", .require⟩
theorem cases_6265f046b122_32 : Cases norm_6265f046b122_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　设计单位应当按照规定的资质等级和业务范围承担设计任务。 -/
def norm_6265f046b122_33 : Norm := ⟨"设计单位", "按照规定的资质等级和业务范围承担设计任务", .require⟩
theorem cases_6265f046b122_33 : Cases norm_6265f046b122_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　本市各级人民政府应当每年向本级人民代表大会常务委员会或者乡镇人民代表大会报告城乡规划的实施情况，并接受监督。 -/
def norm_6265f046b122_54 : Norm := ⟨"本市各级人民政府", "每年向本级人民代表大会常务委员会或者乡镇人民代表大会报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_6265f046b122_54 : Cases norm_6265f046b122_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市规划自然资源主管部门应当制定和完善本市城乡规划编制和管理工作的有关标准、程序和要求，并加强对乡镇人民政府规划编制和管理工作的业务指导。 -/
def norm_6265f046b122_56 : Norm := ⟨"市规划自然资源主管部门", "制定和完善本市城乡规划编制和管理工作的有关标准、程序和要求，并加强对乡镇人民政府规划编制和管理工作的业务指导", .require⟩
theorem cases_6265f046b122_56 : Cases norm_6265f046b122_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民政府应当明确规划自然资源主管部门、城市管理综合行政执法机关、乡镇人民政府、街道办事处等查处违法建设的职责分工。 -/
def norm_6265f046b122_58 : Norm := ⟨"市人民政府", "明确规划自然资源主管部门、城市管理综合行政执法机关、乡镇人民政府、街道办事处等查处违法建设的职责分工", .require⟩
theorem cases_6265f046b122_58 : Cases norm_6265f046b122_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　市人民政府应当明确区人民政府和市人民政府相关部门在规划监督检查中的具体任务和目标，加强对城乡规划监督检查工作的统筹协调。 -/
def norm_6265f046b122_59 : Norm := ⟨"市人民政府", "明确区人民政府和市人民政府相关部门在规划监督检查中的具体任务和目标，加强对城乡规划监督检查工作的统筹协调", .require⟩
theorem cases_6265f046b122_59 : Cases norm_6265f046b122_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民政府应当建立执法机关与有关主管部门的执法联动机制和查处违法建设的信息共享机制，加强对城乡规划工作的监督检查和对违法建设的查处。 -/
def norm_6265f046b122_60 : Norm := ⟨"市人民政府", "建立执法机关与有关主管部门的执法联动机制和查处违法建设的信息共享机制，加强对城乡规划工作的监督检查和对违法建设的查处", .require⟩
theorem cases_6265f046b122_60 : Cases norm_6265f046b122_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　执法机关应当将违法建设当事人受到行政处罚或者行政强制的情况共享到本市的公共信用信息平台。 -/
def norm_6265f046b122_68 : Norm := ⟨"执法机关", "将违法建设当事人受到行政处罚或者行政强制的情况共享到本市的公共信用信息平台", .require⟩
theorem cases_6265f046b122_68 : Cases norm_6265f046b122_68 .aligned .opposed := obligation _ _

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
-/
/- 原文节选　第十九条　实施机关应当按照特许经营协议履行相关义务。 -/
def norm_fa34ceb6e8d4_19 : Norm := ⟨"实施机关", "按照特许经营协议履行相关义务", .require⟩
theorem cases_fa34ceb6e8d4_19 : Cases norm_fa34ceb6e8d4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　特许经营者应当按照规划，在特许经营协议约定的服务区域内向消费者普遍地、无歧视地提供公共产品或者服务。 -/
def norm_fa34ceb6e8d4_20 : Norm := ⟨"特许经营者", "按照规划，在特许经营协议约定的服务区域内向消费者普遍地、无歧视地提供公共产品或者服务", .require⟩
theorem cases_fa34ceb6e8d4_20 : Cases norm_fa34ceb6e8d4_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　特许经营者应当按照特许经营协议的约定缴纳特许经营权使用费。 -/
def norm_fa34ceb6e8d4_24 : Norm := ⟨"特许经营者", "按照特许经营协议的约定缴纳特许经营权使用费", .require⟩
theorem cases_fa34ceb6e8d4_24 : Cases norm_fa34ceb6e8d4_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　特许经营者应当对城市基础设施定期检修保养和更新改造，保证设施良好运转，并将运行情况报告实施机关。 -/
def norm_fa34ceb6e8d4_26 : Norm := ⟨"特许经营者", "对城市基础设施定期检修保养和更新改造，保证设施良好运转，并将运行情况报告实施机关", .require⟩
theorem cases_fa34ceb6e8d4_26 : Cases norm_fa34ceb6e8d4_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　特许经营者应当对城市基础设施建设、运营、维修、保养过程中的有关资料进行收集、归类、整理和归档，并按照协议约定的方式、程序和期限完整移交给实施机关。 -/
def norm_fa34ceb6e8d4_27 : Norm := ⟨"特许经营者", "对城市基础设施建设、运营、维修、保养过程中的有关资料进行收集、归类、整理和归档，并按照协议约定的方式、程序和期限完整移交给实施机关", .require⟩
theorem cases_fa34ceb6e8d4_27 : Cases norm_fa34ceb6e8d4_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　特许经营者应当将年度经营报告、年度财务报告以及其他重大事项的报告，及时、完整地报送实施机关备案。 -/
def norm_fa34ceb6e8d4_28 : Norm := ⟨"特许经营者", "将年度经营报告、年度财务报告以及其他重大事项的报告，及时、完整地报送实施机关备案", .require⟩
theorem cases_fa34ceb6e8d4_28 : Cases norm_fa34ceb6e8d4_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　实施机关与特许经营者应当制定应急预案，在突发自然灾害、战争灾害、事故灾害以及公共卫生、社会治安等公共事件时，最大限度保证城市基础设施的正常运转。 -/
def norm_fa34ceb6e8d4_34 : Norm := ⟨"实施机关与特许经营者", "制定应急预案，在突发自然灾害、战争灾害、事故灾害以及公共卫生、社会治安等公共事件时，最大限度保证城市基础设施的正常运转", .require⟩
theorem cases_fa34ceb6e8d4_34 : Cases norm_fa34ceb6e8d4_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　实施机关应当建立并保存城市基础设施特许经营项目档案。 -/
def norm_fa34ceb6e8d4_36 : Norm := ⟨"实施机关", "建立并保存城市基础设施特许经营项目档案", .require⟩
theorem cases_fa34ceb6e8d4_36 : Cases norm_fa34ceb6e8d4_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　价格主管部门应当建立定期审价制度，建立成本资料数据库，对产品或者服务价格进行有效的监督管理。 -/
def norm_fa34ceb6e8d4_38 : Norm := ⟨"价格主管部门", "建立定期审价制度，建立成本资料数据库，对产品或者服务价格进行有效的监督管理", .require⟩
theorem cases_fa34ceb6e8d4_38 : Cases norm_fa34ceb6e8d4_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　特许经营者应当将城市基础设施特许经营项目的质量、技术标准以及其他关系公共利益、公共安全的信息及时向社会公告。 -/
def norm_fa34ceb6e8d4_39 : Norm := ⟨"特许经营者", "将城市基础设施特许经营项目的质量、技术标准以及其他关系公共利益、公共安全的信息及时向社会公告", .require⟩
theorem cases_fa34ceb6e8d4_39 : Cases norm_fa34ceb6e8d4_39 .aligned .opposed := obligation _ _

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
-/
/- 原文节选　第五十六条　市人民政府以及市住房城乡建设等有关部门应当加强对区人民政府及其有关部门城市更新过程中实施主体确定、实施方案审核、更新决定作出、审批手续办理、信息系统公示等情况的监督指导。 -/
def norm_491eeed24ef3_56 : Norm := ⟨"市人民政府以及市住房城乡建设等有关部门", "加强对区人民政府及其有关部门城市更新过程中实施主体确定、实施方案审核、更新决定作出、审批手续办理、信息系统公示等情况的监督指导", .require⟩
theorem cases_491eeed24ef3_56 : Cases norm_491eeed24ef3_56 .aligned .opposed := obligation _ _

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
-/
/- 原文节选　第五条　市和区人民政府应当加强对基本农田保护工作的领导。 -/
def norm_afff081e271e_5 : Norm := ⟨"市和区人民政府", "加强对基本农田保护工作的领导", .require⟩
theorem cases_afff081e271e_5 : Cases norm_afff081e271e_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　本市各级人民政府应当制定基本农田建设规划，组织农村集体经济组织进行农田水利、田间道路和农田防护林建设，减少风沙危害，防止水土流失，改良土壤，提高地力，把基本农田建设成为旱涝保收的高产、稳产农田。 -/
def norm_afff081e271e_20 : Norm := ⟨"本市各级人民政府", "制定基本农田建设规划，组织农村集体经济组织进行农田水利、田间道路和农田防护林建设，减少风沙危害，防止水土流失，改良土壤，提高地力，把基本农田建设成为旱涝保收的高产、稳产农田", .require⟩
theorem cases_afff081e271e_20 : Cases norm_afff081e271e_20 .aligned .opposed := obligation _ _

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
-/
/- 原文节选　第三十条　市市场监管部门应当完善外商投资企业登记注册办理流程，会同有关部门建立外国投资者身份认证数据对接验证机制和异地主体资格互认机制，实现外商投资企业登记注册全过程网上办理。 -/
def norm_2139762f0f55_30 : Norm := ⟨"市市场监管部门", "完善外商投资企业登记注册办理流程，会同有关部门建立外国投资者身份认证数据对接验证机制和异地主体资格互认机制，实现外商投资企业登记注册全过程网上办理", .require⟩
theorem cases_2139762f0f55_30 : Cases norm_2139762f0f55_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市政务服务部门应当会同有关部门建设全市一体化政策服务平台。 -/
def norm_2139762f0f55_32 : Norm := ⟨"市政务服务部门", "会同有关部门建设全市一体化政策服务平台", .require⟩
theorem cases_2139762f0f55_32 : Cases norm_2139762f0f55_32 .aligned .opposed := obligation _ _

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
-/
/- 原文节选　第五条　本市各级人民政府应当加强对大型活动安全工作的领导，必要时建立综合协调工作机制，督促政府有关部门依法履行对大型活动安全工作的监督管理职责，沟通信息，及时协调、解决大型活动安全管理中的重大问题。 -/
def norm_6975d7e377d9_5 : Norm := ⟨"本市各级人民政府", "加强对大型活动安全工作的领导，必要时建立综合协调工作机制，督促政府有关部门依法履行对大型活动安全工作的监督管理职责，沟通信息，及时协调、解决大型活动安全管理中的重大问题", .require⟩
theorem cases_6975d7e377d9_5 : Cases norm_6975d7e377d9_5 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关应当及时对大型活动场所进行安全检查，记录安全检查的情况和处理结果，并由公安机关检查人员和大型活动承办者、场所管理者签字归档。 -/
def norm_6975d7e377d9_31 : Norm := ⟨"公安机关", "及时对大型活动场所进行安全检查，记录安全检查的情况和处理结果，并由公安机关检查人员和大型活动承办者、场所管理者签字归档", .require⟩
theorem cases_6975d7e377d9_31 : Cases norm_6975d7e377d9_31 .aligned .opposed := obligation _ _

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
-/
/- 原文节选　第八条　市人民政府应当根据污染防治的要求，建立统一有效、分工明确的监管治理体系，并加强整体统筹协调。 -/
def norm_070b03337fb1_8 : Norm := ⟨"市人民政府", "根据污染防治的要求，建立统一有效、分工明确的监管治理体系，并加强整体统筹协调", .require⟩
theorem cases_070b03337fb1_8 : Cases norm_070b03337fb1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当完善和落实城市总体规划，控制人口规模，优化空间布局，合理配置产业和教育、医疗等公共服务资源，减少生产、生活带来的污染。 -/
def norm_070b03337fb1_10 : Norm := ⟨"市人民政府", "完善和落实城市总体规划，控制人口规模，优化空间布局，合理配置产业和教育、医疗等公共服务资源，减少生产、生活带来的污染", .require⟩
theorem cases_070b03337fb1_10 : Cases norm_070b03337fb1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当鼓励和支持大气污染防治科学技术研究，组织开展大气污染成因和防治对策分析，推广应用先进大气污染防治技术，提高大气环境保护的科学技术水平。 -/
def norm_070b03337fb1_11 : Norm := ⟨"市人民政府", "鼓励和支持大气污染防治科学技术研究，组织开展大气污染成因和防治对策分析，推广应用先进大气污染防治技术，提高大气环境保护的科学技术水平", .require⟩
theorem cases_070b03337fb1_11 : Cases norm_070b03337fb1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当采取措施推进生态治理，提高绿化覆盖率，扩大水域面积，改善大气环境质量。 -/
def norm_070b03337fb1_12 : Norm := ⟨"各级人民政府", "采取措施推进生态治理，提高绿化覆盖率，扩大水域面积，改善大气环境质量", .require⟩
theorem cases_070b03337fb1_12 : Cases norm_070b03337fb1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市环境保护行政主管部门应当组织建立监测网络，负责统一组织开展大气环境质量监测，发布大气环境质量信息。 -/
def norm_070b03337fb1_16 : Norm := ⟨"市环境保护行政主管部门", "组织建立监测网络，负责统一组织开展大气环境质量监测，发布大气环境质量信息", .require⟩
theorem cases_070b03337fb1_16 : Cases norm_070b03337fb1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　环境保护行政主管部门应当鼓励和支持公众参与大气污染防治工作，聘请社会监督员，协助监督大气污染防治工作。 -/
def norm_070b03337fb1_19 : Norm := ⟨"环境保护行政主管部门", "鼓励和支持公众参与大气污染防治工作，聘请社会监督员，协助监督大气污染防治工作", .require⟩
theorem cases_070b03337fb1_19 : Cases norm_070b03337fb1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当完善污染大气环境举报制度，向社会公开举报电话、网址等，明确有关政府部门的受理范围和职责。 -/
def norm_070b03337fb1_21 : Norm := ⟨"市人民政府", "完善污染大气环境举报制度，向社会公开举报电话、网址等，明确有关政府部门的受理范围和职责", .require⟩
theorem cases_070b03337fb1_21 : Cases norm_070b03337fb1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当加强大气环境保护宣传，普及大气环境保护法律法规以及科学知识，提高公众的大气环境保护意识。 -/
def norm_070b03337fb1_22 : Norm := ⟨"各级人民政府", "加强大气环境保护宣传，普及大气环境保护法律法规以及科学知识，提高公众的大气环境保护意识", .require⟩
theorem cases_070b03337fb1_22 : Cases norm_070b03337fb1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当在国家区域联防联控机构领导下，加强与相关省区市的大气污染联防联控工作，建立重大污染事项通报制度，逐步实现重大监测信息和污染防治技术共享，推进区域联防联控与应急联动。 -/
def norm_070b03337fb1_23 : Norm := ⟨"市人民政府", "在国家区域联防联控机构领导下，加强与相关省区市的大气污染联防联控工作，建立重大污染事项通报制度，逐步实现重大监测信息和污染防治技术共享，推进区域联防联控与应急联动", .require⟩
theorem cases_070b03337fb1_23 : Cases norm_070b03337fb1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当实行大气环境质量目标责任制和考核评价制度，定期公示考核结果。 -/
def norm_070b03337fb1_24 : Norm := ⟨"市人民政府", "实行大气环境质量目标责任制和考核评价制度，定期公示考核结果", .require⟩
theorem cases_070b03337fb1_24 : Cases norm_070b03337fb1_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建设单位应当保证建设项目配套建设的大气污染防治设施与主体工程同时设计、同时施工、同时投入使用。 -/
def norm_070b03337fb1_30 : Norm := ⟨"建设单位", "保证建设项目配套建设的大气污染防治设施与主体工程同时设计、同时施工、同时投入使用", .require⟩
theorem cases_070b03337fb1_30 : Cases norm_070b03337fb1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　可能发生大气污染事故的企业事业单位和其他生产经营者应当制定大气污染事故和突发事件的应急预案，并负责应急处置和事后恢复。 -/
def norm_070b03337fb1_36 : Norm := ⟨"可能发生大气污染事故的企业事业单位和其他生产经营者", "制定大气污染事故和突发事件的应急预案，并负责应急处置和事后恢复", .require⟩
theorem cases_070b03337fb1_36 : Cases norm_070b03337fb1_36 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市环境保护行政主管部门应当会同市质量技术监督部门，制定本市产品挥发性有机物含量限值标准。 -/
def norm_070b03337fb1_55 : Norm := ⟨"市环境保护行政主管部门", "会同市质量技术监督部门，制定本市产品挥发性有机物含量限值标准", .require⟩
theorem cases_070b03337fb1_55 : Cases norm_070b03337fb1_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　工业涂装企业应当按照本市有关规定，使用低挥发性有机物含量涂料，记录生产工艺、设施及污染控制设备的主要操作参数、运行情况，并建立记录生产原料、辅料的使用量、废弃量和去向，及其挥发性有机物含量的台账。 -/
def norm_070b03337fb1_57 : Norm := ⟨"工业涂装企业", "按照本市有关规定，使用低挥发性有机物含量涂料，记录生产工艺、设施及污染控制设备的主要操作参数、运行情况，并建立记录生产原料、辅料的使用量、废弃量和去向，及其挥发性有机物含量的台账", .require⟩
theorem cases_070b03337fb1_57 : Cases norm_070b03337fb1_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　任何单位和个人不得进行露天焚烧秸秆、树叶、枯草、垃圾、电子废物、油毡、橡胶、塑料、皮革、沥青等向大气排放污染物的行为。 -/
def norm_070b03337fb1_61 : Norm := ⟨"任何单位和个人", "进行露天焚烧秸秆、树叶、枯草、垃圾、电子废物、油毡、橡胶、塑料、皮革、沥青等向大气排放污染物的行为", .forbid⟩
theorem cases_070b03337fb1_61 : Cases norm_070b03337fb1_61 .opposed .aligned := prohibition _ _

/- 原文节选　第七十条　机动车维修单位应当具备维修资质，按照技术规范对排放不达标的机动车进行维修，确保机动车排放达标。 -/
def norm_070b03337fb1_70 : Norm := ⟨"机动车维修单位", "具备维修资质，按照技术规范对排放不达标的机动车进行维修，确保机动车排放达标", .require⟩
theorem cases_070b03337fb1_70 : Cases norm_070b03337fb1_70 .aligned .opposed := obligation _ _

/- 原文节选　第八十条　建设单位应当将防治扬尘污染的费用列入工程造价，并在工程承发包合同中明确施工单位防治扬尘污染的责任。 -/
def norm_070b03337fb1_80 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，并在工程承发包合同中明确施工单位防治扬尘污染的责任", .require⟩
theorem cases_070b03337fb1_80 : Cases norm_070b03337fb1_80 .aligned .opposed := obligation _ _

/- 原文节选　第八十五条　市城市管理行政主管部门应当会同市环境保护行政主管部门，制定道路清扫冲洗保洁标准。 -/
def norm_070b03337fb1_85 : Norm := ⟨"市城市管理行政主管部门", "会同市环境保护行政主管部门，制定道路清扫冲洗保洁标准", .require⟩
theorem cases_070b03337fb1_85 : Cases norm_070b03337fb1_85 .aligned .opposed := obligation _ _

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
-/
/- 原文节选　第八条　各级人民政府应当加强对学前教育的领导，综合协调学前教育事业的发展，将学前教育纳入本地区国民经济和社会发展计划。 -/
def norm_6d5ae69b36cc_8 : Norm := ⟨"各级人民政府", "加强对学前教育的领导，综合协调学前教育事业的发展，将学前教育纳入本地区国民经济和社会发展计划", .require⟩
theorem cases_6d5ae69b36cc_8 : Cases norm_6d5ae69b36cc_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学前教育机构应当建立并严格执行安全防护、卫生保健制度，保障学龄前儿童的人身安全和健康。 -/
def norm_6d5ae69b36cc_15 : Norm := ⟨"学前教育机构", "建立并严格执行安全防护、卫生保健制度，保障学龄前儿童的人身安全和健康", .require⟩
theorem cases_6d5ae69b36cc_15 : Cases norm_6d5ae69b36cc_15 .aligned .opposed := obligation _ _

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
-/
/- 原文节选　第四条　生产经营单位应当遵守安全生产法律、法规、规章的规定，建立健全安全生产规章制度和覆盖全体人员、全部生产经营活动的全员安全生产责任制，确保安全生产。 -/
def norm_714a6aeecc12_4 : Norm := ⟨"生产经营单位", "遵守安全生产法律、法规、规章的规定，建立健全安全生产规章制度和覆盖全体人员、全部生产经营活动的全员安全生产责任制，确保安全生产", .require⟩
theorem cases_714a6aeecc12_4 : Cases norm_714a6aeecc12_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及其有关部门应当采取多种形式，加强对有关安全生产的法律、法规、规章和安全生产知识的宣传，组织开展安全生产教育和培训，培养专业技术和管理人才，推进安全文化建设，增强全社会的安全生产意识和安全防范能力。 -/
def norm_714a6aeecc12_9 : Norm := ⟨"各级人民政府及其有关部门", "采取多种形式，加强对有关安全生产的法律、法规、规章和安全生产知识的宣传，组织开展安全生产教育和培训，培养专业技术和管理人才，推进安全文化建设，增强全社会的安全生产意识和安全防范能力", .require⟩
theorem cases_714a6aeecc12_9 : Cases norm_714a6aeecc12_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生产经营单位应当加强安全生产标准化建设，实现安全管理、设备设施、作业现场和操作过程等的标准化，提升安全生产管理水平。 -/
def norm_714a6aeecc12_17 : Norm := ⟨"生产经营单位", "加强安全生产标准化建设，实现安全管理、设备设施、作业现场和操作过程等的标准化，提升安全生产管理水平", .require⟩
theorem cases_714a6aeecc12_17 : Cases norm_714a6aeecc12_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生产经营单位的安全生产管理机构以及安全生产管理人员应当履行安全生产法规定的职责，并依法参与生产安全事故调查处理。 -/
def norm_714a6aeecc12_21 : Norm := ⟨"生产经营单位的安全生产管理机构以及安全生产管理人员", "履行安全生产法规定的职责，并依法参与生产安全事故调查处理", .require⟩
theorem cases_714a6aeecc12_21 : Cases norm_714a6aeecc12_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生产经营单位应当依照安全生产法的规定，开展或者委托第三方对从业人员开展安全生产教育和培训。 -/
def norm_714a6aeecc12_22 : Norm := ⟨"生产经营单位", "依照安全生产法的规定，开展或者委托第三方对从业人员开展安全生产教育和培训", .require⟩
theorem cases_714a6aeecc12_22 : Cases norm_714a6aeecc12_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市级负有安全生产监督管理职责的部门应当加强对本行业、领域安全生产工作的指导，组织拟定安全生产地方标准、管理规范，并督促生产经营单位落实，推进本行业、领域的安全生产标准化工作。 -/
def norm_714a6aeecc12_43 : Norm := ⟨"市级负有安全生产监督管理职责的部门", "加强对本行业、领域安全生产工作的指导，组织拟定安全生产地方标准、管理规范，并督促生产经营单位落实，推进本行业、领域的安全生产标准化工作", .require⟩
theorem cases_714a6aeecc12_43 : Cases norm_714a6aeecc12_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　负有安全生产监督管理职责的部门应当建立健全重大危险源备案制度，加强对重大危险源的监督管理工作。 -/
def norm_714a6aeecc12_45 : Norm := ⟨"负有安全生产监督管理职责的部门", "建立健全重大危险源备案制度，加强对重大危险源的监督管理工作", .require⟩
theorem cases_714a6aeecc12_45 : Cases norm_714a6aeecc12_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　生产经营单位应当制定本单位生产安全事故应急救援预案，与市、区人民政府组织制定的生产安全事故应急救援预案相衔接，并定期组织演练。 -/
def norm_714a6aeecc12_55 : Norm := ⟨"生产经营单位", "制定本单位生产安全事故应急救援预案，与市、区人民政府组织制定的生产安全事故应急救援预案相衔接，并定期组织演练", .require⟩
theorem cases_714a6aeecc12_55 : Cases norm_714a6aeecc12_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　负有安全生产监督管理职责的部门应当定期统计本行业、领域生产安全事故情况，并将有关情况报告同级应急管理部门。 -/
def norm_714a6aeecc12_57 : Norm := ⟨"负有安全生产监督管理职责的部门", "定期统计本行业、领域生产安全事故情况，并将有关情况报告同级应急管理部门", .require⟩
theorem cases_714a6aeecc12_57 : Cases norm_714a6aeecc12_57 .aligned .opposed := obligation _ _

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
-/
/- 原文节选　第十二条　宗教团体应当按照法律、法规、规章和本团体章程的规定，建立健全组织机构、管理制度，完善民主决策机制。 -/
def norm_30bb351ee42a_12 : Norm := ⟨"宗教团体", "按照法律、法规、规章和本团体章程的规定，建立健全组织机构、管理制度，完善民主决策机制", .require⟩
theorem cases_30bb351ee42a_12 : Cases norm_30bb351ee42a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　宗教团体应当协助人民政府贯彻落实法律、法规、规章和政策，培养、认定、管理宗教教职人员，对宗教教职人员和信教公民进行爱国主义和法治教育，引导宗教教职人员和信教公民增强国家意识、法治意识、公民意识。 -/
def norm_30bb351ee42a_13 : Norm := ⟨"宗教团体", "协助人民政府贯彻落实法律、法规、规章和政策，培养、认定、管理宗教教职人员，对宗教教职人员和信教公民进行爱国主义和法治教育，引导宗教教职人员和信教公民增强国家意识、法治意识、公民意识", .require⟩
theorem cases_30bb351ee42a_13 : Cases norm_30bb351ee42a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　宗教团体应当充分利用本市文化资源，进行宗教文化、宗教典籍研究，开展宗教思想建设，深入挖掘宗教教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释。 -/
def norm_30bb351ee42a_14 : Norm := ⟨"宗教团体", "充分利用本市文化资源，进行宗教文化、宗教典籍研究，开展宗教思想建设，深入挖掘宗教教义教规中有利于社会和谐、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释", .require⟩
theorem cases_30bb351ee42a_14 : Cases norm_30bb351ee42a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市宗教团体应当依法履行宗教院校办学主体责任，加强对所设立宗教院校的日常管理和指导监督。 -/
def norm_30bb351ee42a_16 : Norm := ⟨"市宗教团体", "依法履行宗教院校办学主体责任，加强对所设立宗教院校的日常管理和指导监督", .require⟩
theorem cases_30bb351ee42a_16 : Cases norm_30bb351ee42a_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　宗教团体应当加强自建网络平台建设和管理，指导、监督宗教院校、宗教活动场所依法开展互联网宗教信息服务，规范宗教教职人员在互联网上发布信息的行为。 -/
def norm_30bb351ee42a_36 : Norm := ⟨"宗教团体", "加强自建网络平台建设和管理，指导、监督宗教院校、宗教活动场所依法开展互联网宗教信息服务，规范宗教教职人员在互联网上发布信息的行为", .require⟩
theorem cases_30bb351ee42a_36 : Cases norm_30bb351ee42a_36 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
-/
/- 原文节选　第七条　社会组织和个人应当为适龄儿童、少年接受义务教育创造良好环境。 -/
def norm_92bcc0147d61_7 : Norm := ⟨"社会组织和个人", "为适龄儿童、少年接受义务教育创造良好环境", .require⟩
theorem cases_92bcc0147d61_7 : Cases norm_92bcc0147d61_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校不得组织学生参加商业性活动。 -/
def norm_92bcc0147d61_15 : Norm := ⟨"学校", "组织学生参加商业性活动", .forbid⟩
theorem cases_92bcc0147d61_15 : Cases norm_92bcc0147d61_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　市教育行政部门应当会同市人民政府有关部门及区、县人民政府根据城市总体规划、土地利用总体规划，组织编制教育设施专项规划，保障义务教育设施建设用地，并报市人民政府批准。 -/
def norm_92bcc0147d61_16 : Norm := ⟨"市教育行政部门", "会同市人民政府有关部门及区、县人民政府根据城市总体规划、土地利用总体规划，组织编制教育设施专项规划，保障义务教育设施建设用地，并报市人民政府批准", .require⟩
theorem cases_92bcc0147d61_16 : Cases norm_92bcc0147d61_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市教育行政部门应当会同有关行政部门根据国家有关规定和教育教学的需要，制定学校的办学条件标准。 -/
def norm_92bcc0147d61_17 : Norm := ⟨"市教育行政部门", "会同有关行政部门根据国家有关规定和教育教学的需要，制定学校的办学条件标准", .require⟩
theorem cases_92bcc0147d61_17 : Cases norm_92bcc0147d61_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　学校应当建立健全校舍、消防、卫生等安全制度和应急机制，加强管理，及时消除隐患，预防发生事故。 -/
def norm_92bcc0147d61_26 : Norm := ⟨"学校", "建立健全校舍、消防、卫生等安全制度和应急机制，加强管理，及时消除隐患，预防发生事故", .require⟩
theorem cases_92bcc0147d61_26 : Cases norm_92bcc0147d61_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当按照有关法律、法规、规章的规定，建立学生管理制度，制定学生行为规范。 -/
def norm_92bcc0147d61_30 : Norm := ⟨"学校", "按照有关法律、法规、规章的规定，建立学生管理制度，制定学生行为规范", .require⟩
theorem cases_92bcc0147d61_30 : Cases norm_92bcc0147d61_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　教育行政部门应当推动城乡之间和区域内教育设施和设备、课程、人才等资源共享，提高资源使用效益。 -/
def norm_92bcc0147d61_31 : Norm := ⟨"教育行政部门", "推动城乡之间和区域内教育设施和设备、课程、人才等资源共享，提高资源使用效益", .require⟩
theorem cases_92bcc0147d61_31 : Cases norm_92bcc0147d61_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　教育行政部门和学校应当加强教学研究和教育科研工作，推进教育创新。 -/
def norm_92bcc0147d61_39 : Norm := ⟨"教育行政部门和学校", "加强教学研究和教育科研工作，推进教育创新", .require⟩
theorem cases_92bcc0147d61_39 : Cases norm_92bcc0147d61_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　教育行政部门应当按照国家要求推进教学内容与方式、考试、招生和质量评价制度等改革，建立健全义务教育质量监控体系和教学指导体系。 -/
def norm_92bcc0147d61_40 : Norm := ⟨"教育行政部门", "按照国家要求推进教学内容与方式、考试、招生和质量评价制度等改革，建立健全义务教育质量监控体系和教学指导体系", .require⟩
theorem cases_92bcc0147d61_40 : Cases norm_92bcc0147d61_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　学校应当把德育放在首位，寓德育于教育教学之中，加强对学生的法制教育，促进学生养成良好的思想品德和行为习惯。 -/
def norm_92bcc0147d61_42 : Norm := ⟨"学校", "把德育放在首位，寓德育于教育教学之中，加强对学生的法制教育，促进学生养成良好的思想品德和行为习惯", .require⟩
theorem cases_92bcc0147d61_42 : Cases norm_92bcc0147d61_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　学校应当按照素质教育的要求，组织学生开展体育、文艺、科技和社会实践活动，有计划地组织学生参观博物馆、科技馆、纪念馆和爱国主义教育基地等场馆。 -/
def norm_92bcc0147d61_43 : Norm := ⟨"学校", "按照素质教育的要求，组织学生开展体育、文艺、科技和社会实践活动，有计划地组织学生参观博物馆、科技馆、纪念馆和爱国主义教育基地等场馆", .require⟩
theorem cases_92bcc0147d61_43 : Cases norm_92bcc0147d61_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　教育行政部门应当按照国家规定，加强对教科书选用的监督和管理。 -/
def norm_92bcc0147d61_45 : Norm := ⟨"教育行政部门", "按照国家规定，加强对教科书选用的监督和管理", .require⟩
theorem cases_92bcc0147d61_45 : Cases norm_92bcc0147d61_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市财政行政部门应当会同市教育行政部门制定高于国家标准的学生人均公用经费标准，并按照本市实现教育现代化的要求，根据经济和社会发展状况适时调整。 -/
def norm_92bcc0147d61_47 : Norm := ⟨"市财政行政部门", "会同市教育行政部门制定高于国家标准的学生人均公用经费标准，并按照本市实现教育现代化的要求，根据经济和社会发展状况适时调整", .require⟩
theorem cases_92bcc0147d61_47 : Cases norm_92bcc0147d61_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　教育督导机构应当对本级人民政府的有关部门和下级人民政府履行义务教育工作职责情况进行督导，并对实施义务教育的学校和其他教育机构进行督导。 -/
def norm_92bcc0147d61_51 : Norm := ⟨"教育督导机构", "对本级人民政府的有关部门和下级人民政府履行义务教育工作职责情况进行督导，并对实施义务教育的学校和其他教育机构进行督导", .require⟩
theorem cases_92bcc0147d61_51 : Cases norm_92bcc0147d61_51 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0569bc359300d
-/
/- 原文节选　第五条　本市各级人民代表大会代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。 -/
def norm_c2c574d595ee_5 : Norm := ⟨"本市各级人民代表大会代表", "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督", .require⟩
theorem cases_c2c574d595ee_5 : Cases norm_c2c574d595ee_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　本市各级人民代表大会代表应当忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。 -/
def norm_c2c574d595ee_6 : Norm := ⟨"本市各级人民代表大会代表", "忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量", .require⟩
theorem cases_c2c574d595ee_6 : Cases norm_c2c574d595ee_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　本市各级人民代表大会代表应当与原选区选民或者原选举单位和人民群众保持密切联系，通过多种方式，听取和反映他们的意见和要求，充分发挥在发展全过程人民民主中的作用，当好党和国家联系人民群众的桥梁。 -/
def norm_c2c574d595ee_30 : Norm := ⟨"本市各级人民代表大会代表", "与原选区选民或者原选举单位和人民群众保持密切联系，通过多种方式，听取和反映他们的意见和要求，充分发挥在发展全过程人民民主中的作用，当好党和国家联系人民群众的桥梁", .require⟩
theorem cases_c2c574d595ee_30 : Cases norm_c2c574d595ee_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　常务委员会应当为代表密切与原选区选民或者原选举单位和人民群众的联系提供保障，畅通代表听取和反映人民群众意见和要求的渠道。 -/
def norm_c2c574d595ee_34 : Norm := ⟨"常务委员会", "为代表密切与原选区选民或者原选举单位和人民群众的联系提供保障，畅通代表听取和反映人民群众意见和要求的渠道", .require⟩
theorem cases_c2c574d595ee_34 : Cases norm_c2c574d595ee_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　常务委员会应当制定年度代表工作计划，依法统筹组织和安排代表履职活动，增强代表履职活动的计划性、组织性和规范性。 -/
def norm_c2c574d595ee_40 : Norm := ⟨"常务委员会", "制定年度代表工作计划，依法统筹组织和安排代表履职活动，增强代表履职活动的计划性、组织性和规范性", .require⟩
theorem cases_c2c574d595ee_40 : Cases norm_c2c574d595ee_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　常务委员会应当采取多种方式同本级人民代表大会代表保持联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与。 -/
def norm_c2c574d595ee_41 : Norm := ⟨"常务委员会", "采取多种方式同本级人民代表大会代表保持联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与", .require⟩
theorem cases_c2c574d595ee_41 : Cases norm_c2c574d595ee_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　代表应当坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象。 -/
def norm_c2c574d595ee_51 : Norm := ⟨"代表", "坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象", .require⟩
theorem cases_c2c574d595ee_51 : Cases norm_c2c574d595ee_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　代表应当采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督。 -/
def norm_c2c574d595ee_52 : Norm := ⟨"代表", "采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督", .require⟩
theorem cases_c2c574d595ee_52 : Cases norm_c2c574d595ee_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　代表应当正确处理从事个人职业活动与执行代表职务的关系。 -/
def norm_c2c574d595ee_53 : Norm := ⟨"代表", "正确处理从事个人职业活动与执行代表职务的关系", .require⟩
theorem cases_c2c574d595ee_53 : Cases norm_c2c574d595ee_53 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648841c2856b8e
-/
/- 原文节选　第二条　本市各级人民政府应当将农业技术推广工作纳入国民经济和社会发展计划，加强领导，稳定机构，增加经费，更新装备，促进农业技术推广事业的发展。 -/
def norm_d0c79d6bb059_2 : Norm := ⟨"本市各级人民政府", "将农业技术推广工作纳入国民经济和社会发展计划，加强领导，稳定机构，增加经费，更新装备，促进农业技术推广事业的发展", .require⟩
theorem cases_d0c79d6bb059_2 : Cases norm_d0c79d6bb059_2 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级农业技术推广机构应当充实队伍，定编、定员。 -/
def norm_d0c79d6bb059_8 : Norm := ⟨"各级农业技术推广机构", "充实队伍，定编、定员", .require⟩
theorem cases_d0c79d6bb059_8 : Cases norm_d0c79d6bb059_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农业技术推广机构应当引导和协助农业劳动者应用新品种、新技术、新成果。 -/
def norm_d0c79d6bb059_15 : Norm := ⟨"农业技术推广机构", "引导和协助农业劳动者应用新品种、新技术、新成果", .require⟩
theorem cases_d0c79d6bb059_15 : Cases norm_d0c79d6bb059_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当保障农业技术推广机构的办公场所、试验基地、生产资料和其他财产不受侵占。 -/
def norm_d0c79d6bb059_25 : Norm := ⟨"各级人民政府", "保障农业技术推广机构的办公场所、试验基地、生产资料和其他财产不受侵占", .require⟩
theorem cases_d0c79d6bb059_25 : Cases norm_d0c79d6bb059_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级农业技术推广行政部门应当为农业技术推广人员接受继续教育，提高技术业务水平创造必要的条件。 -/
def norm_d0c79d6bb059_26 : Norm := ⟨"各级农业技术推广行政部门", "为农业技术推广人员接受继续教育，提高技术业务水平创造必要的条件", .require⟩
theorem cases_d0c79d6bb059_26 : Cases norm_d0c79d6bb059_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当采取措施，保障和改善从事农业技术推广工作的专业科技人员的工作条件和生活条件，改善他们的待遇，依照国家规定给予补贴，保持专业科技人员的稳定。 -/
def norm_d0c79d6bb059_27 : Norm := ⟨"各级人民政府", "采取措施，保障和改善从事农业技术推广工作的专业科技人员的工作条件和生活条件，改善他们的待遇，依照国家规定给予补贴，保持专业科技人员的稳定", .require⟩
theorem cases_d0c79d6bb059_27 : Cases norm_d0c79d6bb059_27 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
-/
/- 原文节选　第六条　市和区人民政府应当将促进农民专业合作社发展与本地区农业及相关产业发展相结合，加强统筹协调，创新工作机制，及时组织农业农村部门和其他有关部门、有关组织制定政策，加大财政、科技和人才支持，落实金融、税收优惠政策，完善农业社会化服务体系。 -/
def norm_964a54902e2e_6 : Norm := ⟨"市和区人民政府", "将促进农民专业合作社发展与本地区农业及相关产业发展相结合，加强统筹协调，创新工作机制，及时组织农业农村部门和其他有关部门、有关组织制定政策，加大财政、科技和人才支持，落实金融、税收优惠政策，完善农业社会化服务体系", .require⟩
theorem cases_964a54902e2e_6 : Cases norm_964a54902e2e_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市和区人民政府应当建立由有关部门和机构参加的促进农民专业合作社发展的联席会议制度，研究和协调解决农民专业合作社发展中的重大问题。 -/
def norm_964a54902e2e_26 : Norm := ⟨"市和区人民政府", "建立由有关部门和机构参加的促进农民专业合作社发展的联席会议制度，研究和协调解决农民专业合作社发展中的重大问题", .require⟩
theorem cases_964a54902e2e_26 : Cases norm_964a54902e2e_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市场监督管理部门应当将农民专业合作社信息纳入本市法人基础数据库，为相关部门及组织统一提供基础数据的共享交换服务。 -/
def norm_964a54902e2e_29 : Norm := ⟨"市场监督管理部门", "将农民专业合作社信息纳入本市法人基础数据库，为相关部门及组织统一提供基础数据的共享交换服务", .require⟩
theorem cases_964a54902e2e_29 : Cases norm_964a54902e2e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市和区人民政府应当推进新型农业社会化服务体系建设，支持各类农业社会化服务组织为农民专业合作社发展提供市场营销、科技推广、人才引进、农资供应、农业信息、农村金融和保险等服务。 -/
def norm_964a54902e2e_32 : Norm := ⟨"市和区人民政府", "推进新型农业社会化服务体系建设，支持各类农业社会化服务组织为农民专业合作社发展提供市场营销、科技推广、人才引进、农资供应、农业信息、农村金融和保险等服务", .require⟩
theorem cases_964a54902e2e_32 : Cases norm_964a54902e2e_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　政策性金融机构应当采取多种形式为农民专业合作社提供信贷服务。 -/
def norm_964a54902e2e_40 : Norm := ⟨"政策性金融机构", "采取多种形式为农民专业合作社提供信贷服务", .require⟩
theorem cases_964a54902e2e_40 : Cases norm_964a54902e2e_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　政策性农业保险机构应当开发适合农民专业合作社特点的保险产品。 -/
def norm_964a54902e2e_42 : Norm := ⟨"政策性农业保险机构", "开发适合农民专业合作社特点的保险产品", .require⟩
theorem cases_964a54902e2e_42 : Cases norm_964a54902e2e_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　本市各级人民政府应当采取措施鼓励各类人才到农民专业合作社工作。 -/
def norm_964a54902e2e_43 : Norm := ⟨"本市各级人民政府", "采取措施鼓励各类人才到农民专业合作社工作", .require⟩
theorem cases_964a54902e2e_43 : Cases norm_964a54902e2e_43 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
-/
/- 原文节选　第九条　饲养动物的单位和个人应当履行动物疫病强制免疫义务，按照强制免疫计划和技术规范对动物实施免疫接种，并按照国家有关规定建立免疫档案、加施畜禽标识，保证可追溯。 -/
def norm_d211d8a36e15_9 : Norm := ⟨"饲养动物的单位和个人", "履行动物疫病强制免疫义务，按照强制免疫计划和技术规范对动物实施免疫接种，并按照国家有关规定建立免疫档案、加施畜禽标识，保证可追溯", .require⟩
theorem cases_d211d8a36e15_9 : Cases norm_d211d8a36e15_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　饲养犬只的单位和个人应当按照本市有关规定，定期对犬只进行狂犬病免疫接种，领取免疫证明、标识。 -/
def norm_d211d8a36e15_10 : Norm := ⟨"饲养犬只的单位和个人", "按照本市有关规定，定期对犬只进行狂犬病免疫接种，领取免疫证明、标识", .require⟩
theorem cases_d211d8a36e15_10 : Cases norm_d211d8a36e15_10 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
-/
/- 原文节选　第九条　市反恐怖主义工作领导机构应当与在京中央机关、企业事业单位、驻京部队等建立对接协调机制，加强信息沟通和工作协作，遇有重大问题及时向国家反恐怖主义工作领导机构请示报告。 -/
def norm_51829f9577e9_9 : Norm := ⟨"市反恐怖主义工作领导机构", "与在京中央机关、企业事业单位、驻京部队等建立对接协调机制，加强信息沟通和工作协作，遇有重大问题及时向国家反恐怖主义工作领导机构请示报告", .require⟩
theorem cases_51829f9577e9_9 : Cases norm_51829f9577e9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公安机关应当会同有关部门按照国家和本市有关规定，确定防范恐怖袭击的重点目标，并实行分级分类管理。 -/
def norm_51829f9577e9_13 : Norm := ⟨"公安机关", "会同有关部门按照国家和本市有关规定，确定防范恐怖袭击的重点目标，并实行分级分类管理", .require⟩
theorem cases_51829f9577e9_13 : Cases norm_51829f9577e9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市轨道交通营运单位应当依法落实反恐怖主义安全防范措施，承担轨道交通运营安全管理责任，加强安全检查和保卫工作，选择具有保安资质的单位具体实施安全检查，并对安全检查单位进行管理，发现问题的及时整改。 -/
def norm_51829f9577e9_17 : Norm := ⟨"城市轨道交通营运单位", "依法落实反恐怖主义安全防范措施，承担轨道交通运营安全管理责任，加强安全检查和保卫工作，选择具有保安资质的单位具体实施安全检查，并对安全检查单位进行管理，发现问题的及时整改", .require⟩
theorem cases_51829f9577e9_17 : Cases norm_51829f9577e9_17 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国国家通用语言文字法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bdcb44c97
-/
/- 原文节选　第三条　本市各级人民政府应当采取措施推广普通话和推行规范汉字。 -/
def norm_99d9be40e227_3 : Norm := ⟨"本市各级人民政府", "采取措施推广普通话和推行规范汉字", .require⟩
theorem cases_99d9be40e227_3 : Cases norm_99d9be40e227_3 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
-/
/- 原文节选　第九条　教育行政部门应当将国防教育列入工作计划，并对学校的国防教育工作定期进行考核。 -/
def norm_18b6bf551313_9 : Norm := ⟨"教育行政部门", "将国防教育列入工作计划，并对学校的国防教育工作定期进行考核", .require⟩
theorem cases_18b6bf551313_9 : Cases norm_18b6bf551313_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级各类学校应当将国防教育纳入工作和教学计划，根据全民国防教育大纲和本市有关规定，开展国防教育。 -/
def norm_18b6bf551313_10 : Norm := ⟨"各级各类学校", "将国防教育纳入工作和教学计划，根据全民国防教育大纲和本市有关规定，开展国防教育", .require⟩
theorem cases_18b6bf551313_10 : Cases norm_18b6bf551313_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　国家机关应当根据工作性质和特点，采取国防知识讲座、军事日活动等形式，有计划地对工作人员进行国防教育。 -/
def norm_18b6bf551313_14 : Norm := ⟨"国家机关", "根据工作性质和特点，采取国防知识讲座、军事日活动等形式，有计划地对工作人员进行国防教育", .require⟩
theorem cases_18b6bf551313_14 : Cases norm_18b6bf551313_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　企业事业组织应当将国防教育列入职工教育计划，根据负有国防教育职责部门的安排和要求，组织本单位人员开展国防教育。 -/
def norm_18b6bf551313_16 : Norm := ⟨"企业事业组织", "将国防教育列入职工教育计划，根据负有国防教育职责部门的安排和要求，组织本单位人员开展国防教育", .require⟩
theorem cases_18b6bf551313_16 : Cases norm_18b6bf551313_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级各类学校应当按照有关规定，在本单位的经费中列支学生国防教育经费，落实师资、教材和课时，保障对学生进行国防教育的需要。 -/
def norm_18b6bf551313_21 : Norm := ⟨"各级各类学校", "按照有关规定，在本单位的经费中列支学生国防教育经费，落实师资、教材和课时，保障对学生进行国防教育的需要", .require⟩
theorem cases_18b6bf551313_21 : Cases norm_18b6bf551313_21 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
-/
/- 原文节选　第十七条　居民选举委员会应当在选举日前组织居民委员会成员候选人与居民见面，介绍候选人情况，由候选人介绍履行职责的设想，回答居民提出的问题。 -/
def norm_d951e40849cc_17 : Norm := ⟨"居民选举委员会", "在选举日前组织居民委员会成员候选人与居民见面，介绍候选人情况，由候选人介绍履行职责的设想，回答居民提出的问题", .require⟩
theorem cases_d951e40849cc_17 : Cases norm_d951e40849cc_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　居民委员会应当依法召集居民会议、居民代表会议。 -/
def norm_d951e40849cc_24 : Norm := ⟨"居民委员会", "依法召集居民会议、居民代表会议", .require⟩
theorem cases_d951e40849cc_24 : Cases norm_d951e40849cc_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　居民委员会应当在广泛征集居民意见的基础上，结合本社区实际情况，提出制定或者修改居民自治章程、居民公约的建议。 -/
def norm_d951e40849cc_25 : Norm := ⟨"居民委员会", "在广泛征集居民意见的基础上，结合本社区实际情况，提出制定或者修改居民自治章程、居民公约的建议", .require⟩
theorem cases_d951e40849cc_25 : Cases norm_d951e40849cc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　居民委员会应当实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各种工作制度。 -/
def norm_d951e40849cc_27 : Norm := ⟨"居民委员会", "实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各种工作制度", .require⟩
theorem cases_d951e40849cc_27 : Cases norm_d951e40849cc_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　居民委员会应当实行居务公开制度，按照规定及时公布相关事项，接受居民的监督。 -/
def norm_d951e40849cc_28 : Norm := ⟨"居民委员会", "实行居务公开制度，按照规定及时公布相关事项，接受居民的监督", .require⟩
theorem cases_d951e40849cc_28 : Cases norm_d951e40849cc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　居民委员会和居务监督委员会应当建立居务档案。 -/
def norm_d951e40849cc_32 : Norm := ⟨"居民委员会和居务监督委员会", "建立居务档案", .require⟩
theorem cases_d951e40849cc_32 : Cases norm_d951e40849cc_32 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
-/
/- 原文节选　第二十一条　用人单位应当严格执行有关女职工劳动保护的法律、法规，保护女职工的安全和健康。 -/
def norm_608c67bfe4b5_21 : Norm := ⟨"用人单位", "严格执行有关女职工劳动保护的法律、法规，保护女职工的安全和健康", .require⟩
theorem cases_608c67bfe4b5_21 : Cases norm_608c67bfe4b5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　本市各级人民政府应当按照国家规定发展社会保险、社会救助和社会福利事业，保障妇女享有社会保险、社会救助和社会福利等权益。 -/
def norm_608c67bfe4b5_22 : Norm := ⟨"本市各级人民政府", "按照国家规定发展社会保险、社会救助和社会福利事业，保障妇女享有社会保险、社会救助和社会福利等权益", .require⟩
theorem cases_608c67bfe4b5_22 : Cases norm_608c67bfe4b5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　用人单位应当执行国家和本市有关规定，保障女职工生育费用和生育津贴的落实。 -/
def norm_608c67bfe4b5_23 : Norm := ⟨"用人单位", "执行国家和本市有关规定，保障女职工生育费用和生育津贴的落实", .require⟩
theorem cases_608c67bfe4b5_23 : Cases norm_608c67bfe4b5_23 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
-/
/- 原文节选　第十四条　任何组织和个人不得随意撤销、合并工会组织。 -/
def norm_b6dee3f2f244_14 : Norm := ⟨"任何组织和个人", "随意撤销、合并工会组织", .forbid⟩
theorem cases_b6dee3f2f244_14 : Cases norm_b6dee3f2f244_14 .opposed .aligned := prohibition _ _

/- 原文节选　第四十三条　公司应当依照《中华人民共和国公司法》等有关规定，建立职工董事和职工监事制度。 -/
def norm_b6dee3f2f244_43 : Norm := ⟨"公司", "依照《中华人民共和国公司法》等有关规定，建立职工董事和职工监事制度", .require⟩
theorem cases_b6dee3f2f244_43 : Cases norm_b6dee3f2f244_43 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
-/
/- 原文节选　第四条　市和区人民政府应当将文物保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_d7fd767c9e16_4 : Norm := ⟨"市和区人民政府", "将文物保护事业纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_d7fd767c9e16_4 : Cases norm_d7fd767c9e16_4 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市文物部门应当会同市规划和自然资源部门，根据史料、普查资料等对本市行政区域内有可能集中埋藏文物的地区划定地下文物埋藏区，报市人民政府核定并公布。 -/
def norm_d7fd767c9e16_18 : Norm := ⟨"市文物部门", "会同市规划和自然资源部门，根据史料、普查资料等对本市行政区域内有可能集中埋藏文物的地区划定地下文物埋藏区，报市人民政府核定并公布", .require⟩
theorem cases_d7fd767c9e16_18 : Cases norm_d7fd767c9e16_18 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
-/
/- 原文节选　第十六条　村民选举委员会应当在选举日前组织村民委员会成员候选人与村民见面，介绍候选人情况，由候选人介绍履行职责的设想，回答村民提出的问题。 -/
def norm_7a1c3c943ebe_16 : Norm := ⟨"村民选举委员会", "在选举日前组织村民委员会成员候选人与村民见面，介绍候选人情况，由候选人介绍履行职责的设想，回答村民提出的问题", .require⟩
theorem cases_7a1c3c943ebe_16 : Cases norm_7a1c3c943ebe_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　村民委员会应当依法召集村民会议、村民代表会议。 -/
def norm_7a1c3c943ebe_25 : Norm := ⟨"村民委员会", "依法召集村民会议、村民代表会议", .require⟩
theorem cases_7a1c3c943ebe_25 : Cases norm_7a1c3c943ebe_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　村民委员会应当在广泛征集村民意见的基础上，结合本村实际情况，提出制定或者修改村民自治章程、村规民约的建议。 -/
def norm_7a1c3c943ebe_26 : Norm := ⟨"村民委员会", "在广泛征集村民意见的基础上，结合本村实际情况，提出制定或者修改村民自治章程、村规民约的建议", .require⟩
theorem cases_7a1c3c943ebe_26 : Cases norm_7a1c3c943ebe_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　村民委员会应当实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各种工作制度。 -/
def norm_7a1c3c943ebe_29 : Norm := ⟨"村民委员会", "实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全各种工作制度", .require⟩
theorem cases_7a1c3c943ebe_29 : Cases norm_7a1c3c943ebe_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　村民委员会应当实行村务公开制度，按照规定及时公布相关事项，接受村民的监督。 -/
def norm_7a1c3c943ebe_30 : Norm := ⟨"村民委员会", "实行村务公开制度，按照规定及时公布相关事项，接受村民的监督", .require⟩
theorem cases_7a1c3c943ebe_30 : Cases norm_7a1c3c943ebe_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　村民委员会和村务监督委员会应当建立村务档案。 -/
def norm_7a1c3c943ebe_33 : Norm := ⟨"村民委员会和村务监督委员会", "建立村务档案", .require⟩
theorem cases_7a1c3c943ebe_33 : Cases norm_7a1c3c943ebe_33 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
-/
/- 原文节选　第四条　本市各级人民政府应当加强对档案工作的领导，把档案事业的建设列入国民经济和社会发展计划，重视档案宣传教育，根据档案事业发展的需要完善各类档案机构，确定必要的人员编制，保障档案事业经费并将其列入财政预算，逐年增加对档案事业的投入。 -/
def norm_0a6927abf77a_4 : Norm := ⟨"本市各级人民政府", "加强对档案工作的领导，把档案事业的建设列入国民经济和社会发展计划，重视档案宣传教育，根据档案事业发展的需要完善各类档案机构，确定必要的人员编制，保障档案事业经费并将其列入财政预算，逐年增加对档案事业的投入", .require⟩
theorem cases_0a6927abf77a_4 : Cases norm_0a6927abf77a_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各单位应当加强对本单位档案工作的领导，根据需要设置档案机构或者配备档案工作人员，提供必要条件，保障档案工作的正常开展。 -/
def norm_0a6927abf77a_5 : Norm := ⟨"各单位", "加强对本单位档案工作的领导，根据需要设置档案机构或者配备档案工作人员，提供必要条件，保障档案工作的正常开展", .require⟩
theorem cases_0a6927abf77a_5 : Cases norm_0a6927abf77a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　档案工作人员应当忠于职守，遵纪守法，热情服务，具备专业知识，并依法接受档案专业继续教育。 -/
def norm_0a6927abf77a_10 : Norm := ⟨"档案工作人员", "忠于职守，遵纪守法，热情服务，具备专业知识，并依法接受档案专业继续教育", .require⟩
theorem cases_0a6927abf77a_10 : Cases norm_0a6927abf77a_10 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
-/
/- 原文节选　第九条　园林绿化部门应当会同规划和自然资源部门依据国土空间规划编制本行政区域的林地保护利用规划，作为林地确认、用途管制以及优化林地结构布局、补充林地管理的重要依据。 -/
def norm_663cc1b16af1_9 : Norm := ⟨"园林绿化部门", "会同规划和自然资源部门依据国土空间规划编制本行政区域的林地保护利用规划，作为林地确认、用途管制以及优化林地结构布局、补充林地管理的重要依据", .require⟩
theorem cases_663cc1b16af1_9 : Cases norm_663cc1b16af1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　园林绿化部门应当每五年组织森林资源专项调查，每年开展森林资源变化情况监测，建立森林资源数据库，定期向社会公布调查监测数据。 -/
def norm_663cc1b16af1_10 : Norm := ⟨"园林绿化部门", "每五年组织森林资源专项调查，每年开展森林资源变化情况监测，建立森林资源数据库，定期向社会公布调查监测数据", .require⟩
theorem cases_663cc1b16af1_10 : Cases norm_663cc1b16af1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　林业经营者应当落实林业有害生物防治责任，做好日常监测巡查。 -/
def norm_663cc1b16af1_16 : Norm := ⟨"林业经营者", "落实林业有害生物防治责任，做好日常监测巡查", .require⟩
theorem cases_663cc1b16af1_16 : Cases norm_663cc1b16af1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当制定并公布本市重点保护野生植物名录，报国务院备案。 -/
def norm_663cc1b16af1_18 : Norm := ⟨"市人民政府", "制定并公布本市重点保护野生植物名录，报国务院备案", .require⟩
theorem cases_663cc1b16af1_18 : Cases norm_663cc1b16af1_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　园林绿化部门应当完善林木废弃物处置利用措施，引导林业经营者合理回收林木废弃物，并进行资源化综合利用。 -/
def norm_663cc1b16af1_20 : Norm := ⟨"园林绿化部门", "完善林木废弃物处置利用措施，引导林业经营者合理回收林木废弃物，并进行资源化综合利用", .require⟩
theorem cases_663cc1b16af1_20 : Cases norm_663cc1b16af1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　区人民政府应当履行致敏花粉和杨柳飞絮防治属地责任，制定防治实施方案并组织落实。 -/
def norm_663cc1b16af1_21 : Norm := ⟨"区人民政府", "履行致敏花粉和杨柳飞絮防治属地责任，制定防治实施方案并组织落实", .require⟩
theorem cases_663cc1b16af1_21 : Cases norm_663cc1b16af1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　园林绿化部门应当编制森林经营规划，明确本行政区域森林经营的基本要求、目标任务、经营策略、保障措施，推动森林健康经营。 -/
def norm_663cc1b16af1_26 : Norm := ⟨"园林绿化部门", "编制森林经营规划，明确本行政区域森林经营的基本要求、目标任务、经营策略、保障措施，推动森林健康经营", .require⟩
theorem cases_663cc1b16af1_26 : Cases norm_663cc1b16af1_26 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
-/
/- 原文节选　第四条　市和区人民政府应当加强对残疾人事业的领导，制定专项发展规划，将残疾人事业纳入国民经济和社会发展规划，将残疾人事业所需经费列入财政预算并随国民经济发展和财政收入增长逐步增加，促进残疾人事业与经济、社会协调发展。 -/
def norm_d4c0b22ca88a_4 : Norm := ⟨"市和区人民政府", "加强对残疾人事业的领导，制定专项发展规划，将残疾人事业纳入国民经济和社会发展规划，将残疾人事业所需经费列入财政预算并随国民经济发展和财政收入增长逐步增加，促进残疾人事业与经济、社会协调发展", .require⟩
theorem cases_d4c0b22ca88a_4 : Cases norm_d4c0b22ca88a_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　本市各级人民政府应当保障残疾人依法参与管理国家事务，管理经济和文化事业，管理社会事务。 -/
def norm_d4c0b22ca88a_7 : Norm := ⟨"本市各级人民政府", "保障残疾人依法参与管理国家事务，管理经济和文化事业，管理社会事务", .require⟩
theorem cases_d4c0b22ca88a_7 : Cases norm_d4c0b22ca88a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　本市各级人民政府应当建立健全出生缺陷和残疾预防体系，有计划地开展残疾预防工作，宣传普及母婴保健和预防残疾的知识，完善产前检查制度，针对遗传、疾病、药物、事故、灾害、环境污染和其他致残因素，组织和动员社会力量，采取措施，预防残疾的发生和发展。 -/
def norm_d4c0b22ca88a_10 : Norm := ⟨"本市各级人民政府", "建立健全出生缺陷和残疾预防体系，有计划地开展残疾预防工作，宣传普及母婴保健和预防残疾的知识，完善产前检查制度，针对遗传、疾病、药物、事故、灾害、环境污染和其他致残因素，组织和动员社会力量，采取措施，预防残疾的发生和发展", .require⟩
theorem cases_d4c0b22ca88a_10 : Cases norm_d4c0b22ca88a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府和有关部门应当将残疾人康复纳入基本医疗卫生制度和基层医疗卫生服务体系，建立和完善以社区康复为基础、康复机构为骨干、残疾人家庭为依托的残疾人康复服务体系，保障残疾人享有康复服务的权利。 -/
def norm_d4c0b22ca88a_13 : Norm := ⟨"各级人民政府和有关部门", "将残疾人康复纳入基本医疗卫生制度和基层医疗卫生服务体系，建立和完善以社区康复为基础、康复机构为骨干、残疾人家庭为依托的残疾人康复服务体系，保障残疾人享有康复服务的权利", .require⟩
theorem cases_d4c0b22ca88a_13 : Cases norm_d4c0b22ca88a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　社区卫生服务机构应当按照设置标准配备康复基本设施和专业人员，开展康复工作。 -/
def norm_d4c0b22ca88a_14 : Norm := ⟨"社区卫生服务机构", "按照设置标准配备康复基本设施和专业人员，开展康复工作", .require⟩
theorem cases_d4c0b22ca88a_14 : Cases norm_d4c0b22ca88a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当创造条件，优先开展残疾儿童抢救性治疗和康复。 -/
def norm_d4c0b22ca88a_18 : Norm := ⟨"各级人民政府", "创造条件，优先开展残疾儿童抢救性治疗和康复", .require⟩
theorem cases_d4c0b22ca88a_18 : Cases norm_d4c0b22ca88a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市和区人民政府应当建立健全残疾人辅助器具服务体系，支持辅助器具产品研发和产业发展。 -/
def norm_d4c0b22ca88a_19 : Norm := ⟨"市和区人民政府", "建立健全残疾人辅助器具服务体系，支持辅助器具产品研发和产业发展", .require⟩
theorem cases_d4c0b22ca88a_19 : Cases norm_d4c0b22ca88a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当根据国家有关规定和本市实际情况确定向残疾人免费提供的基本公共卫生服务项目。 -/
def norm_d4c0b22ca88a_20 : Norm := ⟨"市人民政府", "根据国家有关规定和本市实际情况确定向残疾人免费提供的基本公共卫生服务项目", .require⟩
theorem cases_d4c0b22ca88a_20 : Cases norm_d4c0b22ca88a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市和区人民政府应当将残疾人教育作为本市教育事业的组成部分，统一规划，采取措施，完善残疾人教育体系，加强残疾人学前教育、高级中等以上教育机构建设，开展教育督导和评估，保障残疾人享有平等接受教育的权利。 -/
def norm_d4c0b22ca88a_22 : Norm := ⟨"市和区人民政府", "将残疾人教育作为本市教育事业的组成部分，统一规划，采取措施，完善残疾人教育体系，加强残疾人学前教育、高级中等以上教育机构建设，开展教育督导和评估，保障残疾人享有平等接受教育的权利", .require⟩
theorem cases_d4c0b22ca88a_22 : Cases norm_d4c0b22ca88a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　本市普通幼儿教育机构应当接收能适应其生活的残疾儿童。 -/
def norm_d4c0b22ca88a_24 : Norm := ⟨"本市普通幼儿教育机构", "接收能适应其生活的残疾儿童", .require⟩
theorem cases_d4c0b22ca88a_24 : Cases norm_d4c0b22ca88a_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府和有关部门应当健全和完善扶残助学制度，对残疾学生及经济困难的残疾人家庭的子女接受学校教育给予资助。 -/
def norm_d4c0b22ca88a_27 : Norm := ⟨"各级人民政府和有关部门", "健全和完善扶残助学制度，对残疾学生及经济困难的残疾人家庭的子女接受学校教育给予资助", .require⟩
theorem cases_d4c0b22ca88a_27 : Cases norm_d4c0b22ca88a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　教育部门应当有计划地举办特殊教育师范院校，在普通师范院校开设特殊教育专业，培养、培训特殊教育师资。 -/
def norm_d4c0b22ca88a_29 : Norm := ⟨"教育部门", "有计划地举办特殊教育师范院校，在普通师范院校开设特殊教育专业，培养、培训特殊教育师资", .require⟩
theorem cases_d4c0b22ca88a_29 : Cases norm_d4c0b22ca88a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当将有劳动能力和就业愿望的残疾人纳入就业困难群体范围，按照集中与分散相结合的方针，给予优惠扶持和特殊保护，创新就业方式，多渠道、多层次、多种形式促进残疾人就业，保障残疾人的劳动权利。 -/
def norm_d4c0b22ca88a_30 : Norm := ⟨"各级人民政府", "将有劳动能力和就业愿望的残疾人纳入就业困难群体范围，按照集中与分散相结合的方针，给予优惠扶持和特殊保护，创新就业方式，多渠道、多层次、多种形式促进残疾人就业，保障残疾人的劳动权利", .require⟩
theorem cases_d4c0b22ca88a_30 : Cases norm_d4c0b22ca88a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市和区人民政府应当统一规划，在社区组织建设残疾人职业康复劳动服务设施和庇护性劳动场所，安置智力残疾人、稳定期的精神残疾人。 -/
def norm_d4c0b22ca88a_36 : Norm := ⟨"市和区人民政府", "统一规划，在社区组织建设残疾人职业康复劳动服务设施和庇护性劳动场所，安置智力残疾人、稳定期的精神残疾人", .require⟩
theorem cases_d4c0b22ca88a_36 : Cases norm_d4c0b22ca88a_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　各级人民政府和有关部门应当创造条件，鼓励、帮助残疾人参加各种文化、体育、娱乐活动，保障残疾人基本公共文化权益。 -/
def norm_d4c0b22ca88a_40 : Norm := ⟨"各级人民政府和有关部门", "创造条件，鼓励、帮助残疾人参加各种文化、体育、娱乐活动，保障残疾人基本公共文化权益", .require⟩
theorem cases_d4c0b22ca88a_40 : Cases norm_d4c0b22ca88a_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　残疾职工及其所在单位应当依法参加社会保险。 -/
def norm_d4c0b22ca88a_45 : Norm := ⟨"残疾职工及其所在单位", "依法参加社会保险", .require⟩
theorem cases_d4c0b22ca88a_45 : Cases norm_d4c0b22ca88a_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当积极发展残疾人社会福利事业，建设残疾人福利服务设施，根据本地区经济社会发展水平，逐步提高残疾人福利水平。 -/
def norm_d4c0b22ca88a_48 : Norm := ⟨"各级人民政府", "积极发展残疾人社会福利事业，建设残疾人福利服务设施，根据本地区经济社会发展水平，逐步提高残疾人福利水平", .require⟩
theorem cases_d4c0b22ca88a_48 : Cases norm_d4c0b22ca88a_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府和有关部门应当统一规划，整合资源，利用社会福利机构为残疾人提供托养服务，并有计划地设立专门的残疾人托养机构。 -/
def norm_d4c0b22ca88a_49 : Norm := ⟨"各级人民政府和有关部门", "统一规划，整合资源，利用社会福利机构为残疾人提供托养服务，并有计划地设立专门的残疾人托养机构", .require⟩
theorem cases_d4c0b22ca88a_49 : Cases norm_d4c0b22ca88a_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　政府应当推动适合残疾人使用的信息交流无障碍技术和产品研发。 -/
def norm_d4c0b22ca88a_54 : Norm := ⟨"政府", "推动适合残疾人使用的信息交流无障碍技术和产品研发", .require⟩
theorem cases_d4c0b22ca88a_54 : Cases norm_d4c0b22ca88a_54 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　政府有关部门应当逐步增加无障碍公交车、出租车的数量，为残疾人出行提供方便。 -/
def norm_d4c0b22ca88a_55 : Norm := ⟨"政府有关部门", "逐步增加无障碍公交车、出租车的数量，为残疾人出行提供方便", .require⟩
theorem cases_d4c0b22ca88a_55 : Cases norm_d4c0b22ca88a_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　各级人民政府和有关部门应当依法为残疾人办理各项车务手续、使用残疾人专用车辆提供便利。 -/
def norm_d4c0b22ca88a_56 : Norm := ⟨"各级人民政府和有关部门", "依法为残疾人办理各项车务手续、使用残疾人专用车辆提供便利", .require⟩
theorem cases_d4c0b22ca88a_56 : Cases norm_d4c0b22ca88a_56 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
-/
/- 原文节选　第七条　婚检单位及其工作人员必须执行市人民政府制定的婚前医学检查的规定。 -/
def norm_2d953da17fac_7 : Norm := ⟨"婚检单位及其工作人员", "执行市人民政府制定的婚前医学检查的规定", .require⟩
theorem cases_2d953da17fac_7 : Cases norm_2d953da17fac_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　医疗保健机构应当建立孕产妇死亡和婴儿、围产儿死亡统计报告制度，并做好孕产妇、围产儿的死亡评审。 -/
def norm_2d953da17fac_13 : Norm := ⟨"医疗保健机构", "建立孕产妇死亡和婴儿、围产儿死亡统计报告制度，并做好孕产妇、围产儿的死亡评审", .require⟩
theorem cases_2d953da17fac_13 : Cases norm_2d953da17fac_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　医疗保健机构应当按照儿童保健工作常规对新生儿进行家庭访视，对婴儿进行定期健康检查和预防接种，并提供有关母乳喂养、合理膳食等科学育儿的知识。 -/
def norm_2d953da17fac_18 : Norm := ⟨"医疗保健机构", "按照儿童保健工作常规对新生儿进行家庭访视，对婴儿进行定期健康检查和预防接种，并提供有关母乳喂养、合理膳食等科学育儿的知识", .require⟩
theorem cases_2d953da17fac_18 : Cases norm_2d953da17fac_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　医疗保健机构应当开展婴儿常见病、多发病的防治工作，并提供眼、耳、口腔保健服务和与促进婴儿神经、精神发育相关的服务。 -/
def norm_2d953da17fac_20 : Norm := ⟨"医疗保健机构", "开展婴儿常见病、多发病的防治工作，并提供眼、耳、口腔保健服务和与促进婴儿神经、精神发育相关的服务", .require⟩
theorem cases_2d953da17fac_20 : Cases norm_2d953da17fac_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级医疗保健机构应当加强母婴保健专业队伍建设，根据所承担的任务配备专职母婴保健业务人员。 -/
def norm_2d953da17fac_28 : Norm := ⟨"各级医疗保健机构", "加强母婴保健专业队伍建设，根据所承担的任务配备专职母婴保健业务人员", .require⟩
theorem cases_2d953da17fac_28 : Cases norm_2d953da17fac_28 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
-/
/- 原文节选　第九条　民办学校应当贯彻国家的教育方针，实施素质教育，保证教育质量，培养符合本市经济社会发展需要的各类人才。 -/
def norm_637859406bb9_9 : Norm := ⟨"民办学校", "贯彻国家的教育方针，实施素质教育，保证教育质量，培养符合本市经济社会发展需要的各类人才", .require⟩
theorem cases_637859406bb9_9 : Cases norm_637859406bb9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　设立民办学校应当符合市和区、县经济社会发展以及教育发展的需求。 -/
def norm_637859406bb9_12 : Norm := ⟨"设立民办学校", "符合市和区、县经济社会发展以及教育发展的需求", .require⟩
theorem cases_637859406bb9_12 : Cases norm_637859406bb9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　民办学校应当建立教学培养方案、教学运行管理、教学质量监控等教学管理制度，保证教学质量。 -/
def norm_637859406bb9_19 : Norm := ⟨"民办学校", "建立教学培养方案、教学运行管理、教学质量监控等教学管理制度，保证教学质量", .require⟩
theorem cases_637859406bb9_19 : Cases norm_637859406bb9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　民办学校应当建立安全管理制度，履行相应的安全管理责任，做好校内安全管理工作。 -/
def norm_637859406bb9_21 : Norm := ⟨"民办学校", "建立安全管理制度，履行相应的安全管理责任，做好校内安全管理工作", .require⟩
theorem cases_637859406bb9_21 : Cases norm_637859406bb9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　民办学校应当依法建立财务、会计制度和资产管理制度，并按照国家有关规定设置会计账簿，依照《中华人民共和国会计法》和国家统一的会计制度进行会计核算，编制财务会计报告，委托社会审计机构依法进行审计，公布审计结果，并报审批机关备案。 -/
def norm_637859406bb9_22 : Norm := ⟨"民办学校", "依法建立财务、会计制度和资产管理制度，并按照国家有关规定设置会计账簿，依照《中华人民共和国会计法》和国家统一的会计制度进行会计核算，编制财务会计报告，委托社会审计机构依法进行审计，公布审计结果，并报审批机关备案", .require⟩
theorem cases_637859406bb9_22 : Cases norm_637859406bb9_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　政府有关部门应当保障民办学校在水、电、气等供给方面享有与公办学校同等的政策待遇。 -/
def norm_637859406bb9_34 : Norm := ⟨"政府有关部门", "保障民办学校在水、电、气等供给方面享有与公办学校同等的政策待遇", .require⟩
theorem cases_637859406bb9_34 : Cases norm_637859406bb9_34 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
-/
/- 原文节选　第四条　市和区人民政府应当加强对气象工作的领导和协调，将气象事业依法纳入同级国民经济和社会发展规划及财政预算，以保障其充分发挥为社会公众、政府决策和经济发展服务的功能。 -/
def norm_de0bb4aa3ade_4 : Norm := ⟨"市和区人民政府", "加强对气象工作的领导和协调，将气象事业依法纳入同级国民经济和社会发展规划及财政预算，以保障其充分发挥为社会公众、政府决策和经济发展服务的功能", .require⟩
theorem cases_de0bb4aa3ade_4 : Cases norm_de0bb4aa3ade_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市和区人民政府应当加强规划市区、新城、人口居住密集区、开发区和气象灾害多发区等重点区域的气象设施建设。 -/
def norm_de0bb4aa3ade_9 : Norm := ⟨"市和区人民政府", "加强规划市区、新城、人口居住密集区、开发区和气象灾害多发区等重点区域的气象设施建设", .require⟩
theorem cases_de0bb4aa3ade_9 : Cases norm_de0bb4aa3ade_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市和区气象主管机构应当采取多种形式，方便公众查询和获取气象信息。 -/
def norm_de0bb4aa3ade_16 : Norm := ⟨"市和区气象主管机构", "采取多种形式，方便公众查询和获取气象信息", .require⟩
theorem cases_de0bb4aa3ade_16 : Cases norm_de0bb4aa3ade_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和区人民政府应当加强气象灾害监测和预警系统建设，组织气象主管机构和其他有关部门，结合本地区气象灾害的特点，编制气象灾害防御规划，并采取有效措施，提高防御气象灾害的能力。 -/
def norm_de0bb4aa3ade_21 : Norm := ⟨"市和区人民政府", "加强气象灾害监测和预警系统建设，组织气象主管机构和其他有关部门，结合本地区气象灾害的特点，编制气象灾害防御规划，并采取有效措施，提高防御气象灾害的能力", .require⟩
theorem cases_de0bb4aa3ade_21 : Cases norm_de0bb4aa3ade_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市和区人民政府应当根据防御气象灾害的需要和气象灾害防御规划，制定气象灾害应急预案，并根据气象灾害的严重性和紧急程度启动相应的应急预案，避免或者减轻气象灾害。 -/
def norm_de0bb4aa3ade_22 : Norm := ⟨"市和区人民政府", "根据防御气象灾害的需要和气象灾害防御规划，制定气象灾害应急预案，并根据气象灾害的严重性和紧急程度启动相应的应急预案，避免或者减轻气象灾害", .require⟩
theorem cases_de0bb4aa3ade_22 : Cases norm_de0bb4aa3ade_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市和区气象主管机构应当组织对重大灾害性天气的跨地区、跨部门的联合监测和预报工作，并对重大气象灾害作出评估，为本级人民政府组织防御和减轻气象灾害提供决策依据。 -/
def norm_de0bb4aa3ade_23 : Norm := ⟨"市和区气象主管机构", "组织对重大灾害性天气的跨地区、跨部门的联合监测和预报工作，并对重大气象灾害作出评估，为本级人民政府组织防御和减轻气象灾害提供决策依据", .require⟩
theorem cases_de0bb4aa3ade_23 : Cases norm_de0bb4aa3ade_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和区人民政府应当根据干旱、冰雹等气象预报或者灾害性天气警报，按照《人工影响天气管理条例》规定，安排人工影响天气作业，防御或者减轻气象灾害。 -/
def norm_de0bb4aa3ade_27 : Norm := ⟨"市和区人民政府", "根据干旱、冰雹等气象预报或者灾害性天气警报，按照《人工影响天气管理条例》规定，安排人工影响天气作业，防御或者减轻气象灾害", .require⟩
theorem cases_de0bb4aa3ade_27 : Cases norm_de0bb4aa3ade_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市和区人民政府应当加强气候资源开发利用和保护工作，组织开发和推广效益显著的气候资源利用项目。 -/
def norm_de0bb4aa3ade_31 : Norm := ⟨"市和区人民政府", "加强气候资源开发利用和保护工作，组织开发和推广效益显著的气候资源利用项目", .require⟩
theorem cases_de0bb4aa3ade_31 : Cases norm_de0bb4aa3ade_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市气象主管机构应当加强气候资源的综合调查、区划工作，组织进行气候监测、分析、评价，并对可能引起气候恶化的大气成分进行监测，定期发布全市气候状况公报。 -/
def norm_de0bb4aa3ade_32 : Norm := ⟨"市气象主管机构", "加强气候资源的综合调查、区划工作，组织进行气候监测、分析、评价，并对可能引起气候恶化的大气成分进行监测，定期发布全市气候状况公报", .require⟩
theorem cases_de0bb4aa3ade_32 : Cases norm_de0bb4aa3ade_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　人工影响天气机构应当加强人工影响天气的科学技术研究，在适宜的气象条件下实施人工影响天气作业，开发云水资源，增加水资源量。 -/
def norm_de0bb4aa3ade_35 : Norm := ⟨"人工影响天气机构", "加强人工影响天气的科学技术研究，在适宜的气象条件下实施人工影响天气作业，开发云水资源，增加水资源量", .require⟩
theorem cases_de0bb4aa3ade_35 : Cases norm_de0bb4aa3ade_35 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c389f5d37ae
-/
/- 原文节选　第五条　各级人民政府应当将水资源开发、利用、节约、保护和管理工作纳入国民经济和社会发展规划和计划，增加资金投入，建立长期稳定的投入机制。 -/
def norm_2799126a165f_5 : Norm := ⟨"各级人民政府", "将水资源开发、利用、节约、保护和管理工作纳入国民经济和社会发展规划和计划，增加资金投入，建立长期稳定的投入机制", .require⟩
theorem cases_2799126a165f_5 : Cases norm_2799126a165f_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市水务部门应当会同有关部门和区人民政府依据国家的流域综合规划编制本市区域综合规划，报市人民政府或者其授权的部门批准，并报国务院水务部门备案。 -/
def norm_2799126a165f_9 : Norm := ⟨"市水务部门", "会同有关部门和区人民政府依据国家的流域综合规划编制本市区域综合规划，报市人民政府或者其授权的部门批准，并报国务院水务部门备案", .require⟩
theorem cases_2799126a165f_9 : Cases norm_2799126a165f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市水务部门应当会同有关部门按照区域或者自然地质单元，定期进行地下水分区评价，划分严重超采区、超采区和未超采区，报市人民政府批准后公布。 -/
def norm_2799126a165f_16 : Norm := ⟨"市水务部门", "会同有关部门按照区域或者自然地质单元，定期进行地下水分区评价，划分严重超采区、超采区和未超采区，报市人民政府批准后公布", .require⟩
theorem cases_2799126a165f_16 : Cases norm_2799126a165f_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当采取有效措施，保护植被和湿地，建设生态公益林，防治水土流失和水体污染，涵养和保护水资源。 -/
def norm_2799126a165f_28 : Norm := ⟨"各级人民政府", "采取有效措施，保护植被和湿地，建设生态公益林，防治水土流失和水体污染，涵养和保护水资源", .require⟩
theorem cases_2799126a165f_28 : Cases norm_2799126a165f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当按照有关法律、法规的规定，采取有效措施，加强对密云水库、怀柔水库、官厅水库及其上游、京密引水渠和其他饮用水水源地的保护管理，保证饮用水安全。 -/
def norm_2799126a165f_30 : Norm := ⟨"各级人民政府", "按照有关法律、法规的规定，采取有效措施，加强对密云水库、怀柔水库、官厅水库及其上游、京密引水渠和其他饮用水水源地的保护管理，保证饮用水安全", .require⟩
theorem cases_2799126a165f_30 : Cases norm_2799126a165f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　生态环境部门应当会同水务部门按照水功能区对水质的要求和水体的自然净化能力，核定水域的纳污能力，提出该水域的限制排污总量意见。 -/
def norm_2799126a165f_32 : Norm := ⟨"生态环境部门", "会同水务部门按照水功能区对水质的要求和水体的自然净化能力，核定水域的纳污能力，提出该水域的限制排污总量意见", .require⟩
theorem cases_2799126a165f_32 : Cases norm_2799126a165f_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当按照北京城市总体规划，建设市政基础设施，完善排水设施和污水处理设施，实现雨水、污水分流。 -/
def norm_2799126a165f_34 : Norm := ⟨"各级人民政府", "按照北京城市总体规划，建设市政基础设施，完善排水设施和污水处理设施，实现雨水、污水分流", .require⟩
theorem cases_2799126a165f_34 : Cases norm_2799126a165f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市水务部门应当会同发展改革部门，根据全市水资源利用总量控制指标、经济技术条件等，制定年度生产生活用水计划及水资源配置方案，对全市的年度用水实行总量控制。 -/
def norm_2799126a165f_38 : Norm := ⟨"市水务部门", "会同发展改革部门，根据全市水资源利用总量控制指标、经济技术条件等，制定年度生产生活用水计划及水资源配置方案，对全市的年度用水实行总量控制", .require⟩
theorem cases_2799126a165f_38 : Cases norm_2799126a165f_38 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
-/
/- 原文节选　第十五条　市渔业行政主管部门应当会同市水务部门、环境保护部门确定水库捕捞的船网工具控制指标。 -/
def norm_a9d6f84a4a88_15 : Norm := ⟨"市渔业行政主管部门", "会同市水务部门、环境保护部门确定水库捕捞的船网工具控制指标", .require⟩
theorem cases_a9d6f84a4a88_15 : Cases norm_a9d6f84a4a88_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　渔业行政主管部门应当根据生产的需要，组织苗种生产，引进、推广优良品种，进行技术指导和其他服务工作。 -/
def norm_a9d6f84a4a88_18 : Norm := ⟨"渔业行政主管部门", "根据生产的需要，组织苗种生产，引进、推广优良品种，进行技术指导和其他服务工作", .require⟩
theorem cases_a9d6f84a4a88_18 : Cases norm_a9d6f84a4a88_18 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
-/
/- 原文节选　第十四条　矿山企业必须对职工进行安全教育、培训。 -/
def norm_290ebfbcc630_14 : Norm := ⟨"矿山企业", "对职工进行安全教育、培训", .require⟩
theorem cases_290ebfbcc630_14 : Cases norm_290ebfbcc630_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　矿山企业的特种作业人员必须接受专门技术培训，经考核合格取得操作资格证书后，方可上岗作业。 -/
def norm_290ebfbcc630_15 : Norm := ⟨"矿山企业的特种作业人员", "接受专门技术培训，经考核合格取得操作资格证书后，方可上岗作业", .require⟩
theorem cases_290ebfbcc630_15 : Cases norm_290ebfbcc630_15 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
-/
/- 原文节选　第十五条　市突发事件应急委员会应当组织编制突发事件应急预案的制定规范，明确应急预案的体系构成、主要内容、制定和审批程序、管理责任与要求等。 -/
def norm_c747a087ce4a_15 : Norm := ⟨"市突发事件应急委员会", "组织编制突发事件应急预案的制定规范，明确应急预案的体系构成、主要内容、制定和审批程序、管理责任与要求等", .require⟩
theorem cases_c747a087ce4a_15 : Cases norm_c747a087ce4a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　本市国家机关应当建立应急管理培训制度，针对不同对象确定教育内容、考核标准，增强国家机关工作人员的安全意识，提高其应对突发事件的决策和处置能力。 -/
def norm_c747a087ce4a_25 : Norm := ⟨"本市国家机关", "建立应急管理培训制度，针对不同对象确定教育内容、考核标准，增强国家机关工作人员的安全意识，提高其应对突发事件的决策和处置能力", .require⟩
theorem cases_c747a087ce4a_25 : Cases norm_c747a087ce4a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　本市各级各类学校应当将应急知识教育纳入教学内容，根据学生的年龄和认知能力，采取多种形式开展应急知识教育，培养学生的安全意识和自救与互救能力。 -/
def norm_c747a087ce4a_27 : Norm := ⟨"本市各级各类学校", "将应急知识教育纳入教学内容，根据学生的年龄和认知能力，采取多种形式开展应急知识教育，培养学生的安全意识和自救与互救能力", .require⟩
theorem cases_c747a087ce4a_27 : Cases norm_c747a087ce4a_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当建立统一的突发事件信息系统，汇集、储存、分析、传输有关突发事件的信息，并逐步实现与国务院及其部门突发事件信息系统的互联互通。 -/
def norm_c747a087ce4a_35 : Norm := ⟨"市人民政府", "建立统一的突发事件信息系统，汇集、储存、分析、传输有关突发事件的信息，并逐步实现与国务院及其部门突发事件信息系统的互联互通", .require⟩
theorem cases_c747a087ce4a_35 : Cases norm_c747a087ce4a_35 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
-/
/- 原文节选　第十二条　职业学校和职业培训机构应当对受教育者加强思想政治教育、职业道德教育和职业知识、职业技能教育，保证教育质量，对学业成绩合格者颁发相应的学历证书或者培训证书。 -/
def norm_27499f068498_12 : Norm := ⟨"职业学校和职业培训机构", "对受教育者加强思想政治教育、职业道德教育和职业知识、职业技能教育，保证教育质量，对学业成绩合格者颁发相应的学历证书或者培训证书", .require⟩
theorem cases_27499f068498_12 : Cases norm_27499f068498_12 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
-/
/- 原文节选　第四条　市和区人民政府应当将节能工作纳入国民经济和社会发展规划、年度计划，并组织编制和实施节能中长期专项规划、年度节能计划。 -/
def norm_5f0023bddd78_4 : Norm := ⟨"市和区人民政府", "将节能工作纳入国民经济和社会发展规划、年度计划，并组织编制和实施节能中长期专项规划、年度节能计划", .require⟩
theorem cases_5f0023bddd78_4 : Cases norm_5f0023bddd78_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市和区人民政府应当根据经济和社会发展的需要，调整产业结构、企业结构、产品结构和能源消费结构，加快发展低能耗的高新技术产业、服务业、现代制造业和节能环保产业，限制发展高耗能产业，提高能源利用效率。 -/
def norm_5f0023bddd78_5 : Norm := ⟨"市和区人民政府", "根据经济和社会发展的需要，调整产业结构、企业结构、产品结构和能源消费结构，加快发展低能耗的高新技术产业、服务业、现代制造业和节能环保产业，限制发展高耗能产业，提高能源利用效率", .require⟩
theorem cases_5f0023bddd78_5 : Cases norm_5f0023bddd78_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市发展改革部门应当会同有关部门和社会组织，开展节能宣传和教育，通过国民教育和培训体系、节能宣传周、节能社区、节能家庭、志愿者服务等形式，普及节能科学知识，增强公众的节能意识，倡导节约型的消费方式。 -/
def norm_5f0023bddd78_8 : Norm := ⟨"市发展改革部门", "会同有关部门和社会组织，开展节能宣传和教育，通过国民教育和培训体系、节能宣传周、节能社区、节能家庭、志愿者服务等形式，普及节能科学知识，增强公众的节能意识，倡导节约型的消费方式", .require⟩
theorem cases_5f0023bddd78_8 : Cases norm_5f0023bddd78_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人应当依法履行节能义务，有权举报浪费能源的违法行为。 -/
def norm_5f0023bddd78_22 : Norm := ⟨"任何单位和个人", "依法履行节能义务，有权举报浪费能源的违法行为", .require⟩
theorem cases_5f0023bddd78_22 : Cases norm_5f0023bddd78_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　用能单位应当加强用能管理，采取技术上可行、经济上合理及环境和社会可承受的措施，降低能源消耗，减少排放，有效、合理地利用能源，制止能源浪费。 -/
def norm_5f0023bddd78_23 : Norm := ⟨"用能单位", "加强用能管理，采取技术上可行、经济上合理及环境和社会可承受的措施，降低能源消耗，减少排放，有效、合理地利用能源，制止能源浪费", .require⟩
theorem cases_5f0023bddd78_23 : Cases norm_5f0023bddd78_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　用能单位应当加强能源计量管理，按照规定配备和使用经依法检定合格的能源计量器具，记录和汇总能源计量原始数据，确保数据真实、完整。 -/
def norm_5f0023bddd78_25 : Norm := ⟨"用能单位", "加强能源计量管理，按照规定配备和使用经依法检定合格的能源计量器具，记录和汇总能源计量原始数据，确保数据真实、完整", .require⟩
theorem cases_5f0023bddd78_25 : Cases norm_5f0023bddd78_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供热单位应当加强供热系统节能管理，对供热系统进行定期检查、维护和更新改造，提高供热系统效率。 -/
def norm_5f0023bddd78_26 : Norm := ⟨"供热单位", "加强供热系统节能管理，对供热系统进行定期检查、维护和更新改造，提高供热系统效率", .require⟩
theorem cases_5f0023bddd78_26 : Cases norm_5f0023bddd78_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　能源生产经营单位不得向本单位职工无偿提供能源。 -/
def norm_5f0023bddd78_27 : Norm := ⟨"能源生产经营单位", "向本单位职工无偿提供能源", .forbid⟩
theorem cases_5f0023bddd78_27 : Cases norm_5f0023bddd78_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　电网企业应当按照国家规定的并网技术标准，加强电网建设，提高吸纳可再生能源电力的能力，为可再生能源发电提供上网服务。 -/
def norm_5f0023bddd78_30 : Norm := ⟨"电网企业", "按照国家规定的并网技术标准，加强电网建设，提高吸纳可再生能源电力的能力，为可再生能源发电提供上网服务", .require⟩
theorem cases_5f0023bddd78_30 : Cases norm_5f0023bddd78_30 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　重点用能单位应当设立能源管理岗位，按照国家规定的条件聘任能源管理负责人，并报所在地的区发展改革部门和有关部门备案。 -/
def norm_5f0023bddd78_50 : Norm := ⟨"重点用能单位", "设立能源管理岗位，按照国家规定的条件聘任能源管理负责人，并报所在地的区发展改革部门和有关部门备案", .require⟩
theorem cases_5f0023bddd78_50 : Cases norm_5f0023bddd78_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市和区人民政府应当把节能技术研究开发作为政府科技投入的重点领域，支持开展节能技术应用研究，开发节能共性和关键技术，促进节能技术创新与成果转化。 -/
def norm_5f0023bddd78_52 : Norm := ⟨"市和区人民政府", "把节能技术研究开发作为政府科技投入的重点领域，支持开展节能技术应用研究，开发节能共性和关键技术，促进节能技术创新与成果转化", .require⟩
theorem cases_5f0023bddd78_52 : Cases norm_5f0023bddd78_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　市人民政府应当安排节能专项资金，支持节能技术研究开发、节能技术和产品的示范与推广、重点节能工程的实施、节能技术改造、节能宣传培训、信息服务和表彰奖励等。 -/
def norm_5f0023bddd78_56 : Norm := ⟨"市人民政府", "安排节能专项资金，支持节能技术研究开发、节能技术和产品的示范与推广、重点节能工程的实施、节能技术改造、节能宣传培训、信息服务和表彰奖励等", .require⟩
theorem cases_5f0023bddd78_56 : Cases norm_5f0023bddd78_56 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
-/
/- 原文节选　第六十二条　高速公路管理机构应当保证高速公路安全防护设施的齐全有效，及时清理发生故障的车辆和其他障碍，劝阻禁限车辆、行人从收费站或者服务区进入高速公路。 -/
def norm_b63be49b9f98_62 : Norm := ⟨"高速公路管理机构", "保证高速公路安全防护设施的齐全有效，及时清理发生故障的车辆和其他障碍，劝阻禁限车辆、行人从收费站或者服务区进入高速公路", .require⟩
theorem cases_b63be49b9f98_62 : Cases norm_b63be49b9f98_62 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　本市各级人民政府应当本着预防与减少交通事故，保证道路交通安全、畅通的原则，组织制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件的应急预案。 -/
def norm_b63be49b9f98_75 : Norm := ⟨"本市各级人民政府", "本着预防与减少交通事故，保证道路交通安全、畅通的原则，组织制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全的突发事件的应急预案", .require⟩
theorem cases_b63be49b9f98_75 : Cases norm_b63be49b9f98_75 .aligned .opposed := obligation _ _

/- 原文节选　第七十九条　公安机关交通管理部门应当加强对交通警察的管理，提高交通警察的素质和道路交通管理水平。 -/
def norm_b63be49b9f98_79 : Norm := ⟨"公安机关交通管理部门", "加强对交通警察的管理，提高交通警察的素质和道路交通管理水平", .require⟩
theorem cases_b63be49b9f98_79 : Cases norm_b63be49b9f98_79 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
-/
/- 原文节选　第七条　市和区人民政府应当依据国民经济和社会发展计划，按照城市防洪的要求编制防洪规划。 -/
def norm_48a8b1488034_7 : Norm := ⟨"市和区人民政府", "依据国民经济和社会发展计划，按照城市防洪的要求编制防洪规划", .require⟩
theorem cases_48a8b1488034_7 : Cases norm_48a8b1488034_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府及其水行政主管部门应当按照防洪规划，疏浚河流、湖泊，加固堤防，加强水库、闸坝等防洪工程设施建设和维护，巩固和提高防洪能力。 -/
def norm_48a8b1488034_13 : Norm := ⟨"各级人民政府及其水行政主管部门", "按照防洪规划，疏浚河流、湖泊，加固堤防，加强水库、闸坝等防洪工程设施建设和维护，巩固和提高防洪能力", .require⟩
theorem cases_48a8b1488034_13 : Cases norm_48a8b1488034_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当加强水土保持工作，采取综合治理措施，对泥石流易发区、矿山采空区和山洪可能诱发山体滑坡、崩塌区进行治理，加强监管。 -/
def norm_48a8b1488034_24 : Norm := ⟨"各级人民政府", "加强水土保持工作，采取综合治理措施，对泥石流易发区、矿山采空区和山洪可能诱发山体滑坡、崩塌区进行治理，加强监管", .require⟩
theorem cases_48a8b1488034_24 : Cases norm_48a8b1488034_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当组织有关部门和企业、事业单位做好防汛抗洪物资的储备。 -/
def norm_48a8b1488034_38 : Norm := ⟨"各级人民政府", "组织有关部门和企业、事业单位做好防汛抗洪物资的储备", .require⟩
theorem cases_48a8b1488034_38 : Cases norm_48a8b1488034_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市和区人民政府应当加强非工程防洪措施建设，按照国家规定建立以信息采集、通讯、计算机网络和决策支持为主要内容的防汛指挥系统。 -/
def norm_48a8b1488034_40 : Norm := ⟨"市和区人民政府", "加强非工程防洪措施建设，按照国家规定建立以信息采集、通讯、计算机网络和决策支持为主要内容的防汛指挥系统", .require⟩
theorem cases_48a8b1488034_40 : Cases norm_48a8b1488034_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当保证实施防洪规划和防洪年度计划所需资金。 -/
def norm_48a8b1488034_42 : Norm := ⟨"各级人民政府", "保证实施防洪规划和防洪年度计划所需资金", .require⟩
theorem cases_48a8b1488034_42 : Cases norm_48a8b1488034_42 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
-/
/- 原文节选　第四条　市地震工作主管部门应当会同有关部门编制本市防震减灾规划，报市人民政府批准。 -/
def norm_a031177a6e8e_4 : Norm := ⟨"市地震工作主管部门", "会同有关部门编制本市防震减灾规划，报市人民政府批准", .require⟩
theorem cases_a031177a6e8e_4 : Cases norm_a031177a6e8e_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市地震工作主管部门应当会同农业、林业、水务、气象、国土等部门建立地震宏观异常现象会商机制，对相关情报、信息进行共享、会商处理。 -/
def norm_a031177a6e8e_8 : Norm := ⟨"市地震工作主管部门", "会同农业、林业、水务、气象、国土等部门建立地震宏观异常现象会商机制，对相关情报、信息进行共享、会商处理", .require⟩
theorem cases_a031177a6e8e_8 : Cases norm_a031177a6e8e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市规划主管部门应当会同市地震、应急管理等部门，组织编制本市地震应急避难场所规划。 -/
def norm_a031177a6e8e_18 : Norm := ⟨"市规划主管部门", "会同市地震、应急管理等部门，组织编制本市地震应急避难场所规划", .require⟩
theorem cases_a031177a6e8e_18 : Cases norm_a031177a6e8e_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市地震工作主管部门应当按照国家和本市规定，会同有关部门进行地震风险评估。 -/
def norm_a031177a6e8e_20 : Norm := ⟨"市地震工作主管部门", "按照国家和本市规定，会同有关部门进行地震风险评估", .require⟩
theorem cases_a031177a6e8e_20 : Cases norm_a031177a6e8e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　本市各级人民政府及其工作部门应当制定本行政区域或者本部门的地震应急预案。 -/
def norm_a031177a6e8e_22 : Norm := ⟨"本市各级人民政府及其工作部门", "制定本行政区域或者本部门的地震应急预案", .require⟩
theorem cases_a031177a6e8e_22 : Cases norm_a031177a6e8e_22 .aligned .opposed := obligation _ _

/- 《北京市审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c064657f94
-/
/- 原文节选　第四条　审计机关应当对本级预算执行和被审计单位的财政收支、财务收支及相关经济活动的绩效进行审计。 -/
def norm_acffbde165ae_4 : Norm := ⟨"审计机关", "对本级预算执行和被审计单位的财政收支、财务收支及相关经济活动的绩效进行审计", .require⟩
theorem cases_acffbde165ae_4 : Cases norm_acffbde165ae_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市和区人民政府应当建立公共资金、国有资产、国有资源的监督协调机制，统筹安排审计等监督计划，有效利用监督结果，共享监督管理信息。 -/
def norm_acffbde165ae_5 : Norm := ⟨"市和区人民政府", "建立公共资金、国有资产、国有资源的监督协调机制，统筹安排审计等监督计划，有效利用监督结果，共享监督管理信息", .require⟩
theorem cases_acffbde165ae_5 : Cases norm_acffbde165ae_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　政府有关部门应当按照审计机关的要求及时、完整、准确地提供与审计工作有关的电子数据和计算机技术文档等资料。 -/
def norm_acffbde165ae_11 : Norm := ⟨"政府有关部门", "按照审计机关的要求及时、完整、准确地提供与审计工作有关的电子数据和计算机技术文档等资料", .require⟩
theorem cases_acffbde165ae_11 : Cases norm_acffbde165ae_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　被审计单位应当加强对内部审计工作的领导，按照国家有关规定建立健全内部审计制度，根据需要设立内部审计机构或者配备内部审计人员。 -/
def norm_acffbde165ae_12 : Norm := ⟨"被审计单位", "加强对内部审计工作的领导，按照国家有关规定建立健全内部审计制度，根据需要设立内部审计机构或者配备内部审计人员", .require⟩
theorem cases_acffbde165ae_12 : Cases norm_acffbde165ae_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　被审计单位应当按照规定时间整改审计查出的问题，将整改情况报告审计机关，同时向本级人民政府或者有关主管机关、单位报告，并按照规定向社会公布。 -/
def norm_acffbde165ae_14 : Norm := ⟨"被审计单位", "按照规定时间整改审计查出的问题，将整改情况报告审计机关，同时向本级人民政府或者有关主管机关、单位报告，并按照规定向社会公布", .require⟩
theorem cases_acffbde165ae_14 : Cases norm_acffbde165ae_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市和区人民政府应当建立审计整改联动机制。 -/
def norm_acffbde165ae_15 : Norm := ⟨"市和区人民政府", "建立审计整改联动机制", .require⟩
theorem cases_acffbde165ae_15 : Cases norm_acffbde165ae_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　审计机关应当对审计工作中发现的问题加强分析研究，将涉及宏观性、普遍性、政策性的问题和制度建设方面的问题向本级人民政府报告，并提出改进建议。 -/
def norm_acffbde165ae_16 : Norm := ⟨"审计机关", "对审计工作中发现的问题加强分析研究，将涉及宏观性、普遍性、政策性的问题和制度建设方面的问题向本级人民政府报告，并提出改进建议", .require⟩
theorem cases_acffbde165ae_16 : Cases norm_acffbde165ae_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和区人民政府及其有关部门应当根据工作需要，充分运用审计报告、专项审计调查报告。 -/
def norm_acffbde165ae_17 : Norm := ⟨"市和区人民政府及其有关部门", "根据工作需要，充分运用审计报告、专项审计调查报告", .require⟩
theorem cases_acffbde165ae_17 : Cases norm_acffbde165ae_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和区人民政府应当每年向本级人民代表大会常务委员会提出审计工作报告。 -/
def norm_acffbde165ae_20 : Norm := ⟨"市和区人民政府", "每年向本级人民代表大会常务委员会提出审计工作报告", .require⟩
theorem cases_acffbde165ae_20 : Cases norm_acffbde165ae_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市和区人民政府应当年底前向本级人民代表大会常务委员会提出审计查出问题整改情况报告。 -/
def norm_acffbde165ae_21 : Norm := ⟨"市和区人民政府", "年底前向本级人民代表大会常务委员会提出审计查出问题整改情况报告", .require⟩
theorem cases_acffbde165ae_21 : Cases norm_acffbde165ae_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　审计机关应当加强审计队伍建设，提高审计人员的综合素质、依法审计能力和审计专业化水平。 -/
def norm_acffbde165ae_25 : Norm := ⟨"审计机关", "加强审计队伍建设，提高审计人员的综合素质、依法审计能力和审计专业化水平", .require⟩
theorem cases_acffbde165ae_25 : Cases norm_acffbde165ae_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　审计机关应当建立健全审计质量分级控制制度，实现从审计组到总审计师、审计机关负责人对审计业务的分级质量控制。 -/
def norm_acffbde165ae_26 : Norm := ⟨"审计机关", "建立健全审计质量分级控制制度，实现从审计组到总审计师、审计机关负责人对审计业务的分级质量控制", .require⟩
theorem cases_acffbde165ae_26 : Cases norm_acffbde165ae_26 .aligned .opposed := obligation _ _

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
-/
/- 原文节选　第十四条　小规模食品生产经营者应当在生产经营场所显著位置公示许可证或者备案证明、从业人员健康证明。 -/
def norm_02061cc0a627_14 : Norm := ⟨"小规模食品生产经营者", "在生产经营场所显著位置公示许可证或者备案证明、从业人员健康证明", .require⟩
theorem cases_02061cc0a627_14 : Cases norm_02061cc0a627_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　小规模食品生产经营者应当对食品添加剂实行专区（柜）存放，并有专用的称量器具。 -/
def norm_02061cc0a627_16 : Norm := ⟨"小规模食品生产经营者", "对食品添加剂实行专区（柜）存放，并有专用的称量器具", .require⟩
theorem cases_02061cc0a627_16 : Cases norm_02061cc0a627_16 .aligned .opposed := obligation _ _

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
-/
/- 已复核分支 · 原文节选　第三十条　学生违反管理制度的，学校应当予以批评教育，但不得责令学生转学、退学或者开除学生。 -/
/- 仅核对学生违反管理制度时，学校责令转学、责令退学或开除中的任一禁止行为。批评教育义务另核。各输入均为已查明事实，未命中不推出其他分支的结论。 -/
def schoolExclusion_92bcc0147d61_30 (breach forcesTransfer forcesWithdrawal expels : Bool) : Bool :=
  breach && (forcesTransfer || (forcesWithdrawal || expels))
theorem schoolExclusion_92bcc0147d61_30_iff (breach forcesTransfer forcesWithdrawal expels : Bool) :
    schoolExclusion_92bcc0147d61_30 breach forcesTransfer forcesWithdrawal expels = true ↔
      breach = true ∧ (forcesTransfer = true ∨ (forcesWithdrawal = true ∨ expels = true)) := by
  simp [schoolExclusion_92bcc0147d61_30]
example : schoolExclusion_92bcc0147d61_30 true false false true = true := by decide
example : schoolExclusion_92bcc0147d61_30 false false false true = false := by decide
example : schoolExclusion_92bcc0147d61_30 true true false false = true := by decide
example : schoolExclusion_92bcc0147d61_30 true false false false = false := by decide
example : schoolExclusion_92bcc0147d61_30 true false true false = true := by decide

end LocalLaw.Duty
