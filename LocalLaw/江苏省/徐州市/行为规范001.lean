import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
-/
/- 原文节选　第三十三条　政务服务管理单位应当按照文明服务规范，公开服务承诺，公示办事流程，实行审批服务内循环，健全完善政务服务评价制度和投诉处理机制。 -/
def norm_ff3fe3fcde9a_33 : Norm := ⟨"政务服务管理单位", "按照文明服务规范，公开服务承诺，公示办事流程，实行审批服务内循环，健全完善政务服务评价制度和投诉处理机制", .require⟩
theorem cases_ff3fe3fcde9a_33 : Cases norm_ff3fe3fcde9a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　企业事业单位和其他社会组织应当根据法律法规和本条例规定，将文明行为规范纳入职业规范要求，并做好相应入职培训、岗位培训。 -/
def norm_ff3fe3fcde9a_34 : Norm := ⟨"企业事业单位和其他社会组织", "根据法律法规和本条例规定，将文明行为规范纳入职业规范要求，并做好相应入职培训、岗位培训", .require⟩
theorem cases_ff3fe3fcde9a_34 : Cases norm_ff3fe3fcde9a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各类教育机构应当将文明行为规范纳入教育教学内容，培养师生的文明习惯和文明风气。 -/
def norm_ff3fe3fcde9a_35 : Norm := ⟨"各类教育机构", "将文明行为规范纳入教育教学内容，培养师生的文明习惯和文明风气", .require⟩
theorem cases_ff3fe3fcde9a_35 : Cases norm_ff3fe3fcde9a_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　有关部门应当依法将文明行为信息和不文明行为信息录入公共信用信息系统。 -/
def norm_ff3fe3fcde9a_39 : Norm := ⟨"有关部门", "依法将文明行为信息和不文明行为信息录入公共信用信息系统", .require⟩
theorem cases_ff3fe3fcde9a_39 : Cases norm_ff3fe3fcde9a_39 .aligned .opposed := obligation _ _

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
-/
/- 原文节选　第十一条　普通学校应当接收具有接受普通教育能力的适龄残疾儿童少年随班就读，为其学习、生活、康复提供支持、便利和帮助。 -/
def norm_77dfcd2e29d2_11 : Norm := ⟨"普通学校", "接收具有接受普通教育能力的适龄残疾儿童少年随班就读，为其学习、生活、康复提供支持、便利和帮助", .require⟩
theorem cases_77dfcd2e29d2_11 : Cases norm_77dfcd2e29d2_11 .aligned .opposed := obligation _ _

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
-/
/- 原文节选　第十一条　设立老年教育机构应当向县（市、区）教育行政部门提出申请，教育行政部门对符合举办条件的公办老年教育机构予以登记注册，对符合举办条件的民办老年教育机构颁发办学许可证。 -/
def norm_b254fc823888_11 : Norm := ⟨"设立老年教育机构", "向县（市、区）教育行政部门提出申请，教育行政部门对符合举办条件的公办老年教育机构予以登记注册，对符合举办条件的民办老年教育机构颁发办学许可证", .require⟩
theorem cases_b254fc823888_11 : Cases norm_b254fc823888_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　老年教育机构应当依法建立健全财务管理制度，严格管理、合理使用老年教育经费。 -/
def norm_b254fc823888_14 : Norm := ⟨"老年教育机构", "依法建立健全财务管理制度，严格管理、合理使用老年教育经费", .require⟩
theorem cases_b254fc823888_14 : Cases norm_b254fc823888_14 .aligned .opposed := obligation _ _

/- 《徐州市质量促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a3affa52063b
-/
/- 原文节选　第十四条　企事业单位应当推行全面质量管理，推广应用卓越绩效模式等先进质量管理方法工具，鼓励探索实践具有自身特色的先进质量管理方法。 -/
def norm_aa4c9ac8c224_14 : Norm := ⟨"企事业单位", "推行全面质量管理，推广应用卓越绩效模式等先进质量管理方法工具，鼓励探索实践具有自身特色的先进质量管理方法", .require⟩
theorem cases_aa4c9ac8c224_14 : Cases norm_aa4c9ac8c224_14 .aligned .opposed := obligation _ _

/- 《徐州市云龙湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8564d0939
-/
/- 原文节选　第八条　风景区管理机构应当按照风景区规划编制景点和基础设施年度建设计划，报市人民政府批准后组织实施。 -/
def norm_1cd05361d3a9_8 : Norm := ⟨"风景区管理机构", "按照风景区规划编制景点和基础设施年度建设计划，报市人民政府批准后组织实施", .require⟩
theorem cases_1cd05361d3a9_8 : Cases norm_1cd05361d3a9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　风景区管理机构应当建立健全风景名胜资源保护管理制度，制定保护措施，落实保护责任制。 -/
def norm_1cd05361d3a9_13 : Norm := ⟨"风景区管理机构", "建立健全风景名胜资源保护管理制度，制定保护措施，落实保护责任制", .require⟩
theorem cases_1cd05361d3a9_13 : Cases norm_1cd05361d3a9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　风景区管理机构应当做好风景区绿化、护林、防火、水土保持、病虫害防治等工作。 -/
def norm_1cd05361d3a9_14 : Norm := ⟨"风景区管理机构", "做好风景区绿化、护林、防火、水土保持、病虫害防治等工作", .require⟩
theorem cases_1cd05361d3a9_14 : Cases norm_1cd05361d3a9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　风景区管理机构应当定期对水体进行检测，防止污染，确保水环境质量达到规定的标准。 -/
def norm_1cd05361d3a9_17 : Norm := ⟨"风景区管理机构", "定期对水体进行检测，防止污染，确保水环境质量达到规定的标准", .require⟩
theorem cases_1cd05361d3a9_17 : Cases norm_1cd05361d3a9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　风景区管理机构应当会同市旅游主管部门编制风景区旅游发展规划，经市发展规划主管部门审核，报市人民政府批准后实施。 -/
def norm_1cd05361d3a9_20 : Norm := ⟨"风景区管理机构", "会同市旅游主管部门编制风景区旅游发展规划，经市发展规划主管部门审核，报市人民政府批准后实施", .require⟩
theorem cases_1cd05361d3a9_20 : Cases norm_1cd05361d3a9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　风景区管理机构应当根据风景名胜资源的自然特点和文化内涵，培育风景区特色旅游项目。 -/
def norm_1cd05361d3a9_21 : Norm := ⟨"风景区管理机构", "根据风景名胜资源的自然特点和文化内涵，培育风景区特色旅游项目", .require⟩
theorem cases_1cd05361d3a9_21 : Cases norm_1cd05361d3a9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　风景区管理机构应当科学管理风景名胜资源，完善服务设施，改善游览条件，优化游览线路，合理设置游览标志和安全警示标牌。 -/
def norm_1cd05361d3a9_22 : Norm := ⟨"风景区管理机构", "科学管理风景名胜资源，完善服务设施，改善游览条件，优化游览线路，合理设置游览标志和安全警示标牌", .require⟩
theorem cases_1cd05361d3a9_22 : Cases norm_1cd05361d3a9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　风景区管理机构应当根据风景区规划、风景名胜资源的承载能力和功能需要，制定风景区经营服务网点规划。 -/
def norm_1cd05361d3a9_23 : Norm := ⟨"风景区管理机构", "根据风景区规划、风景名胜资源的承载能力和功能需要，制定风景区经营服务网点规划", .require⟩
theorem cases_1cd05361d3a9_23 : Cases norm_1cd05361d3a9_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　利用风景名胜资源从事经营活动的经营者应当依法缴纳风景名胜资源费。 -/
def norm_1cd05361d3a9_24 : Norm := ⟨"利用风景名胜资源从事经营活动的经营者", "依法缴纳风景名胜资源费", .require⟩
theorem cases_1cd05361d3a9_24 : Cases norm_1cd05361d3a9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得占用、围圈、填埋、堵截风景区水体、水面。 -/
def norm_1cd05361d3a9_26 : Norm := ⟨"任何单位和个人", "占用、围圈、填埋、堵截风景区水体、水面", .forbid⟩
theorem cases_1cd05361d3a9_26 : Cases norm_1cd05361d3a9_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　风景区管理机构应当在景区主要出入口设置信息公开载体，公开本条例规定的公布、指定、限定、划定、设定事项和其他事项。 -/
def norm_1cd05361d3a9_28 : Norm := ⟨"风景区管理机构", "在景区主要出入口设置信息公开载体，公开本条例规定的公布、指定、限定、划定、设定事项和其他事项", .require⟩
theorem cases_1cd05361d3a9_28 : Cases norm_1cd05361d3a9_28 .aligned .opposed := obligation _ _

/- 《徐州市人大常委会关于办理市人大代表建议、批评和意见的办法》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed7e766f3655
-/
/- 原文节选　第十二条　承办单位应当实行主管领导和具体承办人员分级负责制，建立健全办理制度，严格办理程序，提高办理工作的效率和水平。 -/
def norm_521b9a902060_12 : Norm := ⟨"承办单位", "实行主管领导和具体承办人员分级负责制，建立健全办理制度，严格办理程序，提高办理工作的效率和水平", .require⟩
theorem cases_521b9a902060_12 : Cases norm_521b9a902060_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　承办单位应当自收到代表建议、批评和意见之日起三个月内答复代表。 -/
def norm_521b9a902060_15 : Norm := ⟨"承办单位", "自收到代表建议、批评和意见之日起三个月内答复代表", .require⟩
theorem cases_521b9a902060_15 : Cases norm_521b9a902060_15 .aligned .opposed := obligation _ _

/- 《徐州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3f74a881275
-/
/- 原文节选　第九条　物业服务行业协会应当依法制定行业规范，加强行业自律，规范行业经营行为，调解物业服务行业纠纷，组织物业服务行业从业人员的业务培训，督促物业服务企业和从业人员依法经营、诚信服务，提升物业服务水平。 -/
def norm_80715d826da0_9 : Norm := ⟨"物业服务行业协会", "依法制定行业规范，加强行业自律，规范行业经营行为，调解物业服务行业纠纷，组织物业服务行业从业人员的业务培训，督促物业服务企业和从业人员依法经营、诚信服务，提升物业服务水平", .require⟩
theorem cases_80715d826da0_9 : Cases norm_80715d826da0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　自然资源和规划主管部门应当对规划图纸中标注的物业服务用房的位置和面积进行审核。 -/
def norm_80715d826da0_13 : Norm := ⟨"自然资源和规划主管部门", "对规划图纸中标注的物业服务用房的位置和面积进行审核", .require⟩
theorem cases_80715d826da0_13 : Cases norm_80715d826da0_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　业主委员会成员应当由热心公益事业、责任心强、公正廉洁、具有一定组织能力的业主担任。 -/
def norm_80715d826da0_25 : Norm := ⟨"业主委员会成员", "由热心公益事业、责任心强、公正廉洁、具有一定组织能力的业主担任", .require⟩
theorem cases_80715d826da0_25 : Cases norm_80715d826da0_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市物业管理主管部门应当会同有关部门，组织建立市物业管理公众服务平台，用于业主决策电子投票、物业服务招投标、物业管理相关信息公开和物业管理矛盾投诉处理等。 -/
def norm_80715d826da0_36 : Norm := ⟨"市物业管理主管部门", "会同有关部门，组织建立市物业管理公众服务平台，用于业主决策电子投票、物业服务招投标、物业管理相关信息公开和物业管理矛盾投诉处理等", .require⟩
theorem cases_80715d826da0_36 : Cases norm_80715d826da0_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　物业服务企业应当自物业交接后三十日内，持有关材料到物业所在地县（市）、区物业管理主管部门备案。 -/
def norm_80715d826da0_42 : Norm := ⟨"物业服务企业", "自物业交接后三十日内，持有关材料到物业所在地县（市）、区物业管理主管部门备案", .require⟩
theorem cases_80715d826da0_42 : Cases norm_80715d826da0_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　物业服务企业应当具有独立的法人资格，按照国家有关规定组织从业人员参加职业技能培训，提高从业人员素质和技能水平。 -/
def norm_80715d826da0_44 : Norm := ⟨"物业服务企业", "具有独立的法人资格，按照国家有关规定组织从业人员参加职业技能培训，提高从业人员素质和技能水平", .require⟩
theorem cases_80715d826da0_44 : Cases norm_80715d826da0_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　物业服务企业应当按照物业服务合同约定，指派项目负责人负责物业服务项目的运营和管理。 -/
def norm_80715d826da0_48 : Norm := ⟨"物业服务企业", "按照物业服务合同约定，指派项目负责人负责物业服务项目的运营和管理", .require⟩
theorem cases_80715d826da0_48 : Cases norm_80715d826da0_48 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_80715d826da0_65 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_80715d826da0_65 : Cases norm_80715d826da0_65 .aligned .opposed := obligation _ _

/- 《徐州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a47b1430e75
-/
/- 原文节选　第六条　停车行业协会应当制定行业自律规范，开展行业服务质量评价和培训工作，受理投诉，调解停车服务纠纷。 -/
def norm_afc6089e8fc8_6 : Norm := ⟨"停车行业协会", "制定行业自律规范，开展行业服务质量评价和培训工作，受理投诉，调解停车服务纠纷", .require⟩
theorem cases_afc6089e8fc8_6 : Cases norm_afc6089e8fc8_6 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市管理行政主管部门应当会同公安机关交通管理部门，每年根据道路交通状况、车辆停放需求等情况，对施划的道路停车泊位进行评估，并按照评估结果对道路停车泊位进行调整。 -/
def norm_afc6089e8fc8_32 : Norm := ⟨"城市管理行政主管部门", "会同公安机关交通管理部门，每年根据道路交通状况、车辆停放需求等情况，对施划的道路停车泊位进行评估，并按照评估结果对道路停车泊位进行调整", .require⟩
theorem cases_afc6089e8fc8_32 : Cases norm_afc6089e8fc8_32 .aligned .opposed := obligation _ _

/- 《徐州市公共体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc4f380c9f
-/
/- 原文节选　第五条　各级人民政府应当将公共体育设施建设、维修、管理资金列入本级人民政府基本建设投资计划和财政预算。 -/
def norm_92fbde378dae_5 : Norm := ⟨"各级人民政府", "将公共体育设施建设、维修、管理资金列入本级人民政府基本建设投资计划和财政预算", .require⟩
theorem cases_92fbde378dae_5 : Cases norm_92fbde378dae_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　体育主管部门应当会同城乡规划、国土资源等部门根据城乡规划和土地利用总体规划编制公共体育设施专项规划，报本级人民政府批准实施。 -/
def norm_92fbde378dae_7 : Norm := ⟨"体育主管部门", "会同城乡规划、国土资源等部门根据城乡规划和土地利用总体规划编制公共体育设施专项规划，报本级人民政府批准实施", .require⟩
theorem cases_92fbde378dae_7 : Cases norm_92fbde378dae_7 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公共体育设施管理单位应当将设施的名称、地址、服务项目等向所在地体育主管部门备案。 -/
def norm_92fbde378dae_13 : Norm := ⟨"公共体育设施管理单位", "将设施的名称、地址、服务项目等向所在地体育主管部门备案", .require⟩
theorem cases_92fbde378dae_13 : Cases norm_92fbde378dae_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　体育主管部门应当加强对公共体育设施管理单位的培训，提高其管理和指导公众正确使用体育器材水平。 -/
def norm_92fbde378dae_14 : Norm := ⟨"体育主管部门", "加强对公共体育设施管理单位的培训，提高其管理和指导公众正确使用体育器材水平", .require⟩
theorem cases_92fbde378dae_14 : Cases norm_92fbde378dae_14 .aligned .opposed := obligation _ _

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
-/
/- 原文节选　第二十七条　公安部门应当建立全市统一的养犬管理服务信息系统，为犬只免疫、养犬登记等管理工作提供便利。 -/
def norm_eec5fca10179_27 : Norm := ⟨"公安部门", "建立全市统一的养犬管理服务信息系统，为犬只免疫、养犬登记等管理工作提供便利", .require⟩
theorem cases_eec5fca10179_27 : Cases norm_eec5fca10179_27 .aligned .opposed := obligation _ _

/- 《徐州市农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cb4fc53553b
-/
/- 原文节选　第六条　农业农村部门和公安机关交通管理部门应当建立拖拉机等农业机械安全管理信息的互通制度以及案件处理的衔接机制。 -/
def norm_98023ace6ed6_6 : Norm := ⟨"农业农村部门和公安机关交通管理部门", "建立拖拉机等农业机械安全管理信息的互通制度以及案件处理的衔接机制", .require⟩
theorem cases_98023ace6ed6_6 : Cases norm_98023ace6ed6_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　农业农村部门应当依法对取得牌证的农业机械进行定期安全技术检验。 -/
def norm_98023ace6ed6_11 : Norm := ⟨"农业农村部门", "依法对取得牌证的农业机械进行定期安全技术检验", .require⟩
theorem cases_98023ace6ed6_11 : Cases norm_98023ace6ed6_11 .aligned .opposed := obligation _ _

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
-/
/- 原文节选　第十条　任何单位和个人不得擅自占用、挖掘农村公路及其用地。 -/
def norm_80198ae73d36_10 : Norm := ⟨"任何单位和个人", "擅自占用、挖掘农村公路及其用地", .forbid⟩
theorem cases_80198ae73d36_10 : Cases norm_80198ae73d36_10 .opposed .aligned := prohibition _ _

/- 《徐州市出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b731050d17709
-/
/- 原文节选　第六条　交通运输主管部门应当综合考虑城市人口、经济发展水平、交通流量、交通结构、出行需求等因素，统筹推动巡游车与网约车融合发展，建立出租汽车运力规模动态监测评估机制，引导出租汽车市场合理配置运力规模和结构。 -/
def norm_c6581baf50d3_6 : Norm := ⟨"交通运输主管部门", "综合考虑城市人口、经济发展水平、交通流量、交通结构、出行需求等因素，统筹推动巡游车与网约车融合发展，建立出租汽车运力规模动态监测评估机制，引导出租汽车市场合理配置运力规模和结构", .require⟩
theorem cases_c6581baf50d3_6 : Cases norm_c6581baf50d3_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　出租汽车行业协会应当依法加强行业自律，参与行业治理，预防和化解矛盾纠纷，表达行业合理诉求，维护出租汽车客运经营者和驾驶员的合法权益，促进行业健康发展。 -/
def norm_c6581baf50d3_8 : Norm := ⟨"出租汽车行业协会", "依法加强行业自律，参与行业治理，预防和化解矛盾纠纷，表达行业合理诉求，维护出租汽车客运经营者和驾驶员的合法权益，促进行业健康发展", .require⟩
theorem cases_c6581baf50d3_8 : Cases norm_c6581baf50d3_8 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　出租汽车客运经营者应当依法为符合劳动关系情形的驾驶员办理社会保险，引导和支持不完全符合确立劳动关系情形的驾驶员参加相应的社会保险。 -/
def norm_c6581baf50d3_41 : Norm := ⟨"出租汽车客运经营者", "依法为符合劳动关系情形的驾驶员办理社会保险，引导和支持不完全符合确立劳动关系情形的驾驶员参加相应的社会保险", .require⟩
theorem cases_c6581baf50d3_41 : Cases norm_c6581baf50d3_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　交通运输主管部门应当加强出租汽车客运行业信用监管，依法对出租汽车客运经营者及其从业人员实施信用评价、信用修复和动态管理，依据信用评价结果开展分级分类监管，实施守信激励和失信约束。 -/
def norm_c6581baf50d3_49 : Norm := ⟨"交通运输主管部门", "加强出租汽车客运行业信用监管，依法对出租汽车客运经营者及其从业人员实施信用评价、信用修复和动态管理，依据信用评价结果开展分级分类监管，实施守信激励和失信约束", .require⟩
theorem cases_c6581baf50d3_49 : Cases norm_c6581baf50d3_49 .aligned .opposed := obligation _ _

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用，统筹政府和其他各方力量有序参与立法活动。 -/
def norm_c2deb917b3d7_10 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用，统筹政府和其他各方力量有序参与立法活动", .require⟩
theorem cases_c2deb917b3d7_10 : Cases norm_c2deb917b3d7_10 .aligned .opposed := obligation _ _

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
-/
/- 原文节选　第十六条　保护对象主管部门应当按照各自职责，建立和维护保护对象数据库，采集、整理、录入相关信息，归集保护对象档案。 -/
def norm_ce53811ab09c_16 : Norm := ⟨"保护对象主管部门", "按照各自职责，建立和维护保护对象数据库，采集、整理、录入相关信息，归集保护对象档案", .require⟩
theorem cases_ce53811ab09c_16 : Cases norm_ce53811ab09c_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　住房和城乡建设部门应当会同同级自然资源和规划、文化和旅游（文物）等部门，依法编制历史建筑保护图则。 -/
def norm_ce53811ab09c_21 : Norm := ⟨"住房和城乡建设部门", "会同同级自然资源和规划、文化和旅游（文物）等部门，依法编制历史建筑保护图则", .require⟩
theorem cases_ce53811ab09c_21 : Cases norm_ce53811ab09c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。 -/
def norm_ce53811ab09c_28 : Norm := ⟨"任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", .forbid⟩
theorem cases_ce53811ab09c_28 : Cases norm_ce53811ab09c_28 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　市人民政府应当统筹推进“彭城七里”徐州城市历史文脉的保护利用，深入挖掘历史内涵，优化功能布局，引导业态调整，完善公共服务设施，提升环境品质，构建城市历史文脉保护传承利用体系，打造纵贯主城区南北文化轴。 -/
def norm_ce53811ab09c_41 : Norm := ⟨"市人民政府", "统筹推进“彭城七里”徐州城市历史文脉的保护利用，深入挖掘历史内涵，优化功能布局，引导业态调整，完善公共服务设施，提升环境品质，构建城市历史文脉保护传承利用体系，打造纵贯主城区南北文化轴", .require⟩
theorem cases_ce53811ab09c_41 : Cases norm_ce53811ab09c_41 .aligned .opposed := obligation _ _

/- 《徐州市地下水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08074594d0f96
-/
/- 原文节选　第四条　单位和个人应当节约用水，有权检举控告违法开采、破坏和污染地下水资源的行为。 -/
def norm_72edbd6f5322_4 : Norm := ⟨"单位和个人", "节约用水，有权检举控告违法开采、破坏和污染地下水资源的行为", .require⟩
theorem cases_72edbd6f5322_4 : Cases norm_72edbd6f5322_4 .aligned .opposed := obligation _ _

/- 《徐州市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73201daa78c1
-/
/- 原文节选　第十五条　任何单位和个人不得擅自命名、更名或者注销地名。 -/
def norm_9d4a8e95732d_15 : Norm := ⟨"任何单位和个人", "擅自命名、更名或者注销地名", .forbid⟩
theorem cases_9d4a8e95732d_15 : Cases norm_9d4a8e95732d_15 .opposed .aligned := prohibition _ _

/- 《徐州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c85a3d093d
-/
/- 原文节选　第八条　城乡供水主管部门应当会同有关部门依法编制城乡供水专项规划，经上一级城乡供水主管部门组织技术论证，报本级人民政府批准后组织实施。 -/
def norm_150bbff7aa16_8 : Norm := ⟨"城乡供水主管部门", "会同有关部门依法编制城乡供水专项规划，经上一级城乡供水主管部门组织技术论证，报本级人民政府批准后组织实施", .require⟩
theorem cases_150bbff7aa16_8 : Cases norm_150bbff7aa16_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　城乡供水主管部门应当依据城乡供水专项规划，按照统一的建设规范和标准，编制城镇供水主干管道、镇村管网等输配水设施建设及其改造年度计划，报本级人民政府批准后组织实施。 -/
def norm_150bbff7aa16_10 : Norm := ⟨"城乡供水主管部门", "依据城乡供水专项规划，按照统一的建设规范和标准，编制城镇供水主干管道、镇村管网等输配水设施建设及其改造年度计划，报本级人民政府批准后组织实施", .require⟩
theorem cases_150bbff7aa16_10 : Cases norm_150bbff7aa16_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城乡供水主管部门应当建立饮用水水质巡查制度，发现问题，责成相关单位整改或者查处。 -/
def norm_150bbff7aa16_22 : Norm := ⟨"城乡供水主管部门", "建立饮用水水质巡查制度，发现问题，责成相关单位整改或者查处", .require⟩
theorem cases_150bbff7aa16_22 : Cases norm_150bbff7aa16_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供水单位应当加强供水水质管理，确保出厂水、管网水、管网末梢水的水质达到或者优于国家规定的标准。 -/
def norm_150bbff7aa16_23 : Norm := ⟨"供水单位", "加强供水水质管理，确保出厂水、管网水、管网末梢水的水质达到或者优于国家规定的标准", .require⟩
theorem cases_150bbff7aa16_23 : Cases norm_150bbff7aa16_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供水单位应当根据城乡供水设施的保护范围和保护要求，对城乡供水设施设立明显保护标志，进行定期巡查。 -/
def norm_150bbff7aa16_31 : Norm := ⟨"供水单位", "根据城乡供水设施的保护范围和保护要求，对城乡供水设施设立明显保护标志，进行定期巡查", .require⟩
theorem cases_150bbff7aa16_31 : Cases norm_150bbff7aa16_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　建设单位应当在城乡供水工程竣工验收合格后六个月内，将供水工程竣工验收资料移交城建档案管理机构和城乡供水主管部门存档。 -/
def norm_150bbff7aa16_34 : Norm := ⟨"建设单位", "在城乡供水工程竣工验收合格后六个月内，将供水工程竣工验收资料移交城建档案管理机构和城乡供水主管部门存档", .require⟩
theorem cases_150bbff7aa16_34 : Cases norm_150bbff7aa16_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城乡供水主管部门和供水单位应当建立供水管线信息系统，实行动态管理，并将供水管线信息及时报送城建档案管理机构。 -/
def norm_150bbff7aa16_35 : Norm := ⟨"城乡供水主管部门和供水单位", "建立供水管线信息系统，实行动态管理，并将供水管线信息及时报送城建档案管理机构", .require⟩
theorem cases_150bbff7aa16_35 : Cases norm_150bbff7aa16_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　供水单位应当具备《江苏省城乡供水管理条例》规定的条件。 -/
def norm_150bbff7aa16_39 : Norm := ⟨"供水单位", "具备《江苏省城乡供水管理条例》规定的条件", .require⟩
theorem cases_150bbff7aa16_39 : Cases norm_150bbff7aa16_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供水单位应当按照国家或者地方的水压标准向用户不间断供水。 -/
def norm_150bbff7aa16_40 : Norm := ⟨"供水单位", "按照国家或者地方的水压标准向用户不间断供水", .require⟩
theorem cases_150bbff7aa16_40 : Cases norm_150bbff7aa16_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　供水单位应当按照合同约定为用户安装计量水表，并定期对计量水表进行检定。 -/
def norm_150bbff7aa16_43 : Norm := ⟨"供水单位", "按照合同约定为用户安装计量水表，并定期对计量水表进行检定", .require⟩
theorem cases_150bbff7aa16_43 : Cases norm_150bbff7aa16_43 .aligned .opposed := obligation _ _

/- 《徐州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc2e3f3234d1
-/
/- 原文节选　第六条　市网格化机构应当根据省网格编码编制规范，组织编制本行政区域内的网格编码。 -/
def norm_82a0736ffbda_6 : Norm := ⟨"市网格化机构", "根据省网格编码编制规范，组织编制本行政区域内的网格编码", .require⟩
theorem cases_82a0736ffbda_6 : Cases norm_82a0736ffbda_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　网格化机构应当为法官、检察官、人民警察、律师、信访工作人员、人民调解员、法制宣传员以及其他专业人员进入网格开展法治宣传、便民服务、排查化解矛盾纠纷提供协助。 -/
def norm_82a0736ffbda_17 : Norm := ⟨"网格化机构", "为法官、检察官、人民警察、律师、信访工作人员、人民调解员、法制宣传员以及其他专业人员进入网格开展法治宣传、便民服务、排查化解矛盾纠纷提供协助", .require⟩
theorem cases_82a0736ffbda_17 : Cases norm_82a0736ffbda_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　网格化机构应当协调工会、共青团、妇联、残联等人民团体发挥自身优势，协助做好城乡网格化服务管理工作。 -/
def norm_82a0736ffbda_18 : Norm := ⟨"网格化机构", "协调工会、共青团、妇联、残联等人民团体发挥自身优势，协助做好城乡网格化服务管理工作", .require⟩
theorem cases_82a0736ffbda_18 : Cases norm_82a0736ffbda_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当通过购买服务、公开竞争、公益创投等方式，培育引导城乡社区服务等社会组织实施网格化服务项目。 -/
def norm_82a0736ffbda_19 : Norm := ⟨"各级人民政府", "通过购买服务、公开竞争、公益创投等方式，培育引导城乡社区服务等社会组织实施网格化服务项目", .require⟩
theorem cases_82a0736ffbda_19 : Cases norm_82a0736ffbda_19 .aligned .opposed := obligation _ _

/- 《徐州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73208ebe78d8
-/
/- 原文节选　第十一条　市人民政府应当根据省域城镇体系规划和本市经济社会发展需要，组织制定市域城镇体系规划，提出市域城乡统筹发展战略，确定城镇功能、规模和空间布局，统筹城乡基础设施、公共服务设施和产业发展布局，明确对生态环境、自然资源、能源以及历史文化遗产保护与利用的综合目标和要求。 -/
def norm_759c76a728db_11 : Norm := ⟨"市人民政府", "根据省域城镇体系规划和本市经济社会发展需要，组织制定市域城镇体系规划，提出市域城乡统筹发展战略，确定城镇功能、规模和空间布局，统筹城乡基础设施、公共服务设施和产业发展布局，明确对生态环境、自然资源、能源以及历史文化遗产保护与利用的综合目标和要求", .require⟩
theorem cases_759c76a728db_11 : Cases norm_759c76a728db_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　设计单位应当依照有关标准和规范，依据经审定的建设工程设计方案，向建设单位或者个人提供建设工程施工图设计文件。 -/
def norm_759c76a728db_31 : Norm := ⟨"设计单位", "依照有关标准和规范，依据经审定的建设工程设计方案，向建设单位或者个人提供建设工程施工图设计文件", .require⟩
theorem cases_759c76a728db_31 : Cases norm_759c76a728db_31 .aligned .opposed := obligation _ _

/- 《徐州市城市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4562b9320d8
-/
/- 原文节选　第七条　市自然资源和规划主管部门应当会同住房和城乡建设、人民防空以及其他相关部门、单位，建设地下空间管理信息系统，归集地下空间信息，并实时纳入国土空间基础信息平台，实行信息共享。 -/
def norm_54790fd5b64a_7 : Norm := ⟨"市自然资源和规划主管部门", "会同住房和城乡建设、人民防空以及其他相关部门、单位，建设地下空间管理信息系统，归集地下空间信息，并实时纳入国土空间基础信息平台，实行信息共享", .require⟩
theorem cases_54790fd5b64a_7 : Cases norm_54790fd5b64a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　自然资源和规划主管部门应当会同相关部门组织编制重点地区、重大建设项目地下空间开发利用规划设计方案，报同级人民政府批准后实施。 -/
def norm_54790fd5b64a_16 : Norm := ⟨"自然资源和规划主管部门", "会同相关部门组织编制重点地区、重大建设项目地下空间开发利用规划设计方案，报同级人民政府批准后实施", .require⟩
theorem cases_54790fd5b64a_16 : Cases norm_54790fd5b64a_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　地下空间建设项目施工单位应当严格执行施工安全技术规范，采取安全防护措施，避免或者减少施工对居民生活和周边环境的影响。 -/
def norm_54790fd5b64a_33 : Norm := ⟨"地下空间建设项目施工单位", "严格执行施工安全技术规范，采取安全防护措施，避免或者减少施工对居民生活和周边环境的影响", .require⟩
theorem cases_54790fd5b64a_33 : Cases norm_54790fd5b64a_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　建设单位应当在地下空间建设工程竣工验收后及时向城建档案管理机构移交符合国家、省相关标准的城市地下空间建设项目档案资料，并对档案的真实性、准确性和完整性负责。 -/
def norm_54790fd5b64a_39 : Norm := ⟨"建设单位", "在地下空间建设工程竣工验收后及时向城建档案管理机构移交符合国家、省相关标准的城市地下空间建设项目档案资料，并对档案的真实性、准确性和完整性负责", .require⟩
theorem cases_54790fd5b64a_39 : Cases norm_54790fd5b64a_39 .aligned .opposed := obligation _ _

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
-/
/- 原文节选　第二十条　市人民政府应当根据人口密度和流动人口数量以及公共场所等特定地区的需要，制定公共厕所建设规划，建设、改造公共厕所，并制定相应的公共厕所管理办法。 -/
def norm_17f102269b67_20 : Norm := ⟨"市人民政府", "根据人口密度和流动人口数量以及公共场所等特定地区的需要，制定公共厕所建设规划，建设、改造公共厕所，并制定相应的公共厕所管理办法", .require⟩
theorem cases_17f102269b67_20 : Cases norm_17f102269b67_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　贸易市场开办单位应当配备和组织专职卫生管理人员及时清扫并按规定处理场内垃圾、污水、污物，保持场内清洁。 -/
def norm_17f102269b67_29 : Norm := ⟨"贸易市场开办单位", "配备和组织专职卫生管理人员及时清扫并按规定处理场内垃圾、污水、污物，保持场内清洁", .require⟩
theorem cases_17f102269b67_29 : Cases norm_17f102269b67_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　夜市摊点经营者以及其他饮食经营者应当在划定的范围内保持摊点或者店面周围环境清洁卫生。 -/
def norm_17f102269b67_30 : Norm := ⟨"夜市摊点经营者以及其他饮食经营者", "在划定的范围内保持摊点或者店面周围环境清洁卫生", .require⟩
theorem cases_17f102269b67_30 : Cases norm_17f102269b67_30 .aligned .opposed := obligation _ _

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
-/
/- 原文节选　第六条　市园林绿化主管部门应当会同市规划主管部门按照国土空间规划编制城市绿地系统规划，划定各类城市绿地的控制线，报市人民政府批准后向社会公布。 -/
def norm_8d4a2f4ec2d1_6 : Norm := ⟨"市园林绿化主管部门", "会同市规划主管部门按照国土空间规划编制城市绿地系统规划，划定各类城市绿地的控制线，报市人民政府批准后向社会公布", .require⟩
theorem cases_8d4a2f4ec2d1_6 : Cases norm_8d4a2f4ec2d1_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人不得擅自占用城市绿地或者改变其规划用途。 -/
def norm_8d4a2f4ec2d1_17 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地或者改变其规划用途", .forbid⟩
theorem cases_8d4a2f4ec2d1_17 : Cases norm_8d4a2f4ec2d1_17 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　园林绿化主管部门应当对城市古树名木及古树后备资源实施统一管理，建立档案，设立标志，划定控制保护范围并落实养护措施。 -/
def norm_8d4a2f4ec2d1_30 : Norm := ⟨"园林绿化主管部门", "对城市古树名木及古树后备资源实施统一管理，建立档案，设立标志，划定控制保护范围并落实养护措施", .require⟩
theorem cases_8d4a2f4ec2d1_30 : Cases norm_8d4a2f4ec2d1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市园林绿化主管部门应当制定城市绿化保护管理技术规范和标准，根据社会发展情况进行修订，并对城市绿化保护和管理工作进行检查、监督和指导。 -/
def norm_8d4a2f4ec2d1_36 : Norm := ⟨"市园林绿化主管部门", "制定城市绿化保护管理技术规范和标准，根据社会发展情况进行修订，并对城市绿化保护和管理工作进行检查、监督和指导", .require⟩
theorem cases_8d4a2f4ec2d1_36 : Cases norm_8d4a2f4ec2d1_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　园林绿化主管部门应当加强城市绿化知识普及和科学研究，推广先进技术，培育和引进优良品种，优化植物配置，适时发布适种植物目录，建立总量适宜、分布合理、植物多样、景观优美的城市绿化系统。 -/
def norm_8d4a2f4ec2d1_37 : Norm := ⟨"园林绿化主管部门", "加强城市绿化知识普及和科学研究，推广先进技术，培育和引进优良品种，优化植物配置，适时发布适种植物目录，建立总量适宜、分布合理、植物多样、景观优美的城市绿化系统", .require⟩
theorem cases_8d4a2f4ec2d1_37 : Cases norm_8d4a2f4ec2d1_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　园林绿化主管部门应当建立植物病虫害疫情监测预报网络，健全园林植物病虫害预警预防控制体系。 -/
def norm_8d4a2f4ec2d1_38 : Norm := ⟨"园林绿化主管部门", "建立植物病虫害疫情监测预报网络，健全园林植物病虫害预警预防控制体系", .require⟩
theorem cases_8d4a2f4ec2d1_38 : Cases norm_8d4a2f4ec2d1_38 .aligned .opposed := obligation _ _

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
-/
/- 原文节选　第三十五条　市教育主管部门应当推动中考改革，实行学业水平考试结合综合素质评价的招生模式。 -/
def norm_66676db82969_35 : Norm := ⟨"市教育主管部门", "推动中考改革，实行学业水平考试结合综合素质评价的招生模式", .require⟩
theorem cases_66676db82969_35 : Cases norm_66676db82969_35 .aligned .opposed := obligation _ _

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
-/
/- 原文节选　第八条　水行政主管部门应当建立堤坝定期安全检查、鉴定制度。 -/
def norm_84b1cc281337_8 : Norm := ⟨"水行政主管部门", "建立堤坝定期安全检查、鉴定制度", .require⟩
theorem cases_84b1cc281337_8 : Cases norm_84b1cc281337_8 .aligned .opposed := obligation _ _

/- 《徐州市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d419d71336
-/
/- 原文节选　第五条　各级人民政府应当将学前教育列入国民经济和社会发展的总体规划，以社区为依托发展城市学前教育，扶持农村学前教育事业的发展，按照国家编制标准配齐公办学前教育机构教师。 -/
def norm_1c57a82d2139_5 : Norm := ⟨"各级人民政府", "将学前教育列入国民经济和社会发展的总体规划，以社区为依托发展城市学前教育，扶持农村学前教育事业的发展，按照国家编制标准配齐公办学前教育机构教师", .require⟩
theorem cases_1c57a82d2139_5 : Cases norm_1c57a82d2139_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学前教育机构应当建立健全卫生保健管理制度。 -/
def norm_1c57a82d2139_15 : Norm := ⟨"学前教育机构", "建立健全卫生保健管理制度", .require⟩
theorem cases_1c57a82d2139_15 : Cases norm_1c57a82d2139_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学前教育机构应当建立健全安全防护、学龄前儿童交接、食品卫生安全等各项安全管理制度和安全应急机制，保障学龄前儿童人身安全。 -/
def norm_1c57a82d2139_16 : Norm := ⟨"学前教育机构", "建立健全安全防护、学龄前儿童交接、食品卫生安全等各项安全管理制度和安全应急机制，保障学龄前儿童人身安全", .require⟩
theorem cases_1c57a82d2139_16 : Cases norm_1c57a82d2139_16 .aligned .opposed := obligation _ _

/- 《徐州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a88c6e9731f
-/
/- 原文节选　第十条　生产经营单位应当建立健全全员安全生产责任制，明确各层级、各岗位从业人员的责任内容、责任范围和考核标准，对全员安全生产责任制落实情况开展监督、考核、奖惩，保证全员安全生产责任制的落实。 -/
def norm_5de143724a26_10 : Norm := ⟨"生产经营单位", "建立健全全员安全生产责任制，明确各层级、各岗位从业人员的责任内容、责任范围和考核标准，对全员安全生产责任制落实情况开展监督、考核、奖惩，保证全员安全生产责任制的落实", .require⟩
theorem cases_5de143724a26_10 : Cases norm_5de143724a26_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生产经营单位应当为从业人员提供符合国家标准或者行业标准的劳动防护用品，并教育、督促从业人员正确佩戴、使用。 -/
def norm_5de143724a26_11 : Norm := ⟨"生产经营单位", "为从业人员提供符合国家标准或者行业标准的劳动防护用品，并教育、督促从业人员正确佩戴、使用", .require⟩
theorem cases_5de143724a26_11 : Cases norm_5de143724a26_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生产经营单位主要负责人和安全生产管理人员应当具备与生产经营活动相适应的安全生产知识和应急处置能力。 -/
def norm_5de143724a26_17 : Norm := ⟨"生产经营单位主要负责人和安全生产管理人员", "具备与生产经营活动相适应的安全生产知识和应急处置能力", .require⟩
theorem cases_5de143724a26_17 : Cases norm_5de143724a26_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生产经营单位应当针对本单位可能发生的生产安全事故的特点和危害，进行风险辨识和评估，建立安全风险分级管控制度，落实管控措施。 -/
def norm_5de143724a26_19 : Norm := ⟨"生产经营单位", "针对本单位可能发生的生产安全事故的特点和危害，进行风险辨识和评估，建立安全风险分级管控制度，落实管控措施", .require⟩
theorem cases_5de143724a26_19 : Cases norm_5de143724a26_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产经营单位应当建立健全生产安全事故隐患排查治理制度，及时发现并消除事故隐患。 -/
def norm_5de143724a26_20 : Norm := ⟨"生产经营单位", "建立健全生产安全事故隐患排查治理制度，及时发现并消除事故隐患", .require⟩
theorem cases_5de143724a26_20 : Cases norm_5de143724a26_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　生产经营单位不得将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人。 -/
def norm_5de143724a26_22 : Norm := ⟨"生产经营单位", "将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人", .forbid⟩
theorem cases_5de143724a26_22 : Cases norm_5de143724a26_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　生产经营单位应当依法开展安全生产标准化建设。 -/
def norm_5de143724a26_24 : Norm := ⟨"生产经营单位", "依法开展安全生产标准化建设", .require⟩
theorem cases_5de143724a26_24 : Cases norm_5de143724a26_24 .aligned .opposed := obligation _ _

/- 《徐州市山林资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288713c03e8c
-/
/- 原文节选　第五条　各级人民政府应当将山林建设纳入国民经济和社会发展规划和年度计划。 -/
def norm_3c4888a1fbf9_5 : Norm := ⟨"各级人民政府", "将山林建设纳入国民经济和社会发展规划和年度计划", .require⟩
theorem cases_3c4888a1fbf9_5 : Cases norm_3c4888a1fbf9_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　林业主管部门应当组织林业科学技术研究，推广林业先进技术，指导山林经营管理者造林、育林。 -/
def norm_3c4888a1fbf9_7 : Norm := ⟨"林业主管部门", "组织林业科学技术研究，推广林业先进技术，指导山林经营管理者造林、育林", .require⟩
theorem cases_3c4888a1fbf9_7 : Cases norm_3c4888a1fbf9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　镇人民政府应当指定专职或者兼职人员负责山林保护工作，组织山林经营管理者建立护林组织，督促山林经营管理者订立护林公约，履行山林保护职责。 -/
def norm_3c4888a1fbf9_8 : Norm := ⟨"镇人民政府", "指定专职或者兼职人员负责山林保护工作，组织山林经营管理者建立护林组织，督促山林经营管理者订立护林公约，履行山林保护职责", .require⟩
theorem cases_3c4888a1fbf9_8 : Cases norm_3c4888a1fbf9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　林业主管部门应当会同规划、国土资源、城市绿化等部门以及风景名胜区管理机构拟定山林红线保护区。 -/
def norm_3c4888a1fbf9_11 : Norm := ⟨"林业主管部门", "会同规划、国土资源、城市绿化等部门以及风景名胜区管理机构拟定山林红线保护区", .require⟩
theorem cases_3c4888a1fbf9_11 : Cases norm_3c4888a1fbf9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　林业主管部门应当组织山林经营管理者清查山林红线保护区内的各类建筑物、构筑物。 -/
def norm_3c4888a1fbf9_17 : Norm := ⟨"林业主管部门", "组织山林经营管理者清查山林红线保护区内的各类建筑物、构筑物", .require⟩
theorem cases_3c4888a1fbf9_17 : Cases norm_3c4888a1fbf9_17 .aligned .opposed := obligation _ _

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
-/
/- 原文节选　第四条　市人民政府应当加强对农贸市场管理的组织领导，促进农贸市场的发展。 -/
def norm_43566d1db24d_4 : Norm := ⟨"市人民政府", "加强对农贸市场管理的组织领导，促进农贸市场的发展", .require⟩
theorem cases_43566d1db24d_4 : Cases norm_43566d1db24d_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市市场监督管理部门应当会同市商务、自然资源和规划等部门以及铜山区、贾汪区人民政府，徐州经济技术开发区管理机构、徐州淮海国际港务区管理机构，编制农贸市场专项规划，报市人民政府批准后实施。 -/
def norm_43566d1db24d_9 : Norm := ⟨"市市场监督管理部门", "会同市商务、自然资源和规划等部门以及铜山区、贾汪区人民政府，徐州经济技术开发区管理机构、徐州淮海国际港务区管理机构，编制农贸市场专项规划，报市人民政府批准后实施", .require⟩
theorem cases_43566d1db24d_9 : Cases norm_43566d1db24d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各区人民政府应当根据农贸市场专项规划，编制并组织实施辖区内农贸市场的建设方案。 -/
def norm_43566d1db24d_10 : Norm := ⟨"各区人民政府", "根据农贸市场专项规划，编制并组织实施辖区内农贸市场的建设方案", .require⟩
theorem cases_43566d1db24d_10 : Cases norm_43566d1db24d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农贸市场经营管理者不得擅自歇业或者终止经营。 -/
def norm_43566d1db24d_18 : Norm := ⟨"农贸市场经营管理者", "擅自歇业或者终止经营", .forbid⟩
theorem cases_43566d1db24d_18 : Cases norm_43566d1db24d_18 .opposed .aligned := prohibition _ _

/- 原文节选　第十九条　农贸市场经营管理者应当与场内经营者订立入场经营合同，约定经营内容、场内秩序、收费标准、农副产品质量安全责任、环境卫生责任、违约责任以及纠纷解决方式等。 -/
def norm_43566d1db24d_19 : Norm := ⟨"农贸市场经营管理者", "与场内经营者订立入场经营合同，约定经营内容、场内秩序、收费标准、农副产品质量安全责任、环境卫生责任、违约责任以及纠纷解决方式等", .require⟩
theorem cases_43566d1db24d_19 : Cases norm_43566d1db24d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　以零售为主的农贸市场的经营管理者应当在市场内划出不少于市场营业面积百分之五的专用区域，用于农民出售自产的农副产品。 -/
def norm_43566d1db24d_22 : Norm := ⟨"以零售为主的农贸市场的经营管理者", "在市场内划出不少于市场营业面积百分之五的专用区域，用于农民出售自产的农副产品", .require⟩
theorem cases_43566d1db24d_22 : Cases norm_43566d1db24d_22 .aligned .opposed := obligation _ _

/- 《徐州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0806fc2210f59
-/
/- 原文节选　第八条　居（村）民委员会应当推动将市容和环境卫生相关内容纳入居（村）民公约，组织居（村）民参加市容和环境卫生治理工作，维护整洁、优美、文明的宜居环境。 -/
def norm_8f2932b79cb1_8 : Norm := ⟨"居（村）民委员会", "推动将市容和环境卫生相关内容纳入居（村）民公约，组织居（村）民参加市容和环境卫生治理工作，维护整洁、优美、文明的宜居环境", .require⟩
theorem cases_8f2932b79cb1_8 : Cases norm_8f2932b79cb1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市容环卫部门应当向责任人制发《市容和环境卫生责任告知书》，告知责任人责任区的范围、标准、要求以及相应的法律责任等。 -/
def norm_8f2932b79cb1_12 : Norm := ⟨"市容环卫部门", "向责任人制发《市容和环境卫生责任告知书》，告知责任人责任区的范围、标准、要求以及相应的法律责任等", .require⟩
theorem cases_8f2932b79cb1_12 : Cases norm_8f2932b79cb1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　行业主管部门应当督促本行业单位做好市容和环境卫生工作。 -/
def norm_8f2932b79cb1_14 : Norm := ⟨"行业主管部门", "督促本行业单位做好市容和环境卫生工作", .require⟩
theorem cases_8f2932b79cb1_14 : Cases norm_8f2932b79cb1_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市容环卫部门应当依法建立健全市容和环境卫生服务企业、个人信用管理制度。 -/
def norm_8f2932b79cb1_49 : Norm := ⟨"市容环卫部门", "依法建立健全市容和环境卫生服务企业、个人信用管理制度", .require⟩
theorem cases_8f2932b79cb1_49 : Cases norm_8f2932b79cb1_49 .aligned .opposed := obligation _ _

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
-/
/- 原文节选　第十一条　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。 -/
def norm_9489090903e0_11 : Norm := ⟨"任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", .forbid⟩
theorem cases_9489090903e0_11 : Cases norm_9489090903e0_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　工程施工单位应当编制建筑垃圾处理方案，并于进场施工十五日前报工程项目所在地环境卫生主管部门备案。 -/
def norm_9489090903e0_14 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，并于进场施工十五日前报工程项目所在地环境卫生主管部门备案", .require⟩
theorem cases_9489090903e0_14 : Cases norm_9489090903e0_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　工程施工单位应当及时分拣、组织清运建筑垃圾。 -/
def norm_9489090903e0_15 : Norm := ⟨"工程施工单位", "及时分拣、组织清运建筑垃圾", .require⟩
theorem cases_9489090903e0_15 : Cases norm_9489090903e0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　装修垃圾产生单位和个人应当将装修垃圾分类装袋、捆绑，并及时堆放到管理责任人设置或者镇人民政府、街道办事处指定的装修垃圾贮存设施、场所。 -/
def norm_9489090903e0_19 : Norm := ⟨"装修垃圾产生单位和个人", "将装修垃圾分类装袋、捆绑，并及时堆放到管理责任人设置或者镇人民政府、街道办事处指定的装修垃圾贮存设施、场所", .require⟩
theorem cases_9489090903e0_19 : Cases norm_9489090903e0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市住房和城乡建设部门应当会同市工业和信息化、环境卫生、交通运输、水务、市场监督管理等部门，制定推广使用建筑垃圾综合利用产品办法。 -/
def norm_9489090903e0_23 : Norm := ⟨"市住房和城乡建设部门", "会同市工业和信息化、环境卫生、交通运输、水务、市场监督管理等部门，制定推广使用建筑垃圾综合利用产品办法", .require⟩
theorem cases_9489090903e0_23 : Cases norm_9489090903e0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　环境卫生主管部门应当建立建筑垃圾产生、收集、贮存、运输、利用、处置等全过程管理信息系统，实行动态管理，并向社会公开相关信息。 -/
def norm_9489090903e0_24 : Norm := ⟨"环境卫生主管部门", "建立建筑垃圾产生、收集、贮存、运输、利用、处置等全过程管理信息系统，实行动态管理，并向社会公开相关信息", .require⟩
theorem cases_9489090903e0_24 : Cases norm_9489090903e0_24 .aligned .opposed := obligation _ _

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
-/
/- 原文节选　第五条　住房和城乡建设部门应当依法建立、完善信用管理制度，对从事建筑装饰装修活动的单位及其执业人员实施信用管理。 -/
def norm_b363c780c26b_5 : Norm := ⟨"住房和城乡建设部门", "依法建立、完善信用管理制度，对从事建筑装饰装修活动的单位及其执业人员实施信用管理", .require⟩
theorem cases_b363c780c26b_5 : Cases norm_b363c780c26b_5 .aligned .opposed := obligation _ _

/- 《徐州市快递条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a250a775b1541
-/
/- 原文节选　第六条　快递行业协会应当发挥组织协调、宣传引导作用，维护经营快递业务的企业和快递从业人员的合法权益，制定快递行业规范，加强行业自律，为企业提供信息、培训等方面的服务，引导企业守法、诚信、安全、绿色经营，促进快递业健康发展。 -/
def norm_6d93102ff9e3_6 : Norm := ⟨"快递行业协会", "发挥组织协调、宣传引导作用，维护经营快递业务的企业和快递从业人员的合法权益，制定快递行业规范，加强行业自律，为企业提供信息、培训等方面的服务，引导企业守法、诚信、安全、绿色经营，促进快递业健康发展", .require⟩
theorem cases_6d93102ff9e3_6 : Cases norm_6d93102ff9e3_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市邮政管理部门应当建立健全以公众满意度、时限准时率和用户申诉率为主要内容的快递服务质量评价体系，定期、适时组织评估快递行业服务水平和质量，并向社会公布。 -/
def norm_6d93102ff9e3_8 : Norm := ⟨"市邮政管理部门", "建立健全以公众满意度、时限准时率和用户申诉率为主要内容的快递服务质量评价体系，定期、适时组织评估快递行业服务水平和质量，并向社会公布", .require⟩
theorem cases_6d93102ff9e3_8 : Cases norm_6d93102ff9e3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市邮政管理部门应当建立健全快递业信用记录、信息公开、信用评价制度，会同有关部门依法实施守信激励和失信惩戒措施，提高快递业信用水平。 -/
def norm_6d93102ff9e3_9 : Norm := ⟨"市邮政管理部门", "建立健全快递业信用记录、信息公开、信用评价制度，会同有关部门依法实施守信激励和失信惩戒措施，提高快递业信用水平", .require⟩
theorem cases_6d93102ff9e3_9 : Cases norm_6d93102ff9e3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市邮政管理部门应当会同自然资源和规划、交通运输、发展和改革等部门，编制快递业发展规划，经市人民政府批准后实施。 -/
def norm_6d93102ff9e3_10 : Norm := ⟨"市邮政管理部门", "会同自然资源和规划、交通运输、发展和改革等部门，编制快递业发展规划，经市人民政府批准后实施", .require⟩
theorem cases_6d93102ff9e3_10 : Cases norm_6d93102ff9e3_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　邮政管理部门应当与公安、国家安全、市场监督管理、应急管理、海关等部门和单位互相配合，建立健全快递安全监督管理机制，加强对快递生产经营安全、服务与信息安全、寄递渠道安全的监督管理。 -/
def norm_6d93102ff9e3_32 : Norm := ⟨"邮政管理部门", "与公安、国家安全、市场监督管理、应急管理、海关等部门和单位互相配合，建立健全快递安全监督管理机制，加强对快递生产经营安全、服务与信息安全、寄递渠道安全的监督管理", .require⟩
theorem cases_6d93102ff9e3_32 : Cases norm_6d93102ff9e3_32 .aligned .opposed := obligation _ _

/- 《徐州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac1f6b4b0a34
-/
/- 原文节选　第十条　房屋安全行政主管部门应当建立健全房屋使用安全管理举报、投诉机制，公开受理方式，及时将处理结果告知举报人、投诉人，并对实名举报人、投诉人个人信息予以保密。 -/
def norm_63d14417e4a3_10 : Norm := ⟨"房屋安全行政主管部门", "建立健全房屋使用安全管理举报、投诉机制，公开受理方式，及时将处理结果告知举报人、投诉人，并对实名举报人、投诉人个人信息予以保密", .require⟩
theorem cases_63d14417e4a3_10 : Cases norm_63d14417e4a3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当按照法律、法规的规定以及合同的约定，承担房屋质量缺陷的保修和治理责任。 -/
def norm_63d14417e4a3_13 : Norm := ⟨"建设单位", "按照法律、法规的规定以及合同的约定，承担房屋质量缺陷的保修和治理责任", .require⟩
theorem cases_63d14417e4a3_13 : Cases norm_63d14417e4a3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市房屋安全行政主管部门应当会同相关部门制定房屋结构变动安全许可办法，报市人民政府批准后实施。 -/
def norm_63d14417e4a3_18 : Norm := ⟨"市房屋安全行政主管部门", "会同相关部门制定房屋结构变动安全许可办法，报市人民政府批准后实施", .require⟩
theorem cases_63d14417e4a3_18 : Cases norm_63d14417e4a3_18 .aligned .opposed := obligation _ _

/- 《徐州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807098530f5c
-/
/- 原文节选　第九条　企业事业单位和其他生产经营者应当遵守法律法规的规定，采取有效措施，防止和减少扬尘污染，对其污染造成的损害依法承担责任。 -/
def norm_daf7360b461e_9 : Norm := ⟨"企业事业单位和其他生产经营者", "遵守法律法规的规定，采取有效措施，防止和减少扬尘污染，对其污染造成的损害依法承担责任", .require⟩
theorem cases_daf7360b461e_9 : Cases norm_daf7360b461e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及有关部门应当加强扬尘污染防治的宣传教育，普及扬尘污染防治的法律法规和科学知识，提高公众的扬尘污染防治意识，推动公众参与扬尘污染防治。 -/
def norm_daf7360b461e_10 : Norm := ⟨"各级人民政府及有关部门", "加强扬尘污染防治的宣传教育，普及扬尘污染防治的法律法规和科学知识，提高公众的扬尘污染防治意识，推动公众参与扬尘污染防治", .require⟩
theorem cases_daf7360b461e_10 : Cases norm_daf7360b461e_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当将扬尘污染防治目标完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人的考核内容。 -/
def norm_daf7360b461e_29 : Norm := ⟨"市人民政府", "将扬尘污染防治目标完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人的考核内容", .require⟩
theorem cases_daf7360b461e_29 : Cases norm_daf7360b461e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市生态环境主管部门应当会同有关部门开展扬尘污染源调查，确定并公布年度重点扬尘污染源。 -/
def norm_daf7360b461e_31 : Norm := ⟨"市生态环境主管部门", "会同有关部门开展扬尘污染源调查，确定并公布年度重点扬尘污染源", .require⟩
theorem cases_daf7360b461e_31 : Cases norm_daf7360b461e_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当建立扬尘污染防治智慧监管信息共享系统。 -/
def norm_daf7360b461e_34 : Norm := ⟨"市人民政府", "建立扬尘污染防治智慧监管信息共享系统", .require⟩
theorem cases_daf7360b461e_34 : Cases norm_daf7360b461e_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　负有扬尘污染防治监督管理职责的部门应当建立日常巡查制度，依法对扬尘污染防治工作进行现场检查。 -/
def norm_daf7360b461e_35 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立日常巡查制度，依法对扬尘污染防治工作进行现场检查", .require⟩
theorem cases_daf7360b461e_35 : Cases norm_daf7360b461e_35 .aligned .opposed := obligation _ _

/- 《徐州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080728cc31c3b
-/
/- 原文节选　第二十二条　运营单位应当在排水管网、泵站、污水处理设施的节点位置安装在线监测装置，配备使用经检定、校准合格的计量器具。 -/
def norm_a5a38bfea25f_22 : Norm := ⟨"运营单位", "在排水管网、泵站、污水处理设施的节点位置安装在线监测装置，配备使用经检定、校准合格的计量器具", .require⟩
theorem cases_a5a38bfea25f_22 : Cases norm_a5a38bfea25f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　排水行政主管部门应当建立日常监管机制，对设施运行、维护、污水处理、污泥处理处置进行全过程监管，对运营单位的进出水水质、水量和污泥进行监测。 -/
def norm_a5a38bfea25f_24 : Norm := ⟨"排水行政主管部门", "建立日常监管机制，对设施运行、维护、污水处理、污泥处理处置进行全过程监管，对运营单位的进出水水质、水量和污泥进行监测", .require⟩
theorem cases_a5a38bfea25f_24 : Cases norm_a5a38bfea25f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　排水户和个人应当按照国家有关规定缴纳污水处理费。 -/
def norm_a5a38bfea25f_27 : Norm := ⟨"排水户和个人", "按照国家有关规定缴纳污水处理费", .require⟩
theorem cases_a5a38bfea25f_27 : Cases norm_a5a38bfea25f_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得在非排水功能的井口使用标有雨水功能或者污水功能的排水井盖。 -/
def norm_a5a38bfea25f_34 : Norm := ⟨"任何单位和个人", "在非排水功能的井口使用标有雨水功能或者污水功能的排水井盖", .forbid⟩
theorem cases_a5a38bfea25f_34 : Cases norm_a5a38bfea25f_34 .opposed .aligned := prohibition _ _

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
-/
/- 原文节选　第十三条　市数据主管部门应当会同有关部门建设和管理人口、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，持续推进宏观经济、医疗健康、社会保障、生态环保、应急管理等主题数据库建设，推动数据共建共享。 -/
def norm_bbd1aecc70a7_13 : Norm := ⟨"市数据主管部门", "会同有关部门建设和管理人口、法人、电子证照、社会信用、自然资源和空间地理等基础数据库，持续推进宏观经济、医疗健康、社会保障、生态环保、应急管理等主题数据库建设，推动数据共建共享", .require⟩
theorem cases_bbd1aecc70a7_13 : Cases norm_bbd1aecc70a7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市数据主管部门应当会同有关部门完善公共数据质量监督管理制度规范。 -/
def norm_bbd1aecc70a7_18 : Norm := ⟨"市数据主管部门", "会同有关部门完善公共数据质量监督管理制度规范", .require⟩
theorem cases_bbd1aecc70a7_18 : Cases norm_bbd1aecc70a7_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　公共管理和服务机构应当按照国家和省有关规定，通过公共数据平台与其他公共管理和服务机构共享公共数据。 -/
def norm_bbd1aecc70a7_20 : Norm := ⟨"公共管理和服务机构", "按照国家和省有关规定，通过公共数据平台与其他公共管理和服务机构共享公共数据", .require⟩
theorem cases_bbd1aecc70a7_20 : Cases norm_bbd1aecc70a7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　数据主管部门应当依法建立公共数据供需对接、异议处置机制，明确相关工作流程。 -/
def norm_bbd1aecc70a7_22 : Norm := ⟨"数据主管部门", "依法建立公共数据供需对接、异议处置机制，明确相关工作流程", .require⟩
theorem cases_bbd1aecc70a7_22 : Cases norm_bbd1aecc70a7_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当加强数据基础设施的统筹规划，构建以算力、网络和安全为核心的数据基础设施体系，推动数据基础设施互联互通、有效利用、共建共享和绿色发展。 -/
def norm_bbd1aecc70a7_47 : Norm := ⟨"市人民政府", "加强数据基础设施的统筹规划，构建以算力、网络和安全为核心的数据基础设施体系，推动数据基础设施互联互通、有效利用、共建共享和绿色发展", .require⟩
theorem cases_bbd1aecc70a7_47 : Cases norm_bbd1aecc70a7_47 .aligned .opposed := obligation _ _

/- 《徐州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
-/
/- 原文节选　第二十三条　旅游主管部门和旅游行业协会应当会同有关单位鼓励研发、生产和经营具有本地特色的旅游商品，支持本地特色产品向旅游商品转化，培育旅游商品品牌。 -/
def norm_fd78f67ece92_23 : Norm := ⟨"旅游主管部门和旅游行业协会", "会同有关单位鼓励研发、生产和经营具有本地特色的旅游商品，支持本地特色产品向旅游商品转化，培育旅游商品品牌", .require⟩
theorem cases_fd78f67ece92_23 : Cases norm_fd78f67ece92_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　旅游主管部门应当组织编制旅游突发事件应急预案，纳入应急管理系统，监督旅游经营者建立、落实安全制度。 -/
def norm_fd78f67ece92_38 : Norm := ⟨"旅游主管部门", "组织编制旅游突发事件应急预案，纳入应急管理系统，监督旅游经营者建立、落实安全制度", .require⟩
theorem cases_fd78f67ece92_38 : Cases norm_fd78f67ece92_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　旅游经营者应当严格执行安全生产法律、法规以及国家、行业和地方标准，具备相应的安全生产条件。 -/
def norm_fd78f67ece92_39 : Norm := ⟨"旅游经营者", "严格执行安全生产法律、法规以及国家、行业和地方标准，具备相应的安全生产条件", .require⟩
theorem cases_fd78f67ece92_39 : Cases norm_fd78f67ece92_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　旅游主管部门和其他有关部门应当在各自职责范围内对旅游市场进行监督管理。 -/
def norm_fd78f67ece92_44 : Norm := ⟨"旅游主管部门和其他有关部门", "在各自职责范围内对旅游市场进行监督管理", .require⟩
theorem cases_fd78f67ece92_44 : Cases norm_fd78f67ece92_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　旅游主管部门应当指导旅游行业组织建立和完善对旅游经营者、从业人员的诚信档案，与相关部门建立信用信息共享机制。 -/
def norm_fd78f67ece92_46 : Norm := ⟨"旅游主管部门", "指导旅游行业组织建立和完善对旅游经营者、从业人员的诚信档案，与相关部门建立信用信息共享机制", .require⟩
theorem cases_fd78f67ece92_46 : Cases norm_fd78f67ece92_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　旅游行业组织应当制定行业经营规范，开展诚信体系建设、服务质量等级评定和诚信等级评定等行业自律活动，调解旅游纠纷，组织开展职业道德教育和业务培训。 -/
def norm_fd78f67ece92_48 : Norm := ⟨"旅游行业组织", "制定行业经营规范，开展诚信体系建设、服务质量等级评定和诚信等级评定等行业自律活动，调解旅游纠纷，组织开展职业道德教育和业务培训", .require⟩
theorem cases_fd78f67ece92_48 : Cases norm_fd78f67ece92_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　旅游行业组织应当以核算旅游线路成本为依据，每季度制定重点旅游线路参考价格，并在相关媒体和旅游门户网站公布。 -/
def norm_fd78f67ece92_49 : Norm := ⟨"旅游行业组织", "以核算旅游线路成本为依据，每季度制定重点旅游线路参考价格，并在相关媒体和旅游门户网站公布", .require⟩
theorem cases_fd78f67ece92_49 : Cases norm_fd78f67ece92_49 .aligned .opposed := obligation _ _

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
-/
/- 原文节选　第八条　卫生健康行政部门应当加强献血法律、法规、相关政策和科学知识等方面的宣传，协调指导有关单位开展献血宣传活动。 -/
def norm_5990905d99be_8 : Norm := ⟨"卫生健康行政部门", "加强献血法律、法规、相关政策和科学知识等方面的宣传，协调指导有关单位开展献血宣传活动", .require⟩
theorem cases_5990905d99be_8 : Cases norm_5990905d99be_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　采供血机构应当建立献血人员数据库，为建立流动血库、免费医疗临床用血、表彰先进等提供信息服务。 -/
def norm_5990905d99be_16 : Norm := ⟨"采供血机构", "建立献血人员数据库，为建立流动血库、免费医疗临床用血、表彰先进等提供信息服务", .require⟩
theorem cases_5990905d99be_16 : Cases norm_5990905d99be_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　采供血机构应当根据献血人员数据库建立流动血库，科学调节采供血平衡。 -/
def norm_5990905d99be_17 : Norm := ⟨"采供血机构", "根据献血人员数据库建立流动血库，科学调节采供血平衡", .require⟩
theorem cases_5990905d99be_17 : Cases norm_5990905d99be_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市卫生健康行政部门应当编制采供血应急预案。 -/
def norm_5990905d99be_18 : Norm := ⟨"市卫生健康行政部门", "编制采供血应急预案", .require⟩
theorem cases_5990905d99be_18 : Cases norm_5990905d99be_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　采供血机构应当向医疗机构提供核实无偿献血者身份、献血量等免费临床用血必要信息的查询服务。 -/
def norm_5990905d99be_24 : Norm := ⟨"采供血机构", "向医疗机构提供核实无偿献血者身份、献血量等免费临床用血必要信息的查询服务", .require⟩
theorem cases_5990905d99be_24 : Cases norm_5990905d99be_24 .aligned .opposed := obligation _ _

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
-/
/- 原文节选　第十条　村集体经济组织应当在每年年初编制年度财务计划。 -/
def norm_430f518651dd_10 : Norm := ⟨"村集体经济组织", "在每年年初编制年度财务计划", .require⟩
theorem cases_430f518651dd_10 : Cases norm_430f518651dd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　村集体经济组织应当建立健全资金支出审批制度。 -/
def norm_430f518651dd_14 : Norm := ⟨"村集体经济组织", "建立健全资金支出审批制度", .require⟩
theorem cases_430f518651dd_14 : Cases norm_430f518651dd_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　村集体经济组织的会计人员应当接受上级主管部门的管理、培训和考核。 -/
def norm_430f518651dd_23 : Norm := ⟨"村集体经济组织的会计人员", "接受上级主管部门的管理、培训和考核", .require⟩
theorem cases_430f518651dd_23 : Cases norm_430f518651dd_23 .aligned .opposed := obligation _ _

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
-/
/- 原文节选　第七条　档案工作人员应当具备相应的专业知识与技能，并接受专业知识的继续教育和培训。 -/
def norm_e55ba3290d47_7 : Norm := ⟨"档案工作人员", "具备相应的专业知识与技能，并接受专业知识的继续教育和培训", .require⟩
theorem cases_e55ba3290d47_7 : Cases norm_e55ba3290d47_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　本市各级人民政府应当推进档案、文件信息的共建共享和政务信息公开，整合文件机构，集中保管并向社会提供利用已公开的档案和文件。 -/
def norm_e55ba3290d47_17 : Norm := ⟨"本市各级人民政府", "推进档案、文件信息的共建共享和政务信息公开，整合文件机构，集中保管并向社会提供利用已公开的档案和文件", .require⟩
theorem cases_e55ba3290d47_17 : Cases norm_e55ba3290d47_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　档案主管部门应当加强档案信息化工作，推进数字档案馆、数字档案室建设，鼓励和支持运用区块链、大数据、人工智能等信息技术收集、整理、保护、利用档案。 -/
def norm_e55ba3290d47_18 : Norm := ⟨"档案主管部门", "加强档案信息化工作，推进数字档案馆、数字档案室建设，鼓励和支持运用区块链、大数据、人工智能等信息技术收集、整理、保护、利用档案", .require⟩
theorem cases_e55ba3290d47_18 : Cases norm_e55ba3290d47_18 .aligned .opposed := obligation _ _

/- 《徐州市水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073c7830f7e
-/
/- 原文节选　第六条　交通运输主管部门应当会同有关部门，将航道、港口、水路运输发展和水路交通安全管理等水路交通运输发展内容，统筹纳入本行政区域综合交通运输体系发展规划。 -/
def norm_ce61188afabf_6 : Norm := ⟨"交通运输主管部门", "会同有关部门，将航道、港口、水路运输发展和水路交通安全管理等水路交通运输发展内容，统筹纳入本行政区域综合交通运输体系发展规划", .require⟩
theorem cases_ce61188afabf_6 : Cases norm_ce61188afabf_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　交通运输主管部门应当根据航道规划编制航道基本建设项目计划，按照国家和省有关规定报经批准后实施。 -/
def norm_ce61188afabf_7 : Norm := ⟨"交通运输主管部门", "根据航道规划编制航道基本建设项目计划，按照国家和省有关规定报经批准后实施", .require⟩
theorem cases_ce61188afabf_7 : Cases norm_ce61188afabf_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　交通运输主管部门应当依法组织实施航道养护和港口公用基础设施维护，加强航道和港口公用基础设施监测，保证航道和港口公用基础设施处于良好的技术状态。 -/
def norm_ce61188afabf_10 : Norm := ⟨"交通运输主管部门", "依法组织实施航道养护和港口公用基础设施维护，加强航道和港口公用基础设施监测，保证航道和港口公用基础设施处于良好的技术状态", .require⟩
theorem cases_ce61188afabf_10 : Cases norm_ce61188afabf_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　港口经营人应当按照科学管理、合理使用、定期检测、适时维修的原则，依照国家有关标准，加强对港口设施的检查、检测、评估和维修，保持港口设施处于良好技术状态，提高港口设施的安全性、适用性和耐久性。 -/
def norm_ce61188afabf_11 : Norm := ⟨"港口经营人", "按照科学管理、合理使用、定期检测、适时维修的原则，依照国家有关标准，加强对港口设施的检查、检测、评估和维修，保持港口设施处于良好技术状态，提高港口设施的安全性、适用性和耐久性", .require⟩
theorem cases_ce61188afabf_11 : Cases norm_ce61188afabf_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　交通运输综合行政执法机构应当根据职责权限及时发布航道变迁、航标移动、航道维护尺度，航道、船闸施工作业等航道通告。 -/
def norm_ce61188afabf_13 : Norm := ⟨"交通运输综合行政执法机构", "根据职责权限及时发布航道变迁、航标移动、航道维护尺度，航道、船闸施工作业等航道通告", .require⟩
theorem cases_ce61188afabf_13 : Cases norm_ce61188afabf_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　危险货物港口经营人应当按照交通运输主管部门核定的范围和作业方式作业。 -/
def norm_ce61188afabf_18 : Norm := ⟨"危险货物港口经营人", "按照交通运输主管部门核定的范围和作业方式作业", .require⟩
theorem cases_ce61188afabf_18 : Cases norm_ce61188afabf_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　交通运输综合行政执法机构应当根据水上安全监督管理的需要，依法设置内河交通安全标志。 -/
def norm_ce61188afabf_21 : Norm := ⟨"交通运输综合行政执法机构", "根据水上安全监督管理的需要，依法设置内河交通安全标志", .require⟩
theorem cases_ce61188afabf_21 : Cases norm_ce61188afabf_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　交通运输主管部门应当会同水利以及相关部门建立航道通航安全协调机制。 -/
def norm_ce61188afabf_23 : Norm := ⟨"交通运输主管部门", "会同水利以及相关部门建立航道通航安全协调机制", .require⟩
theorem cases_ce61188afabf_23 : Cases norm_ce61188afabf_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　交通运输主管部门应当根据航道条件和航运需要，合理配置和调整航标，设置航道标志标牌，保证航标和航道标志标牌处于正常技术状态。 -/
def norm_ce61188afabf_24 : Norm := ⟨"交通运输主管部门", "根据航道条件和航运需要，合理配置和调整航标，设置航道标志标牌，保证航标和航道标志标牌处于正常技术状态", .require⟩
theorem cases_ce61188afabf_24 : Cases norm_ce61188afabf_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　交通运输主管部门应当依法制定可能危及社会公共利益的港口危险货物事故应急预案、重大生产安全事故的救援预案以及预防自然灾害预案，建立健全港口重大生产安全事故的应急救援体系。 -/
def norm_ce61188afabf_32 : Norm := ⟨"交通运输主管部门", "依法制定可能危及社会公共利益的港口危险货物事故应急预案、重大生产安全事故的救援预案以及预防自然灾害预案，建立健全港口重大生产安全事故的应急救援体系", .require⟩
theorem cases_ce61188afabf_32 : Cases norm_ce61188afabf_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　港口所在地的人民政府应当统筹规划、建设船舶污染物、废弃物的接收、转运以及处理处置设施，建立健全相应的接收、转运、处理处置多部门联合监督管理制度。 -/
def norm_ce61188afabf_34 : Norm := ⟨"港口所在地的人民政府", "统筹规划、建设船舶污染物、废弃物的接收、转运以及处理处置设施，建立健全相应的接收、转运、处理处置多部门联合监督管理制度", .require⟩
theorem cases_ce61188afabf_34 : Cases norm_ce61188afabf_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　港口经营人应当依照法律、法规和相关技术标准采取有效措施防止扬尘污染，并按照规定收集、处理冲洗水和初期雨水，防止水污染。 -/
def norm_ce61188afabf_37 : Norm := ⟨"港口经营人", "依照法律、法规和相关技术标准采取有效措施防止扬尘污染，并按照规定收集、处理冲洗水和初期雨水，防止水污染", .require⟩
theorem cases_ce61188afabf_37 : Cases norm_ce61188afabf_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　交通运输主管部门应当会同自然资源和规划、水利等部门，在干线航道上统筹规划、合理设置水上服务区，拓展船舶服务功能。 -/
def norm_ce61188afabf_43 : Norm := ⟨"交通运输主管部门", "会同自然资源和规划、水利等部门，在干线航道上统筹规划、合理设置水上服务区，拓展船舶服务功能", .require⟩
theorem cases_ce61188afabf_43 : Cases norm_ce61188afabf_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　交通运输主管部门应当对接流域管理机构、省管理机构召开联席会议，协调水路运输管理、船舶港口污染防治等事项。 -/
def norm_ce61188afabf_44 : Norm := ⟨"交通运输主管部门", "对接流域管理机构、省管理机构召开联席会议，协调水路运输管理、船舶港口污染防治等事项", .require⟩
theorem cases_ce61188afabf_44 : Cases norm_ce61188afabf_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　交通运输综合行政执法机构应当加强对港口岸线使用的监督管理，建立港口岸线使用巡查检查制度，定期对港口岸线的使用进行监督检查，依法查处港口岸线使用中的违法行为。 -/
def norm_ce61188afabf_47 : Norm := ⟨"交通运输综合行政执法机构", "加强对港口岸线使用的监督管理，建立港口岸线使用巡查检查制度，定期对港口岸线的使用进行监督检查，依法查处港口岸线使用中的违法行为", .require⟩
theorem cases_ce61188afabf_47 : Cases norm_ce61188afabf_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　交通运输综合行政执法机构应当加强对港口的监督管理，督促港口经营人完善安全生产条件。 -/
def norm_ce61188afabf_48 : Norm := ⟨"交通运输综合行政执法机构", "加强对港口的监督管理，督促港口经营人完善安全生产条件", .require⟩
theorem cases_ce61188afabf_48 : Cases norm_ce61188afabf_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市交通运输主管部门应当与淮海经济区相关城市交通运输部门开展跨区域交通信用管理、信用服务的合作，推进信用信息共享。 -/
def norm_ce61188afabf_50 : Norm := ⟨"市交通运输主管部门", "与淮海经济区相关城市交通运输部门开展跨区域交通信用管理、信用服务的合作，推进信用信息共享", .require⟩
theorem cases_ce61188afabf_50 : Cases norm_ce61188afabf_50 .aligned .opposed := obligation _ _

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
-/
/- 原文节选　第十六条　河长制湖长制办事机构应当规范设置河长湖长公示牌。 -/
def norm_1e49854159e3_16 : Norm := ⟨"河长制湖长制办事机构", "规范设置河长湖长公示牌", .require⟩
theorem cases_1e49854159e3_16 : Cases norm_1e49854159e3_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　水行政主管部门应当做好本行政区域内河湖水系、水域状况、开发利用等基础情况调查评价，建立和完善河湖档案，加强河湖管理信息化建设。 -/
def norm_1e49854159e3_18 : Norm := ⟨"水行政主管部门", "做好本行政区域内河湖水系、水域状况、开发利用等基础情况调查评价，建立和完善河湖档案，加强河湖管理信息化建设", .require⟩
theorem cases_1e49854159e3_18 : Cases norm_1e49854159e3_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　水行政主管部门应当根据河湖分级管理权限，按照防洪、水资源配置和堤防保护的要求，会同有关部门编制河湖保护规划，报本级人民政府批准后实施，并报上一级水行政主管部门备案。 -/
def norm_1e49854159e3_19 : Norm := ⟨"水行政主管部门", "根据河湖分级管理权限，按照防洪、水资源配置和堤防保护的要求，会同有关部门编制河湖保护规划，报本级人民政府批准后实施，并报上一级水行政主管部门备案", .require⟩
theorem cases_1e49854159e3_19 : Cases norm_1e49854159e3_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　水行政主管部门应当规范设置河湖管理范围界桩和标识牌。 -/
def norm_1e49854159e3_28 : Norm := ⟨"水行政主管部门", "规范设置河湖管理范围界桩和标识牌", .require⟩
theorem cases_1e49854159e3_28 : Cases norm_1e49854159e3_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　水行政主管部门应当组织开展河湖水质监测，建立河湖生态评价制度。 -/
def norm_1e49854159e3_32 : Norm := ⟨"水行政主管部门", "组织开展河湖水质监测，建立河湖生态评价制度", .require⟩
theorem cases_1e49854159e3_32 : Cases norm_1e49854159e3_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　生态环境部门应当严格落实排污许可证制度，加强对入河入湖污染源的日常监管和监测，依法关闭非法入河入湖排污口。 -/
def norm_1e49854159e3_33 : Norm := ⟨"生态环境部门", "严格落实排污许可证制度，加强对入河入湖污染源的日常监管和监测，依法关闭非法入河入湖排污口", .require⟩
theorem cases_1e49854159e3_33 : Cases norm_1e49854159e3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　交通运输部门应当根据职责加强港口和船舶污染防治，会同有关部门建立船舶污染物接收、转运、处置体系，防止港口、船舶在利用河湖的同时污染水体。 -/
def norm_1e49854159e3_34 : Norm := ⟨"交通运输部门", "根据职责加强港口和船舶污染防治，会同有关部门建立船舶污染物接收、转运、处置体系，防止港口、船舶在利用河湖的同时污染水体", .require⟩
theorem cases_1e49854159e3_34 : Cases norm_1e49854159e3_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　农业农村部门应当推进秸秆和畜禽养殖废弃物资源化利用，划定水产禁养区，防止农业面源污染物进入河湖。 -/
def norm_1e49854159e3_35 : Norm := ⟨"农业农村部门", "推进秸秆和畜禽养殖废弃物资源化利用，划定水产禁养区，防止农业面源污染物进入河湖", .require⟩
theorem cases_1e49854159e3_35 : Cases norm_1e49854159e3_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　水行政主管部门和生态环境部门应当加强城镇和农村生活污水治理，提升污水处理出水水质和效能，防止未达标的生活污水进入河湖。 -/
def norm_1e49854159e3_36 : Norm := ⟨"水行政主管部门和生态环境部门", "加强城镇和农村生活污水治理，提升污水处理出水水质和效能，防止未达标的生活污水进入河湖", .require⟩
theorem cases_1e49854159e3_36 : Cases norm_1e49854159e3_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　水行政主管部门应当建立河湖巡查管控制度，定期开展监督检查，查处违法行为。 -/
def norm_1e49854159e3_40 : Norm := ⟨"水行政主管部门", "建立河湖巡查管控制度，定期开展监督检查，查处违法行为", .require⟩
theorem cases_1e49854159e3_40 : Cases norm_1e49854159e3_40 .aligned .opposed := obligation _ _

/- 《徐州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d279a311d0
-/
/- 原文节选　第十一条　国土资源行政主管部门应当根据年度采砂方案编制河道采砂权出让方案，经水行政主管部门或者流域管理机构同意后组织实施。 -/
def norm_0080b88d8c11_11 : Norm := ⟨"国土资源行政主管部门", "根据年度采砂方案编制河道采砂权出让方案，经水行政主管部门或者流域管理机构同意后组织实施", .require⟩
theorem cases_0080b88d8c11_11 : Cases norm_0080b88d8c11_11 .aligned .opposed := obligation _ _

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
-/
/- 原文节选　第十三条　任何单位和个人不得占用、堵塞、封闭疏散通道、安全出口、消防车通道和消防车登高操作场地。 -/
def norm_352ab8a51149_13 : Norm := ⟨"任何单位和个人", "占用、堵塞、封闭疏散通道、安全出口、消防车通道和消防车登高操作场地", .forbid⟩
theorem cases_352ab8a51149_13 : Cases norm_352ab8a51149_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　应急管理部门应当会同消防救援机构建立应急协调联动机制，按照规定共建共用应急联合指挥平台，组织开展联勤联动，提升应急响应效率。 -/
def norm_352ab8a51149_14 : Norm := ⟨"应急管理部门", "会同消防救援机构建立应急协调联动机制，按照规定共建共用应急联合指挥平台，组织开展联勤联动，提升应急响应效率", .require⟩
theorem cases_352ab8a51149_14 : Cases norm_352ab8a51149_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　消防救援机构应当会同卫生健康部门和相关单位建立消防救援和院前医疗急救联动机制，实行119消防报警和120急救中心应急合作。 -/
def norm_352ab8a51149_15 : Norm := ⟨"消防救援机构", "会同卫生健康部门和相关单位建立消防救援和院前医疗急救联动机制，实行119消防报警和120急救中心应急合作", .require⟩
theorem cases_352ab8a51149_15 : Cases norm_352ab8a51149_15 .aligned .opposed := obligation _ _

/- 《徐州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
-/
/- 原文节选　第十八条　消防救援机构应当按照有关规定和界定标准，将发生火灾可能性较大以及发生火灾可能造成重大人身伤亡或者财产损失的单位确定为消防安全重点单位，报本级人民政府备案，并向社会公示。 -/
def norm_87418de26d2b_18 : Norm := ⟨"消防救援机构", "按照有关规定和界定标准，将发生火灾可能性较大以及发生火灾可能造成重大人身伤亡或者财产损失的单位确定为消防安全重点单位，报本级人民政府备案，并向社会公示", .require⟩
theorem cases_87418de26d2b_18 : Cases norm_87418de26d2b_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　消防救援机构应当依据有关规定和界定标准，将容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等单位，确定为火灾高危单位，并向社会公示。 -/
def norm_87418de26d2b_19 : Norm := ⟨"消防救援机构", "依据有关规定和界定标准，将容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等单位，确定为火灾高危单位，并向社会公示", .require⟩
theorem cases_87418de26d2b_19 : Cases norm_87418de26d2b_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　单位应当结合实际制定灭火和应急疏散预案。 -/
def norm_87418de26d2b_37 : Norm := ⟨"单位", "结合实际制定灭火和应急疏散预案", .require⟩
theorem cases_87418de26d2b_37 : Cases norm_87418de26d2b_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　消防救援机构应当建立消防安全信息平台，对重大火灾隐患，消防技术服务机构和建设工程消防设计、施工、监理等单位的消防安全违法行为及其处理情况进行公示。 -/
def norm_87418de26d2b_43 : Norm := ⟨"消防救援机构", "建立消防安全信息平台，对重大火灾隐患，消防技术服务机构和建设工程消防设计、施工、监理等单位的消防安全违法行为及其处理情况进行公示", .require⟩
theorem cases_87418de26d2b_43 : Cases norm_87418de26d2b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　消防救援机构应当依法进行消防安全监督检查，发现城乡消防安全布局、公共消防设施不符合消防安全要求，或者发现本地区存在影响公共安全的重大火灾隐患的，书面报告本级人民政府。 -/
def norm_87418de26d2b_45 : Norm := ⟨"消防救援机构", "依法进行消防安全监督检查，发现城乡消防安全布局、公共消防设施不符合消防安全要求，或者发现本地区存在影响公共安全的重大火灾隐患的，书面报告本级人民政府", .require⟩
theorem cases_87418de26d2b_45 : Cases norm_87418de26d2b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　消防救援机构应当公开办事制度和程序，受理公众对消防违法行为和火灾隐患的举报、投诉，及时调查核实，反馈查处结果。 -/
def norm_87418de26d2b_46 : Norm := ⟨"消防救援机构", "公开办事制度和程序，受理公众对消防违法行为和火灾隐患的举报、投诉，及时调查核实，反馈查处结果", .require⟩
theorem cases_87418de26d2b_46 : Cases norm_87418de26d2b_46 .aligned .opposed := obligation _ _

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
-/
/- 原文节选　第十七条　市人民政府应当组织有关部门依据国土空间总体规划编制淮海战役红色资源保护专项规划。 -/
def norm_735915ceab09_17 : Norm := ⟨"市人民政府", "组织有关部门依据国土空间总体规划编制淮海战役红色资源保护专项规划", .require⟩
theorem cases_735915ceab09_17 : Cases norm_735915ceab09_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　党校（行政学院）等干部教育培训机构应当将淮海战役红色主题教育纳入必修课程，利用淮海战役红色资源开展现场教学，组织学员到淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所开展培训活动。 -/
def norm_735915ceab09_35 : Norm := ⟨"党校（行政学院）等干部教育培训机构", "将淮海战役红色主题教育纳入必修课程，利用淮海战役红色资源开展现场教学，组织学员到淮海战役重要旧址、遗址、代表性建筑、纪念设施或者场所开展培训活动", .require⟩
theorem cases_735915ceab09_35 : Cases norm_735915ceab09_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　教育部门应当推动淮海战役红色文化进校园，将淮海战役红色资源传承融入思想道德、文化知识、社会实践等教育教学内容。 -/
def norm_735915ceab09_36 : Norm := ⟨"教育部门", "推动淮海战役红色文化进校园，将淮海战役红色资源传承融入思想道德、文化知识、社会实践等教育教学内容", .require⟩
theorem cases_735915ceab09_36 : Cases norm_735915ceab09_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　文化和旅游（文物）部门应当指导开发淮海战役红色旅游线路，加强淮海战役红色旅游景点景区建设，推动淮海战役红色旅游与乡村旅游、研学旅游、科技旅游等业态融合发展，打造淮海战役红色旅游品牌。 -/
def norm_735915ceab09_37 : Norm := ⟨"文化和旅游（文物）部门", "指导开发淮海战役红色旅游线路，加强淮海战役红色旅游景点景区建设，推动淮海战役红色旅游与乡村旅游、研学旅游、科技旅游等业态融合发展，打造淮海战役红色旅游品牌", .require⟩
theorem cases_735915ceab09_37 : Cases norm_735915ceab09_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　园区管理机构应当加强讲解员队伍建设，并按照规定提供专业的讲解服务。 -/
def norm_735915ceab09_46 : Norm := ⟨"园区管理机构", "加强讲解员队伍建设，并按照规定提供专业的讲解服务", .require⟩
theorem cases_735915ceab09_46 : Cases norm_735915ceab09_46 .aligned .opposed := obligation _ _

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
-/
/- 原文节选　第二条　本市行政区域内的一切组织和个人应当遵守本条例。 -/
def norm_e049e6c4dd10_2 : Norm := ⟨"本市行政区域内的一切组织和个人", "遵守本条例", .require⟩
theorem cases_e049e6c4dd10_2 : Cases norm_e049e6c4dd10_2 .aligned .opposed := obligation _ _

/- 原文节选　第九条　爱卫会成员单位应当按照爱国卫生工作的职责分工，做好爱国卫生工作。 -/
def norm_e049e6c4dd10_9 : Norm := ⟨"爱卫会成员单位", "按照爱国卫生工作的职责分工，做好爱国卫生工作", .require⟩
theorem cases_e049e6c4dd10_9 : Cases norm_e049e6c4dd10_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城市市区内的单位和个人应当维护公共卫生，爱护公共卫生设施，按照爱国卫生标准，做好室内卫生和室外环境卫生工作。 -/
def norm_e049e6c4dd10_13 : Norm := ⟨"城市市区内的单位和个人", "维护公共卫生，爱护公共卫生设施，按照爱国卫生标准，做好室内卫生和室外环境卫生工作", .require⟩
theorem cases_e049e6c4dd10_13 : Cases norm_e049e6c4dd10_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　居（村）民委员会应当定期组织辖区内的单位和个人进行消杀病媒生物活动。 -/
def norm_e049e6c4dd10_22 : Norm := ⟨"居（村）民委员会", "定期组织辖区内的单位和个人进行消杀病媒生物活动", .require⟩
theorem cases_e049e6c4dd10_22 : Cases norm_e049e6c4dd10_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　爱国卫生工作不达标单位不得评为文明单位。 -/
def norm_e049e6c4dd10_27 : Norm := ⟨"爱国卫生工作不达标单位", "评为文明单位", .forbid⟩
theorem cases_e049e6c4dd10_27 : Cases norm_e049e6c4dd10_27 .opposed .aligned := prohibition _ _

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
-/
/- 原文节选　第八条　环境卫生主管部门应当设立生活垃圾减量和分类管理教育实践基地，开展教育实践活动。 -/
def norm_ccf36245318f_8 : Norm := ⟨"环境卫生主管部门", "设立生活垃圾减量和分类管理教育实践基地，开展教育实践活动", .require⟩
theorem cases_ccf36245318f_8 : Cases norm_ccf36245318f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　企业应当遵守国家有关清洁生产的规定，优先选择易回收、易拆解、易降解、无毒无害或者低毒低害的材料和设计方案，生产废弃物产生量少、可循环利用的产品。 -/
def norm_ccf36245318f_15 : Norm := ⟨"企业", "遵守国家有关清洁生产的规定，优先选择易回收、易拆解、易降解、无毒无害或者低毒低害的材料和设计方案，生产废弃物产生量少、可循环利用的产品", .require⟩
theorem cases_ccf36245318f_15 : Cases norm_ccf36245318f_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　环境卫生主管部门应当编制生活垃圾管理应急预案，建立生活垃圾应急处理机制，确保紧急或者特殊情况下生活垃圾正常投放、收集、运输和处理。 -/
def norm_ccf36245318f_37 : Norm := ⟨"环境卫生主管部门", "编制生活垃圾管理应急预案，建立生活垃圾应急处理机制，确保紧急或者特殊情况下生活垃圾正常投放、收集、运输和处理", .require⟩
theorem cases_ccf36245318f_37 : Cases norm_ccf36245318f_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市环境卫生主管部门应当制定生活垃圾投放、收集、贮存、运输和处理设施、场所运行规范，公布生活垃圾分类指导目录，加强监督管理。 -/
def norm_ccf36245318f_38 : Norm := ⟨"市环境卫生主管部门", "制定生活垃圾投放、收集、贮存、运输和处理设施、场所运行规范，公布生活垃圾分类指导目录，加强监督管理", .require⟩
theorem cases_ccf36245318f_38 : Cases norm_ccf36245318f_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　环境卫生主管部门应当建立覆盖生活垃圾分类投放、收集、运输、处理等环节的生活垃圾管理信息系统，定期向社会公开相关信息，并与相关部门实现信息共享。 -/
def norm_ccf36245318f_43 : Norm := ⟨"环境卫生主管部门", "建立覆盖生活垃圾分类投放、收集、运输、处理等环节的生活垃圾管理信息系统，定期向社会公开相关信息，并与相关部门实现信息共享", .require⟩
theorem cases_ccf36245318f_43 : Cases norm_ccf36245318f_43 .aligned .opposed := obligation _ _

/- 《徐州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018658001bb267e8
-/
/- 原文节选　第七条　特种设备安全监督管理等行政管理部门应当加强电梯安全知识的宣传教育，增强公众安全意识和自我保护能力。 -/
def norm_5df0436db855_7 : Norm := ⟨"特种设备安全监督管理等行政管理部门", "加强电梯安全知识的宣传教育，增强公众安全意识和自我保护能力", .require⟩
theorem cases_5df0436db855_7 : Cases norm_5df0436db855_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　电梯销售单位应当建立进货查验制度和销售台账，将销售的电梯产品目录报市特种设备安全监督管理部门备案。 -/
def norm_5df0436db855_14 : Norm := ⟨"电梯销售单位", "建立进货查验制度和销售台账，将销售的电梯产品目录报市特种设备安全监督管理部门备案", .require⟩
theorem cases_5df0436db855_14 : Cases norm_5df0436db855_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　电梯使用单位应当委托依法取得相应许可的单位进行电梯维护保养，并订立维护保养合同。 -/
def norm_5df0436db855_22 : Norm := ⟨"电梯使用单位", "委托依法取得相应许可的单位进行电梯维护保养，并订立维护保养合同", .require⟩
theorem cases_5df0436db855_22 : Cases norm_5df0436db855_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　特种设备安全监督管理部门应当建立电梯服务信用评价制度，定期对电梯制造、安装、改造、修理、维护保养单位进行评价并建立信用档案。 -/
def norm_5df0436db855_36 : Norm := ⟨"特种设备安全监督管理部门", "建立电梯服务信用评价制度，定期对电梯制造、安装、改造、修理、维护保养单位进行评价并建立信用档案", .require⟩
theorem cases_5df0436db855_36 : Cases norm_5df0436db855_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　特种设备安全监督管理部门应当建立电梯安全监督管理举报制度，公布举报电话、信箱或者电子邮件地址，受理对电梯制造、安装、改造、修理、销售、使用、维护保养和检验、检测违法行为的举报，并及时予以处理。 -/
def norm_5df0436db855_37 : Norm := ⟨"特种设备安全监督管理部门", "建立电梯安全监督管理举报制度，公布举报电话、信箱或者电子邮件地址，受理对电梯制造、安装、改造、修理、销售、使用、维护保养和检验、检测违法行为的举报，并及时予以处理", .require⟩
theorem cases_5df0436db855_37 : Cases norm_5df0436db855_37 .aligned .opposed := obligation _ _

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
-/
/- 原文节选　第七条　司法行政部门应当推进人民调解、行政调解、商事调解、公证、民商事仲裁、行政裁决、行政复议等非诉讼矛盾纠纷预防化解工作，监督行政机关规范行政行为，指导推动法律服务机构和法律服务工作者参与矛盾纠纷预防化解。 -/
def norm_a94ebaa7eec6_7 : Norm := ⟨"司法行政部门", "推进人民调解、行政调解、商事调解、公证、民商事仲裁、行政裁决、行政复议等非诉讼矛盾纠纷预防化解工作，监督行政机关规范行政行为，指导推动法律服务机构和法律服务工作者参与矛盾纠纷预防化解", .require⟩
theorem cases_a94ebaa7eec6_7 : Cases norm_a94ebaa7eec6_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　行政机关应当坚持严格执法与包容审慎监管相结合，建立健全行政裁量基准制度，落实依法不予处罚、从轻或者减轻处罚相关规定，对市场主体加强合规指导，引导其健康规范发展。 -/
def norm_a94ebaa7eec6_15 : Norm := ⟨"行政机关", "坚持严格执法与包容审慎监管相结合，建立健全行政裁量基准制度，落实依法不予处罚、从轻或者减轻处罚相关规定，对市场主体加强合规指导，引导其健康规范发展", .require⟩
theorem cases_a94ebaa7eec6_15 : Cases norm_a94ebaa7eec6_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府及其司法行政部门应当按照国家和省有关规定实施仲裁改革。 -/
def norm_a94ebaa7eec6_28 : Norm := ⟨"市人民政府及其司法行政部门", "按照国家和省有关规定实施仲裁改革", .require⟩
theorem cases_a94ebaa7eec6_28 : Cases norm_a94ebaa7eec6_28 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　司法行政部门和相关单位应当加强对调解组织的指导、管理和监督，完善调解员队伍管理机制，建立调解员名册并向社会公开，推动调解组织与承担矛盾纠纷预防化解职能的相关单位、平台对接。 -/
def norm_a94ebaa7eec6_44 : Norm := ⟨"司法行政部门和相关单位", "加强对调解组织的指导、管理和监督，完善调解员队伍管理机制，建立调解员名册并向社会公开，推动调解组织与承担矛盾纠纷预防化解职能的相关单位、平台对接", .require⟩
theorem cases_a94ebaa7eec6_44 : Cases norm_a94ebaa7eec6_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　司法行政部门应当会同人力资源和社会保障部门及相关单位将调解员纳入社会工作专业人才培养和职业水平评价体系。 -/
def norm_a94ebaa7eec6_45 : Norm := ⟨"司法行政部门", "会同人力资源和社会保障部门及相关单位将调解员纳入社会工作专业人才培养和职业水平评价体系", .require⟩
theorem cases_a94ebaa7eec6_45 : Cases norm_a94ebaa7eec6_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市级相关行政主管部门应当会同社会信用综合管理等部门加强矛盾纠纷预防化解领域信用管理，依法记录、归集、共享和公开公共信用信息，对信用主体实行分级分类监督管理，实施守信激励和失信惩戒。 -/
def norm_a94ebaa7eec6_51 : Norm := ⟨"市级相关行政主管部门", "会同社会信用综合管理等部门加强矛盾纠纷预防化解领域信用管理，依法记录、归集、共享和公开公共信用信息，对信用主体实行分级分类监督管理，实施守信激励和失信惩戒", .require⟩
theorem cases_a94ebaa7eec6_51 : Cases norm_a94ebaa7eec6_51 .aligned .opposed := obligation _ _

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
-/
/- 原文节选　第六条　水行政主管部门应当依法编制节约用水规划，征求同级有关部门意见后，报本级人民政府批准。 -/
def norm_0ff0dd7d5023_6 : Norm := ⟨"水行政主管部门", "依法编制节约用水规划，征求同级有关部门意见后，报本级人民政府批准", .require⟩
theorem cases_0ff0dd7d5023_6 : Cases norm_0ff0dd7d5023_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　水行政主管部门应当对计划用水户年度用水情况进行考核。 -/
def norm_0ff0dd7d5023_14 : Norm := ⟨"水行政主管部门", "对计划用水户年度用水情况进行考核", .require⟩
theorem cases_0ff0dd7d5023_14 : Cases norm_0ff0dd7d5023_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　水行政主管部门应当对非居民用水户的用水情况进行监督检查。 -/
def norm_0ff0dd7d5023_15 : Norm := ⟨"水行政主管部门", "对非居民用水户的用水情况进行监督检查", .require⟩
theorem cases_0ff0dd7d5023_15 : Cases norm_0ff0dd7d5023_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　水行政主管部门应当建立健全用水统计制度。 -/
def norm_0ff0dd7d5023_18 : Norm := ⟨"水行政主管部门", "建立健全用水统计制度", .require⟩
theorem cases_0ff0dd7d5023_18 : Cases norm_0ff0dd7d5023_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　用水单位应当采取一水多用、循环用水等措施。 -/
def norm_0ff0dd7d5023_24 : Norm := ⟨"用水单位", "采取一水多用、循环用水等措施", .require⟩
theorem cases_0ff0dd7d5023_24 : Cases norm_0ff0dd7d5023_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　地方各级人民政府应当加强农业节水灌溉工程建设，推广喷灌、滴灌、渗灌等节约用水灌溉方式。 -/
def norm_0ff0dd7d5023_27 : Norm := ⟨"地方各级人民政府", "加强农业节水灌溉工程建设，推广喷灌、滴灌、渗灌等节约用水灌溉方式", .require⟩
theorem cases_0ff0dd7d5023_27 : Cases norm_0ff0dd7d5023_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　地方各级人民政府应当鼓励、扶持山丘地区因地制宜建设环山截水沟、塘坝等雨水拦蓄工程，鼓励、扶持兴建集雨水窖、水池等工程，拦蓄、存贮利用雨水。 -/
def norm_0ff0dd7d5023_28 : Norm := ⟨"地方各级人民政府", "鼓励、扶持山丘地区因地制宜建设环山截水沟、塘坝等雨水拦蓄工程，鼓励、扶持兴建集雨水窖、水池等工程，拦蓄、存贮利用雨水", .require⟩
theorem cases_0ff0dd7d5023_28 : Cases norm_0ff0dd7d5023_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　水行政主管部门应当会同发展改革、自然资源和规划、财政、住房和城乡建设、交通运输、城市管理等部门，编制非常规水源利用专项规划，报同级人民政府批准后组织实施。 -/
def norm_0ff0dd7d5023_31 : Norm := ⟨"水行政主管部门", "会同发展改革、自然资源和规划、财政、住房和城乡建设、交通运输、城市管理等部门，编制非常规水源利用专项规划，报同级人民政府批准后组织实施", .require⟩
theorem cases_0ff0dd7d5023_31 : Cases norm_0ff0dd7d5023_31 .aligned .opposed := obligation _ _

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
-/
/- 原文节选　第十条　行政执法部门应当将职责范围、执法依据、执法责任、执法程序、办事条件、办事时限、监督和投诉途径等内容，通过政府公报、政府网站、政务公开栏等便于公众知晓的形式向社会公开，并报本级人民政府法制工作机构备案。 -/
def norm_e3947e19bafc_10 : Norm := ⟨"行政执法部门", "将职责范围、执法依据、执法责任、执法程序、办事条件、办事时限、监督和投诉途径等内容，通过政府公报、政府网站、政务公开栏等便于公众知晓的形式向社会公开，并报本级人民政府法制工作机构备案", .require⟩
theorem cases_e3947e19bafc_10 : Cases norm_e3947e19bafc_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　行政执法部门应当于次年一月份向本级人民政府报告上一年度执行行政执法责任制的情况，向本级人民政府法制工作机构报送行政执法统计结果及分析材料。 -/
def norm_e3947e19bafc_12 : Norm := ⟨"行政执法部门", "于次年一月份向本级人民政府报告上一年度执行行政执法责任制的情况，向本级人民政府法制工作机构报送行政执法统计结果及分析材料", .require⟩
theorem cases_e3947e19bafc_12 : Cases norm_e3947e19bafc_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　政府法制工作机构应当按照本级人民政府的要求，对行政执法单位的行政执法工作进行年度评议考核。 -/
def norm_e3947e19bafc_13 : Norm := ⟨"政府法制工作机构", "按照本级人民政府的要求，对行政执法单位的行政执法工作进行年度评议考核", .require⟩
theorem cases_e3947e19bafc_13 : Cases norm_e3947e19bafc_13 .aligned .opposed := obligation _ _

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
-/
/- 原文节选　第四条　市人民政府应当将轨道交通建设纳入国民经济和社会发展规划、国土空间规划，依法统筹协调轨道交通的规划、建设、运营、安全等管理中的重大事项。 -/
def norm_9394495c249c_4 : Norm := ⟨"市人民政府", "将轨道交通建设纳入国民经济和社会发展规划、国土空间规划，依法统筹协调轨道交通的规划、建设、运营、安全等管理中的重大事项", .require⟩
theorem cases_9394495c249c_4 : Cases norm_9394495c249c_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市自然资源和规划主管部门应当按照国家有关规定、轨道交通线网规划，对轨道交通沿线土地利用进行控制。 -/
def norm_9394495c249c_11 : Norm := ⟨"市自然资源和规划主管部门", "按照国家有关规定、轨道交通线网规划，对轨道交通沿线土地利用进行控制", .require⟩
theorem cases_9394495c249c_11 : Cases norm_9394495c249c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市自然资源和规划主管部门应当做好轨道交通沿线及车站周边用地的控制管理，并将换乘枢纽、公共汽（电）车和出租汽车站点、机动车和非机动车停车场、公共自行车租赁点、公共厕所等公共交通和公共服务设施用地纳入轨道交通用地控制规划。 -/
def norm_9394495c249c_12 : Norm := ⟨"市自然资源和规划主管部门", "做好轨道交通沿线及车站周边用地的控制管理，并将换乘枢纽、公共汽（电）车和出租汽车站点、机动车和非机动车停车场、公共自行车租赁点、公共厕所等公共交通和公共服务设施用地纳入轨道交通用地控制规划", .require⟩
theorem cases_9394495c249c_12 : Cases norm_9394495c249c_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　轨道交通经营单位应当建立轨道交通控制保护区巡查制度。 -/
def norm_9394495c249c_24 : Norm := ⟨"轨道交通经营单位", "建立轨道交通控制保护区巡查制度", .require⟩
theorem cases_9394495c249c_24 : Cases norm_9394495c249c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当统筹考虑轨道交通可持续安全运营的需要，制定轨道交通运营服务绩效评价办法，建立与运营安全和服务质量联动的财政补贴机制。 -/
def norm_9394495c249c_26 : Norm := ⟨"市人民政府", "统筹考虑轨道交通可持续安全运营的需要，制定轨道交通运营服务绩效评价办法，建立与运营安全和服务质量联动的财政补贴机制", .require⟩
theorem cases_9394495c249c_26 : Cases norm_9394495c249c_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　轨道交通经营单位应当根据轨道交通沿线乘客出行规律以及网络化运输组织要求，合理编制列车运行图和运输计划，制作月度运营情况报表，并报市交通运输主管部门备案。 -/
def norm_9394495c249c_30 : Norm := ⟨"轨道交通经营单位", "根据轨道交通沿线乘客出行规律以及网络化运输组织要求，合理编制列车运行图和运输计划，制作月度运营情况报表，并报市交通运输主管部门备案", .require⟩
theorem cases_9394495c249c_30 : Cases norm_9394495c249c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市交通运输主管部门应当按照有关标准组织实施市民卡、交通一卡通、移动支付等多种支付方式在轨道交通的应用，推动跨区域、跨交通方式的互联互通。 -/
def norm_9394495c249c_33 : Norm := ⟨"市交通运输主管部门", "按照有关标准组织实施市民卡、交通一卡通、移动支付等多种支付方式在轨道交通的应用，推动跨区域、跨交通方式的互联互通", .require⟩
theorem cases_9394495c249c_33 : Cases norm_9394495c249c_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当建立公安、交通运输、应急管理、城市管理等部门以及轨道交通经营单位、社会力量多方参与的轨道交通公共安全协同防范体系和应急响应机制。 -/
def norm_9394495c249c_41 : Norm := ⟨"市人民政府", "建立公安、交通运输、应急管理、城市管理等部门以及轨道交通经营单位、社会力量多方参与的轨道交通公共安全协同防范体系和应急响应机制", .require⟩
theorem cases_9394495c249c_41 : Cases norm_9394495c249c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　轨道交通经营单位应当设置安全生产管理机构，配备专职安全生产管理人员，建立安全生产预警和应急协调机制、安全生产管理制度和操作规程，落实安全防范措施，维护轨道交通建设、运营安全。 -/
def norm_9394495c249c_42 : Norm := ⟨"轨道交通经营单位", "设置安全生产管理机构，配备专职安全生产管理人员，建立安全生产预警和应急协调机制、安全生产管理制度和操作规程，落实安全防范措施，维护轨道交通建设、运营安全", .require⟩
theorem cases_9394495c249c_42 : Cases norm_9394495c249c_42 .aligned .opposed := obligation _ _

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
-/
/- 原文节选　第十八条　人力资源社会保障部门应当完善基层公共就业服务平台功能，加强就业公共服务信息化建设，为青年提供政策咨询、就业指导、技能培训、就业援助、权益保障等服务。 -/
def norm_2dc5c7b23265_18 : Norm := ⟨"人力资源社会保障部门", "完善基层公共就业服务平台功能，加强就业公共服务信息化建设，为青年提供政策咨询、就业指导、技能培训、就业援助、权益保障等服务", .require⟩
theorem cases_2dc5c7b23265_18 : Cases norm_2dc5c7b23265_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　本市各级人民政府以及有关部门应当落实乡村振兴战略，鼓励和支持青年利用乡村优势特色资源，引进新业态、新技术，发展特色农业、休闲农业、现代农产品加工业、乡村物流、乡村旅游、非物质文化遗产传承等产业，促进乡村产业发展和农民就业。 -/
def norm_2dc5c7b23265_26 : Norm := ⟨"本市各级人民政府以及有关部门", "落实乡村振兴战略，鼓励和支持青年利用乡村优势特色资源，引进新业态、新技术，发展特色农业、休闲农业、现代农产品加工业、乡村物流、乡村旅游、非物质文化遗产传承等产业，促进乡村产业发展和农民就业", .require⟩
theorem cases_2dc5c7b23265_26 : Cases norm_2dc5c7b23265_26 .aligned .opposed := obligation _ _

/- 《徐州市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807214c50f65
-/
/- 原文节选　第八条　各级人民政府及其部门应当加强骆马湖水环境保护相关法律、法规和环保措施的宣传教育，引导公众参与骆马湖水环境保护。 -/
def norm_1933e621584d_8 : Norm := ⟨"各级人民政府及其部门", "加强骆马湖水环境保护相关法律、法规和环保措施的宣传教育，引导公众参与骆马湖水环境保护", .require⟩
theorem cases_1933e621584d_8 : Cases norm_1933e621584d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　交通运输部门应当督促骆马湖区域港口、码头等单位建设船舶污染物、废弃物接收设施，加强船舶污染物、废弃物接收、转运工作的监管。 -/
def norm_1933e621584d_14 : Norm := ⟨"交通运输部门", "督促骆马湖区域港口、码头等单位建设船舶污染物、废弃物接收设施，加强船舶污染物、废弃物接收、转运工作的监管", .require⟩
theorem cases_1933e621584d_14 : Cases norm_1933e621584d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　骆马湖区域各级人民政府应当采取退圩还湖、生态补水、生物净化、生态清淤、岸线修复、水系连通、入湖河道综合治理、水生态涵养区建设、水土流失防治等措施，修复骆马湖区域的水生态，并加强生态修复成效评估工作。 -/
def norm_1933e621584d_19 : Norm := ⟨"骆马湖区域各级人民政府", "采取退圩还湖、生态补水、生物净化、生态清淤、岸线修复、水系连通、入湖河道综合治理、水生态涵养区建设、水土流失防治等措施，修复骆马湖区域的水生态，并加强生态修复成效评估工作", .require⟩
theorem cases_1933e621584d_19 : Cases norm_1933e621584d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府及其水行政部门应当协调流域管理机构、南水北调工程管理机构，综合考虑生活、生产和生态环境用水需要，保障骆马湖合理生态水位，提升水体自净能力。 -/
def norm_1933e621584d_20 : Norm := ⟨"市人民政府及其水行政部门", "协调流域管理机构、南水北调工程管理机构，综合考虑生活、生产和生态环境用水需要，保障骆马湖合理生态水位，提升水体自净能力", .require⟩
theorem cases_1933e621584d_20 : Cases norm_1933e621584d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　农业农村部门应当协调建设骆马湖国家级水产种质资源保护区，开展水生动植物资源养护，实施水生生物增殖放流，防范外来物种入侵，保护骆马湖物种多样性和生态平衡。 -/
def norm_1933e621584d_24 : Norm := ⟨"农业农村部门", "协调建设骆马湖国家级水产种质资源保护区，开展水生动植物资源养护，实施水生生物增殖放流，防范外来物种入侵，保护骆马湖物种多样性和生态平衡", .require⟩
theorem cases_1933e621584d_24 : Cases norm_1933e621584d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生态环境部门应当会同水行政、自然资源和规划、农业农村等部门开展骆马湖区域生态环境系统调查、生态安全评估，综合评估骆马湖水生态健康、生态系统服务功能，制定骆马湖水环境污染预防和生态保护监管措施。 -/
def norm_1933e621584d_25 : Norm := ⟨"生态环境部门", "会同水行政、自然资源和规划、农业农村等部门开展骆马湖区域生态环境系统调查、生态安全评估，综合评估骆马湖水生态健康、生态系统服务功能，制定骆马湖水环境污染预防和生态保护监管措施", .require⟩
theorem cases_1933e621584d_25 : Cases norm_1933e621584d_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府与宿迁市人民政府应当依托联合湖长制，定期组织联合巡湖，共同对接流域管理机构、省属机构，召开联席会议，协调解决跨区域生态保护补偿、突发水环境事件应急处置、跨区域水污染纠纷协调与处置、汛期水污染防治等事项。 -/
def norm_1933e621584d_33 : Norm := ⟨"市人民政府与宿迁市人民政府", "依托联合湖长制，定期组织联合巡湖，共同对接流域管理机构、省属机构，召开联席会议，协调解决跨区域生态保护补偿、突发水环境事件应急处置、跨区域水污染纠纷协调与处置、汛期水污染防治等事项", .require⟩
theorem cases_1933e621584d_33 : Cases norm_1933e621584d_33 .aligned .opposed := obligation _ _

/- 《徐州观音国际机场净空和电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca40eb6c26bcf
-/
/- 原文节选　第三条　市人民政府应当加强观音机场净空和电磁环境保护工作的组织领导，健全联席会议制度，协调处理观音机场净空和电磁环境保护工作中的重大问题。 -/
def norm_7d45c635e10f_3 : Norm := ⟨"市人民政府", "加强观音机场净空和电磁环境保护工作的组织领导，健全联席会议制度，协调处理观音机场净空和电磁环境保护工作中的重大问题", .require⟩
theorem cases_7d45c635e10f_3 : Cases norm_7d45c635e10f_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　机场管理机构应当按照国家有关规定和机场总体规划，制作机场净空保护区域图、机场障碍物限制面图、机场障碍物图-A型。 -/
def norm_7d45c635e10f_7 : Norm := ⟨"机场管理机构", "按照国家有关规定和机场总体规划，制作机场净空保护区域图、机场障碍物限制面图、机场障碍物图-A型", .require⟩
theorem cases_7d45c635e10f_7 : Cases norm_7d45c635e10f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　机场管理机构应当会同相关县级人民政府林业主管部门，对影响飞行安全的鸟类活动进行监测，制定完善鸟害防范方案，采取驱赶、设置障碍物等必要措施，防止鸟类对飞行安全产生危害。 -/
def norm_7d45c635e10f_11 : Norm := ⟨"机场管理机构", "会同相关县级人民政府林业主管部门，对影响飞行安全的鸟类活动进行监测，制定完善鸟害防范方案，采取驱赶、设置障碍物等必要措施，防止鸟类对飞行安全产生危害", .require⟩
theorem cases_7d45c635e10f_11 : Cases norm_7d45c635e10f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　机场管理机构应当协调有关部门和相关镇人民政府、街道办事处，建立观音机场净空巡视检查区域内施工机械类的临时障碍物管控机制。 -/
def norm_7d45c635e10f_12 : Norm := ⟨"机场管理机构", "协调有关部门和相关镇人民政府、街道办事处，建立观音机场净空巡视检查区域内施工机械类的临时障碍物管控机制", .require⟩
theorem cases_7d45c635e10f_12 : Cases norm_7d45c635e10f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府及其相关部门应当加强与宿州市、淮北市、枣庄市和宿迁市人民政府及其相关部门的沟通联系，建立观音机场净空和电磁环境协同保护机制，通报有关工作情况和信息，协商解决重大问题，适时组织联合执法活动，共同做好观音机场净空和电磁环境保护工作。 -/
def norm_7d45c635e10f_17 : Norm := ⟨"市人民政府及其相关部门", "加强与宿州市、淮北市、枣庄市和宿迁市人民政府及其相关部门的沟通联系，建立观音机场净空和电磁环境协同保护机制，通报有关工作情况和信息，协商解决重大问题，适时组织联合执法活动，共同做好观音机场净空和电磁环境保护工作", .require⟩
theorem cases_7d45c635e10f_17 : Cases norm_7d45c635e10f_17 .aligned .opposed := obligation _ _

end LocalLaw.Duty
