import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
-/
/- 原文节选　第三十九条　常务委员会组成人员应当在会前深入了解议题相关情况，听取有关方面意见，做好发言准备。 -/
def norm_10f051256158_39 : Norm := ⟨"常务委员会组成人员", "在会前深入了解议题相关情况，听取有关方面意见，做好发言准备", .require⟩
theorem cases_10f051256158_39 : Cases norm_10f051256158_39 .aligned .opposed := obligation _ _

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
-/
/- 原文节选　第十九条　代表应当按时出席市人民代表大会会议。 -/
def norm_4644d65bf309_19 : Norm := ⟨"代表", "按时出席市人民代表大会会议", .require⟩
theorem cases_4644d65bf309_19 : Cases norm_4644d65bf309_19 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_4644d65bf309_58 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_4644d65bf309_58 : Cases norm_4644d65bf309_58 .aligned .opposed := obligation _ _

/- 《牡丹江市废弃食用菌菌包污染防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143925d9860d6
-/
/- 原文节选　第十七条　县（市）区人民政府应当根据本行政区域食用菌种植的区域布局、方式、数量和废弃食用菌菌包的转运、利用、处置能力，制定废弃食用菌菌包污染防治和综合利用方案并组织实施。 -/
def norm_afcd06292221_17 : Norm := ⟨"县（市）区人民政府", "根据本行政区域食用菌种植的区域布局、方式、数量和废弃食用菌菌包的转运、利用、处置能力，制定废弃食用菌菌包污染防治和综合利用方案并组织实施", .require⟩
theorem cases_afcd06292221_17 : Cases norm_afcd06292221_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县（市）区人民政府应当根据本行政区域食用菌种植区域分布情况，按照利于生产、方便运输的原则，组织生态环境、农业农村、自然资源等部门和乡镇人民政府，共同划定废弃食用菌菌包临时集中堆放场，对暂时无法完成综合利用或者无害化处置的废弃食用菌菌包临时集中堆放。 -/
def norm_afcd06292221_18 : Norm := ⟨"县（市）区人民政府", "根据本行政区域食用菌种植区域分布情况，按照利于生产、方便运输的原则，组织生态环境、农业农村、自然资源等部门和乡镇人民政府，共同划定废弃食用菌菌包临时集中堆放场，对暂时无法完成综合利用或者无害化处置的废弃食用菌菌包临时集中堆放", .require⟩
theorem cases_afcd06292221_18 : Cases norm_afcd06292221_18 .aligned .opposed := obligation _ _

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
-/
/- 原文节选　第九条　公民应当自觉遵守公共场所文明规范，爱护公共环境，维护公共秩序。 -/
def norm_dddb7f1c173c_9 : Norm := ⟨"公民", "自觉遵守公共场所文明规范，爱护公共环境，维护公共秩序", .require⟩
theorem cases_dddb7f1c173c_9 : Cases norm_dddb7f1c173c_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　精神文明建设工作机构应当协调有关部门建立健全综合治理工作机制和查处协调联动机制，对社会反响强烈、群众反映集中的不文明行为进行重点监管、联合执法。 -/
def norm_dddb7f1c173c_20 : Norm := ⟨"精神文明建设工作机构", "协调有关部门建立健全综合治理工作机制和查处协调联动机制，对社会反响强烈、群众反映集中的不文明行为进行重点监管、联合执法", .require⟩
theorem cases_dddb7f1c173c_20 : Cases norm_dddb7f1c173c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　精神文明建设工作机构应当会同有关部门组织开展文明城市、文明村镇、文明社区、文明单位、文明家庭、文明校园等群众性精神文明创建活动，将文明行为促进工作贯穿创建活动全过程。 -/
def norm_dddb7f1c173c_23 : Norm := ⟨"精神文明建设工作机构", "会同有关部门组织开展文明城市、文明村镇、文明社区、文明单位、文明家庭、文明校园等群众性精神文明创建活动，将文明行为促进工作贯穿创建活动全过程", .require⟩
theorem cases_dddb7f1c173c_23 : Cases norm_dddb7f1c173c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　精神文明建设工作机构应当会同有关部门建立道德模范、身边好人等先进人物表彰奖励机制，定期组织先进人物评选和宣传活动。 -/
def norm_dddb7f1c173c_24 : Norm := ⟨"精神文明建设工作机构", "会同有关部门建立道德模范、身边好人等先进人物表彰奖励机制，定期组织先进人物评选和宣传活动", .require⟩
theorem cases_dddb7f1c173c_24 : Cases norm_dddb7f1c173c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　精神文明建设工作机构应当会同有关部门健全完善志愿服务组织和志愿者注册、记录、评价以及保障激励机制，推动全社会积极开展志愿服务活动。 -/
def norm_dddb7f1c173c_25 : Norm := ⟨"精神文明建设工作机构", "会同有关部门健全完善志愿服务组织和志愿者注册、记录、评价以及保障激励机制，推动全社会积极开展志愿服务活动", .require⟩
theorem cases_dddb7f1c173c_25 : Cases norm_dddb7f1c173c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　学校应当将文明行为培养纳入教育教学，开展文明行为教育和实践活动，提升学生文明素养。 -/
def norm_dddb7f1c173c_29 : Norm := ⟨"学校", "将文明行为培养纳入教育教学，开展文明行为教育和实践活动，提升学生文明素养", .require⟩
theorem cases_dddb7f1c173c_29 : Cases norm_dddb7f1c173c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　旅游主管部门应当规范旅游经营者及其从业人员的经营服务行为，提高旅游从业人员素质。 -/
def norm_dddb7f1c173c_30 : Norm := ⟨"旅游主管部门", "规范旅游经营者及其从业人员的经营服务行为，提高旅游从业人员素质", .require⟩
theorem cases_dddb7f1c173c_30 : Cases norm_dddb7f1c173c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公共场所经营管理单位应当按照有关规定配备便民设施，设置文明行为引导标识，保持环境整洁卫生，维护良好秩序，加强巡查管理，引导、规范文明行为。 -/
def norm_dddb7f1c173c_33 : Norm := ⟨"公共场所经营管理单位", "按照有关规定配备便民设施，设置文明行为引导标识，保持环境整洁卫生，维护良好秩序，加强巡查管理，引导、规范文明行为", .require⟩
theorem cases_dddb7f1c173c_33 : Cases norm_dddb7f1c173c_33 .aligned .opposed := obligation _ _

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
-/
/- 原文节选　第六条　物业服务行业协会应当加强行业自律管理，规范从业行为，调解行业纠纷，促进物业服务人依法经营和诚信服务。 -/
def norm_e0f78c6b535f_6 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，规范从业行为，调解行业纠纷，促进物业服务人依法经营和诚信服务", .require⟩
theorem cases_e0f78c6b535f_6 : Cases norm_e0f78c6b535f_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府住房和城乡建设主管部门应当制定管理规约、临时管理规约、业主大会议事规则等示范文本，供物业管理活动中参照使用。 -/
def norm_e0f78c6b535f_29 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "制定管理规约、临时管理规约、业主大会议事规则等示范文本，供物业管理活动中参照使用", .require⟩
theorem cases_e0f78c6b535f_29 : Cases norm_e0f78c6b535f_29 .aligned .opposed := obligation _ _

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
-/
/- 原文节选　第四条　市人民政府应当将城市绿化建设纳入国民经济和社会发展年度计划，保障城市绿化用地和资金，保护城市绿化成果，提高城市绿化覆盖率和绿化水平，落实城市绿化责任。 -/
def norm_cbc12a4c2d66_4 : Norm := ⟨"市人民政府", "将城市绿化建设纳入国民经济和社会发展年度计划，保障城市绿化用地和资金，保护城市绿化成果，提高城市绿化覆盖率和绿化水平，落实城市绿化责任", .require⟩
theorem cases_cbc12a4c2d66_4 : Cases norm_cbc12a4c2d66_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当每年向市人民代表大会常务委员会报告城市绿化工作情况，依法接受监督。 -/
def norm_cbc12a4c2d66_7 : Norm := ⟨"市人民政府", "每年向市人民代表大会常务委员会报告城市绿化工作情况，依法接受监督", .require⟩
theorem cases_cbc12a4c2d66_7 : Cases norm_cbc12a4c2d66_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当提升牡丹江、金龙溪、银龙溪、青龙溪、北安河、兴隆河、东小河等江河以及牡丹江故道上的湖泡等沿岸绿化带规划建设水平，形成城市特有的绿化风光带。 -/
def norm_cbc12a4c2d66_11 : Norm := ⟨"市人民政府", "提升牡丹江、金龙溪、银龙溪、青龙溪、北安河、兴隆河、东小河等江河以及牡丹江故道上的湖泡等沿岸绿化带规划建设水平，形成城市特有的绿化风光带", .require⟩
theorem cases_cbc12a4c2d66_11 : Cases norm_cbc12a4c2d66_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当加强公园绿地规划建设，提升服务功能，并严格控制公园周边可能影响其景观和功能的建设项目。 -/
def norm_cbc12a4c2d66_12 : Norm := ⟨"市人民政府", "加强公园绿地规划建设，提升服务功能，并严格控制公园周边可能影响其景观和功能的建设项目", .require⟩
theorem cases_cbc12a4c2d66_12 : Cases norm_cbc12a4c2d66_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市绿化养护管理单位应当建立健全管理制度，按照养护规范及时浇灌、修剪、补植树木花草，防治病虫害等，保持树木花草繁茂及绿化设施完好。 -/
def norm_cbc12a4c2d66_20 : Norm := ⟨"城市绿化养护管理单位", "建立健全管理制度，按照养护规范及时浇灌、修剪、补植树木花草，防治病虫害等，保持树木花草繁茂及绿化设施完好", .require⟩
theorem cases_cbc12a4c2d66_20 : Cases norm_cbc12a4c2d66_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自改变城市绿化规划用地性质或者破坏其地形、地貌、水体和植被。 -/
def norm_cbc12a4c2d66_21 : Norm := ⟨"任何单位和个人", "擅自改变城市绿化规划用地性质或者破坏其地形、地貌、水体和植被", .forbid⟩
theorem cases_cbc12a4c2d66_21 : Cases norm_cbc12a4c2d66_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_cbc12a4c2d66_23 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_cbc12a4c2d66_23 : Cases norm_cbc12a4c2d66_23 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　市人民政府应当组织相关部门定期对城市绿地、树木进行普查，建立档案。 -/
def norm_cbc12a4c2d66_32 : Norm := ⟨"市人民政府", "组织相关部门定期对城市绿地、树木进行普查，建立档案", .require⟩
theorem cases_cbc12a4c2d66_32 : Cases norm_cbc12a4c2d66_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市绿化行政主管部门应当加强对城市绿化的监督检查，及时纠正和查处损坏城市树木花草和绿化设施的行为，督促指导城市绿化养护管理单位按照规范实施养护管理。 -/
def norm_cbc12a4c2d66_33 : Norm := ⟨"城市绿化行政主管部门", "加强对城市绿化的监督检查，及时纠正和查处损坏城市树木花草和绿化设施的行为，督促指导城市绿化养护管理单位按照规范实施养护管理", .require⟩
theorem cases_cbc12a4c2d66_33 : Cases norm_cbc12a4c2d66_33 .aligned .opposed := obligation _ _

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
-/
/- 原文节选　第十一条　市人民政府应当设立红色文化遗存保护专家委员会，为红色文化遗存保护工作提供咨询、论证、评审意见。 -/
def norm_a2f0d393d55a_11 : Norm := ⟨"市人民政府", "设立红色文化遗存保护专家委员会，为红色文化遗存保护工作提供咨询、论证、评审意见", .require⟩
theorem cases_a2f0d393d55a_11 : Cases norm_a2f0d393d55a_11 .aligned .opposed := obligation _ _

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
-/
/- 原文节选　第五条　市人民政府应当加强对餐厨废弃物管理的领导，统筹规划建设餐厨废弃物收运和处置体系，保障餐厨废弃物管理工作经费，对餐厨废弃物收运、处置给予补贴。 -/
def norm_124fd57301a6_5 : Norm := ⟨"市人民政府", "加强对餐厨废弃物管理的领导，统筹规划建设餐厨废弃物收运和处置体系，保障餐厨废弃物管理工作经费，对餐厨废弃物收运、处置给予补贴", .require⟩
theorem cases_124fd57301a6_5 : Cases norm_124fd57301a6_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　餐饮服务等相关行业协会应当将依法投放、交付餐厨废弃物的要求纳入行业自律规范。 -/
def norm_124fd57301a6_7 : Norm := ⟨"餐饮服务等相关行业协会", "将依法投放、交付餐厨废弃物的要求纳入行业自律规范", .require⟩
theorem cases_124fd57301a6_7 : Cases norm_124fd57301a6_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府环境卫生主管部门应当按照法律、法规和国家强制性标准规定，通过招投标方式确定餐厨废弃物收运、处置特许经营企业，与其签订特许经营协议，明确约定经营范围、服务标准等内容，并向社会公布。 -/
def norm_124fd57301a6_9 : Norm := ⟨"市人民政府环境卫生主管部门", "按照法律、法规和国家强制性标准规定，通过招投标方式确定餐厨废弃物收运、处置特许经营企业，与其签订特许经营协议，明确约定经营范围、服务标准等内容，并向社会公布", .require⟩
theorem cases_124fd57301a6_9 : Cases norm_124fd57301a6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当组织有关部门建立餐厨废弃物管理工作信息共享和执法联动机制。 -/
def norm_124fd57301a6_14 : Norm := ⟨"市人民政府", "组织有关部门建立餐厨废弃物管理工作信息共享和执法联动机制", .require⟩
theorem cases_124fd57301a6_14 : Cases norm_124fd57301a6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府环境卫生主管部门应当建立健全餐厨废弃物投放、收运、处置监督管理制度，加强对餐厨废弃物投放、收运、处置情况的日常管理和监督检查，开展相关法律、法规和政策宣传，督促产生餐厨废弃物的单位和其他生产经营者与餐厨废弃物收运企业签订、执行收运协议。 -/
def norm_124fd57301a6_17 : Norm := ⟨"市人民政府环境卫生主管部门", "建立健全餐厨废弃物投放、收运、处置监督管理制度，加强对餐厨废弃物投放、收运、处置情况的日常管理和监督检查，开展相关法律、法规和政策宣传，督促产生餐厨废弃物的单位和其他生产经营者与餐厨废弃物收运企业签订、执行收运协议", .require⟩
theorem cases_124fd57301a6_17 : Cases norm_124fd57301a6_17 .aligned .opposed := obligation _ _

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
-/
/- 原文节选　第四条　牡丹江市人民政府应当加强对镜泊湖水域船舶管理工作的领导，建立健全镜泊湖水域船舶管理协调机制，研究解决镜泊湖水域船舶管理重大事项。 -/
def norm_e1e2cd7aaa95_4 : Norm := ⟨"牡丹江市人民政府", "加强对镜泊湖水域船舶管理工作的领导，建立健全镜泊湖水域船舶管理协调机制，研究解决镜泊湖水域船舶管理重大事项", .require⟩
theorem cases_e1e2cd7aaa95_4 : Cases norm_e1e2cd7aaa95_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　镜泊湖风景名胜区管理机构应当委托相关机构，根据镜泊湖风景名胜区规划、镜泊湖水环境及其承载力等情况，对镜泊湖水域各类船舶承载量进行评估。 -/
def norm_e1e2cd7aaa95_9 : Norm := ⟨"镜泊湖风景名胜区管理机构", "委托相关机构，根据镜泊湖风景名胜区规划、镜泊湖水环境及其承载力等情况，对镜泊湖水域各类船舶承载量进行评估", .require⟩
theorem cases_e1e2cd7aaa95_9 : Cases norm_e1e2cd7aaa95_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　镜泊湖风景名胜区管理机构应当在征求牡丹江海事管理机构、牡丹江市人民政府有关部门以及船舶所有人、经营人意见的基础上，按照分区分类、集中停泊、便民利航的原则，划定镜泊湖水域船舶停靠的码头（停靠点），经公示后报牡丹江市人民政府批准并公布。 -/
def norm_e1e2cd7aaa95_17 : Norm := ⟨"镜泊湖风景名胜区管理机构", "在征求牡丹江海事管理机构、牡丹江市人民政府有关部门以及船舶所有人、经营人意见的基础上，按照分区分类、集中停泊、便民利航的原则，划定镜泊湖水域船舶停靠的码头（停靠点），经公示后报牡丹江市人民政府批准并公布", .require⟩
theorem cases_e1e2cd7aaa95_17 : Cases norm_e1e2cd7aaa95_17 .aligned .opposed := obligation _ _

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
-/
/- 原文节选　第九条　牡丹江市人民政府应当加强镜泊湖水生态环境保护工作的统筹协调，建立健全综合决策和联防联控机制，协调解决本行政区域的镜泊湖水生态环境保护重大事项。 -/
def norm_7621443fc67e_9 : Norm := ⟨"牡丹江市人民政府", "加强镜泊湖水生态环境保护工作的统筹协调，建立健全综合决策和联防联控机制，协调解决本行政区域的镜泊湖水生态环境保护重大事项", .require⟩
theorem cases_7621443fc67e_9 : Cases norm_7621443fc67e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　牡丹江市人民政府应当根据国家重点流域水生态环境保护规划，以及本行政区域水污染防治、水生态环境保护规划，组织制定镜泊湖水生态环境保护系统治理方案，明确镜泊湖水生态环境保护的目标、任务和措施，持续推进镜泊湖水生态环境质量改善。 -/
def norm_7621443fc67e_12 : Norm := ⟨"牡丹江市人民政府", "根据国家重点流域水生态环境保护规划，以及本行政区域水污染防治、水生态环境保护规划，组织制定镜泊湖水生态环境保护系统治理方案，明确镜泊湖水生态环境保护的目标、任务和措施，持续推进镜泊湖水生态环境质量改善", .require⟩
theorem cases_7621443fc67e_12 : Cases norm_7621443fc67e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　牡丹江市人民政府生态环境主管部门应当根据镜泊湖水环境质量状况和水污染防治工作需要，拟定总磷等重点水污染物的排放总量削减和控制方案，报牡丹江市人民政府批准后实施。 -/
def norm_7621443fc67e_14 : Norm := ⟨"牡丹江市人民政府生态环境主管部门", "根据镜泊湖水环境质量状况和水污染防治工作需要，拟定总磷等重点水污染物的排放总量削减和控制方案，报牡丹江市人民政府批准后实施", .require⟩
theorem cases_7621443fc67e_14 : Cases norm_7621443fc67e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　镜泊湖风景名胜区管理机构应当按照有关规定，组织对山庄码头、吊水楼瀑布等主要景区服务区的生活垃圾进行收集、转运和处理。 -/
def norm_7621443fc67e_17 : Norm := ⟨"镜泊湖风景名胜区管理机构", "按照有关规定，组织对山庄码头、吊水楼瀑布等主要景区服务区的生活垃圾进行收集、转运和处理", .require⟩
theorem cases_7621443fc67e_17 : Cases norm_7621443fc67e_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　牡丹江市人民政府水行政主管部门应当根据生态流量管理需要，在镜泊湖设置控制断面监测设施，对生态流量进行动态监测。 -/
def norm_7621443fc67e_26 : Norm := ⟨"牡丹江市人民政府水行政主管部门", "根据生态流量管理需要，在镜泊湖设置控制断面监测设施，对生态流量进行动态监测", .require⟩
theorem cases_7621443fc67e_26 : Cases norm_7621443fc67e_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
