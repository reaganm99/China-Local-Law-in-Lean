import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
-/
/- 原文节选　第十三条　听证机构应当在听证会举行七日前向听证陈述人送达听证会通知和相关听证材料，并为其查阅相关资料提供便利。 -/
def norm_159bd244cdb1_13 : Norm := ⟨"听证机构", "在听证会举行七日前向听证陈述人送达听证会通知和相关听证材料，并为其查阅相关资料提供便利", .require⟩
theorem cases_159bd244cdb1_13 : Cases norm_159bd244cdb1_13 .aligned .opposed := obligation _ _

/- 《长沙市公路管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128729da630a1
-/
/- 原文节选　第九条　公路管理机构应当依照国务院交通主管部门规定的技术规范和操作规程，做好公路养护工作，及时修复破损的路段，保持公路完好、平整、畅通。 -/
def norm_6a80de6dc6a8_9 : Norm := ⟨"公路管理机构", "依照国务院交通主管部门规定的技术规范和操作规程，做好公路养护工作，及时修复破损的路段，保持公路完好、平整、畅通", .require⟩
theorem cases_6a80de6dc6a8_9 : Cases norm_6a80de6dc6a8_9 .aligned .opposed := obligation _ _

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
-/
/- 原文节选　第五条　教育行政部门应当会同自然资源和规划行政部门依据国土空间总体规划编制中小学校、幼儿园用地相关的专项规划。 -/
def norm_d68ae3c5c176_5 : Norm := ⟨"教育行政部门", "会同自然资源和规划行政部门依据国土空间总体规划编制中小学校、幼儿园用地相关的专项规划", .require⟩
theorem cases_d68ae3c5c176_5 : Cases norm_d68ae3c5c176_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　任何单位和个人不得在中小学校、幼儿园规划用地上兴建、扩建与教育无关的永久性建筑物、构筑物和其他设施。 -/
def norm_d68ae3c5c176_7 : Norm := ⟨"任何单位和个人", "在中小学校、幼儿园规划用地上兴建、扩建与教育无关的永久性建筑物、构筑物和其他设施", .forbid⟩
theorem cases_d68ae3c5c176_7 : Cases norm_d68ae3c5c176_7 .opposed .aligned := prohibition _ _

/- 《长沙市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d19224d90
-/
/- 原文节选　第二十二条　公益性社会团体和公益性非营利的事业单位应当依据有关法律、法规的规定，将其开展的慈善活动信息及时公开，并按国家规定将信息报送当地民政部门。 -/
def norm_34afc8529bbb_22 : Norm := ⟨"公益性社会团体和公益性非营利的事业单位", "依据有关法律、法规的规定，将其开展的慈善活动信息及时公开，并按国家规定将信息报送当地民政部门", .require⟩
theorem cases_34afc8529bbb_22 : Cases norm_34afc8529bbb_22 .aligned .opposed := obligation _ _

/- 《长沙市株树桥水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282673c368fe
-/
/- 原文节选　第四条　长沙市人民政府及浏阳市人民政府应当加强对株树桥水库饮用水水源保护工作的领导，编制株树桥水库饮用水水源保护规划，将株树桥水库饮用水水源保护工作纳入国民经济和社会发展规划，安排专项保护经费，建立对水源保护区的补偿、补助机制。 -/
def norm_d35091af297d_4 : Norm := ⟨"长沙市人民政府及浏阳市人民政府", "加强对株树桥水库饮用水水源保护工作的领导，编制株树桥水库饮用水水源保护规划，将株树桥水库饮用水水源保护工作纳入国民经济和社会发展规划，安排专项保护经费，建立对水源保护区的补偿、补助机制", .require⟩
theorem cases_d35091af297d_4 : Cases norm_d35091af297d_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　水行政主管部门应当做好水土保持和水质监测工作，依据流域规划和株树桥水库饮用水水资源供求规划，制定水量分配方案和年度水量调度计划。 -/
def norm_d35091af297d_13 : Norm := ⟨"水行政主管部门", "做好水土保持和水质监测工作，依据流域规划和株树桥水库饮用水水资源供求规划，制定水量分配方案和年度水量调度计划", .require⟩
theorem cases_d35091af297d_13 : Cases norm_d35091af297d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　环境保护行政主管部门应当对株树桥水库饮用水水源的环境质量状况进行定期监测，依据株树桥水库饮用水水源保护目标，制定株树桥水库保护区防治污染方案，并监督实施。 -/
def norm_d35091af297d_14 : Norm := ⟨"环境保护行政主管部门", "对株树桥水库饮用水水源的环境质量状况进行定期监测，依据株树桥水库饮用水水源保护目标，制定株树桥水库保护区防治污染方案，并监督实施", .require⟩
theorem cases_d35091af297d_14 : Cases norm_d35091af297d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　林业行政主管部门应当加强集水区域内水源涵养林和湿地的保护和管理，提高水体自净能力。 -/
def norm_d35091af297d_15 : Norm := ⟨"林业行政主管部门", "加强集水区域内水源涵养林和湿地的保护和管理，提高水体自净能力", .require⟩
theorem cases_d35091af297d_15 : Cases norm_d35091af297d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　卫生行政主管部门应当制定株树桥水库突发公共卫生事件应急预案，并对株树桥水库饮用水水源的卫生状况进行定期监测。 -/
def norm_d35091af297d_16 : Norm := ⟨"卫生行政主管部门", "制定株树桥水库突发公共卫生事件应急预案，并对株树桥水库饮用水水源的卫生状况进行定期监测", .require⟩
theorem cases_d35091af297d_16 : Cases norm_d35091af297d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　农业行政主管部门应当加强对集水区域内农药、化肥等农用化学物资的监管，防止农药、化肥污染饮用水水源。 -/
def norm_d35091af297d_17 : Norm := ⟨"农业行政主管部门", "加强对集水区域内农药、化肥等农用化学物资的监管，防止农药、化肥污染饮用水水源", .require⟩
theorem cases_d35091af297d_17 : Cases norm_d35091af297d_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　株树桥水库管理机构应当维护大坝和水体安全，防止公共卫生事件发生和水体富营养化。 -/
def norm_d35091af297d_19 : Norm := ⟨"株树桥水库管理机构", "维护大坝和水体安全，防止公共卫生事件发生和水体富营养化", .require⟩
theorem cases_d35091af297d_19 : Cases norm_d35091af297d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　浏阳市人民政府应当对集水区域内的生产企业加强管理。 -/
def norm_d35091af297d_22 : Norm := ⟨"浏阳市人民政府", "对集水区域内的生产企业加强管理", .require⟩
theorem cases_d35091af297d_22 : Cases norm_d35091af297d_22 .aligned .opposed := obligation _ _

/- 《岳麓山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06017026a37e5
-/
/- 原文节选　第四条　市人民政府应当将风景名胜区的保护纳入国民经济和社会发展规划，多渠道筹措风景名胜区的保护资金。 -/
def norm_b07c18552faf_4 : Norm := ⟨"市人民政府", "将风景名胜区的保护纳入国民经济和社会发展规划，多渠道筹措风景名胜区的保护资金", .require⟩
theorem cases_b07c18552faf_4 : Cases norm_b07c18552faf_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　风景名胜区范围内的各单位应当保护好本单位内的风景名胜资源，服从岳麓山风景名胜区管理机构对风景名胜资源的统一管理。 -/
def norm_b07c18552faf_6 : Norm := ⟨"风景名胜区范围内的各单位", "保护好本单位内的风景名胜资源，服从岳麓山风景名胜区管理机构对风景名胜资源的统一管理", .require⟩
theorem cases_b07c18552faf_6 : Cases norm_b07c18552faf_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　岳麓山风景名胜区管理机构应当根据岳麓山风景名胜区总体规划编制各景区、景点的详细规划、专项规划，在广泛征求意见后，按照国家有关规定报批，并向社会公布。 -/
def norm_b07c18552faf_8 : Norm := ⟨"岳麓山风景名胜区管理机构", "根据岳麓山风景名胜区总体规划编制各景区、景点的详细规划、专项规划，在广泛征求意见后，按照国家有关规定报批，并向社会公布", .require⟩
theorem cases_b07c18552faf_8 : Cases norm_b07c18552faf_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　岳麓山风景名胜区管理机构应当按照风景名胜区保护范围设立界桩、界碑。 -/
def norm_b07c18552faf_9 : Norm := ⟨"岳麓山风景名胜区管理机构", "按照风景名胜区保护范围设立界桩、界碑", .require⟩
theorem cases_b07c18552faf_9 : Cases norm_b07c18552faf_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　岳麓山风景名胜区管理机构应当会同有关部门加快智慧景区建设，建立健全风景名胜区服务管理平台，利用人工智能、大数据等新技术，推动景区生态保护的数字化应用，提高景区服务管理的信息化和智能化水平，并依法加强数据安全管理和个人信息保护。 -/
def norm_b07c18552faf_15 : Norm := ⟨"岳麓山风景名胜区管理机构", "会同有关部门加快智慧景区建设，建立健全风景名胜区服务管理平台，利用人工智能、大数据等新技术，推动景区生态保护的数字化应用，提高景区服务管理的信息化和智能化水平，并依法加强数据安全管理和个人信息保护", .require⟩
theorem cases_b07c18552faf_15 : Cases norm_b07c18552faf_15 .aligned .opposed := obligation _ _

/- 《长沙市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a43dba384ee5
-/
/- 原文节选　第四条　市人民政府应当将会展业发展纳入国民经济和社会发展规划，推动会展产业链建设。 -/
def norm_3f2aa6336533_4 : Norm := ⟨"市人民政府", "将会展业发展纳入国民经济和社会发展规划，推动会展产业链建设", .require⟩
theorem cases_3f2aa6336533_4 : Cases norm_3f2aa6336533_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　会展业相关行业组织应当加强行业自律，开展行业发展动态研究、服务规范制定、会展业务培训，促进行业交流合作，依法调解会展活动纠纷，引导会员规范经营，推动行业公平竞争、有序发展。 -/
def norm_3f2aa6336533_6 : Norm := ⟨"会展业相关行业组织", "加强行业自律，开展行业发展动态研究、服务规范制定、会展业务培训，促进行业交流合作，依法调解会展活动纠纷，引导会员规范经营，推动行业公平竞争、有序发展", .require⟩
theorem cases_3f2aa6336533_6 : Cases norm_3f2aa6336533_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当设立会展业发展专项资金，纳入本级财政预算。 -/
def norm_3f2aa6336533_7 : Norm := ⟨"市人民政府", "设立会展业发展专项资金，纳入本级财政预算", .require⟩
theorem cases_3f2aa6336533_7 : Cases norm_3f2aa6336533_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府以及有关部门应当建立国际会展活动引进和申办联动机制，积极引进国际知名会展行业组织、企业和会展活动。 -/
def norm_3f2aa6336533_12 : Norm := ⟨"市人民政府以及有关部门", "建立国际会展活动引进和申办联动机制，积极引进国际知名会展行业组织、企业和会展活动", .require⟩
theorem cases_3f2aa6336533_12 : Cases norm_3f2aa6336533_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市会展业主管部门以及有关部门应当支持绿色会展，实施绿色会展相关规范，推行场馆绿色低碳运营，推动绿色设计、搭建、展出和服务，推广简约化、低碳化、模块化环保展台，推进会展活动物料回收利用。 -/
def norm_3f2aa6336533_14 : Norm := ⟨"市会展业主管部门以及有关部门", "支持绿色会展，实施绿色会展相关规范，推行场馆绿色低碳运营，推动绿色设计、搭建、展出和服务，推广简约化、低碳化、模块化环保展台，推进会展活动物料回收利用", .require⟩
theorem cases_3f2aa6336533_14 : Cases norm_3f2aa6336533_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市会展业主管部门应当会同统计等部门建立会展业统计制度，分析会展数据，发布会展业年度报告。 -/
def norm_3f2aa6336533_21 : Norm := ⟨"市会展业主管部门", "会同统计等部门建立会展业统计制度，分析会展数据，发布会展业年度报告", .require⟩
theorem cases_3f2aa6336533_21 : Cases norm_3f2aa6336533_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　举办单位应当依法履行会展活动安全责任，与场馆单位签订安全生产管理协议，明确双方权利和义务。 -/
def norm_3f2aa6336533_24 : Norm := ⟨"举办单位", "依法履行会展活动安全责任，与场馆单位签订安全生产管理协议，明确双方权利和义务", .require⟩
theorem cases_3f2aa6336533_24 : Cases norm_3f2aa6336533_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　举办单位应当加强会展现场的管理和秩序维护，保护会展各方合法权益。 -/
def norm_3f2aa6336533_25 : Norm := ⟨"举办单位", "加强会展现场的管理和秩序维护，保护会展各方合法权益", .require⟩
theorem cases_3f2aa6336533_25 : Cases norm_3f2aa6336533_25 .aligned .opposed := obligation _ _

/- 《长沙市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
-/
/- 原文节选　第五条　市人民政府应当加强对住房公积金管理工作的领导。 -/
def norm_1d3b17c1168b_5 : Norm := ⟨"市人民政府", "加强对住房公积金管理工作的领导", .require⟩
theorem cases_1d3b17c1168b_5 : Cases norm_1d3b17c1168b_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　单位应当于每年6月30日前，按照规定的住房公积金缴存比例和职工上一年度月平均工资，计算职工个人和单位住房公积金缴存额，报管理中心审核后作为下一年度的住房公积金每月缴存依据。 -/
def norm_1d3b17c1168b_18 : Norm := ⟨"单位", "于每年6月30日前，按照规定的住房公积金缴存比例和职工上一年度月平均工资，计算职工个人和单位住房公积金缴存额，报管理中心审核后作为下一年度的住房公积金每月缴存依据", .require⟩
theorem cases_1d3b17c1168b_18 : Cases norm_1d3b17c1168b_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市财政部门应当加强对住房公积金归集、提取和使用情况的监督，并向管委会通报。 -/
def norm_1d3b17c1168b_40 : Norm := ⟨"市财政部门", "加强对住房公积金归集、提取和使用情况的监督，并向管委会通报", .require⟩
theorem cases_1d3b17c1168b_40 : Cases norm_1d3b17c1168b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市审计部门应当按照法律和有关规定，依照职责加强对住房公积金缴存、提取、使用以及增值收益的取得、使用等情况进行监督。 -/
def norm_1d3b17c1168b_42 : Norm := ⟨"市审计部门", "按照法律和有关规定，依照职责加强对住房公积金缴存、提取、使用以及增值收益的取得、使用等情况进行监督", .require⟩
theorem cases_1d3b17c1168b_42 : Cases norm_1d3b17c1168b_42 .aligned .opposed := obligation _ _

/- 《长沙市促进工程机械产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324b5685c6b51
-/
/- 原文节选　第八条　负有知识产权管理职责的部门应当健全工程机械领域知识产权执法机制，加强工程机械领域知识产权维权援助服务，依法及时处理工程机械领域知识产权侵权纠纷。 -/
def norm_7b42d3e9c05b_8 : Norm := ⟨"负有知识产权管理职责的部门", "健全工程机械领域知识产权执法机制，加强工程机械领域知识产权维权援助服务，依法及时处理工程机械领域知识产权侵权纠纷", .require⟩
theorem cases_7b42d3e9c05b_8 : Cases norm_7b42d3e9c05b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府有关部门和机构应当支持工程机械企业拓展海外市场，在技术性贸易措施、市场规则和涉外法律服务等方面提供指导和帮助。 -/
def norm_7b42d3e9c05b_11 : Norm := ⟨"市人民政府有关部门和机构", "支持工程机械企业拓展海外市场，在技术性贸易措施、市场规则和涉外法律服务等方面提供指导和帮助", .require⟩
theorem cases_7b42d3e9c05b_11 : Cases norm_7b42d3e9c05b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当提高与株洲市、湘潭市等周边城市工程机械产业协同发展水平，协调解决工程机械产业跨区域发展中遇到的问题。 -/
def norm_7b42d3e9c05b_16 : Norm := ⟨"市人民政府", "提高与株洲市、湘潭市等周边城市工程机械产业协同发展水平，协调解决工程机械产业跨区域发展中遇到的问题", .require⟩
theorem cases_7b42d3e9c05b_16 : Cases norm_7b42d3e9c05b_16 .aligned .opposed := obligation _ _

/- 《长沙市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3099876314bc
-/
/- 原文节选　第三十一条　区县（市）人民政府应当通过组织建设、购买服务或者其他方式提供犬只留检场所。 -/
def norm_ec363f4c69fb_31 : Norm := ⟨"区县（市）人民政府", "通过组织建设、购买服务或者其他方式提供犬只留检场所", .require⟩
theorem cases_ec363f4c69fb_31 : Cases norm_ec363f4c69fb_31 .aligned .opposed := obligation _ _

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
-/
/- 原文节选　第八条　乡镇人民政府应当按照有关规定组织编制乡镇国土空间规划、村庄规划。 -/
def norm_3b7e8ad42dc8_8 : Norm := ⟨"乡镇人民政府", "按照有关规定组织编制乡镇国土空间规划、村庄规划", .require⟩
theorem cases_3b7e8ad42dc8_8 : Cases norm_3b7e8ad42dc8_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　区县（市）人民政府应当按照规定每年安排一定数量的村民住宅建设用地指标，用于村民住宅建设。 -/
def norm_3b7e8ad42dc8_9 : Norm := ⟨"区县（市）人民政府", "按照规定每年安排一定数量的村民住宅建设用地指标，用于村民住宅建设", .require⟩
theorem cases_3b7e8ad42dc8_9 : Cases norm_3b7e8ad42dc8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　乡镇人民政府应当通过政府网站、政务大厅、村级服务平台等，公开村民住宅建设的申请条件、申请资料目录、申请受理机关、审批机关、审批程序、审批时限等，并及时公布审批结果。 -/
def norm_3b7e8ad42dc8_14 : Norm := ⟨"乡镇人民政府", "通过政府网站、政务大厅、村级服务平台等，公开村民住宅建设的申请条件、申请资料目录、申请受理机关、审批机关、审批程序、审批时限等，并及时公布审批结果", .require⟩
theorem cases_3b7e8ad42dc8_14 : Cases norm_3b7e8ad42dc8_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　乡镇人民政府应当会同村民委员会在基础施工（打地基）等重要环节，对村民住宅建设遵守定位放线、施工安全管理等情况开展现场巡查，形成检查记录。 -/
def norm_3b7e8ad42dc8_24 : Norm := ⟨"乡镇人民政府", "会同村民委员会在基础施工（打地基）等重要环节，对村民住宅建设遵守定位放线、施工安全管理等情况开展现场巡查，形成检查记录", .require⟩
theorem cases_3b7e8ad42dc8_24 : Cases norm_3b7e8ad42dc8_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　乡镇人民政府应当逐步建立村民住宅建设档案，及时将村民住宅建设审批情况报区县（市）农业农村、自然资源和规划主管部门备案。 -/
def norm_3b7e8ad42dc8_27 : Norm := ⟨"乡镇人民政府", "逐步建立村民住宅建设档案，及时将村民住宅建设审批情况报区县（市）农业农村、自然资源和规划主管部门备案", .require⟩
theorem cases_3b7e8ad42dc8_27 : Cases norm_3b7e8ad42dc8_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　自然资源和规划主管部门应当指导、督促乡镇人民政府组织编制乡镇国土空间规划、村庄规划。 -/
def norm_3b7e8ad42dc8_30 : Norm := ⟨"自然资源和规划主管部门", "指导、督促乡镇人民政府组织编制乡镇国土空间规划、村庄规划", .require⟩
theorem cases_3b7e8ad42dc8_30 : Cases norm_3b7e8ad42dc8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　区县（市）住房和城乡建设主管部门应当建立建筑工匠库，对建筑工匠免费提供专业技能、安全知识等培训，并建立管理档案。 -/
def norm_3b7e8ad42dc8_32 : Norm := ⟨"区县（市）住房和城乡建设主管部门", "建立建筑工匠库，对建筑工匠免费提供专业技能、安全知识等培训，并建立管理档案", .require⟩
theorem cases_3b7e8ad42dc8_32 : Cases norm_3b7e8ad42dc8_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　区县（市）住房和城乡建设主管部门应当会同市场监督管理部门编制村民住宅建设施工合同示范文本，引导村民依法签订施工合同。 -/
def norm_3b7e8ad42dc8_33 : Norm := ⟨"区县（市）住房和城乡建设主管部门", "会同市场监督管理部门编制村民住宅建设施工合同示范文本，引导村民依法签订施工合同", .require⟩
theorem cases_3b7e8ad42dc8_33 : Cases norm_3b7e8ad42dc8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　区县（市）住房和城乡建设主管部门应当指导乡镇人民政府加强对农村住宅建设工程质量和施工安全的监督管理。 -/
def norm_3b7e8ad42dc8_34 : Norm := ⟨"区县（市）住房和城乡建设主管部门", "指导乡镇人民政府加强对农村住宅建设工程质量和施工安全的监督管理", .require⟩
theorem cases_3b7e8ad42dc8_34 : Cases norm_3b7e8ad42dc8_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　乡镇人民政府应当与村民委员会建立村民住宅建设巡查制度，预防和及时发现、查处违法行为。 -/
def norm_3b7e8ad42dc8_36 : Norm := ⟨"乡镇人民政府", "与村民委员会建立村民住宅建设巡查制度，预防和及时发现、查处违法行为", .require⟩
theorem cases_3b7e8ad42dc8_36 : Cases norm_3b7e8ad42dc8_36 .aligned .opposed := obligation _ _

/- 《长沙市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821af82637c
-/
/- 原文节选　第八条　市人民政府应当根据城市总体规划组织编制历史文化名城保护专项规划，经批准后公布实施。 -/
def norm_8cd18d6a2722_8 : Norm := ⟨"市人民政府", "根据城市总体规划组织编制历史文化名城保护专项规划，经批准后公布实施", .require⟩
theorem cases_8cd18d6a2722_8 : Cases norm_8cd18d6a2722_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得擅自修改、变更或者拒不执行已经批准的历史文化名城保护专项规划及其控制性、修建性详细规划。 -/
def norm_8cd18d6a2722_10 : Norm := ⟨"任何单位和个人", "擅自修改、变更或者拒不执行已经批准的历史文化名城保护专项规划及其控制性、修建性详细规划", .forbid⟩
theorem cases_8cd18d6a2722_10 : Cases norm_8cd18d6a2722_10 .opposed .aligned := prohibition _ _

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
-/
/- 原文节选　第八条　各级人民政府应当推行城市供水节水事业科学技术进步政策，鼓励供水与节水科学技术研究，提高城市供水节水的现代化水平。 -/
def norm_d905177eea96_8 : Norm := ⟨"各级人民政府", "推行城市供水节水事业科学技术进步政策，鼓励供水与节水科学技术研究，提高城市供水节水的现代化水平", .require⟩
theorem cases_d905177eea96_8 : Cases norm_d905177eea96_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市供水企业应当加强管理，提高制水质量，减少水损，降低成本，实行优质服务承诺制。 -/
def norm_d905177eea96_19 : Norm := ⟨"城市供水企业", "加强管理，提高制水质量，减少水损，降低成本，实行优质服务承诺制", .require⟩
theorem cases_d905177eea96_19 : Cases norm_d905177eea96_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市公共供水企业和自建设施供水企业应当建立健全水质检测制度，确保供水水质符合国家规定的饮用水卫生标准。 -/
def norm_d905177eea96_21 : Norm := ⟨"城市公共供水企业和自建设施供水企业", "建立健全水质检测制度，确保供水水质符合国家规定的饮用水卫生标准", .require⟩
theorem cases_d905177eea96_21 : Cases norm_d905177eea96_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市公共供水企业和自建设施对外供水企业应当按国家有关规定设置管网测压点，做好供水水压的监测工作，确保供水压力符合规定的标准。 -/
def norm_d905177eea96_24 : Norm := ⟨"城市公共供水企业和自建设施对外供水企业", "按国家有关规定设置管网测压点，做好供水水压的监测工作，确保供水压力符合规定的标准", .require⟩
theorem cases_d905177eea96_24 : Cases norm_d905177eea96_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市供水企业应当使用符合国家标准的计量器具。 -/
def norm_d905177eea96_33 : Norm := ⟨"城市供水企业", "使用符合国家标准的计量器具", .require⟩
theorem cases_d905177eea96_33 : Cases norm_d905177eea96_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市供水行政主管部门应当根据发展和改革部门、水行政主管部门制定的年度用水计划确定城市年度用水计划，并实行总量控制。 -/
def norm_d905177eea96_36 : Norm := ⟨"城市供水行政主管部门", "根据发展和改革部门、水行政主管部门制定的年度用水计划确定城市年度用水计划，并实行总量控制", .require⟩
theorem cases_d905177eea96_36 : Cases norm_d905177eea96_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市供水行政主管部门应当根据城市年度用水计划、用水定额和非居民用户近三年平均用水量及发展需求等因素，在每年年底前核定各非居民用户的用水计划。 -/
def norm_d905177eea96_37 : Norm := ⟨"城市供水行政主管部门", "根据城市年度用水计划、用水定额和非居民用户近三年平均用水量及发展需求等因素，在每年年底前核定各非居民用户的用水计划", .require⟩
theorem cases_d905177eea96_37 : Cases norm_d905177eea96_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市供水企业应当每月向城市供水行政主管部门报送上月非居民用户的用水量和相关用水资料。 -/
def norm_d905177eea96_38 : Norm := ⟨"城市供水企业", "每月向城市供水行政主管部门报送上月非居民用户的用水量和相关用水资料", .require⟩
theorem cases_d905177eea96_38 : Cases norm_d905177eea96_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　城市供水行政主管部门应当组织开展节约用水宣传教育，提高用户节水意识，推广节水先进技术，鼓励用户更换使用节水型器具，积极采取措施改善用户的饮用水条件，加强城市污水集中处理，鼓励使用再生水，提高污水再生利用率。 -/
def norm_d905177eea96_45 : Norm := ⟨"城市供水行政主管部门", "组织开展节约用水宣传教育，提高用户节水意识，推广节水先进技术，鼓励用户更换使用节水型器具，积极采取措施改善用户的饮用水条件，加强城市污水集中处理，鼓励使用再生水，提高污水再生利用率", .require⟩
theorem cases_d905177eea96_45 : Cases norm_d905177eea96_45 .aligned .opposed := obligation _ _

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
-/
/- 原文节选　第七条　市人民政府应当组织公共客运主管部门及其他有关部门编制城市公共客运发展规划，并将公共客运事业纳入全市国民经济和社会发展规划。 -/
def norm_186f49e2f736_7 : Norm := ⟨"市人民政府", "组织公共客运主管部门及其他有关部门编制城市公共客运发展规划，并将公共客运事业纳入全市国民经济和社会发展规划", .require⟩
theorem cases_186f49e2f736_7 : Cases norm_186f49e2f736_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当投资建设或者通过市场运作等方式组织建设城市公共客运设施。 -/
def norm_186f49e2f736_13 : Norm := ⟨"市人民政府", "投资建设或者通过市场运作等方式组织建设城市公共客运设施", .require⟩
theorem cases_186f49e2f736_13 : Cases norm_186f49e2f736_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得涂改、伪造、租借公共汽车线路经营许可证或者出租汽车经营许可证、车辆运营证、驾驶人客运服务资格证。 -/
def norm_186f49e2f736_31 : Norm := ⟨"任何单位和个人", "涂改、伪造、租借公共汽车线路经营许可证或者出租汽车经营许可证、车辆运营证、驾驶人客运服务资格证", .forbid⟩
theorem cases_186f49e2f736_31 : Cases norm_186f49e2f736_31 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　公共客运主管部门应当制定公共客运突发事件的应急预案，建立重特大交通事故的处置机制。 -/
def norm_186f49e2f736_47 : Norm := ⟨"公共客运主管部门", "制定公共客运突发事件的应急预案，建立重特大交通事故的处置机制", .require⟩
theorem cases_186f49e2f736_47 : Cases norm_186f49e2f736_47 .aligned .opposed := obligation _ _

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
-/
/- 原文节选　第六条　市人民政府应当组织有关部门对已有地下管线进行普查和补充测绘，所形成的测绘成果和地下管线工程档案，由市城市建设档案馆统一接收和管理。 -/
def norm_d5d0d0730aab_6 : Norm := ⟨"市人民政府", "组织有关部门对已有地下管线进行普查和补充测绘，所形成的测绘成果和地下管线工程档案，由市城市建设档案馆统一接收和管理", .require⟩
theorem cases_d5d0d0730aab_6 : Cases norm_d5d0d0730aab_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市建设行政管理部门应当组织有关部门依据地下管线工程档案和各专业管线管理部门的专业管线图，及时修改城市地下管线综合图。 -/
def norm_d5d0d0730aab_17 : Norm := ⟨"市建设行政管理部门", "组织有关部门依据地下管线工程档案和各专业管线管理部门的专业管线图，及时修改城市地下管线综合图", .require⟩
theorem cases_d5d0d0730aab_17 : Cases norm_d5d0d0730aab_17 .aligned .opposed := obligation _ _

/- 《长沙市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2448ea7a6b
-/
/- 原文节选　第五条　地下管线权属单位应当按照国家和本条例的有关规定，加强地下管线维护管理，保障地下管线运行安全。 -/
def norm_526bc4b7236d_5 : Norm := ⟨"地下管线权属单位", "按照国家和本条例的有关规定，加强地下管线维护管理，保障地下管线运行安全", .require⟩
theorem cases_526bc4b7236d_5 : Cases norm_526bc4b7236d_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当根据地下管线规划建设的需要，加大公共财政投入，建立和完善多元化投融资机制，多渠道筹集地下管线建设资金。 -/
def norm_526bc4b7236d_7 : Norm := ⟨"市人民政府", "根据地下管线规划建设的需要，加大公共财政投入，建立和完善多元化投融资机制，多渠道筹集地下管线建设资金", .require⟩
theorem cases_526bc4b7236d_7 : Cases norm_526bc4b7236d_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　地下管线建设单位应当按照《长沙市地下管线工程档案管理条例》和本条例有关规定及时向城建档案管理机构报送地下管线档案。 -/
def norm_526bc4b7236d_31 : Norm := ⟨"地下管线建设单位", "按照《长沙市地下管线工程档案管理条例》和本条例有关规定及时向城建档案管理机构报送地下管线档案", .require⟩
theorem cases_526bc4b7236d_31 : Cases norm_526bc4b7236d_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　综合管廊运营单位应当根据相关标准和要求，建立和维护综合管廊信息系统。 -/
def norm_526bc4b7236d_40 : Norm := ⟨"综合管廊运营单位", "根据相关标准和要求，建立和维护综合管廊信息系统", .require⟩
theorem cases_526bc4b7236d_40 : Cases norm_526bc4b7236d_40 .aligned .opposed := obligation _ _

/- 《长沙市城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f780b6d20
-/
/- 原文节选　第四条　城市人民政府应当加强对城市市容和环境卫生工作的领导，实行市容环境卫生工作责任制，逐步实行环境卫生社会化服务，提高市容环境卫生工作人员素质和服务质量，改善其劳动条件和待遇。 -/
def norm_010ccf4d1ae8_4 : Norm := ⟨"城市人民政府", "加强对城市市容和环境卫生工作的领导，实行市容环境卫生工作责任制，逐步实行环境卫生社会化服务，提高市容环境卫生工作人员素质和服务质量，改善其劳动条件和待遇", .require⟩
theorem cases_010ccf4d1ae8_4 : Cases norm_010ccf4d1ae8_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市容环境卫生行政管理部门应当加强队伍建设，规范监督检查行为，做到公正、文明执法，实行行政执法责任制和过错责任追究制。 -/
def norm_010ccf4d1ae8_6 : Norm := ⟨"市容环境卫生行政管理部门", "加强队伍建设，规范监督检查行为，做到公正、文明执法，实行行政执法责任制和过错责任追究制", .require⟩
theorem cases_010ccf4d1ae8_6 : Cases norm_010ccf4d1ae8_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当根据国家的有关规定，制定本市的城市容貌规定。 -/
def norm_010ccf4d1ae8_11 : Norm := ⟨"市人民政府", "根据国家的有关规定，制定本市的城市容貌规定", .require⟩
theorem cases_010ccf4d1ae8_11 : Cases norm_010ccf4d1ae8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得在城市建（构）筑物、设施和树干、电杆上刻画、涂写。 -/
def norm_010ccf4d1ae8_17 : Norm := ⟨"任何单位和个人", "在城市建（构）筑物、设施和树干、电杆上刻画、涂写", .forbid⟩
theorem cases_010ccf4d1ae8_17 : Cases norm_010ccf4d1ae8_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得在街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施。 -/
def norm_010ccf4d1ae8_20 : Norm := ⟨"任何单位和个人", "在街道两侧和公共场地堆放物料，搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_010ccf4d1ae8_20 : Cases norm_010ccf4d1ae8_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　任何单位和个人不得占用人行道、桥梁、人行天桥、地下通道、公共广场、绿地等场所从事设摊经营、兜售、揽工等活动。 -/
def norm_010ccf4d1ae8_21 : Norm := ⟨"任何单位和个人", "占用人行道、桥梁、人行天桥、地下通道、公共广场、绿地等场所从事设摊经营、兜售、揽工等活动", .forbid⟩
theorem cases_010ccf4d1ae8_21 : Cases norm_010ccf4d1ae8_21 .opposed .aligned := prohibition _ _

/- 《长沙市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f86b760fe
-/
/- 原文节选　第十四条　城市桥梁隧道管理机构应当加强对城市桥梁、隧道及其附属设施养护维修的监督检查，督促城市桥梁、隧道养护人按照有关技术规范、操作规程及时进行养护维修。 -/
def norm_96d06283357f_14 : Norm := ⟨"城市桥梁隧道管理机构", "加强对城市桥梁、隧道及其附属设施养护维修的监督检查，督促城市桥梁、隧道养护人按照有关技术规范、操作规程及时进行养护维修", .require⟩
theorem cases_96d06283357f_14 : Cases norm_96d06283357f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市桥梁隧道管理机构应当编制城市桥梁、隧道养护维修中长期规划和年度计划，建立、健全城市桥梁、隧道安全检测评估制度，监督城市桥梁、隧道养护人按照国家有关规定对城市桥梁、隧道进行安全检测评估。 -/
def norm_96d06283357f_18 : Norm := ⟨"城市桥梁隧道管理机构", "编制城市桥梁、隧道养护维修中长期规划和年度计划，建立、健全城市桥梁、隧道安全检测评估制度，监督城市桥梁、隧道养护人按照国家有关规定对城市桥梁、隧道进行安全检测评估", .require⟩
theorem cases_96d06283357f_18 : Cases norm_96d06283357f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市桥梁隧道管理机构应当建立预警和应急机制，制定城市桥梁、隧道安全事故应急预案并定期组织应急演练。 -/
def norm_96d06283357f_20 : Norm := ⟨"城市桥梁隧道管理机构", "建立预警和应急机制，制定城市桥梁、隧道安全事故应急预案并定期组织应急演练", .require⟩
theorem cases_96d06283357f_20 : Cases norm_96d06283357f_20 .aligned .opposed := obligation _ _

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
-/
/- 原文节选　第十条　相关行政管理部门应当根据国土空间总体规划和实际需要，编制城市管理各类专项规划。 -/
def norm_936d43f730bf_10 : Norm := ⟨"相关行政管理部门", "根据国土空间总体规划和实际需要，编制城市管理各类专项规划", .require⟩
theorem cases_936d43f730bf_10 : Cases norm_936d43f730bf_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当组织建立城市公共停车信息系统，并向社会实时公布停车信息。 -/
def norm_936d43f730bf_22 : Norm := ⟨"市人民政府", "组织建立城市公共停车信息系统，并向社会实时公布停车信息", .require⟩
theorem cases_936d43f730bf_22 : Cases norm_936d43f730bf_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市管理部门应当按照规定的职责和分工，在其管辖范围内行使依法授予的行政处罚权。 -/
def norm_936d43f730bf_27 : Norm := ⟨"城市管理部门", "按照规定的职责和分工，在其管辖范围内行使依法授予的行政处罚权", .require⟩
theorem cases_936d43f730bf_27 : Cases norm_936d43f730bf_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当按照《中华人民共和国公务员法》的规定，建立和完善录用、考核、培训、交流与回避等制度，加强执法队伍建设和管理。 -/
def norm_936d43f730bf_29 : Norm := ⟨"市人民政府", "按照《中华人民共和国公务员法》的规定，建立和完善录用、考核、培训、交流与回避等制度，加强执法队伍建设和管理", .require⟩
theorem cases_936d43f730bf_29 : Cases norm_936d43f730bf_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市管理部门应当将职责范围、执法依据、处罚标准、执法程序等予以公开，接受社会公众监督。 -/
def norm_936d43f730bf_38 : Norm := ⟨"城市管理部门", "将职责范围、执法依据、处罚标准、执法程序等予以公开，接受社会公众监督", .require⟩
theorem cases_936d43f730bf_38 : Cases norm_936d43f730bf_38 .aligned .opposed := obligation _ _

/- 《长沙市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2965a67b85
-/
/- 原文节选　第七条　城市绿化行政主管部门应当鼓励和引导城市绿化科学研究和技术创新，发展节约型绿化，组织开展绿化科学知识普及工作，增强市民的绿化意识。 -/
def norm_d1bb891ad64f_7 : Norm := ⟨"城市绿化行政主管部门", "鼓励和引导城市绿化科学研究和技术创新，发展节约型绿化，组织开展绿化科学知识普及工作，增强市民的绿化意识", .require⟩
theorem cases_d1bb891ad64f_7 : Cases norm_d1bb891ad64f_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织市自然资源和规划行政主管部门和市城市绿化行政主管部门等共同编制城市绿化规划，并纳入城市总体规划，向社会公布。 -/
def norm_d1bb891ad64f_9 : Norm := ⟨"市人民政府", "组织市自然资源和规划行政主管部门和市城市绿化行政主管部门等共同编制城市绿化规划，并纳入城市总体规划，向社会公布", .require⟩
theorem cases_d1bb891ad64f_9 : Cases norm_d1bb891ad64f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市自然资源和规划行政主管部门应当会同市城市绿化行政主管部门及其他相关部门，根据城市总体规划、城市绿化规划、城市绿地系统规划，确定各类城市绿地范围的控制线（以下称绿线），将其纳入控制性详细规划，报市人民政府批准后向社会公布。 -/
def norm_d1bb891ad64f_10 : Norm := ⟨"市自然资源和规划行政主管部门", "会同市城市绿化行政主管部门及其他相关部门，根据城市总体规划、城市绿化规划、城市绿地系统规划，确定各类城市绿地范围的控制线（以下称绿线），将其纳入控制性详细规划，报市人民政府批准后向社会公布", .require⟩
theorem cases_d1bb891ad64f_10 : Cases norm_d1bb891ad64f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市城市绿化行政主管部门应当会同市自然资源和规划行政主管部门，根据国家规定和本市城市绿化规划，提出各类用地的绿地率控制指标方案。 -/
def norm_d1bb891ad64f_12 : Norm := ⟨"市城市绿化行政主管部门", "会同市自然资源和规划行政主管部门，根据国家规定和本市城市绿化规划，提出各类用地的绿地率控制指标方案", .require⟩
theorem cases_d1bb891ad64f_12 : Cases norm_d1bb891ad64f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市城市绿化行政主管部门应当根据本地气候、土壤等自然条件，编制符合本市地域特点的树种规划。 -/
def norm_d1bb891ad64f_17 : Norm := ⟨"市城市绿化行政主管部门", "根据本地气候、土壤等自然条件，编制符合本市地域特点的树种规划", .require⟩
theorem cases_d1bb891ad64f_17 : Cases norm_d1bb891ad64f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市城市绿化行政主管部门应当结合本市地理气候特征，制定立体绿化的技术规范，编制技术应用手册，对立体绿化进行指导和服务。 -/
def norm_d1bb891ad64f_26 : Norm := ⟨"市城市绿化行政主管部门", "结合本市地理气候特征，制定立体绿化的技术规范，编制技术应用手册，对立体绿化进行指导和服务", .require⟩
theorem cases_d1bb891ad64f_26 : Cases norm_d1bb891ad64f_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市城市绿化行政主管部门应当根据国家标准和行业规范，结合本市实际，制定本市绿化养护技术规范和养护定额标准，并报市人民政府批准公布后实施。 -/
def norm_d1bb891ad64f_31 : Norm := ⟨"市城市绿化行政主管部门", "根据国家标准和行业规范，结合本市实际，制定本市绿化养护技术规范和养护定额标准，并报市人民政府批准公布后实施", .require⟩
theorem cases_d1bb891ad64f_31 : Cases norm_d1bb891ad64f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_d1bb891ad64f_33 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_d1bb891ad64f_33 : Cases norm_d1bb891ad64f_33 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　市城市绿化行政主管部门应当会同市自然资源和规划行政主管部门等，将符合自然资源和规划，生态功能、服务功能突出，具有长期保护价值的城市绿地，在征求有关方面意见后，报市人民政府确定为永久保护绿地。 -/
def norm_d1bb891ad64f_35 : Norm := ⟨"市城市绿化行政主管部门", "会同市自然资源和规划行政主管部门等，将符合自然资源和规划，生态功能、服务功能突出，具有长期保护价值的城市绿地，在征求有关方面意见后，报市人民政府确定为永久保护绿地", .require⟩
theorem cases_d1bb891ad64f_35 : Cases norm_d1bb891ad64f_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　任何单位和个人不得擅自砍伐或者移栽树木。 -/
def norm_d1bb891ad64f_38 : Norm := ⟨"任何单位和个人", "擅自砍伐或者移栽树木", .forbid⟩
theorem cases_d1bb891ad64f_38 : Cases norm_d1bb891ad64f_38 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　市林业行政主管部门应当对古树名木进行调查、鉴定、定级，建立档案，设立标志，划定保护范围，落实管护责任人，进行重点保护。 -/
def norm_d1bb891ad64f_42 : Norm := ⟨"市林业行政主管部门", "对古树名木进行调查、鉴定、定级，建立档案，设立标志，划定保护范围，落实管护责任人，进行重点保护", .require⟩
theorem cases_d1bb891ad64f_42 : Cases norm_d1bb891ad64f_42 .aligned .opposed := obligation _ _

/- 《长沙市城市道路车辆通行若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb1eff917939
-/
/- 原文节选　第三条　市人民政府应当坚持城市道路建设与管理相结合的原则，加强城市道路车辆通行管理工作，科学、系统规划城市交通，加大城市公共交通投入，保障市民出行需要。 -/
def norm_35bf5e19674b_3 : Norm := ⟨"市人民政府", "坚持城市道路建设与管理相结合的原则，加强城市道路车辆通行管理工作，科学、系统规划城市交通，加大城市公共交通投入，保障市民出行需要", .require⟩
theorem cases_35bf5e19674b_3 : Cases norm_35bf5e19674b_3 .aligned .opposed := obligation _ _

/- 《长沙市大围山区域生态和人文资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a44da2074fd1
-/
/- 原文节选　第七条　浏阳市人民政府应当将大围山区域生态和人文资源保护工作纳入国民经济和社会发展规划，保障财政投入，提高保护与管理水平，促进社会效益、经济效益和生态效益相统一。 -/
def norm_23dc8af0ed94_7 : Norm := ⟨"浏阳市人民政府", "将大围山区域生态和人文资源保护工作纳入国民经济和社会发展规划，保障财政投入，提高保护与管理水平，促进社会效益、经济效益和生态效益相统一", .require⟩
theorem cases_23dc8af0ed94_7 : Cases norm_23dc8af0ed94_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　浏阳市自然资源和规划行政主管部门应当会同大围山区域管理机构等单位组织编制大围山区域生态和人文资源保护规划，经浏阳市人民政府批准后实施，并报长沙市自然资源和规划行政主管部门备案。 -/
def norm_23dc8af0ed94_12 : Norm := ⟨"浏阳市自然资源和规划行政主管部门", "会同大围山区域管理机构等单位组织编制大围山区域生态和人文资源保护规划，经浏阳市人民政府批准后实施，并报长沙市自然资源和规划行政主管部门备案", .require⟩
theorem cases_23dc8af0ed94_12 : Cases norm_23dc8af0ed94_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　大围山区域管理机构应当会同浏阳市人民政府有关行政主管部门根据规划和相关规定，制定相应的野生动植物资源、地质遗迹、水体、历史古镇和传统村落、古建筑、近代现代重要史迹和代表性建筑、宗教活动场所、地方特色文化等保护方案。 -/
def norm_23dc8af0ed94_16 : Norm := ⟨"大围山区域管理机构", "会同浏阳市人民政府有关行政主管部门根据规划和相关规定，制定相应的野生动植物资源、地质遗迹、水体、历史古镇和传统村落、古建筑、近代现代重要史迹和代表性建筑、宗教活动场所、地方特色文化等保护方案", .require⟩
theorem cases_23dc8af0ed94_16 : Cases norm_23dc8af0ed94_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　浏阳市林业主管部门应当根据规划，采取植树造林、封山育林等措施，同时做好火灾预防、病虫害防治等工作，保护和科学经营、管理大围山区域森林资源，提高大围山区域森林覆盖率和森林资源质量。 -/
def norm_23dc8af0ed94_17 : Norm := ⟨"浏阳市林业主管部门", "根据规划，采取植树造林、封山育林等措施，同时做好火灾预防、病虫害防治等工作，保护和科学经营、管理大围山区域森林资源，提高大围山区域森林覆盖率和森林资源质量", .require⟩
theorem cases_23dc8af0ed94_17 : Cases norm_23dc8af0ed94_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　大围山国家地质公园管理机构应当加强对大围山国家地质公园内U形谷、大围山冰斗、冰窖、羊背石、漂砾等重要地质遗迹的调查、监测与保护。 -/
def norm_23dc8af0ed94_18 : Norm := ⟨"大围山国家地质公园管理机构", "加强对大围山国家地质公园内U形谷、大围山冰斗、冰窖、羊背石、漂砾等重要地质遗迹的调查、监测与保护", .require⟩
theorem cases_23dc8af0ed94_18 : Cases norm_23dc8af0ed94_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　浏阳市林业主管部门应当采取植树种草、退耕还草等措施，保护大围山区域草场、草甸，防止草场、草甸退化。 -/
def norm_23dc8af0ed94_19 : Norm := ⟨"浏阳市林业主管部门", "采取植树种草、退耕还草等措施，保护大围山区域草场、草甸，防止草场、草甸退化", .require⟩
theorem cases_23dc8af0ed94_19 : Cases norm_23dc8af0ed94_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　浏阳市林业主管部门应当对大围山区域船底窝湿地、祷泉湖湿地、马场冰窖湿地等重要湿地资源开展动态监测和研究，并根据保护方案做好相关工作。 -/
def norm_23dc8af0ed94_20 : Norm := ⟨"浏阳市林业主管部门", "对大围山区域船底窝湿地、祷泉湖湿地、马场冰窖湿地等重要湿地资源开展动态监测和研究，并根据保护方案做好相关工作", .require⟩
theorem cases_23dc8af0ed94_20 : Cases norm_23dc8af0ed94_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　大围山区域管理机构应当加强对大围山区域高山杜鹃的保护和管理，做好高山杜鹃的病虫害防治、品种培育、日常养护和管理等工作。 -/
def norm_23dc8af0ed94_21 : Norm := ⟨"大围山区域管理机构", "加强对大围山区域高山杜鹃的保护和管理，做好高山杜鹃的病虫害防治、品种培育、日常养护和管理等工作", .require⟩
theorem cases_23dc8af0ed94_21 : Cases norm_23dc8af0ed94_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　浏阳市林业主管部门应当组织开展大围山区域生物多样性调查与编目，构建生物多样性监测网络体系，提高生物多样性预警和管理水平，防止外来有害物种的侵入，维护大围山区域生态系统的完整性和稳定性。 -/
def norm_23dc8af0ed94_25 : Norm := ⟨"浏阳市林业主管部门", "组织开展大围山区域生物多样性调查与编目，构建生物多样性监测网络体系，提高生物多样性预警和管理水平，防止外来有害物种的侵入，维护大围山区域生态系统的完整性和稳定性", .require⟩
theorem cases_23dc8af0ed94_25 : Cases norm_23dc8af0ed94_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　浏阳市林业主管部门应当加强对大围山区域内红豆杉、钟萼木等重点保护野生植物生长状况的检查和监测，对大围山区域野生植物的采集活动依法进行监督检查，并采取措施，维护和改善大围山区域野生植物的生长条件。 -/
def norm_23dc8af0ed94_26 : Norm := ⟨"浏阳市林业主管部门", "加强对大围山区域内红豆杉、钟萼木等重点保护野生植物生长状况的检查和监测，对大围山区域野生植物的采集活动依法进行监督检查，并采取措施，维护和改善大围山区域野生植物的生长条件", .require⟩
theorem cases_23dc8af0ed94_26 : Cases norm_23dc8af0ed94_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　浏阳市农业农村等有关行政主管部门和机构应当加强大围山区域农业环境保护，指导农业生产经营者科学种植和养殖，科学合理施用农药、化肥等农业投入品，科学处置农用薄膜、农作物秸秆等农业废弃物，防止农业面源污染。 -/
def norm_23dc8af0ed94_27 : Norm := ⟨"浏阳市农业农村等有关行政主管部门和机构", "加强大围山区域农业环境保护，指导农业生产经营者科学种植和养殖，科学合理施用农药、化肥等农业投入品，科学处置农用薄膜、农作物秸秆等农业废弃物，防止农业面源污染", .require⟩
theorem cases_23dc8af0ed94_27 : Cases norm_23dc8af0ed94_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　浏阳市人民政府及其文物行政主管部门应当在科学研究的基础上划定地下文物埋藏区，制定保护措施。 -/
def norm_23dc8af0ed94_28 : Norm := ⟨"浏阳市人民政府及其文物行政主管部门", "在科学研究的基础上划定地下文物埋藏区，制定保护措施", .require⟩
theorem cases_23dc8af0ed94_28 : Cases norm_23dc8af0ed94_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　浏阳市人民政府应当组织文化、民政等行政主管部门对大围山区域内客家文化，夏布、油纸伞、白沙豆腐、木作、砖瓦作、张坊古山贡纸、益兴堂木活字印刷等传统工艺，以及历史事件、地名典故等地方特色文化项目进行搜集、整理、研究，并采取有效措施进行形式多样的宣传、展示和交流。 -/
def norm_23dc8af0ed94_33 : Norm := ⟨"浏阳市人民政府", "组织文化、民政等行政主管部门对大围山区域内客家文化，夏布、油纸伞、白沙豆腐、木作、砖瓦作、张坊古山贡纸、益兴堂木活字印刷等传统工艺，以及历史事件、地名典故等地方特色文化项目进行搜集、整理、研究，并采取有效措施进行形式多样的宣传、展示和交流", .require⟩
theorem cases_23dc8af0ed94_33 : Cases norm_23dc8af0ed94_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　大围山区域管理机构应当制定年度建设计划，对大围山区域内各类工程建设项目进行统筹管理。 -/
def norm_23dc8af0ed94_34 : Norm := ⟨"大围山区域管理机构", "制定年度建设计划，对大围山区域内各类工程建设项目进行统筹管理", .require⟩
theorem cases_23dc8af0ed94_34 : Cases norm_23dc8af0ed94_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　长沙市气象管理部门应当加强对大围山区域的气象监测和预警，并指导浏阳市气象管理部门及时发布气象灾害预警信息。 -/
def norm_23dc8af0ed94_43 : Norm := ⟨"长沙市气象管理部门", "加强对大围山区域的气象监测和预警，并指导浏阳市气象管理部门及时发布气象灾害预警信息", .require⟩
theorem cases_23dc8af0ed94_43 : Cases norm_23dc8af0ed94_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　大围山区域管理机构应当建立健全大围山区域生态和人文资源保护工作监督检查和考核制度，对区域有关单位和乡镇人民政府进行定期检查和考核。 -/
def norm_23dc8af0ed94_46 : Norm := ⟨"大围山区域管理机构", "建立健全大围山区域生态和人文资源保护工作监督检查和考核制度，对区域有关单位和乡镇人民政府进行定期检查和考核", .require⟩
theorem cases_23dc8af0ed94_46 : Cases norm_23dc8af0ed94_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　大围山区域管理机构应当对生态补偿范围的生态保护情况进行监督检查，并按照有关规定，及时报告生态补偿资金的使用情况。 -/
def norm_23dc8af0ed94_50 : Norm := ⟨"大围山区域管理机构", "对生态补偿范围的生态保护情况进行监督检查，并按照有关规定，及时报告生态补偿资金的使用情况", .require⟩
theorem cases_23dc8af0ed94_50 : Cases norm_23dc8af0ed94_50 .aligned .opposed := obligation _ _

/- 《长沙市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2dc588c12ab2
-/
/- 原文节选　第四条　市人民政府应当建立健全基本养老服务体系，制定并公布居家养老服务清单。 -/
def norm_74641ee329ee_4 : Norm := ⟨"市人民政府", "建立健全基本养老服务体系，制定并公布居家养老服务清单", .require⟩
theorem cases_74641ee329ee_4 : Cases norm_74641ee329ee_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　自然资源和规划行政主管部门应当将新建住宅项目的居家养老服务用房纳入建设用地规划条件，作为国有土地使用权出让合同的组成部分，并在国有土地使用权招标、拍卖、挂牌公告中明示。 -/
def norm_74641ee329ee_11 : Norm := ⟨"自然资源和规划行政主管部门", "将新建住宅项目的居家养老服务用房纳入建设用地规划条件，作为国有土地使用权出让合同的组成部分，并在国有土地使用权招标、拍卖、挂牌公告中明示", .require⟩
theorem cases_74641ee329ee_11 : Cases norm_74641ee329ee_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　文化旅游广电行政主管部门应当在基层公共文化服务设施内设置适宜老年人的文化娱乐场所，增加适合老年人的特色文化服务项目。 -/
def norm_74641ee329ee_23 : Norm := ⟨"文化旅游广电行政主管部门", "在基层公共文化服务设施内设置适宜老年人的文化娱乐场所，增加适合老年人的特色文化服务项目", .require⟩
theorem cases_74641ee329ee_23 : Cases norm_74641ee329ee_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建立全市统一的智慧养老服务平台，公布政府提供的基本养老服务内容、居家养老服务组织名录及其提供的服务项目，提供养老政策咨询、养老服务供需对接、服务质量评价等，开展服务质量监督。 -/
def norm_74641ee329ee_25 : Norm := ⟨"市人民政府", "建立全市统一的智慧养老服务平台，公布政府提供的基本养老服务内容、居家养老服务组织名录及其提供的服务项目，提供养老政策咨询、养老服务供需对接、服务质量评价等，开展服务质量监督", .require⟩
theorem cases_74641ee329ee_25 : Cases norm_74641ee329ee_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　医疗保障行政主管部门应当会同卫生健康、民政、财政等行政主管部门探索建立长期护理保险制度。 -/
def norm_74641ee329ee_29 : Norm := ⟨"医疗保障行政主管部门", "会同卫生健康、民政、财政等行政主管部门探索建立长期护理保险制度", .require⟩
theorem cases_74641ee329ee_29 : Cases norm_74641ee329ee_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　卫生健康行政主管部门应当监督检查医养结合机构的基本医疗管理，综合协调、督促指导各级医疗机构承担老年人疾病防治、医疗照护、心理健康与关怀服务等工作。 -/
def norm_74641ee329ee_38 : Norm := ⟨"卫生健康行政主管部门", "监督检查医养结合机构的基本医疗管理，综合协调、督促指导各级医疗机构承担老年人疾病防治、医疗照护、心理健康与关怀服务等工作", .require⟩
theorem cases_74641ee329ee_38 : Cases norm_74641ee329ee_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　应急管理行政主管部门应当依法对居家养老服务安全生产实施综合监督管理，民政、卫生健康、市场监督管理等行政主管部门按照各自职责做好居家养老服务安全生产监督管理工作。 -/
def norm_74641ee329ee_42 : Norm := ⟨"应急管理行政主管部门", "依法对居家养老服务安全生产实施综合监督管理，民政、卫生健康、市场监督管理等行政主管部门按照各自职责做好居家养老服务安全生产监督管理工作", .require⟩
theorem cases_74641ee329ee_42 : Cases norm_74641ee329ee_42 .aligned .opposed := obligation _ _

/- 《长沙市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833edc8fa24644
-/
/- 原文节选　第七条　数据资源管理部门应当会同有关部门为社会治安防控、矛盾纠纷化解、公共安全保障等平安建设活动提供数据支持。 -/
def norm_0031ec4127a1_7 : Norm := ⟨"数据资源管理部门", "会同有关部门为社会治安防控、矛盾纠纷化解、公共安全保障等平安建设活动提供数据支持", .require⟩
theorem cases_0031ec4127a1_7 : Cases norm_0031ec4127a1_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　卫生健康部门应当会同有关部门建立健全社会心理服务体系，完善社会心理服务网络，开展社会心理服务活动。 -/
def norm_0031ec4127a1_9 : Norm := ⟨"卫生健康部门", "会同有关部门建立健全社会心理服务体系，完善社会心理服务网络，开展社会心理服务活动", .require⟩
theorem cases_0031ec4127a1_9 : Cases norm_0031ec4127a1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　有关单位应当推进公共安全视频监控建设、联网和应用工作，具体办法由市人民政府制定。 -/
def norm_0031ec4127a1_10 : Norm := ⟨"有关单位", "推进公共安全视频监控建设、联网和应用工作，具体办法由市人民政府制定", .require⟩
theorem cases_0031ec4127a1_10 : Cases norm_0031ec4127a1_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　区县（市）人民政府应当加强乡镇（街道）、村（社区）人民调解委员会建设，发展专职人民调解员队伍。 -/
def norm_0031ec4127a1_36 : Norm := ⟨"区县（市）人民政府", "加强乡镇（街道）、村（社区）人民调解委员会建设，发展专职人民调解员队伍", .require⟩
theorem cases_0031ec4127a1_36 : Cases norm_0031ec4127a1_36 .aligned .opposed := obligation _ _

/- 《长沙市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3085a35c13fd
-/
/- 原文节选　第六条　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，遵守法律法规、公序良俗。 -/
def norm_e183ce488332_6 : Norm := ⟨"公民", "践行社会主义核心价值观，弘扬中华民族传统美德，加强社会公德、职业道德、家庭美德、个人品德修养，遵守法律法规、公序良俗", .require⟩
theorem cases_e183ce488332_6 : Cases norm_e183ce488332_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　文化行政管理部门应当引导公共文化活动，倡导文明行为，指导各类文化单位和组织以群众喜闻乐见的形式进行文明行为普及教育活动。 -/
def norm_e183ce488332_27 : Norm := ⟨"文化行政管理部门", "引导公共文化活动，倡导文明行为，指导各类文化单位和组织以群众喜闻乐见的形式进行文明行为普及教育活动", .require⟩
theorem cases_e183ce488332_27 : Cases norm_e183ce488332_27 .aligned .opposed := obligation _ _

/- 《长沙市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec2b5f5c
-/
/- 原文节选　第十八条　机动车排放检验机构应当取得法定资质。 -/
def norm_007f4facfc71_18 : Norm := ⟨"机动车排放检验机构", "取得法定资质", .require⟩
theorem cases_007f4facfc71_18 : Cases norm_007f4facfc71_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市交通运输部门应当将机动车排放污染防治纳入对车辆营运、维修的监督管理，与市生态环境主管部门建立机动车排放污染维修治理、环保检测等数据联网共享机制。 -/
def norm_007f4facfc71_25 : Norm := ⟨"市交通运输部门", "将机动车排放污染防治纳入对车辆营运、维修的监督管理，与市生态环境主管部门建立机动车排放污染维修治理、环保检测等数据联网共享机制", .require⟩
theorem cases_007f4facfc71_25 : Cases norm_007f4facfc71_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市生态环境主管部门应当会同交通运输、住房和城乡建设、城市管理、农业农村、林业、物流与口岸等部门对非道路移动机械大气污染物排放状况进行监督检查。 -/
def norm_007f4facfc71_26 : Norm := ⟨"市生态环境主管部门", "会同交通运输、住房和城乡建设、城市管理、农业农村、林业、物流与口岸等部门对非道路移动机械大气污染物排放状况进行监督检查", .require⟩
theorem cases_007f4facfc71_26 : Cases norm_007f4facfc71_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市生态环境主管部门应当与株洲市、湘潭市的相关部门加强机动车和非道路移动机械排放污染防治合作，通过区域会商、信息共享、联合执法、重污染天气应对、科研合作等方式，逐步提高区域机动车和非道路移动机械排放污染防治水平。 -/
def norm_007f4facfc71_29 : Norm := ⟨"市生态环境主管部门", "与株洲市、湘潭市的相关部门加强机动车和非道路移动机械排放污染防治合作，通过区域会商、信息共享、联合执法、重污染天气应对、科研合作等方式，逐步提高区域机动车和非道路移动机械排放污染防治水平", .require⟩
theorem cases_007f4facfc71_29 : Cases norm_007f4facfc71_29 .aligned .opposed := obligation _ _

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
-/
/- 原文节选　第八条　民政部门和其他有关单位应当加强殡葬管理法律法规宣传教育，引导公众积极开展移风易俗的活动。 -/
def norm_7017398b2769_8 : Norm := ⟨"民政部门和其他有关单位", "加强殡葬管理法律法规宣传教育，引导公众积极开展移风易俗的活动", .require⟩
theorem cases_7017398b2769_8 : Cases norm_7017398b2769_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　民政部门所属的殡葬服务机构应当建立遗体相关信息管理平台。 -/
def norm_7017398b2769_9 : Norm := ⟨"民政部门所属的殡葬服务机构", "建立遗体相关信息管理平台", .require⟩
theorem cases_7017398b2769_9 : Cases norm_7017398b2769_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市民政部门应当会同发展和改革、自然资源和规划、生态环境、住房和城乡建设、林业等部门，根据本市国土空间规划，结合人口、土地、交通、环境等因素，编制殡葬设施建设专项规划。 -/
def norm_7017398b2769_11 : Norm := ⟨"市民政部门", "会同发展和改革、自然资源和规划、生态环境、住房和城乡建设、林业等部门，根据本市国土空间规划，结合人口、土地、交通、环境等因素，编制殡葬设施建设专项规划", .require⟩
theorem cases_7017398b2769_11 : Cases norm_7017398b2769_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　区县（市）人民政府和乡镇人民政府应当根据本市殡葬设施建设专项规划，加强公益性公墓建设和管理。 -/
def norm_7017398b2769_12 : Norm := ⟨"区县（市）人民政府和乡镇人民政府", "根据本市殡葬设施建设专项规划，加强公益性公墓建设和管理", .require⟩
theorem cases_7017398b2769_12 : Cases norm_7017398b2769_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　民政部门应当建立健全随机抽查制度，对殡葬服务机构遵守法律法规和提供殡葬服务的情况进行监督检查，并及时向社会公开监督检查结果。 -/
def norm_7017398b2769_34 : Norm := ⟨"民政部门", "建立健全随机抽查制度，对殡葬服务机构遵守法律法规和提供殡葬服务的情况进行监督检查，并及时向社会公开监督检查结果", .require⟩
theorem cases_7017398b2769_34 : Cases norm_7017398b2769_34 .aligned .opposed := obligation _ _

/- 《长沙市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858635c7791a26
-/
/- 原文节选　第二十六条　市水行政主管部门应当会同市生态环境行政主管部门等有关部门，依据权限拟定江河、湖泊的水功能区划，报市人民政府批准，并依法报上一级水行政主管部门和生态环境行政主管部门备案。 -/
def norm_93c037c72ffe_26 : Norm := ⟨"市水行政主管部门", "会同市生态环境行政主管部门等有关部门，依据权限拟定江河、湖泊的水功能区划，报市人民政府批准，并依法报上一级水行政主管部门和生态环境行政主管部门备案", .require⟩
theorem cases_93c037c72ffe_26 : Cases norm_93c037c72ffe_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　生态环境行政主管部门应当会同有关部门在水功能区边界设立明显标志，明确水质保护目标。 -/
def norm_93c037c72ffe_27 : Norm := ⟨"生态环境行政主管部门", "会同有关部门在水功能区边界设立明显标志，明确水质保护目标", .require⟩
theorem cases_93c037c72ffe_27 : Cases norm_93c037c72ffe_27 .aligned .opposed := obligation _ _

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
-/
/- 原文节选　第七条　沩山风景名胜区管理机构应当加强行政执法队伍建设，依法履行相关行政执法职能。 -/
def norm_169b04385274_7 : Norm := ⟨"沩山风景名胜区管理机构", "加强行政执法队伍建设，依法履行相关行政执法职能", .require⟩
theorem cases_169b04385274_7 : Cases norm_169b04385274_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　沩山风景名胜区内村（居）民委员会应当协助乡（镇）人民政府、沩山风景名胜区管理机构和相关部门做好风景名胜区景观资源和生态环境的保护工作。 -/
def norm_169b04385274_8 : Norm := ⟨"沩山风景名胜区内村（居）民委员会", "协助乡（镇）人民政府、沩山风景名胜区管理机构和相关部门做好风景名胜区景观资源和生态环境的保护工作", .require⟩
theorem cases_169b04385274_8 : Cases norm_169b04385274_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　宁乡市文物行政主管部门应当会同沩山风景名胜区管理机构，对风景名胜区内商周青铜器（四羊方尊、人面纹鼎、虎食人卣、象纹大铜铙等）及其他重要文物建立档案，挖掘并宣传其特有历史文化。 -/
def norm_169b04385274_17 : Norm := ⟨"宁乡市文物行政主管部门", "会同沩山风景名胜区管理机构，对风景名胜区内商周青铜器（四羊方尊、人面纹鼎、虎食人卣、象纹大铜铙等）及其他重要文物建立档案，挖掘并宣传其特有历史文化", .require⟩
theorem cases_169b04385274_17 : Cases norm_169b04385274_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　宁乡市林业行政主管部门应当会同沩山风景名胜区管理机构组织开展生物多样性调查与编目，构建生物多样性监测网络体系，提高生物多样性预警和管理水平，防止外来有害物种的侵入，维护区域生态系统的完整性和稳定性。 -/
def norm_169b04385274_18 : Norm := ⟨"宁乡市林业行政主管部门", "会同沩山风景名胜区管理机构组织开展生物多样性调查与编目，构建生物多样性监测网络体系，提高生物多样性预警和管理水平，防止外来有害物种的侵入，维护区域生态系统的完整性和稳定性", .require⟩
theorem cases_169b04385274_18 : Cases norm_169b04385274_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　宁乡市林业行政主管部门应当会同沩山风景名胜区管理机构，做好风景名胜区内封山育林、退耕还林、植树造林、病虫害防治等工作，并对古树名木进行调查，建立档案，挂牌保护。 -/
def norm_169b04385274_19 : Norm := ⟨"宁乡市林业行政主管部门", "会同沩山风景名胜区管理机构，做好风景名胜区内封山育林、退耕还林、植树造林、病虫害防治等工作，并对古树名木进行调查，建立档案，挂牌保护", .require⟩
theorem cases_169b04385274_19 : Cases norm_169b04385274_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　宁乡市林业行政主管部门应当会同沩山风景名胜区管理机构、风景名胜区所涉乡（镇）人民政府提高风景名胜区森林火灾预防、扑救综合能力，建立沩山风景名胜区专业森林消防队伍，保护风景名胜区森林和生态安全。 -/
def norm_169b04385274_20 : Norm := ⟨"宁乡市林业行政主管部门", "会同沩山风景名胜区管理机构、风景名胜区所涉乡（镇）人民政府提高风景名胜区森林火灾预防、扑救综合能力，建立沩山风景名胜区专业森林消防队伍，保护风景名胜区森林和生态安全", .require⟩
theorem cases_169b04385274_20 : Cases norm_169b04385274_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　沩山风景名胜区管理机构应当会同风景名胜区所涉乡（镇）人民政府和黄材水库灌区、青羊湖国有林场、炭河里遗址等管理机构落实保护措施和管理责任，加强风景名胜区内环境卫生管理，建立垃圾分类、收集、转运、集中处置等管理制度，建设乡（镇）生活污水处理设施，改善环境卫生条件。 -/
def norm_169b04385274_21 : Norm := ⟨"沩山风景名胜区管理机构", "会同风景名胜区所涉乡（镇）人民政府和黄材水库灌区、青羊湖国有林场、炭河里遗址等管理机构落实保护措施和管理责任，加强风景名胜区内环境卫生管理，建立垃圾分类、收集、转运、集中处置等管理制度，建设乡（镇）生活污水处理设施，改善环境卫生条件", .require⟩
theorem cases_169b04385274_21 : Cases norm_169b04385274_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　沩山风景名胜区管理机构和风景名胜区所涉乡（镇）人民政府应当改善风景名胜区内交通、通信、供电、供水、环保等基础设施和公共服务设施。 -/
def norm_169b04385274_30 : Norm := ⟨"沩山风景名胜区管理机构和风景名胜区所涉乡（镇）人民政府", "改善风景名胜区内交通、通信、供电、供水、环保等基础设施和公共服务设施", .require⟩
theorem cases_169b04385274_30 : Cases norm_169b04385274_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　沩山风景名胜区管理机构应当会同风景名胜区所涉乡（镇）人民政府和黄材水库灌区、青羊湖国有林场、炭河里遗址等管理机构以及宁乡市有关行政主管部门，建立健全风景名胜区相关规划编制、建设活动（建设项目和村民建房）审核、违法建筑处置和旅游安全管理等工作信息共享平台。 -/
def norm_169b04385274_34 : Norm := ⟨"沩山风景名胜区管理机构", "会同风景名胜区所涉乡（镇）人民政府和黄材水库灌区、青羊湖国有林场、炭河里遗址等管理机构以及宁乡市有关行政主管部门，建立健全风景名胜区相关规划编制、建设活动（建设项目和村民建房）审核、违法建筑处置和旅游安全管理等工作信息共享平台", .require⟩
theorem cases_169b04385274_34 : Cases norm_169b04385274_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　沩山风景名胜区管理机构应当会同风景名胜区所涉乡（镇）人民政府和黄材水库灌区、青羊湖国有林场、炭河里遗址等管理机构以及宁乡市有关行政主管部门，建立违法建筑处置联动机制，查处违法建设行为。 -/
def norm_169b04385274_35 : Norm := ⟨"沩山风景名胜区管理机构", "会同风景名胜区所涉乡（镇）人民政府和黄材水库灌区、青羊湖国有林场、炭河里遗址等管理机构以及宁乡市有关行政主管部门，建立违法建筑处置联动机制，查处违法建设行为", .require⟩
theorem cases_169b04385274_35 : Cases norm_169b04385274_35 .aligned .opposed := obligation _ _

/- 《长沙市湘江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447eb8a5f55
-/
/- 原文节选　第十八条　长沙市湘江流域涉重金属企业应当按照规定购买环境污染责任保险。 -/
def norm_4f541893adba_18 : Norm := ⟨"长沙市湘江流域涉重金属企业", "按照规定购买环境污染责任保险", .require⟩
theorem cases_4f541893adba_18 : Cases norm_4f541893adba_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当完善长沙市湘江流域生态补偿机制，促进区域内流域生态的协调发展。 -/
def norm_4f541893adba_19 : Norm := ⟨"各级人民政府", "完善长沙市湘江流域生态补偿机制，促进区域内流域生态的协调发展", .require⟩
theorem cases_4f541893adba_19 : Cases norm_4f541893adba_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　重点排污单位应当安装水污染物排放自动监测设备，并与生态环境主管部门的监控设备联网，保证监测设备正常运行。 -/
def norm_4f541893adba_22 : Norm := ⟨"重点排污单位", "安装水污染物排放自动监测设备，并与生态环境主管部门的监控设备联网，保证监测设备正常运行", .require⟩
theorem cases_4f541893adba_22 : Cases norm_4f541893adba_22 .aligned .opposed := obligation _ _

/- 《长沙市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c03d52c305ad
-/
/- 原文节选　第九条　林业管理部门应当会同自然资源和规划、水行政、生态环境、农业农村等管理部门编制湿地保护规划，广泛征求公众意见，报同级人民政府批准后实施，并向社会公开。 -/
def norm_b8f0e46ee953_9 : Norm := ⟨"林业管理部门", "会同自然资源和规划、水行政、生态环境、农业农村等管理部门编制湿地保护规划，广泛征求公众意见，报同级人民政府批准后实施，并向社会公开", .require⟩
theorem cases_b8f0e46ee953_9 : Cases norm_b8f0e46ee953_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　林业管理部门应当会同水行政等有关管理部门，在同级人民政府的组织下，建立湿地生态补水协调机制，保障湿地生态用水需求。 -/
def norm_b8f0e46ee953_11 : Norm := ⟨"林业管理部门", "会同水行政等有关管理部门，在同级人民政府的组织下，建立湿地生态补水协调机制，保障湿地生态用水需求", .require⟩
theorem cases_b8f0e46ee953_11 : Cases norm_b8f0e46ee953_11 .aligned .opposed := obligation _ _

/- 《长沙市灰汤地热资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a447ed554f9f
-/
/- 原文节选　第四条　宁乡市人民政府应当加强对灰汤地热资源保护管理工作的领导，加大对灰汤地热资源保护的投入。 -/
def norm_6e79316bbad8_4 : Norm := ⟨"宁乡市人民政府", "加强对灰汤地热资源保护管理工作的领导，加大对灰汤地热资源保护的投入", .require⟩
theorem cases_6e79316bbad8_4 : Cases norm_6e79316bbad8_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　宁乡市人民政府应当根据保护原则和要求制定灰汤地热资源保护利用规划，经依法批准后公布实施。 -/
def norm_6e79316bbad8_6 : Norm := ⟨"宁乡市人民政府", "根据保护原则和要求制定灰汤地热资源保护利用规划，经依法批准后公布实施", .require⟩
theorem cases_6e79316bbad8_6 : Cases norm_6e79316bbad8_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　任何单位和个人不得擅自修改、变更或者拒不执行已经批准的灰汤地热资源保护利用规划。 -/
def norm_6e79316bbad8_9 : Norm := ⟨"任何单位和个人", "擅自修改、变更或者拒不执行已经批准的灰汤地热资源保护利用规划", .forbid⟩
theorem cases_6e79316bbad8_9 : Cases norm_6e79316bbad8_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　灰汤地热资源探矿权人应当遵守有关劳动安全、土地复垦和环境保护等法律、法规的规定，及时封、填探矿作业遗留的井、硐、钻孔或采取其他措施，消除安全隐患，恢复地热勘查工程占用场地的原貌。 -/
def norm_6e79316bbad8_12 : Norm := ⟨"灰汤地热资源探矿权人", "遵守有关劳动安全、土地复垦和环境保护等法律、法规的规定，及时封、填探矿作业遗留的井、硐、钻孔或采取其他措施，消除安全隐患，恢复地热勘查工程占用场地的原貌", .require⟩
theorem cases_6e79316bbad8_12 : Cases norm_6e79316bbad8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　灰汤地热资源采矿权人应当安装开采计量设施。 -/
def norm_6e79316bbad8_17 : Norm := ⟨"灰汤地热资源采矿权人", "安装开采计量设施", .require⟩
theorem cases_6e79316bbad8_17 : Cases norm_6e79316bbad8_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　灰汤地热资源采矿权人应当采取有效措施，防止地质灾害、环境污染和生态破坏，并做好水土保持、植被恢复和土地复垦等工作。 -/
def norm_6e79316bbad8_21 : Norm := ⟨"灰汤地热资源采矿权人", "采取有效措施，防止地质灾害、环境污染和生态破坏，并做好水土保持、植被恢复和土地复垦等工作", .require⟩
theorem cases_6e79316bbad8_21 : Cases norm_6e79316bbad8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　灰汤地热资源采矿权人应当建立技术档案，加强对地热井及其附属设施的维护，避免浪费地热资源。 -/
def norm_6e79316bbad8_22 : Norm := ⟨"灰汤地热资源采矿权人", "建立技术档案，加强对地热井及其附属设施的维护，避免浪费地热资源", .require⟩
theorem cases_6e79316bbad8_22 : Cases norm_6e79316bbad8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　灰汤地热资源采矿权人应当对地热资源的压力、温度、流量、沉降、动静水位、水质、回灌效果等情况进行动态监测，并作好相关记录。 -/
def norm_6e79316bbad8_23 : Norm := ⟨"灰汤地热资源采矿权人", "对地热资源的压力、温度、流量、沉降、动静水位、水质、回灌效果等情况进行动态监测，并作好相关记录", .require⟩
theorem cases_6e79316bbad8_23 : Cases norm_6e79316bbad8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　灰汤地热资源采矿权人应当定期向宁乡市地质矿产主管部门提交矿产资源开发情况统计报告。 -/
def norm_6e79316bbad8_24 : Norm := ⟨"灰汤地热资源采矿权人", "定期向宁乡市地质矿产主管部门提交矿产资源开发情况统计报告", .require⟩
theorem cases_6e79316bbad8_24 : Cases norm_6e79316bbad8_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　灰汤地热资源经营者应当利用节水节能设施或者先进设备和工艺，提高地热资源利用率。 -/
def norm_6e79316bbad8_27 : Norm := ⟨"灰汤地热资源经营者", "利用节水节能设施或者先进设备和工艺，提高地热资源利用率", .require⟩
theorem cases_6e79316bbad8_27 : Cases norm_6e79316bbad8_27 .aligned .opposed := obligation _ _

/- 《长沙市炭河里遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb11a1dd776b
-/
/- 原文节选　第七条　文化行政主管部门应当加强对炭河里文化的挖掘、整理、研究和宣传。 -/
def norm_fe561022b93d_7 : Norm := ⟨"文化行政主管部门", "加强对炭河里文化的挖掘、整理、研究和宣传", .require⟩
theorem cases_fe561022b93d_7 : Cases norm_fe561022b93d_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　炭河里遗址所在地的村（居）民委员会应当协助人民政府和相关部门做好遗址的保护管理工作。 -/
def norm_fe561022b93d_8 : Norm := ⟨"炭河里遗址所在地的村（居）民委员会", "协助人民政府和相关部门做好遗址的保护管理工作", .require⟩
theorem cases_fe561022b93d_8 : Cases norm_fe561022b93d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　长沙市人民政府应当将炭河里遗址保护总体规划纳入长沙市历史文化名城保护专项规划。 -/
def norm_fe561022b93d_10 : Norm := ⟨"长沙市人民政府", "将炭河里遗址保护总体规划纳入长沙市历史文化名城保护专项规划", .require⟩
theorem cases_fe561022b93d_10 : Cases norm_fe561022b93d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　炭河里遗址保护管理机构应当根据保护总体规划及时组织编制专项保护方案，并按法定程序报批。 -/
def norm_fe561022b93d_11 : Norm := ⟨"炭河里遗址保护管理机构", "根据保护总体规划及时组织编制专项保护方案，并按法定程序报批", .require⟩
theorem cases_fe561022b93d_11 : Cases norm_fe561022b93d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得擅自修改、变更已经批准的保护总体规划及专项保护方案。 -/
def norm_fe561022b93d_13 : Norm := ⟨"任何单位和个人", "擅自修改、变更已经批准的保护总体规划及专项保护方案", .forbid⟩
theorem cases_fe561022b93d_13 : Cases norm_fe561022b93d_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　炭河里遗址保护管理机构应当在遗址保护范围及建设控制地带设立保护标志和界桩，并保持其完好。 -/
def norm_fe561022b93d_17 : Norm := ⟨"炭河里遗址保护管理机构", "在遗址保护范围及建设控制地带设立保护标志和界桩，并保持其完好", .require⟩
theorem cases_fe561022b93d_17 : Cases norm_fe561022b93d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　炭河里遗址保护管理机构应当建立文物保护工作制度，按照国家规定对遗址及遗址博物馆配备消防、技防、防雷等安全防范设施设备。 -/
def norm_fe561022b93d_24 : Norm := ⟨"炭河里遗址保护管理机构", "建立文物保护工作制度，按照国家规定对遗址及遗址博物馆配备消防、技防、防雷等安全防范设施设备", .require⟩
theorem cases_fe561022b93d_24 : Cases norm_fe561022b93d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　炭河里遗址保护管理机构应当加强对炭河里遗址流散文物的征集、收藏。 -/
def norm_fe561022b93d_29 : Norm := ⟨"炭河里遗址保护管理机构", "加强对炭河里遗址流散文物的征集、收藏", .require⟩
theorem cases_fe561022b93d_29 : Cases norm_fe561022b93d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　炭河里遗址保护管理机构应当加强对炭河里遗址的知识产权保护。 -/
def norm_fe561022b93d_32 : Norm := ⟨"炭河里遗址保护管理机构", "加强对炭河里遗址的知识产权保护", .require⟩
theorem cases_fe561022b93d_32 : Cases norm_fe561022b93d_32 .aligned .opposed := obligation _ _

/- 《长沙市烟花爆竹安全生产与产业引导条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
-/
/- 原文节选　第六条　生产企业应当履行安全生产主体责任，其主要负责人是本单位安全生产工作的第一责任人，对本单位的安全生产工作全面负责。 -/
def norm_414fb8b19e32_6 : Norm := ⟨"生产企业", "履行安全生产主体责任，其主要负责人是本单位安全生产工作的第一责任人，对本单位的安全生产工作全面负责", .require⟩
theorem cases_414fb8b19e32_6 : Cases norm_414fb8b19e32_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　生产企业应当按照国家规定投保安全生产责任保险，依法为从业人员缴纳工伤保险费。 -/
def norm_414fb8b19e32_8 : Norm := ⟨"生产企业", "按照国家规定投保安全生产责任保险，依法为从业人员缴纳工伤保险费", .require⟩
theorem cases_414fb8b19e32_8 : Cases norm_414fb8b19e32_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　生产企业应当按照国家（行业）或者地方安全标准，制定各岗位特别是涉药危险岗位（工序、场所）和库区（房）的安全操作规程和安全管理制度，并在相应岗位（工序、场所）和库区（房）的醒目位置上公示。 -/
def norm_414fb8b19e32_9 : Norm := ⟨"生产企业", "按照国家（行业）或者地方安全标准，制定各岗位特别是涉药危险岗位（工序、场所）和库区（房）的安全操作规程和安全管理制度，并在相应岗位（工序、场所）和库区（房）的醒目位置上公示", .require⟩
theorem cases_414fb8b19e32_9 : Cases norm_414fb8b19e32_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　生产企业应当严格执行安全生产班前会制度，交接安全生产工作信息，布置当班安全生产及相应岗位需要协调处理事项，强调安全生产重点事项和行为规范，落实班组安全生产责任。 -/
def norm_414fb8b19e32_12 : Norm := ⟨"生产企业", "严格执行安全生产班前会制度，交接安全生产工作信息，布置当班安全生产及相应岗位需要协调处理事项，强调安全生产重点事项和行为规范，落实班组安全生产责任", .require⟩
theorem cases_414fb8b19e32_12 : Cases norm_414fb8b19e32_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　烟花爆竹原材料生产企业应当严格按照国家有关标准生产易制爆原材料，并提供每批次的质检报告。 -/
def norm_414fb8b19e32_14 : Norm := ⟨"烟花爆竹原材料生产企业", "严格按照国家有关标准生产易制爆原材料，并提供每批次的质检报告", .require⟩
theorem cases_414fb8b19e32_14 : Cases norm_414fb8b19e32_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产企业应当将烟花爆竹、黑火药、烟火药、引火线及易制爆原材料放在专用仓库或者专用储存室内单独储存，并由专人登记、收发和保管。 -/
def norm_414fb8b19e32_15 : Norm := ⟨"生产企业", "将烟花爆竹、黑火药、烟火药、引火线及易制爆原材料放在专用仓库或者专用储存室内单独储存，并由专人登记、收发和保管", .require⟩
theorem cases_414fb8b19e32_15 : Cases norm_414fb8b19e32_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　应急管理行政主管部门应当建立对生产企业履行安全生产主体责任情况的督查、巡查、考核机制，制定计划执法、专项执法方案，加强对烟花爆竹安全生产的监督检查。 -/
def norm_414fb8b19e32_23 : Norm := ⟨"应急管理行政主管部门", "建立对生产企业履行安全生产主体责任情况的督查、巡查、考核机制，制定计划执法、专项执法方案，加强对烟花爆竹安全生产的监督检查", .require⟩
theorem cases_414fb8b19e32_23 : Cases norm_414fb8b19e32_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　负有安全生产监督管理职责的部门应当加强对从事烟花爆竹安全评价、认证、检测、检验、设计工作机构的监督管理，查处中介服务机构的违法违规行为。 -/
def norm_414fb8b19e32_26 : Norm := ⟨"负有安全生产监督管理职责的部门", "加强对从事烟花爆竹安全评价、认证、检测、检验、设计工作机构的监督管理，查处中介服务机构的违法违规行为", .require⟩
theorem cases_414fb8b19e32_26 : Cases norm_414fb8b19e32_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市场监督管理行政主管部门应当指导督促烟花爆竹原材料生产、经营企业完善产品质量管理体系，开展原材料产品质量监督抽查，依法公开抽查结果。 -/
def norm_414fb8b19e32_27 : Norm := ⟨"市场监督管理行政主管部门", "指导督促烟花爆竹原材料生产、经营企业完善产品质量管理体系，开展原材料产品质量监督抽查，依法公开抽查结果", .require⟩
theorem cases_414fb8b19e32_27 : Cases norm_414fb8b19e32_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　生产企业应当逐步使用可降解、可回收再利用的烟花外筒，使生产的模压烟花产品达到环保要求。 -/
def norm_414fb8b19e32_34 : Norm := ⟨"生产企业", "逐步使用可降解、可回收再利用的烟花外筒，使生产的模压烟花产品达到环保要求", .require⟩
theorem cases_414fb8b19e32_34 : Cases norm_414fb8b19e32_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　长沙市人民政府应当将烟花爆竹货运码头纳入长沙港口建设总体规划。 -/
def norm_414fb8b19e32_41 : Norm := ⟨"长沙市人民政府", "将烟花爆竹货运码头纳入长沙港口建设总体规划", .require⟩
theorem cases_414fb8b19e32_41 : Cases norm_414fb8b19e32_41 .aligned .opposed := obligation _ _

/- 《长沙市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de4af7c1f1205
-/
/- 原文节选　第九条　住房和城乡建设部门以及其他有关部门应当依照各自职责加强对燃气工程质量安全的监督管理。 -/
def norm_a17f0c8551a5_9 : Norm := ⟨"住房和城乡建设部门以及其他有关部门", "依照各自职责加强对燃气工程质量安全的监督管理", .require⟩
theorem cases_a17f0c8551a5_9 : Cases norm_a17f0c8551a5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　燃气主管部门应当建立燃气经营企业和燃气燃烧器具安装维修企业的信用管理制度，定期对燃气经营企业的经营服务行为、燃气燃烧器具安装维修企业的安装维修行为进行检查和评价，并向社会公布检查和评价结果。 -/
def norm_a17f0c8551a5_14 : Norm := ⟨"燃气主管部门", "建立燃气经营企业和燃气燃烧器具安装维修企业的信用管理制度，定期对燃气经营企业的经营服务行为、燃气燃烧器具安装维修企业的安装维修行为进行检查和评价，并向社会公布检查和评价结果", .require⟩
theorem cases_a17f0c8551a5_14 : Cases norm_a17f0c8551a5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当建立燃气信息监管系统，运用智能化信息技术手段，实行燃气安全动态监管，提高燃气管理信息化水平。 -/
def norm_a17f0c8551a5_19 : Norm := ⟨"市人民政府", "建立燃气信息监管系统，运用智能化信息技术手段，实行燃气安全动态监管，提高燃气管理信息化水平", .require⟩
theorem cases_a17f0c8551a5_19 : Cases norm_a17f0c8551a5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得侵占、毁损，擅自拆除、改装、安装或者移动燃气设施。 -/
def norm_a17f0c8551a5_24 : Norm := ⟨"任何单位和个人", "侵占、毁损，擅自拆除、改装、安装或者移动燃气设施", .forbid⟩
theorem cases_a17f0c8551a5_24 : Cases norm_a17f0c8551a5_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　燃气主管部门应当对在本市销售的燃气燃烧器具气源适配性进行抽查检测，并及时向社会公布检测结果。 -/
def norm_a17f0c8551a5_31 : Norm := ⟨"燃气主管部门", "对在本市销售的燃气燃烧器具气源适配性进行抽查检测，并及时向社会公布检测结果", .require⟩
theorem cases_a17f0c8551a5_31 : Cases norm_a17f0c8551a5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　燃气经营企业应当对用户的燃气设施进行定期安全检查。 -/
def norm_a17f0c8551a5_36 : Norm := ⟨"燃气经营企业", "对用户的燃气设施进行定期安全检查", .require⟩
theorem cases_a17f0c8551a5_36 : Cases norm_a17f0c8551a5_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　任何单位和个人不得盗用燃气。 -/
def norm_a17f0c8551a5_37 : Norm := ⟨"任何单位和个人", "盗用燃气", .forbid⟩
theorem cases_a17f0c8551a5_37 : Cases norm_a17f0c8551a5_37 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　燃气主管部门应当会同有关部门制定燃气安全事故应急预案，建立燃气事故统计分析制度，定期通报事故处理结果。 -/
def norm_a17f0c8551a5_40 : Norm := ⟨"燃气主管部门", "会同有关部门制定燃气安全事故应急预案，建立燃气事故统计分析制度，定期通报事故处理结果", .require⟩
theorem cases_a17f0c8551a5_40 : Cases norm_a17f0c8551a5_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　燃气经营企业应当建立健全安全检查、维修维护、事故抢修和二十四小时值班等制度，并公布抢修电话，配备专职抢修人员。 -/
def norm_a17f0c8551a5_41 : Norm := ⟨"燃气经营企业", "建立健全安全检查、维修维护、事故抢修和二十四小时值班等制度，并公布抢修电话，配备专职抢修人员", .require⟩
theorem cases_a17f0c8551a5_41 : Cases norm_a17f0c8551a5_41 .aligned .opposed := obligation _ _

/- 《长沙市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44f0c256d1d
-/
/- 原文节选　第十条　市环境卫生行政主管部门应当组织编制生活垃圾管理专项规划，报本级人民政府批准后向社会公布。 -/
def norm_9a13eacbc090_10 : Norm := ⟨"市环境卫生行政主管部门", "组织编制生活垃圾管理专项规划，报本级人民政府批准后向社会公布", .require⟩
theorem cases_9a13eacbc090_10 : Cases norm_9a13eacbc090_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　环境卫生行政主管部门应当依据生活垃圾管理专项规划，制定生活垃圾管理相关设施建设（包括新建、改建、扩建、补建）年度计划并组织实施。 -/
def norm_9a13eacbc090_11 : Norm := ⟨"环境卫生行政主管部门", "依据生活垃圾管理专项规划，制定生活垃圾管理相关设施建设（包括新建、改建、扩建、补建）年度计划并组织实施", .require⟩
theorem cases_9a13eacbc090_11 : Cases norm_9a13eacbc090_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　餐饮经营者不得主动向消费者提供一次性筷子、调羹等餐具。 -/
def norm_9a13eacbc090_17 : Norm := ⟨"餐饮经营者", "主动向消费者提供一次性筷子、调羹等餐具", .forbid⟩
theorem cases_9a13eacbc090_17 : Cases norm_9a13eacbc090_17 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　生活垃圾运输单位应当使用生活垃圾分类运输专用车辆，执行行业规范和操作规程，对有害垃圾、厨余垃圾、其他垃圾实行密闭运输，并实施在线监管。 -/
def norm_9a13eacbc090_31 : Norm := ⟨"生活垃圾运输单位", "使用生活垃圾分类运输专用车辆，执行行业规范和操作规程，对有害垃圾、厨余垃圾、其他垃圾实行密闭运输，并实施在线监管", .require⟩
theorem cases_9a13eacbc090_31 : Cases norm_9a13eacbc090_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　生活垃圾处理单位应当执行行业规范和操作规程，对接收的生活垃圾及时处理，并定期向环境卫生行政主管部门报送接收、处理生活垃圾的来源、类别、数量等信息。 -/
def norm_9a13eacbc090_34 : Norm := ⟨"生活垃圾处理单位", "执行行业规范和操作规程，对接收的生活垃圾及时处理，并定期向环境卫生行政主管部门报送接收、处理生活垃圾的来源、类别、数量等信息", .require⟩
theorem cases_9a13eacbc090_34 : Cases norm_9a13eacbc090_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　发展和改革部门应当会同有关部门制定循环经济发展扶持政策，支持符合本市城市功能需要、产业发展导向的可回收物回收利用项目和产业链建设。 -/
def norm_9a13eacbc090_35 : Norm := ⟨"发展和改革部门", "会同有关部门制定循环经济发展扶持政策，支持符合本市城市功能需要、产业发展导向的可回收物回收利用项目和产业链建设", .require⟩
theorem cases_9a13eacbc090_35 : Cases norm_9a13eacbc090_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　教育部门应当将生活垃圾减量和分类知识纳入幼儿园、中小学校教育内容，指导和组织学生参与生活垃圾管理实践活动。 -/
def norm_9a13eacbc090_41 : Norm := ⟨"教育部门", "将生活垃圾减量和分类知识纳入幼儿园、中小学校教育内容，指导和组织学生参与生活垃圾管理实践活动", .require⟩
theorem cases_9a13eacbc090_41 : Cases norm_9a13eacbc090_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　环境卫生行政主管部门应当会同有关部门建立和完善生活垃圾管理监督检查制度，对有关部门、下级人民政府及其派出机构、生活垃圾分类投放管理责任人和生活垃圾分类收集、运输、处理等单位进行监督检查，并通报监督检查情况。 -/
def norm_9a13eacbc090_43 : Norm := ⟨"环境卫生行政主管部门", "会同有关部门建立和完善生活垃圾管理监督检查制度，对有关部门、下级人民政府及其派出机构、生活垃圾分类投放管理责任人和生活垃圾分类收集、运输、处理等单位进行监督检查，并通报监督检查情况", .require⟩
theorem cases_9a13eacbc090_43 : Cases norm_9a13eacbc090_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市环境卫生行政主管部门应当会同有关部门依法编制生活垃圾管理应急预案，建立生活垃圾应急处理机制。 -/
def norm_9a13eacbc090_45 : Norm := ⟨"市环境卫生行政主管部门", "会同有关部门依法编制生活垃圾管理应急预案，建立生活垃圾应急处理机制", .require⟩
theorem cases_9a13eacbc090_45 : Cases norm_9a13eacbc090_45 .aligned .opposed := obligation _ _

/- 《长沙市知识产权保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cfcd34ba95530
-/
/- 原文节选　第六条　负有知识产权管理职责的部门和相关部门应当对知识产权侵权集中领域和易发风险区域加强监督检查，必要时开展知识产权保护联合执法。 -/
def norm_ca2a12bef409_6 : Norm := ⟨"负有知识产权管理职责的部门和相关部门", "对知识产权侵权集中领域和易发风险区域加强监督检查，必要时开展知识产权保护联合执法", .require⟩
theorem cases_ca2a12bef409_6 : Cases norm_ca2a12bef409_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　著作权主管部门应当根据国家有关部门发布的版权预警重点保护名单，对本市主要网络服务商发出版权预警提示，加强对侵权行为的监测。 -/
def norm_ca2a12bef409_7 : Norm := ⟨"著作权主管部门", "根据国家有关部门发布的版权预警重点保护名单，对本市主要网络服务商发出版权预警提示，加强对侵权行为的监测", .require⟩
theorem cases_ca2a12bef409_7 : Cases norm_ca2a12bef409_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市场监督管理部门应当指导市场主体建立健全商业秘密保护机制，通过明确管理规则、签订保密协议、采取保密措施、开展风险排查和教育培训等方式保护商业秘密。 -/
def norm_ca2a12bef409_8 : Norm := ⟨"市场监督管理部门", "指导市场主体建立健全商业秘密保护机制，通过明确管理规则、签订保密协议、采取保密措施、开展风险排查和教育培训等方式保护商业秘密", .require⟩
theorem cases_ca2a12bef409_8 : Cases norm_ca2a12bef409_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　负有知识产权管理职责的部门和相关部门应当加强知识产权保护智能化建设，利用大数据、人工智能、区块链等新技术，在涉案线索和信息核查、源头追溯、侵权实时监测与在线识别、取证存证和在线纠纷解决等方面，创新保护方式。 -/
def norm_ca2a12bef409_11 : Norm := ⟨"负有知识产权管理职责的部门和相关部门", "加强知识产权保护智能化建设，利用大数据、人工智能、区块链等新技术，在涉案线索和信息核查、源头追溯、侵权实时监测与在线识别、取证存证和在线纠纷解决等方面，创新保护方式", .require⟩
theorem cases_ca2a12bef409_11 : Cases norm_ca2a12bef409_11 .aligned .opposed := obligation _ _

/- 《长沙市自动驾驶汽车发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be3364efd0ab4
-/
/- 原文节选　第四条　市人民政府应当加强自动驾驶汽车发展工作的领导，制定自动驾驶汽车产业发展规划和政策措施，建立健全统筹协调工作机制，研究解决自动驾驶汽车发展中的重大问题。 -/
def norm_4f34282a3343_4 : Norm := ⟨"市人民政府", "加强自动驾驶汽车发展工作的领导，制定自动驾驶汽车产业发展规划和政策措施，建立健全统筹协调工作机制，研究解决自动驾驶汽车发展中的重大问题", .require⟩
theorem cases_4f34282a3343_4 : Cases norm_4f34282a3343_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当建立由科研机构、高等院校、企业等单位专家组成的自动驾驶汽车发展专家咨询机制，发挥专家对自动驾驶汽车发展涉及的技术、伦理、安全、法律等问题的研究咨询作用。 -/
def norm_4f34282a3343_9 : Norm := ⟨"市人民政府", "建立由科研机构、高等院校、企业等单位专家组成的自动驾驶汽车发展专家咨询机制，发挥专家对自动驾驶汽车发展涉及的技术、伦理、安全、法律等问题的研究咨询作用", .require⟩
theorem cases_4f34282a3343_9 : Cases norm_4f34282a3343_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市自然资源和规划部门应当组织建设自动驾驶高精度导航电子地图公共服务体系，建立自动驾驶高精度导航电子地图生产、众源更新、安全应用和联合监管机制，按照规定配合做好高精度导航电子地图快速审核等工作。 -/
def norm_4f34282a3343_19 : Norm := ⟨"市自然资源和规划部门", "组织建设自动驾驶高精度导航电子地图公共服务体系，建立自动驾驶高精度导航电子地图生产、众源更新、安全应用和联合监管机制，按照规定配合做好高精度导航电子地图快速审核等工作", .require⟩
theorem cases_4f34282a3343_19 : Cases norm_4f34282a3343_19 .aligned .opposed := obligation _ _

/- 《长沙市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817db085877
-/
/- 原文节选　第八条　蔬菜行政主管部门应当会同相关部门做好蔬菜后备基地的规划工作。 -/
def norm_3da03c6a3dc5_8 : Norm := ⟨"蔬菜行政主管部门", "会同相关部门做好蔬菜后备基地的规划工作", .require⟩
theorem cases_3da03c6a3dc5_8 : Cases norm_3da03c6a3dc5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　蔬菜行政主管部门应当会同环保行政主管部门对蔬菜基地的生产环境进行定期监测。 -/
def norm_3da03c6a3dc5_10 : Norm := ⟨"蔬菜行政主管部门", "会同环保行政主管部门对蔬菜基地的生产环境进行定期监测", .require⟩
theorem cases_3da03c6a3dc5_10 : Cases norm_3da03c6a3dc5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　蔬菜基地生产经营者应当严格遵守农业投入品使用管理规定，发展无公害、绿色、有机蔬菜的生产，配备蔬菜质量检测设施，对生产的蔬菜进行检测，确保蔬菜质量安全。 -/
def norm_3da03c6a3dc5_18 : Norm := ⟨"蔬菜基地生产经营者", "严格遵守农业投入品使用管理规定，发展无公害、绿色、有机蔬菜的生产，配备蔬菜质量检测设施，对生产的蔬菜进行检测，确保蔬菜质量安全", .require⟩
theorem cases_3da03c6a3dc5_18 : Cases norm_3da03c6a3dc5_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市蔬菜行政主管部门应当根据蔬菜市场监测结果和预测分析，及时制定本市应急蔬菜种植方案。 -/
def norm_3da03c6a3dc5_21 : Norm := ⟨"市蔬菜行政主管部门", "根据蔬菜市场监测结果和预测分析，及时制定本市应急蔬菜种植方案", .require⟩
theorem cases_3da03c6a3dc5_21 : Cases norm_3da03c6a3dc5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市蔬菜行政主管部门应当扶持繁育、引进适合本地的优良蔬菜品种，满足全市蔬菜基地的用种、用苗需要。 -/
def norm_3da03c6a3dc5_23 : Norm := ⟨"市蔬菜行政主管部门", "扶持繁育、引进适合本地的优良蔬菜品种，满足全市蔬菜基地的用种、用苗需要", .require⟩
theorem cases_3da03c6a3dc5_23 : Cases norm_3da03c6a3dc5_23 .aligned .opposed := obligation _ _

/- 《长沙市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
-/
/- 原文节选　第四条　市人民政府应当加强对轨道交通工作的组织领导，落实轨道交通发展保障措施，强化对轨道交通安全的监督管理，统筹研究和协调解决轨道交通规划、建设、运营及其有关管理活动涉及的重大事项。 -/
def norm_22e2bec29548_4 : Norm := ⟨"市人民政府", "加强对轨道交通工作的组织领导，落实轨道交通发展保障措施，强化对轨道交通安全的监督管理，统筹研究和协调解决轨道交通规划、建设、运营及其有关管理活动涉及的重大事项", .require⟩
theorem cases_22e2bec29548_4 : Cases norm_22e2bec29548_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当依法保障轨道交通设施用地。 -/
def norm_22e2bec29548_12 : Norm := ⟨"市人民政府", "依法保障轨道交通设施用地", .require⟩
theorem cases_22e2bec29548_12 : Cases norm_22e2bec29548_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当统筹协调轨道交通建设所产生的工程渣土等建筑垃圾的处理。 -/
def norm_22e2bec29548_23 : Norm := ⟨"市人民政府", "统筹协调轨道交通建设所产生的工程渣土等建筑垃圾的处理", .require⟩
theorem cases_22e2bec29548_23 : Cases norm_22e2bec29548_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　轨道交通建设单位应当保证轨道交通安全设施和环境保护设施与轨道交通主体工程同步规划、同步设计、同步施工、同步投入使用并依法验收。 -/
def norm_22e2bec29548_24 : Norm := ⟨"轨道交通建设单位", "保证轨道交通安全设施和环境保护设施与轨道交通主体工程同步规划、同步设计、同步施工、同步投入使用并依法验收", .require⟩
theorem cases_22e2bec29548_24 : Cases norm_22e2bec29548_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　轨道交通建设单位应当根据轨道交通运营功能配置规范的要求，配置安全可靠的运营设施和服务设施，建设轨道交通安全监测和施救保障系统。 -/
def norm_22e2bec29548_25 : Norm := ⟨"轨道交通建设单位", "根据轨道交通运营功能配置规范的要求，配置安全可靠的运营设施和服务设施，建设轨道交通安全监测和施救保障系统", .require⟩
theorem cases_22e2bec29548_25 : Cases norm_22e2bec29548_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　轨道交通建设单位应当对轨道交通沿线地质状况、已有建（构）筑物及各种管线进行查勘、建档和动态检测。 -/
def norm_22e2bec29548_29 : Norm := ⟨"轨道交通建设单位", "对轨道交通沿线地质状况、已有建（构）筑物及各种管线进行查勘、建档和动态检测", .require⟩
theorem cases_22e2bec29548_29 : Cases norm_22e2bec29548_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　轨道交通运营单位应当定期对从业人员进行安全教育和业务技能培训，保证从业人员具备必要的安全运营知识，熟悉有关安全运营规章制度和安全操作规程，掌握相应的安全操作技能，考核合格后方可上岗。 -/
def norm_22e2bec29548_35 : Norm := ⟨"轨道交通运营单位", "定期对从业人员进行安全教育和业务技能培训，保证从业人员具备必要的安全运营知识，熟悉有关安全运营规章制度和安全操作规程，掌握相应的安全操作技能，考核合格后方可上岗", .require⟩
theorem cases_22e2bec29548_35 : Cases norm_22e2bec29548_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　轨道交通运营单位应当遵守轨道交通服务规范，保持车站、车厢整洁，保证轨道交通通道、出入口的安全、畅通和客运服务安全，提高列车正点率。 -/
def norm_22e2bec29548_37 : Norm := ⟨"轨道交通运营单位", "遵守轨道交通服务规范，保持车站、车厢整洁，保证轨道交通通道、出入口的安全、畅通和客运服务安全，提高列车正点率", .require⟩
theorem cases_22e2bec29548_37 : Cases norm_22e2bec29548_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　任何单位和个人不得危害轨道交通运营安全、扰乱运营秩序。 -/
def norm_22e2bec29548_42 : Norm := ⟨"任何单位和个人", "危害轨道交通运营安全、扰乱运营秩序", .forbid⟩
theorem cases_22e2bec29548_42 : Cases norm_22e2bec29548_42 .opposed .aligned := prohibition _ _

/- 原文节选　第四十六条　轨道交通运营单位应当依法开展公共卫生安全防控工作。 -/
def norm_22e2bec29548_46 : Norm := ⟨"轨道交通运营单位", "依法开展公共卫生安全防控工作", .require⟩
theorem cases_22e2bec29548_46 : Cases norm_22e2bec29548_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　轨道交通运营单位应当定期向市交通运输行政主管部门报告运营中的安全、服务质量、经营管理等情况。 -/
def norm_22e2bec29548_55 : Norm := ⟨"轨道交通运营单位", "定期向市交通运输行政主管部门报告运营中的安全、服务质量、经营管理等情况", .require⟩
theorem cases_22e2bec29548_55 : Cases norm_22e2bec29548_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　轨道交通运营单位应当对设施设备进行定期检查、检测评估，及时养护维修和更新改造，并保存记录。 -/
def norm_22e2bec29548_57 : Norm := ⟨"轨道交通运营单位", "对设施设备进行定期检查、检测评估，及时养护维修和更新改造，并保存记录", .require⟩
theorem cases_22e2bec29548_57 : Cases norm_22e2bec29548_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　轨道交通运营单位应当建立轨道交通智能管理系统，对所有运营过程、区域和关键设施设备进行监管，并实现与市交通运输行政主管部门之间的信息共享。 -/
def norm_22e2bec29548_59 : Norm := ⟨"轨道交通运营单位", "建立轨道交通智能管理系统，对所有运营过程、区域和关键设施设备进行监管，并实现与市交通运输行政主管部门之间的信息共享", .require⟩
theorem cases_22e2bec29548_59 : Cases norm_22e2bec29548_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　市人民政府应当将轨道交通纳入政府应急管理体系。 -/
def norm_22e2bec29548_65 : Norm := ⟨"市人民政府", "将轨道交通纳入政府应急管理体系", .require⟩
theorem cases_22e2bec29548_65 : Cases norm_22e2bec29548_65 .aligned .opposed := obligation _ _

/- 《长沙市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128267dc76907
-/
/- 原文节选　第二十一条　卫生行政主管部门应当对120急救（指挥）中心实施的院前医疗急救业务管理情况进行监督考核。 -/
def norm_83b81b3316f7_21 : Norm := ⟨"卫生行政主管部门", "对120急救（指挥）中心实施的院前医疗急救业务管理情况进行监督考核", .require⟩
theorem cases_83b81b3316f7_21 : Cases norm_83b81b3316f7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　卫生行政主管部门应当向社会公布院前医疗急救监督电话，接受举报和投诉，对被举报、投诉的行为依法进行处理。 -/
def norm_83b81b3316f7_25 : Norm := ⟨"卫生行政主管部门", "向社会公布院前医疗急救监督电话，接受举报和投诉，对被举报、投诉的行为依法进行处理", .require⟩
theorem cases_83b81b3316f7_25 : Cases norm_83b81b3316f7_25 .aligned .opposed := obligation _ _

/- 《长沙市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a447ec3a5f5e
-/
/- 原文节选　第四条　餐饮业经营者应当履行餐饮业油烟污染防治的主体责任，遵守相关法律法规和油烟排放标准的要求。 -/
def norm_50fd231f0d79_4 : Norm := ⟨"餐饮业经营者", "履行餐饮业油烟污染防治的主体责任，遵守相关法律法规和油烟排放标准的要求", .require⟩
theorem cases_50fd231f0d79_4 : Cases norm_50fd231f0d79_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　排放油烟的餐饮业经营者应当根据经营规模和有关技术规范安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，防止对附近居民的正常生活环境造成污染。 -/
def norm_50fd231f0d79_8 : Norm := ⟨"排放油烟的餐饮业经营者", "根据经营规模和有关技术规范安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_50fd231f0d79_8 : Cases norm_50fd231f0d79_8 .aligned .opposed := obligation _ _

/- 《长沙铜官窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0e30d57684
-/
/- 原文节选　第七条　长沙铜官窑遗址所在地的村（居）民委员会应当协助有关部门做好遗址的保护工作。 -/
def norm_ccf8c61819f7_7 : Norm := ⟨"长沙铜官窑遗址所在地的村（居）民委员会", "协助有关部门做好遗址的保护工作", .require⟩
theorem cases_ccf8c61819f7_7 : Cases norm_ccf8c61819f7_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　长沙市人民政府应当将长沙铜官窑遗址保护总体规划纳入长沙市历史文化名城保护专项规划。 -/
def norm_ccf8c61819f7_8 : Norm := ⟨"长沙市人民政府", "将长沙铜官窑遗址保护总体规划纳入长沙市历史文化名城保护专项规划", .require⟩
theorem cases_ccf8c61819f7_8 : Cases norm_ccf8c61819f7_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　长沙铜官窑遗址保护管理机构应当根据保护总体规划及时组织编制专项保护方案，专项保护方案经望城区人民政府同意后，报长沙市人民政府审批。 -/
def norm_ccf8c61819f7_9 : Norm := ⟨"长沙铜官窑遗址保护管理机构", "根据保护总体规划及时组织编制专项保护方案，专项保护方案经望城区人民政府同意后，报长沙市人民政府审批", .require⟩
theorem cases_ccf8c61819f7_9 : Cases norm_ccf8c61819f7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得擅自修改、变更已经批准的保护总体规划及专项保护方案。 -/
def norm_ccf8c61819f7_11 : Norm := ⟨"任何单位和个人", "擅自修改、变更已经批准的保护总体规划及专项保护方案", .forbid⟩
theorem cases_ccf8c61819f7_11 : Cases norm_ccf8c61819f7_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　长沙铜官窑遗址保护管理机构应当在遗址保护范围和建设控制地带设立保护标志和界桩，并保持其完好。 -/
def norm_ccf8c61819f7_15 : Norm := ⟨"长沙铜官窑遗址保护管理机构", "在遗址保护范围和建设控制地带设立保护标志和界桩，并保持其完好", .require⟩
theorem cases_ccf8c61819f7_15 : Cases norm_ccf8c61819f7_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　长沙铜官窑遗址保护管理机构应当建立文物档案管理制度，加强文物信息的收集和整理。 -/
def norm_ccf8c61819f7_22 : Norm := ⟨"长沙铜官窑遗址保护管理机构", "建立文物档案管理制度，加强文物信息的收集和整理", .require⟩
theorem cases_ccf8c61819f7_22 : Cases norm_ccf8c61819f7_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　望城区人民政府应当加强对长沙铜官窑非物质文化遗产的保护。 -/
def norm_ccf8c61819f7_24 : Norm := ⟨"望城区人民政府", "加强对长沙铜官窑非物质文化遗产的保护", .require⟩
theorem cases_ccf8c61819f7_24 : Cases norm_ccf8c61819f7_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　长沙铜官窑遗址保护管理机构应当组织开展长沙铜官窑流散文物的征集、收藏工作。 -/
def norm_ccf8c61819f7_28 : Norm := ⟨"长沙铜官窑遗址保护管理机构", "组织开展长沙铜官窑流散文物的征集、收藏工作", .require⟩
theorem cases_ccf8c61819f7_28 : Cases norm_ccf8c61819f7_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　望城区人民政府应当组织建设长沙铜官窑遗址博物馆和长沙铜官窑国家考古遗址公园，展示长沙铜官窑遗址历史文化。 -/
def norm_ccf8c61819f7_29 : Norm := ⟨"望城区人民政府", "组织建设长沙铜官窑遗址博物馆和长沙铜官窑国家考古遗址公园，展示长沙铜官窑遗址历史文化", .require⟩
theorem cases_ccf8c61819f7_29 : Cases norm_ccf8c61819f7_29 .aligned .opposed := obligation _ _

end LocalLaw.Duty
