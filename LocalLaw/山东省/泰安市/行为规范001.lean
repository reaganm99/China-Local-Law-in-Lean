import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《泰安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023fa1be77d4b
-/
/- 原文节选　第十八条　公民应当保护生态环境，采取简约适度、绿色低碳的生活方式，减少使用塑料袋、快餐盒等一次性用品，拒绝奢侈浪费。 -/
def norm_b547e52de0d2_18 : Norm := ⟨"公民", "保护生态环境，采取简约适度、绿色低碳的生活方式，减少使用塑料袋、快餐盒等一次性用品，拒绝奢侈浪费", .require⟩
theorem cases_b547e52de0d2_18 : Cases norm_b547e52de0d2_18 .aligned .opposed := obligation _ _

/- 《泰安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023f9545c68a4
-/
/- 原文节选　第九条　单位和个人应当树立环境保护意识，自觉遵守生活垃圾分类管理规定，依法承担生活垃圾产生者责任，履行生活垃圾分类义务，减少生活垃圾产生。 -/
def norm_0b36fc171dda_9 : Norm := ⟨"单位和个人", "树立环境保护意识，自觉遵守生活垃圾分类管理规定，依法承担生活垃圾产生者责任，履行生活垃圾分类义务，减少生活垃圾产生", .require⟩
theorem cases_0b36fc171dda_9 : Cases norm_0b36fc171dda_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　环境卫生主管部门应当组织生活垃圾集中收集、运输、处理设施对公众开放，建立生活垃圾管理宣传教育基地。 -/
def norm_0b36fc171dda_10 : Norm := ⟨"环境卫生主管部门", "组织生活垃圾集中收集、运输、处理设施对公众开放，建立生活垃圾管理宣传教育基地", .require⟩
theorem cases_0b36fc171dda_10 : Cases norm_0b36fc171dda_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　相关行业协会应当发挥行业自律和服务作用，推动科技创新，督促会员单位落实生活垃圾分类管理相关要求。 -/
def norm_0b36fc171dda_11 : Norm := ⟨"相关行业协会", "发挥行业自律和服务作用，推动科技创新，督促会员单位落实生活垃圾分类管理相关要求", .require⟩
theorem cases_0b36fc171dda_11 : Cases norm_0b36fc171dda_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　环境卫生主管部门应当制定生活垃圾处理设施年度建设计划，经批准后组织实施。 -/
def norm_0b36fc171dda_14 : Norm := ⟨"环境卫生主管部门", "制定生活垃圾处理设施年度建设计划，经批准后组织实施", .require⟩
theorem cases_0b36fc171dda_14 : Cases norm_0b36fc171dda_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府环境卫生主管部门应当会同有关部门制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，明确收集设施的类别、规格、标志、设置要求等，并向社会公布。 -/
def norm_0b36fc171dda_17 : Norm := ⟨"市人民政府环境卫生主管部门", "会同有关部门制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，明确收集设施的类别、规格、标志、设置要求等，并向社会公布", .require⟩
theorem cases_0b36fc171dda_17 : Cases norm_0b36fc171dda_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府环境卫生主管部门应当按照有利于减量化、资源化和便于识别、便于分类投放的原则，制定生活垃圾分类指导目录，明确分类标准、投放规则等内容。 -/
def norm_0b36fc171dda_27 : Norm := ⟨"市人民政府环境卫生主管部门", "按照有利于减量化、资源化和便于识别、便于分类投放的原则，制定生活垃圾分类指导目录，明确分类标准、投放规则等内容", .require⟩
theorem cases_0b36fc171dda_27 : Cases norm_0b36fc171dda_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　环境卫生主管部门应当遵守国家和省、市有关环境保护和环境卫生管理的规定，组织对城乡生活垃圾进行清扫和分类收集、运输、处理。 -/
def norm_0b36fc171dda_31 : Norm := ⟨"环境卫生主管部门", "遵守国家和省、市有关环境保护和环境卫生管理的规定，组织对城乡生活垃圾进行清扫和分类收集、运输、处理", .require⟩
theorem cases_0b36fc171dda_31 : Cases norm_0b36fc171dda_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　环境卫生主管部门应当建立生活垃圾分类管理应急处理机制，会同有关部门编制应急预案并组织实施。 -/
def norm_0b36fc171dda_38 : Norm := ⟨"环境卫生主管部门", "建立生活垃圾分类管理应急处理机制，会同有关部门编制应急预案并组织实施", .require⟩
theorem cases_0b36fc171dda_38 : Cases norm_0b36fc171dda_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　生态环境主管部门应当定期对生活垃圾集中转运、处理设施的污染物排放情况进行监测，并按照规定发布监测信息。 -/
def norm_0b36fc171dda_42 : Norm := ⟨"生态环境主管部门", "定期对生活垃圾集中转运、处理设施的污染物排放情况进行监测，并按照规定发布监测信息", .require⟩
theorem cases_0b36fc171dda_42 : Cases norm_0b36fc171dda_42 .aligned .opposed := obligation _ _

/- 《泰安市供热条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7de38ee49e0
-/
/- 原文节选　第十四条　房地产开发企业等建设单位应当协调配合供热经营设施的施工，并承担相关管沟、设备用房等土建工程的配套建设。 -/
def norm_baf467034e26_14 : Norm := ⟨"房地产开发企业等建设单位", "协调配合供热经营设施的施工，并承担相关管沟、设备用房等土建工程的配套建设", .require⟩
theorem cases_baf467034e26_14 : Cases norm_baf467034e26_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供热行政主管部门应当根据供热专项规划，合理划分供热企业的供热范围。 -/
def norm_baf467034e26_17 : Norm := ⟨"供热行政主管部门", "根据供热专项规划，合理划分供热企业的供热范围", .require⟩
theorem cases_baf467034e26_17 : Cases norm_baf467034e26_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　供热企业应当与用户签订供用热合同。 -/
def norm_baf467034e26_18 : Norm := ⟨"供热企业", "与用户签订供用热合同", .require⟩
theorem cases_baf467034e26_18 : Cases norm_baf467034e26_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供热企业应当实行热源、管网、换热站经营管理一体化。 -/
def norm_baf467034e26_20 : Norm := ⟨"供热企业", "实行热源、管网、换热站经营管理一体化", .require⟩
theorem cases_baf467034e26_20 : Cases norm_baf467034e26_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供热企业应当实行标准化管理和规范化服务，向社会公示服务内容、服务标准和办事程序，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班。 -/
def norm_baf467034e26_28 : Norm := ⟨"供热企业", "实行标准化管理和规范化服务，向社会公示服务内容、服务标准和办事程序，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班", .require⟩
theorem cases_baf467034e26_28 : Cases norm_baf467034e26_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　供热行政主管部门应当对供热企业供热质量和服务质量进行监督检查和考核，公开投诉电话、信箱等，并及时处理用户投诉。 -/
def norm_baf467034e26_29 : Norm := ⟨"供热行政主管部门", "对供热企业供热质量和服务质量进行监督检查和考核，公开投诉电话、信箱等，并及时处理用户投诉", .require⟩
theorem cases_baf467034e26_29 : Cases norm_baf467034e26_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　热源企业应当与供热企业加强协调沟通，根据天气温度变化情况，及时调整供热参数，向供热企业提供安全、稳定热源。 -/
def norm_baf467034e26_31 : Norm := ⟨"热源企业", "与供热企业加强协调沟通，根据天气温度变化情况，及时调整供热参数，向供热企业提供安全、稳定热源", .require⟩
theorem cases_baf467034e26_31 : Cases norm_baf467034e26_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　供热行政主管部门应当建立并实施供热系统能耗统计、监测和考核评价制度。 -/
def norm_baf467034e26_40 : Norm := ⟨"供热行政主管部门", "建立并实施供热系统能耗统计、监测和考核评价制度", .require⟩
theorem cases_baf467034e26_40 : Cases norm_baf467034e26_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　供热企业应当制定供热事故抢险抢修应急预案，并定期进行演练。 -/
def norm_baf467034e26_42 : Norm := ⟨"供热企业", "制定供热事故抢险抢修应急预案，并定期进行演练", .require⟩
theorem cases_baf467034e26_42 : Cases norm_baf467034e26_42 .aligned .opposed := obligation _ _

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
-/
/- 原文节选　第九条　住房城乡建设部门应当会同发展改革、公安机关交通管理、自然资源和规划、城市管理、能源等部门，根据停车设施专项规划，按照轻重缓急的原则，编制政府投资的公共停车场年度建设计划，报同级人民政府批准后实施。 -/
def norm_7604100afbcc_9 : Norm := ⟨"住房城乡建设部门", "会同发展改革、公安机关交通管理、自然资源和规划、城市管理、能源等部门，根据停车设施专项规划，按照轻重缓急的原则，编制政府投资的公共停车场年度建设计划，报同级人民政府批准后实施", .require⟩
theorem cases_7604100afbcc_9 : Cases norm_7604100afbcc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　建设单位应当按照有关标准和设计规范编制停车设施设计方案，科学设置照明、通风、通讯、排水、消防、监控安防等设施以及交通标志、标线和限速设备，优化停车设施内及停车设施出入口与道路连接处的交通组织，按照标准设置无障碍停车位和电动汽车充电设施。 -/
def norm_7604100afbcc_14 : Norm := ⟨"建设单位", "按照有关标准和设计规范编制停车设施设计方案，科学设置照明、通风、通讯、排水、消防、监控安防等设施以及交通标志、标线和限速设备，优化停车设施内及停车设施出入口与道路连接处的交通组织，按照标准设置无障碍停车位和电动汽车充电设施", .require⟩
theorem cases_7604100afbcc_14 : Cases norm_7604100afbcc_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公安机关交通管理部门应当会同住房城乡建设、城市管理、交通运输、大数据等部门，采取市场化等方式建设统一的智慧停车平台，提高停车管理的智能化水平，并整合停车数据信息，实时无偿向社会公布停车场分布位置、泊位数量、使用状况和收费标准等信息。 -/
def norm_7604100afbcc_23 : Norm := ⟨"公安机关交通管理部门", "会同住房城乡建设、城市管理、交通运输、大数据等部门，采取市场化等方式建设统一的智慧停车平台，提高停车管理的智能化水平，并整合停车数据信息，实时无偿向社会公布停车场分布位置、泊位数量、使用状况和收费标准等信息", .require⟩
theorem cases_7604100afbcc_23 : Cases norm_7604100afbcc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得将废弃的机动车在道路、广场等公共区域或者公共停车场内停放。 -/
def norm_7604100afbcc_29 : Norm := ⟨"任何单位和个人", "将废弃的机动车在道路、广场等公共区域或者公共停车场内停放", .forbid⟩
theorem cases_7604100afbcc_29 : Cases norm_7604100afbcc_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　城市管理部门应当会同相关部门加强对非机动车停车秩序的管理，对互联网租赁非机动车投放的类型、数量、区域等作出科学评估，指导其经营管理者合理进入市场。 -/
def norm_7604100afbcc_32 : Norm := ⟨"城市管理部门", "会同相关部门加强对非机动车停车秩序的管理，对互联网租赁非机动车投放的类型、数量、区域等作出科学评估，指导其经营管理者合理进入市场", .require⟩
theorem cases_7604100afbcc_32 : Cases norm_7604100afbcc_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公安机关交通管理部门应当会同自然资源和规划、住房城乡建设、城市管理、市场监管、消防救援等部门、单位建立联合执法制度，定期对停车设施进行监督检查。 -/
def norm_7604100afbcc_33 : Norm := ⟨"公安机关交通管理部门", "会同自然资源和规划、住房城乡建设、城市管理、市场监管、消防救援等部门、单位建立联合执法制度，定期对停车设施进行监督检查", .require⟩
theorem cases_7604100afbcc_33 : Cases norm_7604100afbcc_33 .aligned .opposed := obligation _ _

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
-/
/- 原文节选　第十条　动物诊疗机构应当对符合免疫条件的犬只接种狂犬病疫苗，发放犬只免疫证，并将免疫信息录入养犬管理服务信息系统。 -/
def norm_c99f1a381330_10 : Norm := ⟨"动物诊疗机构", "对符合免疫条件的犬只接种狂犬病疫苗，发放犬只免疫证，并将免疫信息录入养犬管理服务信息系统", .require⟩
theorem cases_c99f1a381330_10 : Cases norm_c99f1a381330_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公安机关应当建立健全养犬管理服务信息系统，完善养犬管理电子档案，并与城市管理（综合行政执法）、农业农村、市场监督管理等相关部门实行信息共享，并逐步推行养犬管理事项网上办理。 -/
def norm_c99f1a381330_19 : Norm := ⟨"公安机关", "建立健全养犬管理服务信息系统，完善养犬管理电子档案，并与城市管理（综合行政执法）、农业农村、市场监督管理等相关部门实行信息共享，并逐步推行养犬管理事项网上办理", .require⟩
theorem cases_c99f1a381330_19 : Cases norm_c99f1a381330_19 .aligned .opposed := obligation _ _

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
-/
/- 原文节选　第十四条　有关单位应当按照年度立法计划，做好地方性法规草案起草工作。 -/
def norm_deea71102baa_14 : Norm := ⟨"有关单位", "按照年度立法计划，做好地方性法规草案起草工作", .require⟩
theorem cases_deea71102baa_14 : Cases norm_deea71102baa_14 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　市人民代表大会及其常务委员会应当完善立法工作机制，采取立法工作专班等形式，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高地方立法质量和效率。 -/
def norm_deea71102baa_50 : Norm := ⟨"市人民代表大会及其常务委员会", "完善立法工作机制，采取立法工作专班等形式，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高地方立法质量和效率", .require⟩
theorem cases_deea71102baa_50 : Cases norm_deea71102baa_50 .aligned .opposed := obligation _ _

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
-/
/- 原文节选　第六条　城市绿化行政主管部门应当加强城市绿化科学技术研究，推广先进技术，提高城市绿化的科学技术和艺术水平。 -/
def norm_b2c5ca888163_6 : Norm := ⟨"城市绿化行政主管部门", "加强城市绿化科学技术研究，推广先进技术，提高城市绿化的科学技术和艺术水平", .require⟩
theorem cases_b2c5ca888163_6 : Cases norm_b2c5ca888163_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市绿化行政主管部门应当加强绿化工程施工过程的监督管理，确保绿化工程严格按照设计方案完成。 -/
def norm_b2c5ca888163_23 : Norm := ⟨"城市绿化行政主管部门", "加强绿化工程施工过程的监督管理，确保绿化工程严格按照设计方案完成", .require⟩
theorem cases_b2c5ca888163_23 : Cases norm_b2c5ca888163_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市绿化行政主管部门应当按照绿化养护技术标准制定绿化养护方案，指导责任单位开展绿化日常管理和专业化、精细化养护，并建立绿化管理档案。 -/
def norm_b2c5ca888163_26 : Norm := ⟨"城市绿化行政主管部门", "按照绿化养护技术标准制定绿化养护方案，指导责任单位开展绿化日常管理和专业化、精细化养护，并建立绿化管理档案", .require⟩
theorem cases_b2c5ca888163_26 : Cases norm_b2c5ca888163_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自改变城市绿地性质。 -/
def norm_b2c5ca888163_27 : Norm := ⟨"任何单位和个人", "擅自改变城市绿地性质", .forbid⟩
theorem cases_b2c5ca888163_27 : Cases norm_b2c5ca888163_27 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_b2c5ca888163_28 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_b2c5ca888163_28 : Cases norm_b2c5ca888163_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　城市绿化行政主管部门应当做好绿化植物有害生物防治工作，建立疫情监测预报网络平台，编制灾害应急预案，健全预警预防控制体系。 -/
def norm_b2c5ca888163_33 : Norm := ⟨"城市绿化行政主管部门", "做好绿化植物有害生物防治工作，建立疫情监测预报网络平台，编制灾害应急预案，健全预警预防控制体系", .require⟩
theorem cases_b2c5ca888163_33 : Cases norm_b2c5ca888163_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市绿化行政主管部门应当组织开展城市绿地普查，建立城市绿地数字化管理系统，对城市绿地实行动态管理。 -/
def norm_b2c5ca888163_34 : Norm := ⟨"城市绿化行政主管部门", "组织开展城市绿地普查，建立城市绿地数字化管理系统，对城市绿地实行动态管理", .require⟩
theorem cases_b2c5ca888163_34 : Cases norm_b2c5ca888163_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市绿化行政主管部门应当加强与综合行政执法、公安、自然资源和规划、住房城乡建设、林业等部门的工作协调,建立日常巡查、信息共享、案情通报、案件移送等制度,依法查处城市绿化违法行为。 -/
def norm_b2c5ca888163_35 : Norm := ⟨"城市绿化行政主管部门", "加强与综合行政执法、公安、自然资源和规划、住房城乡建设、林业等部门的工作协调,建立日常巡查、信息共享、案情通报、案件移送等制度,依法查处城市绿化违法行为", .require⟩
theorem cases_b2c5ca888163_35 : Cases norm_b2c5ca888163_35 .aligned .opposed := obligation _ _

/- 《泰安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023f854047d3b
-/
/- 原文节选　第四条　各级人民政府应当对本行政区域的大气环境质量负责。 -/
def norm_0e8a7e200f7a_4 : Norm := ⟨"各级人民政府", "对本行政区域的大气环境质量负责", .require⟩
theorem cases_0e8a7e200f7a_4 : Cases norm_0e8a7e200f7a_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当编制规划，采取有效措施，控制或者逐步削减大气污染物的排放量，使大气环境质量达到规定标准并逐步改善。 -/
def norm_0e8a7e200f7a_7 : Norm := ⟨"市人民政府", "编制规划，采取有效措施，控制或者逐步削减大气污染物的排放量，使大气环境质量达到规定标准并逐步改善", .require⟩
theorem cases_0e8a7e200f7a_7 : Cases norm_0e8a7e200f7a_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府生态环境主管部门应当加强大气污染防治监测、预警能力建设，组织建设与管理大气环境质量和大气污染源监测网络，协调有关部门做好监测站点选址，按照有关监测技术规范要求设置监测站点，开展大气环境质量和大气污染源监测。 -/
def norm_0e8a7e200f7a_9 : Norm := ⟨"市人民政府生态环境主管部门", "加强大气污染防治监测、预警能力建设，组织建设与管理大气环境质量和大气污染源监测网络，协调有关部门做好监测站点选址，按照有关监测技术规范要求设置监测站点，开展大气环境质量和大气污染源监测", .require⟩
theorem cases_0e8a7e200f7a_9 : Cases norm_0e8a7e200f7a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当加强与人民法院、人民检察院、公安机关的配合，健全大气污染案件行政执法和刑事司法衔接机制。 -/
def norm_0e8a7e200f7a_11 : Norm := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "加强与人民法院、人民检察院、公安机关的配合，健全大气污染案件行政执法和刑事司法衔接机制", .require⟩
theorem cases_0e8a7e200f7a_11 : Cases norm_0e8a7e200f7a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大高污染燃料禁燃区范围。 -/
def norm_0e8a7e200f7a_14 : Norm := ⟨"市人民政府", "划定并公布高污染燃料禁燃区，并根据大气环境质量改善要求，逐步扩大高污染燃料禁燃区范围", .require⟩
theorem cases_0e8a7e200f7a_14 : Cases norm_0e8a7e200f7a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当加强散煤管理，推广使用清洁煤炭和节能环保型炉灶，并制定奖励或者补贴政策，鼓励使用煤改电、煤改气等清洁取暖方式。 -/
def norm_0e8a7e200f7a_15 : Norm := ⟨"市人民政府", "加强散煤管理，推广使用清洁煤炭和节能环保型炉灶，并制定奖励或者补贴政策，鼓励使用煤改电、煤改气等清洁取暖方式", .require⟩
theorem cases_0e8a7e200f7a_15 : Cases norm_0e8a7e200f7a_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　农业生产经营者应当科学合理施用农药、肥料、除草剂等农业投入品，减少农业生产活动产生的大气污染物，防止农业面源污染。 -/
def norm_0e8a7e200f7a_29 : Norm := ⟨"农业生产经营者", "科学合理施用农药、肥料、除草剂等农业投入品，减少农业生产活动产生的大气污染物，防止农业面源污染", .require⟩
theorem cases_0e8a7e200f7a_29 : Cases norm_0e8a7e200f7a_29 .aligned .opposed := obligation _ _

/- 《泰安市大汶口文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131dc8431df8
-/
/- 原文节选　第八条　国有文物收藏单位应当做好大汶口文化流散文物的调查、征集工作。 -/
def norm_99aad82d84eb_8 : Norm := ⟨"国有文物收藏单位", "做好大汶口文化流散文物的调查、征集工作", .require⟩
theorem cases_99aad82d84eb_8 : Cases norm_99aad82d84eb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当建立大汶口文化遗址名录制度。 -/
def norm_99aad82d84eb_11 : Norm := ⟨"市人民政府", "建立大汶口文化遗址名录制度", .require⟩
theorem cases_99aad82d84eb_11 : Cases norm_99aad82d84eb_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　文物行政部门应当根据大汶口文化遗址的保护等级制定应急预案并定期组织演练。 -/
def norm_99aad82d84eb_22 : Norm := ⟨"文物行政部门", "根据大汶口文化遗址的保护等级制定应急预案并定期组织演练", .require⟩
theorem cases_99aad82d84eb_22 : Cases norm_99aad82d84eb_22 .aligned .opposed := obligation _ _

/- 《泰安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ff67fd5f91
-/
/- 原文节选　第十八条　住房城乡建设主管部门应当会同文化和旅游主管部门挖掘和保护与大运河文化相关的历史文化名城名镇名村、历史文化街区、传统村落、历史建筑、传统民居等，维护历史传统风貌。 -/
def norm_ac8b46ac042b_18 : Norm := ⟨"住房城乡建设主管部门", "会同文化和旅游主管部门挖掘和保护与大运河文化相关的历史文化名城名镇名村、历史文化街区、传统村落、历史建筑、传统民居等，维护历史传统风貌", .require⟩
theorem cases_ac8b46ac042b_18 : Cases norm_ac8b46ac042b_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　文化和旅游主管部门应当会同有关主管部门组织开展非物质文化遗产调查以及民间文学、传统戏剧、曲艺、传统技艺等大运河相关非物质文化遗产的发掘、研究及相关资料的收集和整理工作，并加强大运河相关非物质文化遗产代表性项目、代表性传承人的认定和动态管理工作。 -/
def norm_ac8b46ac042b_19 : Norm := ⟨"文化和旅游主管部门", "会同有关主管部门组织开展非物质文化遗产调查以及民间文学、传统戏剧、曲艺、传统技艺等大运河相关非物质文化遗产的发掘、研究及相关资料的收集和整理工作，并加强大运河相关非物质文化遗产代表性项目、代表性传承人的认定和动态管理工作", .require⟩
theorem cases_ac8b46ac042b_19 : Cases norm_ac8b46ac042b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化和旅游主管部门应当会同有关主管部门扶持和培养大运河相关非物质文化遗产代表性项目的代表性传承人和后继人才，支持代表性传承人开展整理、研究、展示、展演等活动。 -/
def norm_ac8b46ac042b_24 : Norm := ⟨"文化和旅游主管部门", "会同有关主管部门扶持和培养大运河相关非物质文化遗产代表性项目的代表性传承人和后继人才，支持代表性传承人开展整理、研究、展示、展演等活动", .require⟩
theorem cases_ac8b46ac042b_24 : Cases norm_ac8b46ac042b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　文化和旅游主管部门应当会同大数据等有关主管部门加强大运河文化遗产数字化建设，丰富数字化应用场景，推动大运河文化遗产资源数据共享和利用。 -/
def norm_ac8b46ac042b_27 : Norm := ⟨"文化和旅游主管部门", "会同大数据等有关主管部门加强大运河文化遗产数字化建设，丰富数字化应用场景，推动大运河文化遗产资源数据共享和利用", .require⟩
theorem cases_ac8b46ac042b_27 : Cases norm_ac8b46ac042b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　文化和旅游主管部门应当会同有关主管部门加强大运河文化遗产监测工作，开展日常监测、定期监测，完善监测档案，有效监测大运河文化遗产保护情况。 -/
def norm_ac8b46ac042b_29 : Norm := ⟨"文化和旅游主管部门", "会同有关主管部门加强大运河文化遗产监测工作，开展日常监测、定期监测，完善监测档案，有效监测大运河文化遗产保护情况", .require⟩
theorem cases_ac8b46ac042b_29 : Cases norm_ac8b46ac042b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　文化和旅游主管部门应当会同有关主管部门编制大运河文化遗产保护应急预案，报同级人民政府批准后实施。 -/
def norm_ac8b46ac042b_31 : Norm := ⟨"文化和旅游主管部门", "会同有关主管部门编制大运河文化遗产保护应急预案，报同级人民政府批准后实施", .require⟩
theorem cases_ac8b46ac042b_31 : Cases norm_ac8b46ac042b_31 .aligned .opposed := obligation _ _

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
-/
/- 原文节选　第十八条　各级人民政府应当完善落实优惠扶持措施，支持农村集体经济组织、村民委员会、社会力量建设农村幸福院、老年助餐点等养老服务设施，因地制宜为农村老年人提供互助养老、日间照料、托养居住、配餐送餐等多样化养老服务。 -/
def norm_640fdb30557a_18 : Norm := ⟨"各级人民政府", "完善落实优惠扶持措施，支持农村集体经济组织、村民委员会、社会力量建设农村幸福院、老年助餐点等养老服务设施，因地制宜为农村老年人提供互助养老、日间照料、托养居住、配餐送餐等多样化养老服务", .require⟩
theorem cases_640fdb30557a_18 : Cases norm_640fdb30557a_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当统筹利用办公用房、公园、广场、文体场馆等资源，设置适宜老年人的教育、文化、娱乐、健身、交流场所，搭建老年文体活动平台，组织开展适合老年人的群众性文体活动，丰富老年人精神文化生活。 -/
def norm_640fdb30557a_30 : Norm := ⟨"各级人民政府", "统筹利用办公用房、公园、广场、文体场馆等资源，设置适宜老年人的教育、文化、娱乐、健身、交流场所，搭建老年文体活动平台，组织开展适合老年人的群众性文体活动，丰富老年人精神文化生活", .require⟩
theorem cases_640fdb30557a_30 : Cases norm_640fdb30557a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老服务组织应当按照规定标准提供养老服务，在服务场所的显著位置公示服务项目、服务内容、收费标准、投诉渠道等信息。 -/
def norm_640fdb30557a_34 : Norm := ⟨"养老服务组织", "按照规定标准提供养老服务，在服务场所的显著位置公示服务项目、服务内容、收费标准、投诉渠道等信息", .require⟩
theorem cases_640fdb30557a_34 : Cases norm_640fdb30557a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当建立全市统一、分级管理的智慧养老管理平台，推进养老服务数据互联互通，实现跨部门、跨区域的协同合作和信息共享。 -/
def norm_640fdb30557a_39 : Norm := ⟨"市人民政府", "建立全市统一、分级管理的智慧养老管理平台，推进养老服务数据互联互通，实现跨部门、跨区域的协同合作和信息共享", .require⟩
theorem cases_640fdb30557a_39 : Cases norm_640fdb30557a_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　养老服务行业组织应当加强行业自律和诚信建设，健全完善行业服务标准，推动养老服务标准化、规范化。 -/
def norm_640fdb30557a_41 : Norm := ⟨"养老服务行业组织", "加强行业自律和诚信建设，健全完善行业服务标准，推动养老服务标准化、规范化", .require⟩
theorem cases_640fdb30557a_41 : Cases norm_640fdb30557a_41 .aligned .opposed := obligation _ _

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
-/
/- 原文节选　第十九条　志愿服务组织应当通过全国志愿服务信息系统或者其他适当的方式，向社会公布其服务内容和联系方式等有关信息。 -/
def norm_bac16612ad55_19 : Norm := ⟨"志愿服务组织", "通过全国志愿服务信息系统或者其他适当的方式，向社会公布其服务内容和联系方式等有关信息", .require⟩
theorem cases_bac16612ad55_19 : Cases norm_bac16612ad55_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　志愿服务组织应当依法筹集、使用、管理志愿服务经费，并接受有关部门和捐赠者、资助者、志愿者以及社会的监督。 -/
def norm_bac16612ad55_22 : Norm := ⟨"志愿服务组织", "依法筹集、使用、管理志愿服务经费，并接受有关部门和捐赠者、资助者、志愿者以及社会的监督", .require⟩
theorem cases_bac16612ad55_22 : Cases norm_bac16612ad55_22 .aligned .opposed := obligation _ _

/- 《泰安市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170373bc5054fa9
-/
/- 原文节选　第八条　城市管理行政主管部门应当组织有关部门根据专项规划分别编制设置户外广告设施和招牌的区域性实施方案（以下简称实施方案）和技术规范，作为设置人设置户外广告设施和招牌的标准，并向社会公布，便于公众查询。 -/
def norm_95b86cd61084_8 : Norm := ⟨"城市管理行政主管部门", "组织有关部门根据专项规划分别编制设置户外广告设施和招牌的区域性实施方案（以下简称实施方案）和技术规范，作为设置人设置户外广告设施和招牌的标准，并向社会公布，便于公众查询", .require⟩
theorem cases_95b86cd61084_8 : Cases norm_95b86cd61084_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理行政主管部门或综合行政执法部门应当依法加强对户外广告设施和招牌的监督检查，建立行政执法公示、执法全过程记录、执法巡查和安全检查制度，及时查处户外广告设施和招牌设置违法行为。 -/
def norm_95b86cd61084_26 : Norm := ⟨"城市管理行政主管部门或综合行政执法部门", "依法加强对户外广告设施和招牌的监督检查，建立行政执法公示、执法全过程记录、执法巡查和安全检查制度，及时查处户外广告设施和招牌设置违法行为", .require⟩
theorem cases_95b86cd61084_26 : Cases norm_95b86cd61084_26 .aligned .opposed := obligation _ _

/- 《泰安市新型工业化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189fc9ece214331
-/
/- 原文节选　第十一条　市人民政府应当统筹产业集群区域布局，建立产业集群梯次培育体系，重点发展高端装备制造、新材料、现代食品、高端化工等支柱产业，推动新能源、医药以及医疗器械、出版印刷、纺织服装等优势产业，培育数字经济等未来产业。 -/
def norm_54774c10cd03_11 : Norm := ⟨"市人民政府", "统筹产业集群区域布局，建立产业集群梯次培育体系，重点发展高端装备制造、新材料、现代食品、高端化工等支柱产业，推动新能源、医药以及医疗器械、出版印刷、纺织服装等优势产业，培育数字经济等未来产业", .require⟩
theorem cases_54774c10cd03_11 : Cases norm_54774c10cd03_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当建立健全产业政策导向引领和激励带动机制，建立全市统一的企业普惠政策平台，收集汇总各类普惠政策、靶向政策，制定需求清单、兑现清单等，加强政策落实，为企业发展提供精准政策支持。 -/
def norm_54774c10cd03_22 : Norm := ⟨"市人民政府", "建立健全产业政策导向引领和激励带动机制，建立全市统一的企业普惠政策平台，收集汇总各类普惠政策、靶向政策，制定需求清单、兑现清单等，加强政策落实，为企业发展提供精准政策支持", .require⟩
theorem cases_54774c10cd03_22 : Cases norm_54774c10cd03_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　生态环境部门应当采取措施推动新型工业化项目环境影响评价审批以及排污许可办理工作，保障重大招商引资项目和新型工业化项目落地。 -/
def norm_54774c10cd03_31 : Norm := ⟨"生态环境部门", "采取措施推动新型工业化项目环境影响评价审批以及排污许可办理工作，保障重大招商引资项目和新型工业化项目落地", .require⟩
theorem cases_54774c10cd03_31 : Cases norm_54774c10cd03_31 .aligned .opposed := obligation _ _

/- 《泰安市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafaecc523120
-/
/- 原文节选　第十条　各级防汛指挥机构应当编制本行政区域的防汛应急预案，将暴雨预警信号纳入应急响应启动条件，报上一级防汛指挥机构备案。 -/
def norm_64e73dee8304_10 : Norm := ⟨"各级防汛指挥机构", "编制本行政区域的防汛应急预案，将暴雨预警信号纳入应急响应启动条件，报上一级防汛指挥机构备案", .require⟩
theorem cases_64e73dee8304_10 : Cases norm_64e73dee8304_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　农业农村部门应当加强对种植业、畜牧业、渔业等行业的指导，督促相关行业完善排灌设施，加固生产设施，提高农业生产的暴雨灾害防御能力。 -/
def norm_64e73dee8304_32 : Norm := ⟨"农业农村部门", "加强对种植业、畜牧业、渔业等行业的指导，督促相关行业完善排灌设施，加固生产设施，提高农业生产的暴雨灾害防御能力", .require⟩
theorem cases_64e73dee8304_32 : Cases norm_64e73dee8304_32 .aligned .opposed := obligation _ _

/- 《泰安市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a121f0267391
-/
/- 原文节选　第十五条　市人民政府水行政主管部门应当会同发展改革、工业和信息化、生态环境、住房城乡建设、交通运输、农业农村、能源、气象等有关部门，建立大汶河流域重要水工程联合调度机制，实施统一调度，发挥水工程的水资源优化配置、水旱灾害防御、水生态保护等功能，提升水资源综合效益。 -/
def norm_f8bb4b746ed3_15 : Norm := ⟨"市人民政府水行政主管部门", "会同发展改革、工业和信息化、生态环境、住房城乡建设、交通运输、农业农村、能源、气象等有关部门，建立大汶河流域重要水工程联合调度机制，实施统一调度，发挥水工程的水资源优化配置、水旱灾害防御、水生态保护等功能，提升水资源综合效益", .require⟩
theorem cases_f8bb4b746ed3_15 : Cases norm_f8bb4b746ed3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府水行政主管部门应当依据省调度方案制定大汶河等重要河湖水资源调度方案，并根据调度方案、年度预测来水量、用水需求和水工程蓄水情况、生态流量管控指标等，制定年度水量分配方案和调度计划。 -/
def norm_f8bb4b746ed3_16 : Norm := ⟨"市人民政府水行政主管部门", "依据省调度方案制定大汶河等重要河湖水资源调度方案，并根据调度方案、年度预测来水量、用水需求和水工程蓄水情况、生态流量管控指标等，制定年度水量分配方案和调度计划", .require⟩
theorem cases_f8bb4b746ed3_16 : Cases norm_f8bb4b746ed3_16 .aligned .opposed := obligation _ _

/- 《泰安市汶阳田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b357ce4c90c8b
-/
/- 原文节选　第十条　市人民政府应当统筹建立汶阳田资源数据库和汶阳田状况预警机制，健全汶阳田耕地质量和种植用途监测网络，完善质量调查评价制度，组织县（市、区）人民政府对汶阳田数量、质量、分布、保护和利用状况等情况每五年开展一次调查。 -/
def norm_cc68abffa4dd_10 : Norm := ⟨"市人民政府", "统筹建立汶阳田资源数据库和汶阳田状况预警机制，健全汶阳田耕地质量和种植用途监测网络，完善质量调查评价制度，组织县（市、区）人民政府对汶阳田数量、质量、分布、保护和利用状况等情况每五年开展一次调查", .require⟩
theorem cases_cc68abffa4dd_10 : Cases norm_cc68abffa4dd_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农业生产经营者应当按照国家有关强制性标准，科学合理使用肥料、农药、除草剂、农用薄膜等农业投入品。 -/
def norm_cc68abffa4dd_15 : Norm := ⟨"农业生产经营者", "按照国家有关强制性标准，科学合理使用肥料、农药、除草剂、农用薄膜等农业投入品", .require⟩
theorem cases_cc68abffa4dd_15 : Cases norm_cc68abffa4dd_15 .aligned .opposed := obligation _ _

/- 《泰安市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fff7b8312ee
-/
/- 原文节选　第六条　各级人民政府应当将烟花爆竹燃放管理活动经费列入本级财政预算。 -/
def norm_c8210db2d647_6 : Norm := ⟨"各级人民政府", "将烟花爆竹燃放管理活动经费列入本级财政预算", .require⟩
theorem cases_c8210db2d647_6 : Cases norm_c8210db2d647_6 .aligned .opposed := obligation _ _

/- 《泰安市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6293a8d10a38
-/
/- 原文节选　第九条　城市管理部门应当对开展无偿献血活动占用公共场所和无偿献血公益户外广告设置予以协助、支持，提供必要的条件和便利。 -/
def norm_9d554cd35a04_9 : Norm := ⟨"城市管理部门", "对开展无偿献血活动占用公共场所和无偿献血公益户外广告设置予以协助、支持，提供必要的条件和便利", .require⟩
theorem cases_9d554cd35a04_9 : Cases norm_9d554cd35a04_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　卫生健康部门应当加强血液信息化建设，实现区域内血站、医疗机构、献血者信息资料联网互通。 -/
def norm_9d554cd35a04_26 : Norm := ⟨"卫生健康部门", "加强血液信息化建设，实现区域内血站、医疗机构、献血者信息资料联网互通", .require⟩
theorem cases_9d554cd35a04_26 : Cases norm_9d554cd35a04_26 .aligned .opposed := obligation _ _

/- 《泰山风景名胜区生态保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161db626a930cad
-/
/- 原文节选　第六条　市人民政府应当将泰山景区生态保护纳入国民经济和社会发展规划，所需经费纳入财政预算。 -/
def norm_5d28ef99fd9b_6 : Norm := ⟨"市人民政府", "将泰山景区生态保护纳入国民经济和社会发展规划，所需经费纳入财政预算", .require⟩
theorem cases_5d28ef99fd9b_6 : Cases norm_5d28ef99fd9b_6 .aligned .opposed := obligation _ _

end LocalLaw.Duty
