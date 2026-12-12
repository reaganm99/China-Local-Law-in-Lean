import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
-/
/- 原文节选　第六条　县级以上人民政府应当根据需要，设立应急指挥部，负责组织、协调、指挥突发事件应对工作。 -/
def norm_3b529a425401_6 : Norm := ⟨"县级以上人民政府", "根据需要，设立应急指挥部，负责组织、协调、指挥突发事件应对工作", .require⟩
theorem cases_3b529a425401_6 : Cases norm_3b529a425401_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府及相关部门应当对公众进行突发事件应对知识的宣传、教育，并定期组织应急演练，提高公众应对突发事件的意识和能力。 -/
def norm_3b529a425401_9 : Norm := ⟨"各级人民政府及相关部门", "对公众进行突发事件应对知识的宣传、教育，并定期组织应急演练，提高公众应对突发事件的意识和能力", .require⟩
theorem cases_3b529a425401_9 : Cases norm_3b529a425401_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府及其相关部门应当对在突发事件应对工作中做出贡献的单位和个人给予表彰和奖励;对在突发事件应对工作中伤亡的人员，按照有关规定给予抚恤。 -/
def norm_3b529a425401_10 : Norm := ⟨"县级以上人民政府及其相关部门", "对在突发事件应对工作中做出贡献的单位和个人给予表彰和奖励;对在突发事件应对工作中伤亡的人员，按照有关规定给予抚恤", .require⟩
theorem cases_3b529a425401_10 : Cases norm_3b529a425401_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当制定突发事件总体应急预案，组织制定专项应急预案。 -/
def norm_3b529a425401_11 : Norm := ⟨"各级人民政府", "制定突发事件总体应急预案，组织制定专项应急预案", .require⟩
theorem cases_3b529a425401_11 : Cases norm_3b529a425401_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当建立危险源、危险区域的数据信息库和管理制度，采取安全防范措施，实行分类分级管理。 -/
def norm_3b529a425401_15 : Norm := ⟨"县级以上人民政府", "建立危险源、危险区域的数据信息库和管理制度，采取安全防范措施，实行分类分级管理", .require⟩
theorem cases_3b529a425401_15 : Cases norm_3b529a425401_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当根据处置突发公共卫生事件的需要，建立或者指定诊疗、隔离场所。 -/
def norm_3b529a425401_18 : Norm := ⟨"县级以上人民政府", "根据处置突发公共卫生事件的需要，建立或者指定诊疗、隔离场所", .require⟩
theorem cases_3b529a425401_18 : Cases norm_3b529a425401_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府及有关部门和单位应当按照《中华人民共和国突发事件应对法》第二十六条、第二十七条的规定组建应急救援队伍，配备相应的应急救援装备，并为专业应急救援人员购买人身意外伤害保险，减少应急救援人员的人身风险。 -/
def norm_3b529a425401_21 : Norm := ⟨"县级以上人民政府及有关部门和单位", "按照《中华人民共和国突发事件应对法》第二十六条、第二十七条的规定组建应急救援队伍，配备相应的应急救援装备，并为专业应急救援人员购买人身意外伤害保险，减少应急救援人员的人身风险", .require⟩
theorem cases_3b529a425401_21 : Cases norm_3b529a425401_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上卫生行政主管部门应当组织建立心理危机干预的专兼职队伍，明确突发事件心理危机干预职责，并组织开展相关业务培训。 -/
def norm_3b529a425401_22 : Norm := ⟨"县级以上卫生行政主管部门", "组织建立心理危机干预的专兼职队伍，明确突发事件心理危机干预职责，并组织开展相关业务培训", .require⟩
theorem cases_3b529a425401_22 : Cases norm_3b529a425401_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当建立健全应急物资储备保障制度，完善重要应急物资的监管、生产、储备、调拨和紧急配送体系，统筹各类应急物资日常准备和应急状态时的生产、调配、供应，并建立省内跨区域的应急物资调剂供应渠道。 -/
def norm_3b529a425401_23 : Norm := ⟨"县级以上人民政府", "建立健全应急物资储备保障制度，完善重要应急物资的监管、生产、储备、调拨和紧急配送体系，统筹各类应急物资日常准备和应急状态时的生产、调配、供应，并建立省内跨区域的应急物资调剂供应渠道", .require⟩
theorem cases_3b529a425401_23 : Cases norm_3b529a425401_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　通信管理部门应当组织、协调电信运营企业做好应急通信保障工作。 -/
def norm_3b529a425401_26 : Norm := ⟨"通信管理部门", "组织、协调电信运营企业做好应急通信保障工作", .require⟩
theorem cases_3b529a425401_26 : Cases norm_3b529a425401_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当建立健全与当地同级军事机关，驻当地中国人民解放军、中国人民武装警察部队，国家、省驻当地有关单位和周边行政区域的应急联动机制，建立信息会商制度，提高应急快速反应能力。 -/
def norm_3b529a425401_28 : Norm := ⟨"县级以上人民政府", "建立健全与当地同级军事机关，驻当地中国人民解放军、中国人民武装警察部队，国家、省驻当地有关单位和周边行政区域的应急联动机制，建立信息会商制度，提高应急快速反应能力", .require⟩
theorem cases_3b529a425401_28 : Cases norm_3b529a425401_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当在本行政区域内建立预警信息发布平台，发布预警信息。 -/
def norm_3b529a425401_32 : Norm := ⟨"县级以上人民政府", "在本行政区域内建立预警信息发布平台，发布预警信息", .require⟩
theorem cases_3b529a425401_32 : Cases norm_3b529a425401_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当建立与通信、广播电视、报社、网站等单位的预警信息传输通道，完善气象、洪涝、干旱、地震、地质灾害等监测预警信息系统，加强偏远、高风险地区的监测预警信息发布设施建设。 -/
def norm_3b529a425401_33 : Norm := ⟨"县级以上人民政府及其有关部门", "建立与通信、广播电视、报社、网站等单位的预警信息传输通道，完善气象、洪涝、干旱、地震、地质灾害等监测预警信息系统，加强偏远、高风险地区的监测预警信息发布设施建设", .require⟩
theorem cases_3b529a425401_33 : Cases norm_3b529a425401_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　省人民政府应当建立和完善全省应急交通运输综合协调机制。 -/
def norm_3b529a425401_37 : Norm := ⟨"省人民政府", "建立和完善全省应急交通运输综合协调机制", .require⟩
theorem cases_3b529a425401_37 : Cases norm_3b529a425401_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当组织对突发事件的起因、性质、过程、影响范围、造成的损失和应急处置等情况进行调查评估，并向上一级人民政府报告。 -/
def norm_3b529a425401_40 : Norm := ⟨"县级以上人民政府", "组织对突发事件的起因、性质、过程、影响范围、造成的损失和应急处置等情况进行调查评估，并向上一级人民政府报告", .require⟩
theorem cases_3b529a425401_40 : Cases norm_3b529a425401_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当加强对恢复与重建工作的领导，按照短期恢复与长远发展并重的原则，科学制定并实施恢复与重建规划。 -/
def norm_3b529a425401_41 : Norm := ⟨"县级以上人民政府", "加强对恢复与重建工作的领导，按照短期恢复与长远发展并重的原则，科学制定并实施恢复与重建规划", .require⟩
theorem cases_3b529a425401_41 : Cases norm_3b529a425401_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当督促保险监督管理机构和保险机构及时做好有关突发事件的保险理赔工作。 -/
def norm_3b529a425401_44 : Norm := ⟨"县级以上人民政府", "督促保险监督管理机构和保险机构及时做好有关突发事件的保险理赔工作", .require⟩
theorem cases_3b529a425401_44 : Cases norm_3b529a425401_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府及其相关部门应当建立突发事件应对档案管理制度，对应对工作的原始记录等有关资料进行收集、整理、存档，并建立突发事件应对案例库。 -/
def norm_3b529a425401_45 : Norm := ⟨"县级以上人民政府及其相关部门", "建立突发事件应对档案管理制度，对应对工作的原始记录等有关资料进行收集、整理、存档，并建立突发事件应对案例库", .require⟩
theorem cases_3b529a425401_45 : Cases norm_3b529a425401_45 .aligned .opposed := obligation _ _

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
-/
/- 原文节选　第四条　县级以上人民政府应当加强一枚印章管审批工作的组织领导，建立健全联席会议制度，定期召开联席会议，协调、解决工作中的重大问题。 -/
def norm_674456536423_4 : Norm := ⟨"县级以上人民政府", "加强一枚印章管审批工作的组织领导，建立健全联席会议制度，定期召开联席会议，协调、解决工作中的重大问题", .require⟩
theorem cases_674456536423_4 : Cases norm_674456536423_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　集中审批部门应当与监督管理部门签订行政审批监管衔接备忘录，确定集中审批部门和监督管理部门的职责边界。 -/
def norm_674456536423_7 : Norm := ⟨"集中审批部门", "与监督管理部门签订行政审批监管衔接备忘录，确定集中审批部门和监督管理部门的职责边界", .require⟩
theorem cases_674456536423_7 : Cases norm_674456536423_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　集中审批部门应当根据审批事项特点，通过减少环节、整合材料、缩短期限等，优化审批流程。 -/
def norm_674456536423_10 : Norm := ⟨"集中审批部门", "根据审批事项特点，通过减少环节、整合材料、缩短期限等，优化审批流程", .require⟩
theorem cases_674456536423_10 : Cases norm_674456536423_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　集中审批部门应当建立专家评审制度，设立行政审批专家库。 -/
def norm_674456536423_15 : Norm := ⟨"集中审批部门", "建立专家评审制度，设立行政审批专家库", .require⟩
theorem cases_674456536423_15 : Cases norm_674456536423_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　监督管理部门应当建立行政执法、行业自律、舆论监督、群众参与相结合的行政审批监督管理机制，落实监督管理责任，厘清监督管理事权，明确监督管理对象和范围。 -/
def norm_674456536423_24 : Norm := ⟨"监督管理部门", "建立行政执法、行业自律、舆论监督、群众参与相结合的行政审批监督管理机制，落实监督管理责任，厘清监督管理事权，明确监督管理对象和范围", .require⟩
theorem cases_674456536423_24 : Cases norm_674456536423_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　集中审批部门应当建立健全审批服务满意度测评、定期回访等社会评价机制。 -/
def norm_674456536423_26 : Norm := ⟨"集中审批部门", "建立健全审批服务满意度测评、定期回访等社会评价机制", .require⟩
theorem cases_674456536423_26 : Cases norm_674456536423_26 .aligned .opposed := obligation _ _

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
-/
/- 原文节选　第九条　引黄工程管理单位应当设置工程管理范围和工程保护范围的标志及其他专用标志，并按照规定检查、维护各类标志物。 -/
def norm_8e94426cd2ad_9 : Norm := ⟨"引黄工程管理单位", "设置工程管理范围和工程保护范围的标志及其他专用标志，并按照规定检查、维护各类标志物", .require⟩
theorem cases_8e94426cd2ad_9 : Cases norm_8e94426cd2ad_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　引黄工程沿线各级人民政府应当采取有效措施，保护植被，植树种草，涵养水源，防治水土流失和水体污染，改善生态环境。 -/
def norm_8e94426cd2ad_14 : Norm := ⟨"引黄工程沿线各级人民政府", "采取有效措施，保护植被，植树种草，涵养水源，防治水土流失和水体污染，改善生态环境", .require⟩
theorem cases_8e94426cd2ad_14 : Cases norm_8e94426cd2ad_14 .aligned .opposed := obligation _ _

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
-/
/- 原文节选　第三条　常务委员会应当根据年度工作计划，对人大街道工委的工作作出统筹安排，定期研究解决人大街道工委工作方面的重要问题。 -/
def norm_0a8363e350aa_3 : Norm := ⟨"常务委员会", "根据年度工作计划，对人大街道工委的工作作出统筹安排，定期研究解决人大街道工委工作方面的重要问题", .require⟩
theorem cases_0a8363e350aa_3 : Cases norm_0a8363e350aa_3 .aligned .opposed := obligation _ _

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
-/
/- 原文节选　第二条　县级以上人民政府应当加强专利工作的领导，将其纳入国民经济和社会发展规划，建立专利工作协调机制和考核制度，制定和实施专利发展战略，将专利有关信息纳入统计指标。 -/
def norm_917fbf72c0e2_2 : Norm := ⟨"县级以上人民政府", "加强专利工作的领导，将其纳入国民经济和社会发展规划，建立专利工作协调机制和考核制度，制定和实施专利发展战略，将专利有关信息纳入统计指标", .require⟩
theorem cases_917fbf72c0e2_2 : Cases norm_917fbf72c0e2_2 .aligned .opposed := obligation _ _

/- 原文节选　第四条　省人民政府应当设立专利奖，对在技术创新与专利实施中为经济社会发展做出突出贡献的专利项目给予奖励。 -/
def norm_917fbf72c0e2_4 : Norm := ⟨"省人民政府", "设立专利奖，对在技术创新与专利实施中为经济社会发展做出突出贡献的专利项目给予奖励", .require⟩
theorem cases_917fbf72c0e2_4 : Cases norm_917fbf72c0e2_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府及其有关部门应当加强专利知识的宣传、培训和普及，把专利相关法律、法规的宣传教育纳入法制宣传教育计划。 -/
def norm_917fbf72c0e2_5 : Norm := ⟨"县级以上人民政府及其有关部门", "加强专利知识的宣传、培训和普及，把专利相关法律、法规的宣传教育纳入法制宣传教育计划", .require⟩
theorem cases_917fbf72c0e2_5 : Cases norm_917fbf72c0e2_5 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当建立以专利为主要内容的知识产权评议制度，防范重大经济、科技活动中的专利风险。 -/
def norm_917fbf72c0e2_15 : Norm := ⟨"县级以上人民政府", "建立以专利为主要内容的知识产权评议制度，防范重大经济、科技活动中的专利风险", .require⟩
theorem cases_917fbf72c0e2_15 : Cases norm_917fbf72c0e2_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　专利行政主管部门及其他有关部门应当建立专利信息数据库、专利信息服务平台，促进专利信息的共享、开发和利用。 -/
def norm_917fbf72c0e2_21 : Norm := ⟨"专利行政主管部门及其他有关部门", "建立专利信息数据库、专利信息服务平台，促进专利信息的共享、开发和利用", .require⟩
theorem cases_917fbf72c0e2_21 : Cases norm_917fbf72c0e2_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府有关部门应当开展专利预警工作，针对重点行业、重点企业和重点技术领域的国内外专利状况、发展趋势、竞争态势等信息进行收集、分析、发布、反馈。 -/
def norm_917fbf72c0e2_22 : Norm := ⟨"县级以上人民政府有关部门", "开展专利预警工作，针对重点行业、重点企业和重点技术领域的国内外专利状况、发展趋势、竞争态势等信息进行收集、分析、发布、反馈", .require⟩
theorem cases_917fbf72c0e2_22 : Cases norm_917fbf72c0e2_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府专利行政主管部门应当建立假冒专利以及故意实施专利侵权行为档案，纳入本省社会信用体系，向社会公告。 -/
def norm_917fbf72c0e2_24 : Norm := ⟨"省人民政府专利行政主管部门", "建立假冒专利以及故意实施专利侵权行为档案，纳入本省社会信用体系，向社会公告", .require⟩
theorem cases_917fbf72c0e2_24 : Cases norm_917fbf72c0e2_24 .aligned .opposed := obligation _ _

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
-/
/- 原文节选　第四十六条　代表应当与原选区选民和人民群众保持密切联系，分工联系选民，通过各种形式听取和反映他们的意见和要求，充分发挥在发展全过程人民民主中的作用。 -/
def norm_adb3eff7335a_46 : Norm := ⟨"代表", "与原选区选民和人民群众保持密切联系，分工联系选民，通过各种形式听取和反映他们的意见和要求，充分发挥在发展全过程人民民主中的作用", .require⟩
theorem cases_adb3eff7335a_46 : Cases norm_adb3eff7335a_46 .aligned .opposed := obligation _ _

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
-/
/- 原文节选　第四条　省人民政府应当加强五台山文化景观保护工作的组织领导，研究解决相关重大问题。 -/
def norm_92055c2e7f47_4 : Norm := ⟨"省人民政府", "加强五台山文化景观保护工作的组织领导，研究解决相关重大问题", .require⟩
theorem cases_92055c2e7f47_4 : Cases norm_92055c2e7f47_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府应当组织编制五台山文化景观保护规划，按照有关规定报国家文物主管部门审定后公布，并组织实施。 -/
def norm_92055c2e7f47_10 : Norm := ⟨"省人民政府", "组织编制五台山文化景观保护规划，按照有关规定报国家文物主管部门审定后公布，并组织实施", .require⟩
theorem cases_92055c2e7f47_10 : Cases norm_92055c2e7f47_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文物建筑的管理使用单位应当落实消防安全责任制，加强消防安全培训和教育，制定灭火和应急疏散预案，定期组织灭火演练，预防和减少火灾危害。 -/
def norm_92055c2e7f47_18 : Norm := ⟨"文物建筑的管理使用单位", "落实消防安全责任制，加强消防安全培训和教育，制定灭火和应急疏散预案，定期组织灭火演练，预防和减少火灾危害", .require⟩
theorem cases_92055c2e7f47_18 : Cases norm_92055c2e7f47_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　五台山文化景观保护范围内的单位和个人应当爱护五台山文化景观，保护自然生态环境。 -/
def norm_92055c2e7f47_32 : Norm := ⟨"五台山文化景观保护范围内的单位和个人", "爱护五台山文化景观，保护自然生态环境", .require⟩
theorem cases_92055c2e7f47_32 : Cases norm_92055c2e7f47_32 .aligned .opposed := obligation _ _

/- 《山西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997e797d3d4f8d
-/
/- 原文节选　第三条　县级以上人民政府应当将人力资源市场建设纳入国民经济和社会发展规划，完善统一开放、竞争有序的人力资源市场体系，建立健全促进人力资源市场健康发展的工作机制，协调解决本行政区域内人力资源市场工作中的重大问题，所需经费列入本级财政预算。 -/
def norm_39fb2ca919f5_3 : Norm := ⟨"县级以上人民政府", "将人力资源市场建设纳入国民经济和社会发展规划，完善统一开放、竞争有序的人力资源市场体系，建立健全促进人力资源市场健康发展的工作机制，协调解决本行政区域内人力资源市场工作中的重大问题，所需经费列入本级财政预算", .require⟩
theorem cases_39fb2ca919f5_3 : Cases norm_39fb2ca919f5_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建设专业性、行业性人力资源市场和人力资源服务产业集聚区，支持高端人力资源服务业发展。 -/
def norm_39fb2ca919f5_6 : Norm := ⟨"县级以上人民政府", "建设专业性、行业性人力资源市场和人力资源服务产业集聚区，支持高端人力资源服务业发展", .require⟩
theorem cases_39fb2ca919f5_6 : Cases norm_39fb2ca919f5_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当加大人力资源市场建设投入，促进人力资源市场专业化、产业化和信息化。 -/
def norm_39fb2ca919f5_7 : Norm := ⟨"县级以上人民政府", "加大人力资源市场建设投入，促进人力资源市场专业化、产业化和信息化", .require⟩
theorem cases_39fb2ca919f5_7 : Cases norm_39fb2ca919f5_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当根据本地区实际，支持人力资源服务机构开展高层次人才、高技能人才、特色产业人才、急需紧缺人才的培育和引进等服务。 -/
def norm_39fb2ca919f5_9 : Norm := ⟨"县级以上人民政府", "根据本地区实际，支持人力资源服务机构开展高层次人才、高技能人才、特色产业人才、急需紧缺人才的培育和引进等服务", .require⟩
theorem cases_39fb2ca919f5_9 : Cases norm_39fb2ca919f5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府及其有关部门应当坚持市场化就业与政府促进就业相结合，组织人力资源服务机构开展专项招聘、技能培训和职业指导等就业支持服务，促进重点群体、就业困难群体就业。 -/
def norm_39fb2ca919f5_10 : Norm := ⟨"县级以上人民政府及其有关部门", "坚持市场化就业与政府促进就业相结合，组织人力资源服务机构开展专项招聘、技能培训和职业指导等就业支持服务，促进重点群体、就业困难群体就业", .require⟩
theorem cases_39fb2ca919f5_10 : Cases norm_39fb2ca919f5_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当引导资本、技术、人力资源等要素集聚，培育建设有特色、有活力、有效益的人力资源服务产业园，搭建项目合作、行业交流、业务对接平台，促进人力资源服务业集聚发展。 -/
def norm_39fb2ca919f5_11 : Norm := ⟨"县级以上人民政府", "引导资本、技术、人力资源等要素集聚，培育建设有特色、有活力、有效益的人力资源服务产业园，搭建项目合作、行业交流、业务对接平台，促进人力资源服务业集聚发展", .require⟩
theorem cases_39fb2ca919f5_11 : Cases norm_39fb2ca919f5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当将零工市场纳入公共就业服务体系建设，以线上线下相结合的方式，提供灵活就业岗位供求信息对接、职业指导、就业培训、权益维护指引等服务。 -/
def norm_39fb2ca919f5_12 : Norm := ⟨"县级以上人民政府", "将零工市场纳入公共就业服务体系建设，以线上线下相结合的方式，提供灵活就业岗位供求信息对接、职业指导、就业培训、权益维护指引等服务", .require⟩
theorem cases_39fb2ca919f5_12 : Cases norm_39fb2ca919f5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　省人民政府应当组织开展人力资源服务标准化建设，加强人力资源服务地方标准的制定、推广与应用，支持制定团体标准和企业标准，发挥标准在行业引导、服务规范、市场监管等方面的作用。 -/
def norm_39fb2ca919f5_13 : Norm := ⟨"省人民政府", "组织开展人力资源服务标准化建设，加强人力资源服务地方标准的制定、推广与应用，支持制定团体标准和企业标准，发挥标准在行业引导、服务规范、市场监管等方面的作用", .require⟩
theorem cases_39fb2ca919f5_13 : Cases norm_39fb2ca919f5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当培育人力资源服务区域特色品牌，支持建设自主品牌，支持参选服务业重点企业名录和高新技术企业名录。 -/
def norm_39fb2ca919f5_14 : Norm := ⟨"县级以上人民政府", "培育人力资源服务区域特色品牌，支持建设自主品牌，支持参选服务业重点企业名录和高新技术企业名录", .require⟩
theorem cases_39fb2ca919f5_14 : Cases norm_39fb2ca919f5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当开展区域人力资源服务合作与交流，搭建招才引智、交流展示和创新发展平台。 -/
def norm_39fb2ca919f5_15 : Norm := ⟨"县级以上人民政府", "开展区域人力资源服务合作与交流，搭建招才引智、交流展示和创新发展平台", .require⟩
theorem cases_39fb2ca919f5_15 : Cases norm_39fb2ca919f5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当建立和完善人力资源市场突发事件应急处理机制，保障突发事件情况下的市场调控和就业服务工作。 -/
def norm_39fb2ca919f5_16 : Norm := ⟨"县级以上人民政府", "建立和完善人力资源市场突发事件应急处理机制，保障突发事件情况下的市场调控和就业服务工作", .require⟩
theorem cases_39fb2ca919f5_16 : Cases norm_39fb2ca919f5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当按照国家有关规定建设公共人力资源服务机构，设置服务场地，配备服务设施和人员，统一名称标识。 -/
def norm_39fb2ca919f5_17 : Norm := ⟨"县级以上人民政府", "按照国家有关规定建设公共人力资源服务机构，设置服务场地，配备服务设施和人员，统一名称标识", .require⟩
theorem cases_39fb2ca919f5_17 : Cases norm_39fb2ca919f5_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府人力资源社会保障行政部门应当加强人力资源服务业人才队伍建设，建立人力资源服务业人才培养和引进机制。 -/
def norm_39fb2ca919f5_18 : Norm := ⟨"县级以上人民政府人力资源社会保障行政部门", "加强人力资源服务业人才队伍建设，建立人力资源服务业人才培养和引进机制", .require⟩
theorem cases_39fb2ca919f5_18 : Cases norm_39fb2ca919f5_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公共人力资源服务机构应当加强流动人员人事档案管理基础设施和信息化建设，建立流动人员人事档案收集、整理、鉴别、归档制度，确保接收的档案真实、准确、完整、规范。 -/
def norm_39fb2ca919f5_19 : Norm := ⟨"公共人力资源服务机构", "加强流动人员人事档案管理基础设施和信息化建设，建立流动人员人事档案收集、整理、鉴别、归档制度，确保接收的档案真实、准确、完整、规范", .require⟩
theorem cases_39fb2ca919f5_19 : Cases norm_39fb2ca919f5_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　以网络招聘服务平台方式从事网络招聘服务的人力资源服务机构应当记录、保存平台上发布的招聘信息、服务信息，并确保信息的完整性、保密性、可用性。 -/
def norm_39fb2ca919f5_31 : Norm := ⟨"以网络招聘服务平台方式从事网络招聘服务的人力资源服务机构", "记录、保存平台上发布的招聘信息、服务信息，并确保信息的完整性、保密性、可用性", .require⟩
theorem cases_39fb2ca919f5_31 : Cases norm_39fb2ca919f5_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府人力资源社会保障行政部门应当建立健全人力资源市场监管体系，运用现场监管、信用监管、协同监管等方式，依法加强对人力资源服务机构和人力资源市场活动的监督检查。 -/
def norm_39fb2ca919f5_32 : Norm := ⟨"县级以上人民政府人力资源社会保障行政部门", "建立健全人力资源市场监管体系，运用现场监管、信用监管、协同监管等方式，依法加强对人力资源服务机构和人力资源市场活动的监督检查", .require⟩
theorem cases_39fb2ca919f5_32 : Cases norm_39fb2ca919f5_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府人力资源社会保障行政部门应当加强人力资源市场诚信体系建设，制定经营性人力资源服务机构信用评价制度，建立健全信用记录机制，实施守信激励和失信惩戒。 -/
def norm_39fb2ca919f5_34 : Norm := ⟨"县级以上人民政府人力资源社会保障行政部门", "加强人力资源市场诚信体系建设，制定经营性人力资源服务机构信用评价制度，建立健全信用记录机制，实施守信激励和失信惩戒", .require⟩
theorem cases_39fb2ca919f5_34 : Cases norm_39fb2ca919f5_34 .aligned .opposed := obligation _ _

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
-/
/- 原文节选　第三条　县级以上人民政府应当加强对人工影响天气工作的领导，建立健全工作协调机制，研究解决重大问题，将人工影响天气工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算。 -/
def norm_996a88de39fe_3 : Norm := ⟨"县级以上人民政府", "加强对人工影响天气工作的领导，建立健全工作协调机制，研究解决重大问题，将人工影响天气工作纳入本级国民经济和社会发展规划，所需经费列入本级财政预算", .require⟩
theorem cases_996a88de39fe_3 : Cases norm_996a88de39fe_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府和有关部门应当加强人工影响天气的科普宣传，提高全社会对人工影响天气的科学认识。 -/
def norm_996a88de39fe_6 : Norm := ⟨"各级人民政府和有关部门", "加强人工影响天气的科普宣传，提高全社会对人工影响天气的科学认识", .require⟩
theorem cases_996a88de39fe_6 : Cases norm_996a88de39fe_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省气象主管机构应当建立和完善涵盖监测预警、作业指挥、信息处理、安全管控和效果评估等功能的人工影响天气业务系统。 -/
def norm_996a88de39fe_9 : Norm := ⟨"省气象主管机构", "建立和完善涵盖监测预警、作业指挥、信息处理、安全管控和效果评估等功能的人工影响天气业务系统", .require⟩
theorem cases_996a88de39fe_9 : Cases norm_996a88de39fe_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当保障人工影响天气作业站点、垂直观测设备、雷达等基础设施建设用地。 -/
def norm_996a88de39fe_11 : Norm := ⟨"县级以上人民政府", "保障人工影响天气作业站点、垂直观测设备、雷达等基础设施建设用地", .require⟩
theorem cases_996a88de39fe_11 : Cases norm_996a88de39fe_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　人工影响天气作业人员应当经过岗前培训，掌握相关作业规范和操作规程。 -/
def norm_996a88de39fe_13 : Norm := ⟨"人工影响天气作业人员", "经过岗前培训，掌握相关作业规范和操作规程", .require⟩
theorem cases_996a88de39fe_13 : Cases norm_996a88de39fe_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　作业单位应当建立健全人工影响天气作业档案制度。 -/
def norm_996a88de39fe_19 : Norm := ⟨"作业单位", "建立健全人工影响天气作业档案制度", .require⟩
theorem cases_996a88de39fe_19 : Cases norm_996a88de39fe_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当定期对人工影响天气作业的效果进行评估，评估结果作为评价人工影响天气工作的重要依据。 -/
def norm_996a88de39fe_20 : Norm := ⟨"县级以上人民政府", "定期对人工影响天气作业的效果进行评估，评估结果作为评价人工影响天气工作的重要依据", .require⟩
theorem cases_996a88de39fe_20 : Cases norm_996a88de39fe_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当加强专业化人工影响天气作业队伍建设，建立健全作业人员劳动保护制度，落实相关待遇。 -/
def norm_996a88de39fe_22 : Norm := ⟨"县级以上人民政府", "加强专业化人工影响天气作业队伍建设，建立健全作业人员劳动保护制度，落实相关待遇", .require⟩
theorem cases_996a88de39fe_22 : Cases norm_996a88de39fe_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上气象主管机构和有关部门应当组织开展人工影响天气在防灾减灾救灾、应对气候变化、生态系统保护与修复、农业生产安全保障和云水资源开发利用等方面的研究和成果转化应用，加强人工智能、大数据等新技术在人工影响天气工作中的应用。 -/
def norm_996a88de39fe_24 : Norm := ⟨"县级以上气象主管机构和有关部门", "组织开展人工影响天气在防灾减灾救灾、应对气候变化、生态系统保护与修复、农业生产安全保障和云水资源开发利用等方面的研究和成果转化应用，加强人工智能、大数据等新技术在人工影响天气工作中的应用", .require⟩
theorem cases_996a88de39fe_24 : Cases norm_996a88de39fe_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当将人工影响天气安全工作纳入安全生产目标考核体系，制定人工影响天气安全生产责任清单和安全事故应急预案。 -/
def norm_996a88de39fe_25 : Norm := ⟨"县级以上人民政府", "将人工影响天气安全工作纳入安全生产目标考核体系，制定人工影响天气安全生产责任清单和安全事故应急预案", .require⟩
theorem cases_996a88de39fe_25 : Cases norm_996a88de39fe_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　作业单位应当加强安全管理，建立健全作业安全风险分级管控和隐患排查整改制度，提高安全技术水平和作业能力。 -/
def norm_996a88de39fe_26 : Norm := ⟨"作业单位", "加强安全管理，建立健全作业安全风险分级管控和隐患排查整改制度，提高安全技术水平和作业能力", .require⟩
theorem cases_996a88de39fe_26 : Cases norm_996a88de39fe_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上气象主管机构应当组织作业单位编制应急预案，并定期组织演练。 -/
def norm_996a88de39fe_31 : Norm := ⟨"县级以上气象主管机构", "组织作业单位编制应急预案，并定期组织演练", .require⟩
theorem cases_996a88de39fe_31 : Cases norm_996a88de39fe_31 .aligned .opposed := obligation _ _

/- 《山西省人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee2af22df7
-/
/- 原文节选　第四条　县级以上人民政府应当把培育和完善人才市场纳入国民经济和社会发展计划，建立和完善机制健全、运行规范、服务周到、指导监督有力的人才市场体系。 -/
def norm_e0cc60f4ad96_4 : Norm := ⟨"县级以上人民政府", "把培育和完善人才市场纳入国民经济和社会发展计划，建立和完善机制健全、运行规范、服务周到、指导监督有力的人才市场体系", .require⟩
theorem cases_e0cc60f4ad96_4 : Cases norm_e0cc60f4ad96_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　人才中介服务机构应当公开服务内容、工作程序以及收费的项目和标准。 -/
def norm_e0cc60f4ad96_14 : Norm := ⟨"人才中介服务机构", "公开服务内容、工作程序以及收费的项目和标准", .require⟩
theorem cases_e0cc60f4ad96_14 : Cases norm_e0cc60f4ad96_14 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　人才中介服务机构不得超出人才中介服务许可证核准的业务范围发布人才招聘信息。 -/
def norm_e0cc60f4ad96_31 : Norm := ⟨"人才中介服务机构", "超出人才中介服务许可证核准的业务范围发布人才招聘信息", .forbid⟩
theorem cases_e0cc60f4ad96_31 : Cases norm_e0cc60f4ad96_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　应聘人员应当按照人才中介服务机构和用人单位提出的合理要求，如实提供本人的基本情况和有效证件。 -/
def norm_e0cc60f4ad96_33 : Norm := ⟨"应聘人员", "按照人才中介服务机构和用人单位提出的合理要求，如实提供本人的基本情况和有效证件", .require⟩
theorem cases_e0cc60f4ad96_33 : Cases norm_e0cc60f4ad96_33 .aligned .opposed := obligation _ _

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
-/
/- 原文节选　第九条　代表应当坚持以人民为中心的发展思想，忠实代表人民的利益和意志，围绕本省中心工作，关系改革发展稳定和人民群众切身利益、社会普遍关注的重大问题，提出建议、批评和意见。 -/
def norm_3cdd77cc9c63_9 : Norm := ⟨"代表", "坚持以人民为中心的发展思想，忠实代表人民的利益和意志，围绕本省中心工作，关系改革发展稳定和人民群众切身利益、社会普遍关注的重大问题，提出建议、批评和意见", .require⟩
theorem cases_3cdd77cc9c63_9 : Cases norm_3cdd77cc9c63_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　代表应当与原选举单位和人民群众保持密切联系，通过视察、专题调研、走访、座谈、参加代表联络站（点）活动等方式，听取各方面的意见和要求，在此基础上提出建议、批评和意见。 -/
def norm_3cdd77cc9c63_12 : Norm := ⟨"代表", "与原选举单位和人民群众保持密切联系，通过视察、专题调研、走访、座谈、参加代表联络站（点）活动等方式，听取各方面的意见和要求，在此基础上提出建议、批评和意见", .require⟩
theorem cases_3cdd77cc9c63_12 : Cases norm_3cdd77cc9c63_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　人事代表工作委员会应当将代表建议、批评和意见的交办情况书面告知代表。 -/
def norm_3cdd77cc9c63_21 : Norm := ⟨"人事代表工作委员会", "将代表建议、批评和意见的交办情况书面告知代表", .require⟩
theorem cases_3cdd77cc9c63_21 : Cases norm_3cdd77cc9c63_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　承办单位应当建立健全代表建议、批评和意见办理制度，实行分级责任制，规范办理程序，提高办理工作的质量和效率。 -/
def norm_3cdd77cc9c63_22 : Norm := ⟨"承办单位", "建立健全代表建议、批评和意见办理制度，实行分级责任制，规范办理程序，提高办理工作的质量和效率", .require⟩
theorem cases_3cdd77cc9c63_22 : Cases norm_3cdd77cc9c63_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　承办单位应当主动加强与代表的联系，通过走访、座谈等方式，充分听取代表对办理工作的意见和要求，取得代表理解后方可书面答复。 -/
def norm_3cdd77cc9c63_24 : Norm := ⟨"承办单位", "主动加强与代表的联系，通过走访、座谈等方式，充分听取代表对办理工作的意见和要求，取得代表理解后方可书面答复", .require⟩
theorem cases_3cdd77cc9c63_24 : Cases norm_3cdd77cc9c63_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　承办单位应当书面答复代表建议、批评和意见，并按照规定格式行文，由单位负责人审核签发并加盖公章，同时将答复意见上传代表议案建议网络平台。 -/
def norm_3cdd77cc9c63_29 : Norm := ⟨"承办单位", "书面答复代表建议、批评和意见，并按照规定格式行文，由单位负责人审核签发并加盖公章，同时将答复意见上传代表议案建议网络平台", .require⟩
theorem cases_3cdd77cc9c63_29 : Cases norm_3cdd77cc9c63_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　承办单位应当按照应公开尽公开的原则，利用本单位网站等平台，主动公开代表建议、批评和意见的答复内容。 -/
def norm_3cdd77cc9c63_33 : Norm := ⟨"承办单位", "按照应公开尽公开的原则，利用本单位网站等平台，主动公开代表建议、批评和意见的答复内容", .require⟩
theorem cases_3cdd77cc9c63_33 : Cases norm_3cdd77cc9c63_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　人事代表工作委员会应当对代表在省人民代表大会会议期间提出的建议、批评和意见进行调查研究、综合分析、征求有关方面意见，提出重点办理的意见，经省人民代表大会常务委员会主任会议研究同意后，交有关机关、组织重点办理。 -/
def norm_3cdd77cc9c63_35 : Norm := ⟨"人事代表工作委员会", "对代表在省人民代表大会会议期间提出的建议、批评和意见进行调查研究、综合分析、征求有关方面意见，提出重点办理的意见，经省人民代表大会常务委员会主任会议研究同意后，交有关机关、组织重点办理", .require⟩
theorem cases_3cdd77cc9c63_35 : Cases norm_3cdd77cc9c63_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　人事代表工作委员会应当向省人民代表大会常务委员会主任会议报告重点办理的建议、批评和意见的办理和督办情况。 -/
def norm_3cdd77cc9c63_42 : Norm := ⟨"人事代表工作委员会", "向省人民代表大会常务委员会主任会议报告重点办理的建议、批评和意见的办理和督办情况", .require⟩
theorem cases_3cdd77cc9c63_42 : Cases norm_3cdd77cc9c63_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民代表大会常务委员会应当通过召开督办会议、组织代表视察和检查等方式，对代表建议、批评和意见的办理工作进行监督。 -/
def norm_3cdd77cc9c63_43 : Norm := ⟨"省人民代表大会常务委员会", "通过召开督办会议、组织代表视察和检查等方式，对代表建议、批评和意见的办理工作进行监督", .require⟩
theorem cases_3cdd77cc9c63_43 : Cases norm_3cdd77cc9c63_43 .aligned .opposed := obligation _ _

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
-/
/- 原文节选　第十一条　代表应当通过视察、专题调研、联系原选举单位和人民群众等多种形式，深入实际，调查研究，在认真酝酿、充分准备的基础上提出议案。 -/
def norm_fdab52b8d9b8_11 : Norm := ⟨"代表", "通过视察、专题调研、联系原选举单位和人民群众等多种形式，深入实际，调查研究，在认真酝酿、充分准备的基础上提出议案", .require⟩
theorem cases_fdab52b8d9b8_11 : Cases norm_fdab52b8d9b8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各代表团工作人员应当做好代表议案的收集、整理工作，在主席团决定的议案截止时间之前送达大会议案建议组。 -/
def norm_fdab52b8d9b8_13 : Norm := ⟨"各代表团工作人员", "做好代表议案的收集、整理工作，在主席团决定的议案截止时间之前送达大会议案建议组", .require⟩
theorem cases_fdab52b8d9b8_13 : Cases norm_fdab52b8d9b8_13 .aligned .opposed := obligation _ _

/- 《山西省人民防空工程建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb015382f408e
-/
/- 原文节选　第七条　县级以上人民政府应当将人民防空工程建设规划纳入城市和县人民政府所在地的镇总体规划、控制性详细规划和修建性详细规划。 -/
def norm_ca579b765dad_7 : Norm := ⟨"县级以上人民政府", "将人民防空工程建设规划纳入城市和县人民政府所在地的镇总体规划、控制性详细规划和修建性详细规划", .require⟩
theorem cases_ca579b765dad_7 : Cases norm_ca579b765dad_7 .aligned .opposed := obligation _ _

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
-/
/- 原文节选　第三条　本省行政区域内的企业应当与职工方开展工资集体协商。 -/
def norm_fa111cf5f5b2_3 : Norm := ⟨"本省行政区域内的企业", "与职工方开展工资集体协商", .require⟩
theorem cases_fa111cf5f5b2_3 : Cases norm_fa111cf5f5b2_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当加强对工资集体协商工作的领导，建立健全考核激励机制，将企业签订、履行工资集体合同情况列入企业社会信用体系。 -/
def norm_fa111cf5f5b2_4 : Norm := ⟨"县级以上人民政府", "加强对工资集体协商工作的领导，建立健全考核激励机制，将企业签订、履行工资集体合同情况列入企业社会信用体系", .require⟩
theorem cases_fa111cf5f5b2_4 : Cases norm_fa111cf5f5b2_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当为协商代表参加工资集体协商提供必要的工作时间和工作条件。 -/
def norm_fa111cf5f5b2_14 : Norm := ⟨"企业", "为协商代表参加工资集体协商提供必要的工作时间和工作条件", .require⟩
theorem cases_fa111cf5f5b2_14 : Cases norm_fa111cf5f5b2_14 .aligned .opposed := obligation _ _

/- 《山西省企业投资项目承诺制规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
-/
/- 原文节选　第四条　县级以上人民政府有关部门应当按照管理权限，在土地出让前完成政府统一服务事项。 -/
def norm_b55ef44ffe1b_4 : Norm := ⟨"县级以上人民政府有关部门", "按照管理权限，在土地出让前完成政府统一服务事项", .require⟩
theorem cases_b55ef44ffe1b_4 : Cases norm_b55ef44ffe1b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府有关主管部门应当完善建设工程勘察设计质量管理制度，取消施工图审查，组织重要工程专家论证。 -/
def norm_b55ef44ffe1b_6 : Norm := ⟨"县级以上人民政府有关主管部门", "完善建设工程勘察设计质量管理制度，取消施工图审查，组织重要工程专家论证", .require⟩
theorem cases_b55ef44ffe1b_6 : Cases norm_b55ef44ffe1b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　设区的市人民政府应当按照国家标准，统筹整合各类规划，划定各类控制线，统筹协调各有关部门对工程建设项目提出建设条件和需开展的评估评价事项，为项目落地提供靠前服务。 -/
def norm_b55ef44ffe1b_7 : Norm := ⟨"设区的市人民政府", "按照国家标准，统筹整合各类规划，划定各类控制线，统筹协调各有关部门对工程建设项目提出建设条件和需开展的评估评价事项，为项目落地提供靠前服务", .require⟩
theorem cases_b55ef44ffe1b_7 : Cases norm_b55ef44ffe1b_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府行政审批主管部门应当在政务服务机构设立企业投资项目承诺制办事窗口，负责企业投资项目承诺制事项的受理、送达等工作。 -/
def norm_b55ef44ffe1b_8 : Norm := ⟨"县级以上人民政府行政审批主管部门", "在政务服务机构设立企业投资项目承诺制办事窗口，负责企业投资项目承诺制事项的受理、送达等工作", .require⟩
theorem cases_b55ef44ffe1b_8 : Cases norm_b55ef44ffe1b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府有关部门应当制定本部门审批事项容缺处置目录。 -/
def norm_b55ef44ffe1b_10 : Norm := ⟨"省人民政府有关部门", "制定本部门审批事项容缺处置目录", .require⟩
theorem cases_b55ef44ffe1b_10 : Cases norm_b55ef44ffe1b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府有关部门应当按照谁审批谁监管、谁主管谁监管的原则，加强项目建设全过程动态监督管理。 -/
def norm_b55ef44ffe1b_12 : Norm := ⟨"县级以上人民政府有关部门", "按照谁审批谁监管、谁主管谁监管的原则，加强项目建设全过程动态监督管理", .require⟩
theorem cases_b55ef44ffe1b_12 : Cases norm_b55ef44ffe1b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府有关部门应当采取随机抽取检查对象、随机选派监督检查人员等方式，加强对企业投资项目的监督检查，及时向社会公开抽查情况和查处结果。 -/
def norm_b55ef44ffe1b_13 : Norm := ⟨"县级以上人民政府有关部门", "采取随机抽取检查对象、随机选派监督检查人员等方式，加强对企业投资项目的监督检查，及时向社会公开抽查情况和查处结果", .require⟩
theorem cases_b55ef44ffe1b_13 : Cases norm_b55ef44ffe1b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　中介机构应当遵守法律、法规，遵守职业道德，规范收费标准，对其出具报告的真实性和准确性负责。 -/
def norm_b55ef44ffe1b_19 : Norm := ⟨"中介机构", "遵守法律、法规，遵守职业道德，规范收费标准，对其出具报告的真实性和准确性负责", .require⟩
theorem cases_b55ef44ffe1b_19 : Cases norm_b55ef44ffe1b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当加强对推进企业投资项目承诺制工作的领导，采取措施，完善议事协调机制，解决推进企业投资项目承诺制中的重大问题。 -/
def norm_b55ef44ffe1b_21 : Norm := ⟨"省人民政府", "加强对推进企业投资项目承诺制工作的领导，采取措施，完善议事协调机制，解决推进企业投资项目承诺制中的重大问题", .require⟩
theorem cases_b55ef44ffe1b_21 : Cases norm_b55ef44ffe1b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民代表大会常务委员会应当定期对推进企业投资项目承诺制工作进行监督检查。 -/
def norm_b55ef44ffe1b_24 : Norm := ⟨"县级以上人民代表大会常务委员会", "定期对推进企业投资项目承诺制工作进行监督检查", .require⟩
theorem cases_b55ef44ffe1b_24 : Cases norm_b55ef44ffe1b_24 .aligned .opposed := obligation _ _

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
-/
/- 原文节选　第三条　各级人民政府应当加快职能转变，以数字政府建设为牵引，深化“放管服效”改革，持续优化营商环境。 -/
def norm_1d01b2bea735_3 : Norm := ⟨"各级人民政府", "加快职能转变，以数字政府建设为牵引，深化“放管服效”改革，持续优化营商环境", .require⟩
theorem cases_1d01b2bea735_3 : Cases norm_1d01b2bea735_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当加强对优化营商环境工作的组织领导，建立协调机制，统筹推进优化营商环境工作，研究解决推进优化营商环境工作中的重大问题。 -/
def norm_1d01b2bea735_4 : Norm := ⟨"县级以上人民政府", "加强对优化营商环境工作的组织领导，建立协调机制，统筹推进优化营商环境工作，研究解决推进优化营商环境工作中的重大问题", .require⟩
theorem cases_1d01b2bea735_4 : Cases norm_1d01b2bea735_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当对在优化营商环境工作中结合实际依法改革创新、做出显著成绩的单位和个人给予表彰和奖励。 -/
def norm_1d01b2bea735_6 : Norm := ⟨"县级以上人民政府", "对在优化营商环境工作中结合实际依法改革创新、做出显著成绩的单位和个人给予表彰和奖励", .require⟩
theorem cases_1d01b2bea735_6 : Cases norm_1d01b2bea735_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府有关部门应当精简审批环节，优化审批流程，压缩审批时限，提高审批效率。 -/
def norm_1d01b2bea735_8 : Norm := ⟨"县级以上人民政府有关部门", "精简审批环节，优化审批流程，压缩审批时限，提高审批效率", .require⟩
theorem cases_1d01b2bea735_8 : Cases norm_1d01b2bea735_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当依法推进简政放权改革。 -/
def norm_1d01b2bea735_9 : Norm := ⟨"县级以上人民政府", "依法推进简政放权改革", .require⟩
theorem cases_1d01b2bea735_9 : Cases norm_1d01b2bea735_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当建立项目落地保障机制，实行项目跟踪服务责任制，及时协调解决项目审批、建设中的相关问题。 -/
def norm_1d01b2bea735_12 : Norm := ⟨"县级以上人民政府", "建立项目落地保障机制，实行项目跟踪服务责任制，及时协调解决项目审批、建设中的相关问题", .require⟩
theorem cases_1d01b2bea735_12 : Cases norm_1d01b2bea735_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　税务机关应当严格执行税收服务规范，推行网上办税业务，优化税收优惠政策的办理流程，保障市场主体全面、高效、便捷地享受国家税收优惠政策。 -/
def norm_1d01b2bea735_17 : Norm := ⟨"税务机关", "严格执行税收服务规范，推行网上办税业务，优化税收优惠政策的办理流程，保障市场主体全面、高效、便捷地享受国家税收优惠政策", .require⟩
theorem cases_1d01b2bea735_17 : Cases norm_1d01b2bea735_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及其有关部门应当完善对市场主体创新创业的扶持政策和激励措施，统筹安排各类支持创新创业的资金，发展创新创业孵化服务。 -/
def norm_1d01b2bea735_20 : Norm := ⟨"县级以上人民政府及其有关部门", "完善对市场主体创新创业的扶持政策和激励措施，统筹安排各类支持创新创业的资金，发展创新创业孵化服务", .require⟩
theorem cases_1d01b2bea735_20 : Cases norm_1d01b2bea735_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府和有关部门应当制定激励措施，引导金融机构在依法合规、风险可控的基础上创新金融产品，优化服务流程，降低市场主体融资成本，为市场主体提供优质高效便捷的金融服务。 -/
def norm_1d01b2bea735_21 : Norm := ⟨"县级以上人民政府和有关部门", "制定激励措施，引导金融机构在依法合规、风险可控的基础上创新金融产品，优化服务流程，降低市场主体融资成本，为市场主体提供优质高效便捷的金融服务", .require⟩
theorem cases_1d01b2bea735_21 : Cases norm_1d01b2bea735_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府应当构建铁路、公路、航空多式联运体系，完善省物流公共信息服务平台，实现货运供需信息实时共享和智能匹配。 -/
def norm_1d01b2bea735_24 : Norm := ⟨"省人民政府", "构建铁路、公路、航空多式联运体系，完善省物流公共信息服务平台，实现货运供需信息实时共享和智能匹配", .require⟩
theorem cases_1d01b2bea735_24 : Cases norm_1d01b2bea735_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　口岸所在地人民政府及其有关部门应当加强与海关、边检等相关部门的通关协作，建立出入境信息共享、联检联查工作机制，优化通关流程和作业方式，推进覆盖货物通关各环节的全程无纸化，实现贸易领域证书证明电子化管理，简化通关手续，降低企业通关费用，推进通关便利化。 -/
def norm_1d01b2bea735_25 : Norm := ⟨"口岸所在地人民政府及其有关部门", "加强与海关、边检等相关部门的通关协作，建立出入境信息共享、联检联查工作机制，优化通关流程和作业方式，推进覆盖货物通关各环节的全程无纸化，实现贸易领域证书证明电子化管理，简化通关手续，降低企业通关费用，推进通关便利化", .require⟩
theorem cases_1d01b2bea735_25 : Cases norm_1d01b2bea735_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府及其有关部门应当推行政务服务改革，实现政务服务智能化、标准化、便民化，提升政务服务效能，营造高效透明的政务环境。 -/
def norm_1d01b2bea735_26 : Norm := ⟨"县级以上人民政府及其有关部门", "推行政务服务改革，实现政务服务智能化、标准化、便民化，提升政务服务效能，营造高效透明的政务环境", .require⟩
theorem cases_1d01b2bea735_26 : Cases norm_1d01b2bea735_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当制定标准化的政务服务规范和操作规程，实现同一事项的名称、依据、程序、类型等要素的统一，编制和完善政务服务事项清单以及办事指南，并及时公开。 -/
def norm_1d01b2bea735_27 : Norm := ⟨"县级以上人民政府", "制定标准化的政务服务规范和操作规程，实现同一事项的名称、依据、程序、类型等要素的统一，编制和完善政务服务事项清单以及办事指南，并及时公开", .require⟩
theorem cases_1d01b2bea735_27 : Cases norm_1d01b2bea735_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府应当建立全省统一的政务服务数据管理标准规范体系，建设全省统一的政务云，推进政务数据全部上云，强化数据资源管理，推进政务信息机构改革。 -/
def norm_1d01b2bea735_29 : Norm := ⟨"省人民政府", "建立全省统一的政务服务数据管理标准规范体系，建设全省统一的政务云，推进政务数据全部上云，强化数据资源管理，推进政务信息机构改革", .require⟩
theorem cases_1d01b2bea735_29 : Cases norm_1d01b2bea735_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府应当建立全省跨层级、跨地域、跨系统、跨部门的一体化统一网络体系，构建全方位、高效率的政务数字化应用体系，实现各级各部门政务外网一体运行、全面覆盖。 -/
def norm_1d01b2bea735_30 : Norm := ⟨"省人民政府", "建立全省跨层级、跨地域、跨系统、跨部门的一体化统一网络体系，构建全方位、高效率的政务数字化应用体系，实现各级各部门政务外网一体运行、全面覆盖", .require⟩
theorem cases_1d01b2bea735_30 : Cases norm_1d01b2bea735_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府和有关部门应当加强共享数据使用全过程管理，确保共享数据安全。 -/
def norm_1d01b2bea735_33 : Norm := ⟨"各级人民政府和有关部门", "加强共享数据使用全过程管理，确保共享数据安全", .require⟩
theorem cases_1d01b2bea735_33 : Cases norm_1d01b2bea735_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及其有关部门应当完善政府信息公开方式，将制定和执行的与市场主体相关的创业、创新、人才、规划、产业、项目、市场、金融、税费、奖励、补贴等政策，及时通过政府门户网站、政务服务平台和新闻媒体等向社会公开，并通过政务服务大厅、政务服务热线等为市场主体提供咨询服务。 -/
def norm_1d01b2bea735_34 : Norm := ⟨"县级以上人民政府及其有关部门", "完善政府信息公开方式，将制定和执行的与市场主体相关的创业、创新、人才、规划、产业、项目、市场、金融、税费、奖励、补贴等政策，及时通过政府门户网站、政务服务平台和新闻媒体等向社会公开，并通过政务服务大厅、政务服务热线等为市场主体提供咨询服务", .require⟩
theorem cases_1d01b2bea735_34 : Cases norm_1d01b2bea735_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当依法规范行政审批中介服务行为，编制并公布行政审批中介服务事项清单。 -/
def norm_1d01b2bea735_39 : Norm := ⟨"县级以上人民政府", "依法规范行政审批中介服务行为，编制并公布行政审批中介服务事项清单", .require⟩
theorem cases_1d01b2bea735_39 : Cases norm_1d01b2bea735_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当建立健全企业破产工作联动机制，依法统筹企业破产过程中的业务协调、信息共享等工作。 -/
def norm_1d01b2bea735_40 : Norm := ⟨"县级以上人民政府", "建立健全企业破产工作联动机制，依法统筹企业破产过程中的业务协调、信息共享等工作", .require⟩
theorem cases_1d01b2bea735_40 : Cases norm_1d01b2bea735_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当根据经济社会发展和市场主体需求制定实施人才计划。 -/
def norm_1d01b2bea735_41 : Norm := ⟨"县级以上人民政府", "根据经济社会发展和市场主体需求制定实施人才计划", .require⟩
theorem cases_1d01b2bea735_41 : Cases norm_1d01b2bea735_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府应当建设规范统一、数据共享、协同联动的“互联网+监管”系统。 -/
def norm_1d01b2bea735_45 : Norm := ⟨"省人民政府", "建设规范统一、数据共享、协同联动的“互联网+监管”系统", .require⟩
theorem cases_1d01b2bea735_45 : Cases norm_1d01b2bea735_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当与司法机关建立市场主体纠纷多元化解机制，依法为市场主体化解各类矛盾纠纷，降低纠纷解决成本。 -/
def norm_1d01b2bea735_50 : Norm := ⟨"县级以上人民政府", "与司法机关建立市场主体纠纷多元化解机制，依法为市场主体化解各类矛盾纠纷，降低纠纷解决成本", .require⟩
theorem cases_1d01b2bea735_50 : Cases norm_1d01b2bea735_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　公安机关应当依法查处各类涉企、涉商违法行为，维护市场主体周边治安环境，依法办理经济案件，保障市场主体正常生产经营秩序。 -/
def norm_1d01b2bea735_51 : Norm := ⟨"公安机关", "依法查处各类涉企、涉商违法行为，维护市场主体周边治安环境，依法办理经济案件，保障市场主体正常生产经营秩序", .require⟩
theorem cases_1d01b2bea735_51 : Cases norm_1d01b2bea735_51 .aligned .opposed := obligation _ _

/- 《山西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4d978cad2f0f
-/
/- 原文节选　第四条　县级以上人民政府应当将传统村落保护发展工作纳入国民经济和社会发展规划，制定传统村落保护发展措施，建立协调机制，解决传统村落保护发展中的重大问题。 -/
def norm_21c924dc56f4_4 : Norm := ⟨"县级以上人民政府", "将传统村落保护发展工作纳入国民经济和社会发展规划，制定传统村落保护发展措施，建立协调机制，解决传统村落保护发展中的重大问题", .require⟩
theorem cases_21c924dc56f4_4 : Cases norm_21c924dc56f4_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府及其有关部门应当加强传统村落保护发展的宣传工作，提高全社会对传统村落的保护意识。 -/
def norm_21c924dc56f4_8 : Norm := ⟨"县级以上人民政府及其有关部门", "加强传统村落保护发展的宣传工作，提高全社会对传统村落的保护意识", .require⟩
theorem cases_21c924dc56f4_8 : Cases norm_21c924dc56f4_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当完善传统村落道路、供水、供电、供暖、生活垃圾与污水处理、通讯、消防安全等基础设施，改善传统村落人居环境，提高村（居）民生活质量。 -/
def norm_21c924dc56f4_25 : Norm := ⟨"县级以上人民政府", "完善传统村落道路、供水、供电、供暖、生活垃圾与污水处理、通讯、消防安全等基础设施，改善传统村落人居环境，提高村（居）民生活质量", .require⟩
theorem cases_21c924dc56f4_25 : Cases norm_21c924dc56f4_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加强传统村落数字化建设与管理，推动传统村落数字化保护。 -/
def norm_21c924dc56f4_30 : Norm := ⟨"县级以上人民政府", "加强传统村落数字化建设与管理，推动传统村落数字化保护", .require⟩
theorem cases_21c924dc56f4_30 : Cases norm_21c924dc56f4_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当在本级财政预算中安排资金，用于传统村落的保护发展。 -/
def norm_21c924dc56f4_31 : Norm := ⟨"县级以上人民政府", "在本级财政预算中安排资金，用于传统村落的保护发展", .require⟩
theorem cases_21c924dc56f4_31 : Cases norm_21c924dc56f4_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府住房和城乡建设主管部门应当会同有关部门成立传统村落保护利用专家指导委员会，负责开展基础研究，提供总体技术指导、战略决策咨询和政策建议，开展现场指导和培训。 -/
def norm_21c924dc56f4_35 : Norm := ⟨"省人民政府住房和城乡建设主管部门", "会同有关部门成立传统村落保护利用专家指导委员会，负责开展基础研究，提供总体技术指导、战略决策咨询和政策建议，开展现场指导和培训", .require⟩
theorem cases_21c924dc56f4_35 : Cases norm_21c924dc56f4_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府住房和城乡建设主管部门应当会同人力资源和社会保障主管部门，建立传统建筑工匠库，为传统建筑工匠提供专业技能、安全知识等培训。 -/
def norm_21c924dc56f4_36 : Norm := ⟨"县级以上人民政府住房和城乡建设主管部门", "会同人力资源和社会保障主管部门，建立传统建筑工匠库，为传统建筑工匠提供专业技能、安全知识等培训", .require⟩
theorem cases_21c924dc56f4_36 : Cases norm_21c924dc56f4_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府住房和城乡建设主管部门应当会同相关部门对传统村落保护状况、规划实施、项目建设、专项资金使用等情况进行定期检查和评估。 -/
def norm_21c924dc56f4_38 : Norm := ⟨"省人民政府住房和城乡建设主管部门", "会同相关部门对传统村落保护状况、规划实施、项目建设、专项资金使用等情况进行定期检查和评估", .require⟩
theorem cases_21c924dc56f4_38 : Cases norm_21c924dc56f4_38 .aligned .opposed := obligation _ _

/- 《山西省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192e1c5839b0bbf
-/
/- 原文节选　第四条　县级以上人民政府应当加强对体育发展工作的领导，将体育发展事业纳入本级国民经济和社会发展规划，将其经费列入本级财政预算，建立健全工作协调机制，研究解决重大问题。 -/
def norm_87760d182a8a_4 : Norm := ⟨"县级以上人民政府", "加强对体育发展工作的领导，将体育发展事业纳入本级国民经济和社会发展规划，将其经费列入本级财政预算，建立健全工作协调机制，研究解决重大问题", .require⟩
theorem cases_87760d182a8a_4 : Cases norm_87760d182a8a_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强体育科技与信息化建设。 -/
def norm_87760d182a8a_6 : Norm := ⟨"县级以上人民政府", "加强体育科技与信息化建设", .require⟩
theorem cases_87760d182a8a_6 : Cases norm_87760d182a8a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当发掘、整理、保护、推广和创新具有地方特色的民族、民间、民俗传统体育项目，弘扬传统体育文化。 -/
def norm_87760d182a8a_7 : Norm := ⟨"县级以上人民政府及其有关部门", "发掘、整理、保护、推广和创新具有地方特色的民族、民间、民俗传统体育项目，弘扬传统体育文化", .require⟩
theorem cases_87760d182a8a_7 : Cases norm_87760d182a8a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当优化公共体育场地设施布局，完善全民健身公共服务体系，促进全民健身与全民健康深度融合。 -/
def norm_87760d182a8a_11 : Norm := ⟨"县级以上人民政府", "优化公共体育场地设施布局，完善全民健身公共服务体系，促进全民健身与全民健康深度融合", .require⟩
theorem cases_87760d182a8a_11 : Cases norm_87760d182a8a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当制定全民健身实施计划，定期组织有关部门对其实施情况进行评估，并将评估情况向社会公开。 -/
def norm_87760d182a8a_12 : Norm := ⟨"县级以上人民政府", "制定全民健身实施计划，定期组织有关部门对其实施情况进行评估，并将评估情况向社会公开", .require⟩
theorem cases_87760d182a8a_12 : Cases norm_87760d182a8a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当支持建设社区老年人多功能体育场地，整合体育设施与养老服务设施功能，为老年人提供健身指导、身体机能训练、运动干预等运动服务。 -/
def norm_87760d182a8a_14 : Norm := ⟨"县级以上人民政府", "支持建设社区老年人多功能体育场地，整合体育设施与养老服务设施功能，为老年人提供健身指导、身体机能训练、运动干预等运动服务", .require⟩
theorem cases_87760d182a8a_14 : Cases norm_87760d182a8a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府体育行政部门应当按照国家规定，加强社会体育指导员队伍建设，对社会体育指导员工作开展指导、管理和监督。 -/
def norm_87760d182a8a_15 : Norm := ⟨"县级以上人民政府体育行政部门", "按照国家规定，加强社会体育指导员队伍建设，对社会体育指导员工作开展指导、管理和监督", .require⟩
theorem cases_87760d182a8a_15 : Cases norm_87760d182a8a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当建立青少年体育工作联席会议制度，推动体教融合，促进青少年身心健康和体魄强健。 -/
def norm_87760d182a8a_17 : Norm := ⟨"县级以上人民政府", "建立青少年体育工作联席会议制度，推动体教融合，促进青少年身心健康和体魄强健", .require⟩
theorem cases_87760d182a8a_17 : Cases norm_87760d182a8a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校必须按照国家有关规定开齐开足体育课，确保体育课时不被占用。 -/
def norm_87760d182a8a_18 : Norm := ⟨"学校", "按照国家有关规定开齐开足体育课，确保体育课时不被占用", .require⟩
theorem cases_87760d182a8a_18 : Cases norm_87760d182a8a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当将在校内开展的学生课外体育活动纳入教学计划，与体育课教学内容相衔接，保障学生在校期间每天参加不少于一小时体育锻炼。 -/
def norm_87760d182a8a_19 : Norm := ⟨"学校", "将在校内开展的学生课外体育活动纳入教学计划，与体育课教学内容相衔接，保障学生在校期间每天参加不少于一小时体育锻炼", .require⟩
theorem cases_87760d182a8a_19 : Cases norm_87760d182a8a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当加强体育运动学校和体育传统特色学校建设，建立人才选拔输送机制，培养优秀竞技体育后备人才。 -/
def norm_87760d182a8a_21 : Norm := ⟨"县级以上人民政府", "加强体育运动学校和体育传统特色学校建设，建立人才选拔输送机制，培养优秀竞技体育后备人才", .require⟩
theorem cases_87760d182a8a_21 : Cases norm_87760d182a8a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府教育行政部门应当会同体育行政部门统筹规划全省青少年体育赛事，建立健全小学、初中、高中、大学的四级青少年体育赛事体系，完善各级体育竞赛制度，开展具有地方特色的青少年体育品牌赛事活动。 -/
def norm_87760d182a8a_22 : Norm := ⟨"省人民政府教育行政部门", "会同体育行政部门统筹规划全省青少年体育赛事，建立健全小学、初中、高中、大学的四级青少年体育赛事体系，完善各级体育竞赛制度，开展具有地方特色的青少年体育品牌赛事活动", .require⟩
theorem cases_87760d182a8a_22 : Cases norm_87760d182a8a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当按照国家和省有关规定，配足合格的体育教师，保障体育教师在职务晋升、职称评审、教学科研成果评定、培训交流、评优表彰等方面与其他学科教师享受同等待遇。 -/
def norm_87760d182a8a_23 : Norm := ⟨"学校", "按照国家和省有关规定，配足合格的体育教师，保障体育教师在职务晋升、职称评审、教学科研成果评定、培训交流、评优表彰等方面与其他学科教师享受同等待遇", .require⟩
theorem cases_87760d182a8a_23 : Cases norm_87760d182a8a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当将学生体质健康监测评价工作纳入本级政府教育督导内容和评估指标体系，将学生体质健康状况作为评价学校教育质量的重要指标。 -/
def norm_87760d182a8a_25 : Norm := ⟨"县级以上人民政府", "将学生体质健康监测评价工作纳入本级政府教育督导内容和评估指标体系，将学生体质健康状况作为评价学校教育质量的重要指标", .require⟩
theorem cases_87760d182a8a_25 : Cases norm_87760d182a8a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当建立青少年体育俱乐部竞赛、训练和培训体系，支持学校成立青少年体育俱乐部，引导学生积极参与体育技能培训和竞赛活动。 -/
def norm_87760d182a8a_26 : Norm := ⟨"县级以上人民政府", "建立青少年体育俱乐部竞赛、训练和培训体系，支持学校成立青少年体育俱乐部，引导学生积极参与体育技能培训和竞赛活动", .require⟩
theorem cases_87760d182a8a_26 : Cases norm_87760d182a8a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府教育行政部门和学校应当做好学校体育活动安全管理和运动伤害风险防控工作。 -/
def norm_87760d182a8a_27 : Norm := ⟨"县级以上人民政府教育行政部门和学校", "做好学校体育活动安全管理和运动伤害风险防控工作", .require⟩
theorem cases_87760d182a8a_27 : Cases norm_87760d182a8a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当根据本行政区域的特点和优势，优化竞技体育项目结构和布局，保持优势项目，提升潜优势项目，挖掘新兴项目，促进竞技体育发展。 -/
def norm_87760d182a8a_29 : Norm := ⟨"县级以上人民政府", "根据本行政区域的特点和优势，优化竞技体育项目结构和布局，保持优势项目，提升潜优势项目，挖掘新兴项目，促进竞技体育发展", .require⟩
theorem cases_87760d182a8a_29 : Cases norm_87760d182a8a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及其有关部门应当按照国家和省有关规定，对优秀运动员在落户、升学、就业、退役安置、医疗保健等方面给予优待。 -/
def norm_87760d182a8a_31 : Norm := ⟨"县级以上人民政府及其有关部门", "按照国家和省有关规定，对优秀运动员在落户、升学、就业、退役安置、医疗保健等方面给予优待", .require⟩
theorem cases_87760d182a8a_31 : Cases norm_87760d182a8a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府及其有关部门应当引导、支持退役运动员进入高等学校、中等职业学校学习和培训，引导和推介退役运动员参加社会职业技能培训活动，帮助退役运动员实现就业、创业。 -/
def norm_87760d182a8a_34 : Norm := ⟨"县级以上人民政府及其有关部门", "引导、支持退役运动员进入高等学校、中等职业学校学习和培训，引导和推介退役运动员参加社会职业技能培训活动，帮助退役运动员实现就业、创业", .require⟩
theorem cases_87760d182a8a_34 : Cases norm_87760d182a8a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当建立体育产业发展工作协调机制，培育体育产业新业态，优化产业结构和空间布局，完善体育产业体系，推动体育与健康、文化、旅游、养老、教育、科技、农业等产业融合发展，培育发展健身休闲、竞赛表演、场馆服务、体育培训等体育服务业。 -/
def norm_87760d182a8a_35 : Norm := ⟨"县级以上人民政府", "建立体育产业发展工作协调机制，培育体育产业新业态，优化产业结构和空间布局，完善体育产业体系，推动体育与健康、文化、旅游、养老、教育、科技、农业等产业融合发展，培育发展健身休闲、竞赛表演、场馆服务、体育培训等体育服务业", .require⟩
theorem cases_87760d182a8a_35 : Cases norm_87760d182a8a_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当利用当地自然资源、历史文化资源、传统产业等优势，推动区域特色体育产业发展。 -/
def norm_87760d182a8a_36 : Norm := ⟨"县级以上人民政府", "利用当地自然资源、历史文化资源、传统产业等优势，推动区域特色体育产业发展", .require⟩
theorem cases_87760d182a8a_36 : Cases norm_87760d182a8a_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当制定体育消费促进政策，拓展和引导体育健身、体育赛事、体育旅游等领域消费。 -/
def norm_87760d182a8a_37 : Norm := ⟨"县级以上人民政府", "制定体育消费促进政策，拓展和引导体育健身、体育赛事、体育旅游等领域消费", .require⟩
theorem cases_87760d182a8a_37 : Cases norm_87760d182a8a_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当组织公益性、群众性体育赛事活动，申办、承办全国性、国际性重要体育赛事，打造体育赛事品牌。 -/
def norm_87760d182a8a_40 : Norm := ⟨"县级以上人民政府", "组织公益性、群众性体育赛事活动，申办、承办全国性、国际性重要体育赛事，打造体育赛事品牌", .require⟩
theorem cases_87760d182a8a_40 : Cases norm_87760d182a8a_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府体育行政部门应当支持体育总会、社会体育指导员协会、老年人体育协会，以及单项体育协会、行业体育协会等协会建设。 -/
def norm_87760d182a8a_42 : Norm := ⟨"县级以上人民政府体育行政部门", "支持体育总会、社会体育指导员协会、老年人体育协会，以及单项体育协会、行业体育协会等协会建设", .require⟩
theorem cases_87760d182a8a_42 : Cases norm_87760d182a8a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　单项体育协会应当接受体育行政部门指导和监管，健全内部治理机制，加强行业自律，制定行业规则，依法维护会员的合法权益。 -/
def norm_87760d182a8a_43 : Norm := ⟨"单项体育协会", "接受体育行政部门指导和监管，健全内部治理机制，加强行业自律，制定行业规则，依法维护会员的合法权益", .require⟩
theorem cases_87760d182a8a_43 : Cases norm_87760d182a8a_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府体育行政部门应当加强基层体育组织建设，支持发展社区健身组织、健身站点等各类自治性体育组织。 -/
def norm_87760d182a8a_44 : Norm := ⟨"县级以上人民政府体育行政部门", "加强基层体育组织建设，支持发展社区健身组织、健身站点等各类自治性体育组织", .require⟩
theorem cases_87760d182a8a_44 : Cases norm_87760d182a8a_44 .aligned .opposed := obligation _ _

/- 《山西省体育设施条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd016a3e02
-/
/- 原文节选　第四条　县级以上人民政府应当加强对体育设施建设使用和监督管理工作的领导，将本行政区域公共体育设施建设纳入国民经济和社会发展规划，并将政府举办的公共体育设施建设、维护所需资金列入本级人民政府基本建设投资计划和财政预算。 -/
def norm_abbdf6758f1d_4 : Norm := ⟨"县级以上人民政府", "加强对体育设施建设使用和监督管理工作的领导，将本行政区域公共体育设施建设纳入国民经济和社会发展规划，并将政府举办的公共体育设施建设、维护所需资金列入本级人民政府基本建设投资计划和财政预算", .require⟩
theorem cases_abbdf6758f1d_4 : Cases norm_abbdf6758f1d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　体育设施管理单位应当充分利用体育设施开展科学、文明、健康的体育活动。 -/
def norm_abbdf6758f1d_6 : Norm := ⟨"体育设施管理单位", "充分利用体育设施开展科学、文明、健康的体育活动", .require⟩
theorem cases_abbdf6758f1d_6 : Cases norm_abbdf6758f1d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当将公共体育设施的建设纳入城乡规划和土地利用总体规划，结合当地国民经济和社会发展水平，利用公园、绿地、山地、丘陵等条件建设特色体育设施。 -/
def norm_abbdf6758f1d_10 : Norm := ⟨"县级以上人民政府", "将公共体育设施的建设纳入城乡规划和土地利用总体规划，结合当地国民经济和社会发展水平，利用公园、绿地、山地、丘陵等条件建设特色体育设施", .require⟩
theorem cases_abbdf6758f1d_10 : Cases norm_abbdf6758f1d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当创新体育设施监督管理模式，提高其综合利用率和运营能力，充分发挥体育设施的作用。 -/
def norm_abbdf6758f1d_15 : Norm := ⟨"县级以上人民政府", "创新体育设施监督管理模式，提高其综合利用率和运营能力，充分发挥体育设施的作用", .require⟩
theorem cases_abbdf6758f1d_15 : Cases norm_abbdf6758f1d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　体育设施管理单位应当建立健全体育设施使用、安全、卫生等管理制度，配备专职或者兼职人员进行管理，并制定突发事件应急预案，报所在地公安、体育等有关行政部门备案。 -/
def norm_abbdf6758f1d_16 : Norm := ⟨"体育设施管理单位", "建立健全体育设施使用、安全、卫生等管理制度，配备专职或者兼职人员进行管理，并制定突发事件应急预案，报所在地公安、体育等有关行政部门备案", .require⟩
theorem cases_abbdf6758f1d_16 : Cases norm_abbdf6758f1d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　体育行政部门应当会同有关部门依法对向公众开放的体育设施的使用、管理等情况进行监督检查。 -/
def norm_abbdf6758f1d_21 : Norm := ⟨"体育行政部门", "会同有关部门依法对向公众开放的体育设施的使用、管理等情况进行监督检查", .require⟩
theorem cases_abbdf6758f1d_21 : Cases norm_abbdf6758f1d_21 .aligned .opposed := obligation _ _

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
-/
/- 原文节选　第四条　县级以上人民政府应当加强对供热管理工作的组织领导，将供热事业纳入国民经济和社会发展规划，完善供热保障体系和供热管理协调机制，提高供热保障能力。 -/
def norm_e238e6cd1021_4 : Norm := ⟨"县级以上人民政府", "加强对供热管理工作的组织领导，将供热事业纳入国民经济和社会发展规划，完善供热保障体系和供热管理协调机制，提高供热保障能力", .require⟩
theorem cases_e238e6cd1021_4 : Cases norm_e238e6cd1021_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　供热单位应当依法与热用户签订供用热合同。 -/
def norm_e238e6cd1021_15 : Norm := ⟨"供热单位", "依法与热用户签订供用热合同", .require⟩
theorem cases_e238e6cd1021_15 : Cases norm_e238e6cd1021_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　设区的市人民政府应当根据当地实际，确定当地采暖供热期，明确采暖供热期起止日期，向社会公布。 -/
def norm_e238e6cd1021_23 : Norm := ⟨"设区的市人民政府", "根据当地实际，确定当地采暖供热期，明确采暖供热期起止日期，向社会公布", .require⟩
theorem cases_e238e6cd1021_23 : Cases norm_e238e6cd1021_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供热单位应当实行标准化管理和规范化服务，向社会公示服务内容、服务标准和办事程序，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班。 -/
def norm_e238e6cd1021_26 : Norm := ⟨"供热单位", "实行标准化管理和规范化服务，向社会公示服务内容、服务标准和办事程序，公开收费标准和服务电话，并在采暖供热期实行二十四小时值班", .require⟩
theorem cases_e238e6cd1021_26 : Cases norm_e238e6cd1021_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　热源单位不得擅自对供热单位推迟供热、提前停热、中途停热。 -/
def norm_e238e6cd1021_30 : Norm := ⟨"热源单位", "擅自对供热单位推迟供热、提前停热、中途停热", .forbid⟩
theorem cases_e238e6cd1021_30 : Cases norm_e238e6cd1021_30 .opposed .aligned := prohibition _ _

/- 《山西省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669446f2370e2
-/
/- 原文节选　第三条　县级以上人民政府应当加强对促进中小企业发展工作的领导，将促进中小企业发展纳入国民经济和社会发展规划，制定促进中小企业发展政策，建立中小企业促进工作协调机制，解决中小企业发展中的重大问题。 -/
def norm_a42e4ce8b814_3 : Norm := ⟨"县级以上人民政府", "加强对促进中小企业发展工作的领导，将促进中小企业发展纳入国民经济和社会发展规划，制定促进中小企业发展政策，建立中小企业促进工作协调机制，解决中小企业发展中的重大问题", .require⟩
theorem cases_a42e4ce8b814_3 : Cases norm_a42e4ce8b814_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府统计部门应当会同负责中小企业促进工作综合管理的部门及其他有关部门，建立中小企业统计监测制度，定期发布中小企业有关信息，每年发布上一年度中小企业发展报告。 -/
def norm_a42e4ce8b814_5 : Norm := ⟨"县级以上人民政府统计部门", "会同负责中小企业促进工作综合管理的部门及其他有关部门，建立中小企业统计监测制度，定期发布中小企业有关信息，每年发布上一年度中小企业发展报告", .require⟩
theorem cases_a42e4ce8b814_5 : Cases norm_a42e4ce8b814_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及其有关部门应当推进中小企业信用信息建设，实现中小企业信用信息查询和共享。 -/
def norm_a42e4ce8b814_6 : Norm := ⟨"县级以上人民政府及其有关部门", "推进中小企业信用信息建设，实现中小企业信用信息查询和共享", .require⟩
theorem cases_a42e4ce8b814_6 : Cases norm_a42e4ce8b814_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当在本级财政预算中安排中小企业发展专项资金。 -/
def norm_a42e4ce8b814_7 : Norm := ⟨"县级以上人民政府", "在本级财政预算中安排中小企业发展专项资金", .require⟩
theorem cases_a42e4ce8b814_7 : Cases norm_a42e4ce8b814_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府应当设立中小企业发展基金。 -/
def norm_a42e4ce8b814_8 : Norm := ⟨"省人民政府", "设立中小企业发展基金", .require⟩
theorem cases_a42e4ce8b814_8 : Cases norm_a42e4ce8b814_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府有关部门应当及时公布促进中小企业发展的相关税收优惠政策，以及政府性基金目录、政府定价的经营服务性收费目录、行政事业性收费目录等清单。 -/
def norm_a42e4ce8b814_9 : Norm := ⟨"县级以上人民政府有关部门", "及时公布促进中小企业发展的相关税收优惠政策，以及政府性基金目录、政府定价的经营服务性收费目录、行政事业性收费目录等清单", .require⟩
theorem cases_a42e4ce8b814_9 : Cases norm_a42e4ce8b814_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当建立和完善中小企业融资服务平台，促进融资效率提升。 -/
def norm_a42e4ce8b814_10 : Norm := ⟨"县级以上人民政府", "建立和完善中小企业融资服务平台，促进融资效率提升", .require⟩
theorem cases_a42e4ce8b814_10 : Cases norm_a42e4ce8b814_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当建立健全中小企业政府性融资担保体系，为小型微型企业提供低成本、高效率担保服务。 -/
def norm_a42e4ce8b814_12 : Norm := ⟨"县级以上人民政府", "建立健全中小企业政府性融资担保体系，为小型微型企业提供低成本、高效率担保服务", .require⟩
theorem cases_a42e4ce8b814_12 : Cases norm_a42e4ce8b814_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当支持金融机构为中小企业提供以应收账款、知识产权、股权、产品、半成品、原材料、机器设备等为担保财产的担保融资。 -/
def norm_a42e4ce8b814_13 : Norm := ⟨"县级以上人民政府", "支持金融机构为中小企业提供以应收账款、知识产权、股权、产品、半成品、原材料、机器设备等为担保财产的担保融资", .require⟩
theorem cases_a42e4ce8b814_13 : Cases norm_a42e4ce8b814_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当制定完善扶持中小企业创业的政策措施，加强创业指导和服务，改善创业环境，降低创业成本。 -/
def norm_a42e4ce8b814_16 : Norm := ⟨"县级以上人民政府", "制定完善扶持中小企业创业的政策措施，加强创业指导和服务，改善创业环境，降低创业成本", .require⟩
theorem cases_a42e4ce8b814_16 : Cases norm_a42e4ce8b814_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府及其有关部门应当根据国土空间规划，依法安排符合国家产业政策的中小企业项目发展用地。 -/
def norm_a42e4ce8b814_17 : Norm := ⟨"县级以上人民政府及其有关部门", "根据国土空间规划，依法安排符合国家产业政策的中小企业项目发展用地", .require⟩
theorem cases_a42e4ce8b814_17 : Cases norm_a42e4ce8b814_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当依托小型微型企业创业基地、重点产业集聚区、各类园区，为中小企业提供低成本、便利化生产经营场所，为创业人员提供信息咨询、创业辅导、创新支持、人员培训、市场营销、投资融资、管理咨询等服务。 -/
def norm_a42e4ce8b814_18 : Norm := ⟨"县级以上人民政府", "依托小型微型企业创业基地、重点产业集聚区、各类园区，为中小企业提供低成本、便利化生产经营场所，为创业人员提供信息咨询、创业辅导、创新支持、人员培训、市场营销、投资融资、管理咨询等服务", .require⟩
theorem cases_a42e4ce8b814_18 : Cases norm_a42e4ce8b814_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当定期组织开展大型企业和中小企业之间的项目、技术、供需等交流活动，促进中小企业的产品和服务进入大型企业的产业链或者采购系统。 -/
def norm_a42e4ce8b814_20 : Norm := ⟨"县级以上人民政府", "定期组织开展大型企业和中小企业之间的项目、技术、供需等交流活动，促进中小企业的产品和服务进入大型企业的产业链或者采购系统", .require⟩
theorem cases_a42e4ce8b814_20 : Cases norm_a42e4ce8b814_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当在政府采购网公开政府采购信息，实现采购全过程信息公开，为中小企业公平参与政府采购提供指导和服务。 -/
def norm_a42e4ce8b814_21 : Norm := ⟨"各级人民政府", "在政府采购网公开政府采购信息，实现采购全过程信息公开，为中小企业公平参与政府采购提供指导和服务", .require⟩
theorem cases_a42e4ce8b814_21 : Cases norm_a42e4ce8b814_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府及其有关部门应当建立进出口贸易综合服务平台，为中小企业提供采购、分销、报关、退税、融资等综合服务，提升贸易便利化水平。 -/
def norm_a42e4ce8b814_22 : Norm := ⟨"县级以上人民政府及其有关部门", "建立进出口贸易综合服务平台，为中小企业提供采购、分销、报关、退税、融资等综合服务，提升贸易便利化水平", .require⟩
theorem cases_a42e4ce8b814_22 : Cases norm_a42e4ce8b814_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府及其有关部门应当坚持社会化、专业化、市场化的原则，培育各类公共服务机构，采取资助、购买服务、奖励等方式，支持各类公共服务机构为中小企业提供服务。 -/
def norm_a42e4ce8b814_23 : Norm := ⟨"县级以上人民政府及其有关部门", "坚持社会化、专业化、市场化的原则，培育各类公共服务机构，采取资助、购买服务、奖励等方式，支持各类公共服务机构为中小企业提供服务", .require⟩
theorem cases_a42e4ce8b814_23 : Cases norm_a42e4ce8b814_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府应当建立全省统一的中小企业综合服务平台，统一受理中小企业的政务咨询、投诉举报，并为中小企业提供政策推送、指导等服务。 -/
def norm_a42e4ce8b814_24 : Norm := ⟨"省人民政府", "建立全省统一的中小企业综合服务平台，统一受理中小企业的政务咨询、投诉举报，并为中小企业提供政策推送、指导等服务", .require⟩
theorem cases_a42e4ce8b814_24 : Cases norm_a42e4ce8b814_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　行业协会商会等社会组织应当依法反映企业诉求，加强行业指导和自律管理，为中小企业提供信息咨询、市场拓展、权益保护、纠纷处理等方面的服务。 -/
def norm_a42e4ce8b814_25 : Norm := ⟨"行业协会商会等社会组织", "依法反映企业诉求，加强行业指导和自律管理，为中小企业提供信息咨询、市场拓展、权益保护、纠纷处理等方面的服务", .require⟩
theorem cases_a42e4ce8b814_25 : Cases norm_a42e4ce8b814_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府负责中小企业促进工作综合管理的部门应当委托第三方机构，定期开展中小企业发展环境评估，并向社会公布。 -/
def norm_a42e4ce8b814_27 : Norm := ⟨"省人民政府负责中小企业促进工作综合管理的部门", "委托第三方机构，定期开展中小企业发展环境评估，并向社会公布", .require⟩
theorem cases_a42e4ce8b814_27 : Cases norm_a42e4ce8b814_27 .aligned .opposed := obligation _ _

/- 《山西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172df131a031337
-/
/- 原文节选　第十一条　省人民政府应当建立完善全省统一的科技成果转化公共交易服务平台，连接企业、研究开发机构、高等院校和技术转移服务机构、投融资机构等，发布国内外科技成果信息和技术需求信息，提供科技成果转化交易服务。 -/
def norm_fdba6997c789_11 : Norm := ⟨"省人民政府", "建立完善全省统一的科技成果转化公共交易服务平台，连接企业、研究开发机构、高等院校和技术转移服务机构、投融资机构等，发布国内外科技成果信息和技术需求信息，提供科技成果转化交易服务", .require⟩
theorem cases_fdba6997c789_11 : Cases norm_fdba6997c789_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府科学技术行政部门应当推动建立科技成果价值评估机制，规范科技成果价值评估行业发展。 -/
def norm_fdba6997c789_12 : Norm := ⟨"省人民政府科学技术行政部门", "推动建立科技成果价值评估机制，规范科技成果价值评估行业发展", .require⟩
theorem cases_fdba6997c789_12 : Cases norm_fdba6997c789_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当保障对科技成果转化的财政投入，主要用于科技成果转化的引导资金、补助资金、贷款贴息和风险投资等。 -/
def norm_fdba6997c789_23 : Norm := ⟨"县级以上人民政府", "保障对科技成果转化的财政投入，主要用于科技成果转化的引导资金、补助资金、贷款贴息和风险投资等", .require⟩
theorem cases_fdba6997c789_23 : Cases norm_fdba6997c789_23 .aligned .opposed := obligation _ _

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
-/
/- 原文节选　第五条　省人民政府应当统筹制定促进雁门关农牧交错带发展的政策措施，建立健全议事协调机制，研究解决有关重大问题。 -/
def norm_a060a236c9e1_5 : Norm := ⟨"省人民政府", "统筹制定促进雁门关农牧交错带发展的政策措施，建立健全议事协调机制，研究解决有关重大问题", .require⟩
theorem cases_a060a236c9e1_5 : Cases norm_a060a236c9e1_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府应当制定雁门关农牧交错带发展的考核办法，对省人民政府有关部门和雁门关农牧交错带内设区的市、县（市、区）人民政府进行考核，加强监督检查。 -/
def norm_a060a236c9e1_7 : Norm := ⟨"省人民政府", "制定雁门关农牧交错带发展的考核办法，对省人民政府有关部门和雁门关农牧交错带内设区的市、县（市、区）人民政府进行考核，加强监督检查", .require⟩
theorem cases_a060a236c9e1_7 : Cases norm_a060a236c9e1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当根据生态功能重要性、生态环境敏感性与脆弱性，在雁门关农牧交错带划定生态保护红线，实行严格保护。 -/
def norm_a060a236c9e1_11 : Norm := ⟨"省人民政府", "根据生态功能重要性、生态环境敏感性与脆弱性，在雁门关农牧交错带划定生态保护红线，实行严格保护", .require⟩
theorem cases_a060a236c9e1_11 : Cases norm_a060a236c9e1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　雁门关农牧交错带内设区的市人民政府应当以土壤侵蚀临界值为标准，合理确定适宜耕种的农田坡度。 -/
def norm_a060a236c9e1_13 : Norm := ⟨"雁门关农牧交错带内设区的市人民政府", "以土壤侵蚀临界值为标准，合理确定适宜耕种的农田坡度", .require⟩
theorem cases_a060a236c9e1_13 : Cases norm_a060a236c9e1_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府应当优化雁门关农牧交错带内粮食安全考核指标。 -/
def norm_a060a236c9e1_22 : Norm := ⟨"省人民政府", "优化雁门关农牧交错带内粮食安全考核指标", .require⟩
theorem cases_a060a236c9e1_22 : Cases norm_a060a236c9e1_22 .aligned .opposed := obligation _ _

/- 《山西省保障和促进县域医疗卫生一体化办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d71aea1b5864
-/
/- 原文节选　第十八条　县级以上人民政府应当保障县域医疗卫生财政投入。 -/
def norm_1f56b77b9fd0_18 : Norm := ⟨"县级以上人民政府", "保障县域医疗卫生财政投入", .require⟩
theorem cases_1f56b77b9fd0_18 : Cases norm_1f56b77b9fd0_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当组织制定医疗卫生人员培养规划，建立规模适宜、结构合理、分布均衡的县域医疗卫生队伍，加强全科医生的培养和使用。 -/
def norm_1f56b77b9fd0_19 : Norm := ⟨"县级以上人民政府", "组织制定医疗卫生人员培养规划，建立规模适宜、结构合理、分布均衡的县域医疗卫生队伍，加强全科医生的培养和使用", .require⟩
theorem cases_1f56b77b9fd0_19 : Cases norm_1f56b77b9fd0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当加强疾病预防控制机构基础设施和服务能力建设，健全疾病预防控制管理模式，创新医防协同机制，强化县级医疗集团的疾病预防控制职责，提升乡镇卫生院、社区卫生服务中心和村卫生室疾病预防控制能力，提高县域重大疫情防控和突发公共卫生事件应急处置能力。 -/
def norm_1f56b77b9fd0_20 : Norm := ⟨"县级以上人民政府", "加强疾病预防控制机构基础设施和服务能力建设，健全疾病预防控制管理模式，创新医防协同机制，强化县级医疗集团的疾病预防控制职责，提升乡镇卫生院、社区卫生服务中心和村卫生室疾病预防控制能力，提高县域重大疫情防控和突发公共卫生事件应急处置能力", .require⟩
theorem cases_1f56b77b9fd0_20 : Cases norm_1f56b77b9fd0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当建立完善适应医疗卫生行业特点的人事制度和薪酬制度。 -/
def norm_1f56b77b9fd0_27 : Norm := ⟨"县级以上人民政府", "建立完善适应医疗卫生行业特点的人事制度和薪酬制度", .require⟩
theorem cases_1f56b77b9fd0_27 : Cases norm_1f56b77b9fd0_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府审计部门应当依法对县域医疗卫生一体化中财政投入、医疗保障基金分配管理使用等情况进行审计。 -/
def norm_1f56b77b9fd0_31 : Norm := ⟨"县级以上人民政府审计部门", "依法对县域医疗卫生一体化中财政投入、医疗保障基金分配管理使用等情况进行审计", .require⟩
theorem cases_1f56b77b9fd0_31 : Cases norm_1f56b77b9fd0_31 .aligned .opposed := obligation _ _

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
-/
/- 原文节选　第三条　县级以上人民政府应当将信息化建设和发展纳入国民经济和社会发展规划，建立健全信息化工作领导统筹协调机制，制定信息化发展政策和措施。 -/
def norm_5116096802ad_3 : Norm := ⟨"县级以上人民政府", "将信息化建设和发展纳入国民经济和社会发展规划，建立健全信息化工作领导统筹协调机制，制定信息化发展政策和措施", .require⟩
theorem cases_5116096802ad_3 : Cases norm_5116096802ad_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立信息化绩效评估指标体系和考核制度，对在信息化建设和发展中做出突出贡献的单位和个人给予表彰。 -/
def norm_5116096802ad_6 : Norm := ⟨"县级以上人民政府", "建立信息化绩效评估指标体系和考核制度，对在信息化建设和发展中做出突出贡献的单位和个人给予表彰", .require⟩
theorem cases_5116096802ad_6 : Cases norm_5116096802ad_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　信息化主管部门应当组织编制本行政区域信息化发展规划，经本级人民政府批准后公布实施。 -/
def norm_5116096802ad_7 : Norm := ⟨"信息化主管部门", "组织编制本行政区域信息化发展规划，经本级人民政府批准后公布实施", .require⟩
theorem cases_5116096802ad_7 : Cases norm_5116096802ad_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当采取措施推动公共信息基础设施的共建共享和互联互通，推进电信网、广播电视网、互联网在业务、网络和终端等层面的融合。 -/
def norm_5116096802ad_8 : Norm := ⟨"县级以上人民政府", "采取措施推动公共信息基础设施的共建共享和互联互通，推进电信网、广播电视网、互联网在业务、网络和终端等层面的融合", .require⟩
theorem cases_5116096802ad_8 : Cases norm_5116096802ad_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当建立和完善本行政区域的人口、法人、自然资源与空间地理、宏观经济、文化等基础信息数据库，促进政务信息资源共享和信息资源社会化开发利用。 -/
def norm_5116096802ad_16 : Norm := ⟨"县级以上人民政府", "建立和完善本行政区域的人口、法人、自然资源与空间地理、宏观经济、文化等基础信息数据库，促进政务信息资源共享和信息资源社会化开发利用", .require⟩
theorem cases_5116096802ad_16 : Cases norm_5116096802ad_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　国家机关应当遵循一个数据一个来源和谁采集、谁更新、谁负责的原则，在各自职责范围内做好信息资源采集、维护、更新，避免重复采集、多头采集。 -/
def norm_5116096802ad_18 : Norm := ⟨"国家机关", "遵循一个数据一个来源和谁采集、谁更新、谁负责的原则，在各自职责范围内做好信息资源采集、维护、更新，避免重复采集、多头采集", .require⟩
theorem cases_5116096802ad_18 : Cases norm_5116096802ad_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当制定鼓励信息产业发展的优惠政策和措施，加大对信息产业、示范企业和信息技术自主创新的扶持力度，发展集成电路、软件、高端元器件、电子设备等基础产业，培育有特色的信息产业，推动信息技术创新与应用。 -/
def norm_5116096802ad_21 : Norm := ⟨"省人民政府", "制定鼓励信息产业发展的优惠政策和措施，加大对信息产业、示范企业和信息技术自主创新的扶持力度，发展集成电路、软件、高端元器件、电子设备等基础产业，培育有特色的信息产业，推动信息技术创新与应用", .require⟩
theorem cases_5116096802ad_21 : Cases norm_5116096802ad_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省信息化主管部门应当会同有关部门编制信息产业发展目录，定期公布信息产业关键技术名称和产品指南。 -/
def norm_5116096802ad_22 : Norm := ⟨"省信息化主管部门", "会同有关部门编制信息产业发展目录，定期公布信息产业关键技术名称和产品指南", .require⟩
theorem cases_5116096802ad_22 : Cases norm_5116096802ad_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　信息化主管部门应当会同有关部门加强信息产业市场的监督管理，维护公平竞争秩序和消费者的合法权益。 -/
def norm_5116096802ad_27 : Norm := ⟨"信息化主管部门", "会同有关部门加强信息产业市场的监督管理，维护公平竞争秩序和消费者的合法权益", .require⟩
theorem cases_5116096802ad_27 : Cases norm_5116096802ad_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当培育、发展信息化和工业化深度融合试验区和示范企业，加快信息技术在区域、行业、企业的示范应用，建立健全信息化和工业化融合水平评估体系，推行企业首席信息官制度，推进信息化和工业化深度融合。 -/
def norm_5116096802ad_29 : Norm := ⟨"县级以上人民政府", "培育、发展信息化和工业化深度融合试验区和示范企业，加快信息技术在区域、行业、企业的示范应用，建立健全信息化和工业化融合水平评估体系，推行企业首席信息官制度，推进信息化和工业化深度融合", .require⟩
theorem cases_5116096802ad_29 : Cases norm_5116096802ad_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当推动信息化和工业化融合公共服务体系建设，支持信息化共性技术开发、技术创新服务等专业公共服务机构发展，支持面向行业和中小企业的公共信息服务平台建设，支持信息化外包服务业发展。 -/
def norm_5116096802ad_30 : Norm := ⟨"县级以上人民政府", "推动信息化和工业化融合公共服务体系建设，支持信息化共性技术开发、技术创新服务等专业公共服务机构发展，支持面向行业和中小企业的公共信息服务平台建设，支持信息化外包服务业发展", .require⟩
theorem cases_5116096802ad_30 : Cases norm_5116096802ad_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加快农村信息基础设施建设，在农业生产经营、农村社会管理、农村文化生活等方面，推广应用信息技术，促进新农村建设和现代农业发展。 -/
def norm_5116096802ad_32 : Norm := ⟨"县级以上人民政府", "加快农村信息基础设施建设，在农业生产经营、农村社会管理、农村文化生活等方面，推广应用信息技术，促进新农村建设和现代农业发展", .require⟩
theorem cases_5116096802ad_32 : Cases norm_5116096802ad_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府应当建设和完善全省统一的电子政务网络。 -/
def norm_5116096802ad_33 : Norm := ⟨"省人民政府", "建设和完善全省统一的电子政务网络", .require⟩
theorem cases_5116096802ad_33 : Cases norm_5116096802ad_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当加强教育信息化建设，实现优质教育资源共享，推进义务教育均衡发展，提高各类教育水平。 -/
def norm_5116096802ad_34 : Norm := ⟨"县级以上人民政府", "加强教育信息化建设，实现优质教育资源共享，推进义务教育均衡发展，提高各类教育水平", .require⟩
theorem cases_5116096802ad_34 : Cases norm_5116096802ad_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当采取措施，推进适合残疾人使用的信息交流技术和产品的研发、应用，为残疾人信息交流提供服务。 -/
def norm_5116096802ad_37 : Norm := ⟨"县级以上人民政府", "采取措施，推进适合残疾人使用的信息交流技术和产品的研发、应用，为残疾人信息交流提供服务", .require⟩
theorem cases_5116096802ad_37 : Cases norm_5116096802ad_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省信息化主管部门应当会同统计等有关部门建立信息化评价指标体系。 -/
def norm_5116096802ad_38 : Norm := ⟨"省信息化主管部门", "会同统计等有关部门建立信息化评价指标体系", .require⟩
theorem cases_5116096802ad_38 : Cases norm_5116096802ad_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当建立信息安全保障机制，提高信息安全风险防御能力和信息安全突发事件处置能力。 -/
def norm_5116096802ad_39 : Norm := ⟨"县级以上人民政府", "建立信息安全保障机制，提高信息安全风险防御能力和信息安全突发事件处置能力", .require⟩
theorem cases_5116096802ad_39 : Cases norm_5116096802ad_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　信息化主管部门应当会同有关部门编制本行政区域信息安全突发事件应急预案，由本级人民政府批准，并报上一级信息化主管部门备案。 -/
def norm_5116096802ad_46 : Norm := ⟨"信息化主管部门", "会同有关部门编制本行政区域信息安全突发事件应急预案，由本级人民政府批准，并报上一级信息化主管部门备案", .require⟩
theorem cases_5116096802ad_46 : Cases norm_5116096802ad_46 .aligned .opposed := obligation _ _

/- 《山西省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d4d517067d
-/
/- 原文节选　第五条　县级以上人民政府应当编制本行政区域全民阅读服务设施建设规划，根据人口规模、分布和服务需求，科学合理确定全民阅读服务设施的种类、数量、规模以及布局。 -/
def norm_62cb0aeb1fbb_5 : Norm := ⟨"县级以上人民政府", "编制本行政区域全民阅读服务设施建设规划，根据人口规模、分布和服务需求，科学合理确定全民阅读服务设施的种类、数量、规模以及布局", .require⟩
theorem cases_62cb0aeb1fbb_5 : Cases norm_62cb0aeb1fbb_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强农家书屋、社区书屋建设，推动农家书屋、社区书屋和基层综合性文化服务中心综合利用。 -/
def norm_62cb0aeb1fbb_6 : Norm := ⟨"县级以上人民政府", "加强农家书屋、社区书屋建设，推动农家书屋、社区书屋和基层综合性文化服务中心综合利用", .require⟩
theorem cases_62cb0aeb1fbb_6 : Cases norm_62cb0aeb1fbb_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当按照人口规模和实际需求，结合各级商业网点和公共服务设施，合理规划并推动建设与本地区经济社会发展水平相适应的实体书店。 -/
def norm_62cb0aeb1fbb_7 : Norm := ⟨"县级以上人民政府", "按照人口规模和实际需求，结合各级商业网点和公共服务设施，合理规划并推动建设与本地区经济社会发展水平相适应的实体书店", .require⟩
theorem cases_62cb0aeb1fbb_7 : Cases norm_62cb0aeb1fbb_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当加强全民阅读设施的数字化和网络化建设，提升数字阅读服务能力。 -/
def norm_62cb0aeb1fbb_8 : Norm := ⟨"县级以上人民政府", "加强全民阅读设施的数字化和网络化建设，提升数字阅读服务能力", .require⟩
theorem cases_62cb0aeb1fbb_8 : Cases norm_62cb0aeb1fbb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及其有关部门应当加强全民阅读推广工作，创建全民阅读地方品牌，开展主题阅读活动，营造全民阅读社会氛围。 -/
def norm_62cb0aeb1fbb_14 : Norm := ⟨"县级以上人民政府及其有关部门", "加强全民阅读推广工作，创建全民阅读地方品牌，开展主题阅读活动，营造全民阅读社会氛围", .require⟩
theorem cases_62cb0aeb1fbb_14 : Cases norm_62cb0aeb1fbb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省新闻出版主管部门应当会同有关部门建立和完善原创出版物、优秀出版物的创作生产引导机制。 -/
def norm_62cb0aeb1fbb_15 : Norm := ⟨"省新闻出版主管部门", "会同有关部门建立和完善原创出版物、优秀出版物的创作生产引导机制", .require⟩
theorem cases_62cb0aeb1fbb_15 : Cases norm_62cb0aeb1fbb_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省新闻出版主管部门应当会同有关部门定期向社会公布全民阅读推荐书目。 -/
def norm_62cb0aeb1fbb_16 : Norm := ⟨"省新闻出版主管部门", "会同有关部门定期向社会公布全民阅读推荐书目", .require⟩
theorem cases_62cb0aeb1fbb_16 : Cases norm_62cb0aeb1fbb_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　企业应当依托职工书屋等设施，组织职工开展阅读能力辅导、知识讲座、读书交流、阅读积分激励等活动。 -/
def norm_62cb0aeb1fbb_18 : Norm := ⟨"企业", "依托职工书屋等设施，组织职工开展阅读能力辅导、知识讲座、读书交流、阅读积分激励等活动", .require⟩
theorem cases_62cb0aeb1fbb_18 : Cases norm_62cb0aeb1fbb_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当为农村留守儿童、困难家庭儿童、孤残儿童等提供基本阅读服务，解决阅读方面存在的特殊困难。 -/
def norm_62cb0aeb1fbb_21 : Norm := ⟨"各级人民政府", "为农村留守儿童、困难家庭儿童、孤残儿童等提供基本阅读服务，解决阅读方面存在的特殊困难", .require⟩
theorem cases_62cb0aeb1fbb_21 : Cases norm_62cb0aeb1fbb_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上新闻出版主管部门应当会同文化和旅游、民政、残疾人联合会等部门和单位，为阅读障碍者提供盲文出版物、大字出版物、有声读物等特殊阅读资源，开展阅读指导服务。 -/
def norm_62cb0aeb1fbb_22 : Norm := ⟨"县级以上新闻出版主管部门", "会同文化和旅游、民政、残疾人联合会等部门和单位，为阅读障碍者提供盲文出版物、大字出版物、有声读物等特殊阅读资源，开展阅读指导服务", .require⟩
theorem cases_62cb0aeb1fbb_22 : Cases norm_62cb0aeb1fbb_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当加强农村地区、偏远地区和革命老区的全民阅读服务设施建设，促进全民阅读均衡协调发展。 -/
def norm_62cb0aeb1fbb_28 : Norm := ⟨"县级以上人民政府", "加强农村地区、偏远地区和革命老区的全民阅读服务设施建设，促进全民阅读均衡协调发展", .require⟩
theorem cases_62cb0aeb1fbb_28 : Cases norm_62cb0aeb1fbb_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上新闻出版主管部门应当会同文化和旅游等有关部门建立全民阅读激励机制，树立先进典型、评选优秀品牌。 -/
def norm_62cb0aeb1fbb_30 : Norm := ⟨"县级以上新闻出版主管部门", "会同文化和旅游等有关部门建立全民阅读激励机制，树立先进典型、评选优秀品牌", .require⟩
theorem cases_62cb0aeb1fbb_30 : Cases norm_62cb0aeb1fbb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　全民阅读服务设施管理单位应当建立健全管理制度，规范全民阅读服务设施的使用，公告服务项目和开放时间，明确管理人和岗位职责。 -/
def norm_62cb0aeb1fbb_32 : Norm := ⟨"全民阅读服务设施管理单位", "建立健全管理制度，规范全民阅读服务设施的使用，公告服务项目和开放时间，明确管理人和岗位职责", .require⟩
theorem cases_62cb0aeb1fbb_32 : Cases norm_62cb0aeb1fbb_32 .aligned .opposed := obligation _ _

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
-/
/- 原文节选　第四条　县级以上人民政府应当加强对公共图书馆事业的领导，将公共图书馆事业纳入本级国民经济和社会发展规划，将公共图书馆建设纳入国土空间规划。 -/
def norm_64d1420e8d2b_4 : Norm := ⟨"县级以上人民政府", "加强对公共图书馆事业的领导，将公共图书馆事业纳入本级国民经济和社会发展规划，将公共图书馆建设纳入国土空间规划", .require⟩
theorem cases_64d1420e8d2b_4 : Cases norm_64d1420e8d2b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当支持公共图书馆行业组织发展。 -/
def norm_64d1420e8d2b_6 : Norm := ⟨"县级以上人民政府", "支持公共图书馆行业组织发展", .require⟩
theorem cases_64d1420e8d2b_6 : Cases norm_64d1420e8d2b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当支持公民、法人和其他组织通过捐赠资金、设施、设备、文献信息以及资助项目、赞助活动等形式，参与公共图书馆建设与发展，并依法给予税收优惠。 -/
def norm_64d1420e8d2b_7 : Norm := ⟨"县级以上人民政府", "支持公民、法人和其他组织通过捐赠资金、设施、设备、文献信息以及资助项目、赞助活动等形式，参与公共图书馆建设与发展，并依法给予税收优惠", .require⟩
theorem cases_64d1420e8d2b_7 : Cases norm_64d1420e8d2b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当设立本级公共图书馆，根据本行政区域经济社会文化发展需求和人口分布状况，建立覆盖城乡的公共图书馆服务网络。 -/
def norm_64d1420e8d2b_10 : Norm := ⟨"县级以上人民政府", "设立本级公共图书馆，根据本行政区域经济社会文化发展需求和人口分布状况，建立覆盖城乡的公共图书馆服务网络", .require⟩
theorem cases_64d1420e8d2b_10 : Cases norm_64d1420e8d2b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当加强公共图书馆配套设施建设，改善公共图书馆周边安全、卫生和环境等条件，优化公共交通路线，将公共图书馆标志纳入路标、路牌、公共交通等城市公共标识系统。 -/
def norm_64d1420e8d2b_13 : Norm := ⟨"县级以上人民政府", "加强公共图书馆配套设施建设，改善公共图书馆周边安全、卫生和环境等条件，优化公共交通路线，将公共图书馆标志纳入路标、路牌、公共交通等城市公共标识系统", .require⟩
theorem cases_64d1420e8d2b_13 : Cases norm_64d1420e8d2b_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当支持公共图书馆数字化、网络化、智能化建设，推动运用大数据、互联网、人工智能等现代信息技术和传播技术，开展智慧化应用场景体验服务，提升服务水平。 -/
def norm_64d1420e8d2b_26 : Norm := ⟨"县级以上人民政府", "支持公共图书馆数字化、网络化、智能化建设，推动运用大数据、互联网、人工智能等现代信息技术和传播技术，开展智慧化应用场景体验服务，提升服务水平", .require⟩
theorem cases_64d1420e8d2b_26 : Cases norm_64d1420e8d2b_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当加强新型公共阅读空间建设选址的布局规划，支持新型公共阅读空间建设，开展图书阅读、艺术展览、文化沙龙等服务。 -/
def norm_64d1420e8d2b_35 : Norm := ⟨"县级以上人民政府", "加强新型公共阅读空间建设选址的布局规划，支持新型公共阅读空间建设，开展图书阅读、艺术展览、文化沙龙等服务", .require⟩
theorem cases_64d1420e8d2b_35 : Cases norm_64d1420e8d2b_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当支持公共图书馆与学校、科研机构图书馆以及其他类型图书馆联合开展馆际互借、文献传递、参考咨询、数字资源共享等服务。 -/
def norm_64d1420e8d2b_36 : Norm := ⟨"县级以上人民政府", "支持公共图书馆与学校、科研机构图书馆以及其他类型图书馆联合开展馆际互借、文献传递、参考咨询、数字资源共享等服务", .require⟩
theorem cases_64d1420e8d2b_36 : Cases norm_64d1420e8d2b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当推动公共图书馆与景区共建阅读空间，加快公共图书馆服务与旅游公共服务的融合发展。 -/
def norm_64d1420e8d2b_37 : Norm := ⟨"县级以上人民政府", "推动公共图书馆与景区共建阅读空间，加快公共图书馆服务与旅游公共服务的融合发展", .require⟩
theorem cases_64d1420e8d2b_37 : Cases norm_64d1420e8d2b_37 .aligned .opposed := obligation _ _

/- 《山西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a62da219f4b0c
-/
/- 原文节选　第四条　县级以上人民政府应当将公共文化服务纳入国民经济和社会发展规划，建立公共文化服务综合协调机制，加强跨部门、跨行业、跨区域公共文化服务资源的整合，实现公共文化服务资源共建共享、互联互通。 -/
def norm_e37694a748cb_4 : Norm := ⟨"县级以上人民政府", "将公共文化服务纳入国民经济和社会发展规划，建立公共文化服务综合协调机制，加强跨部门、跨行业、跨区域公共文化服务资源的整合，实现公共文化服务资源共建共享、互联互通", .require⟩
theorem cases_e37694a748cb_4 : Cases norm_e37694a748cb_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得侵占公共文化设施建设用地或者擅自改变其用途。 -/
def norm_e37694a748cb_8 : Norm := ⟨"任何单位和个人", "侵占公共文化设施建设用地或者擅自改变其用途", .forbid⟩
theorem cases_e37694a748cb_8 : Cases norm_e37694a748cb_8 .opposed .aligned := prohibition _ _

/- 原文节选　第十二条　省人民政府应当根据国家基本公共文化服务指导标准，制定本省基本公共文化服务实施标准。 -/
def norm_e37694a748cb_12 : Norm := ⟨"省人民政府", "根据国家基本公共文化服务指导标准，制定本省基本公共文化服务实施标准", .require⟩
theorem cases_e37694a748cb_12 : Cases norm_e37694a748cb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当建立政府购买公共文化服务机制，根据国家和本省制定的指导性意见和目录，结合当地经济社会发展水平、公共文化服务需求和财政预算安排，确定购买的具体项目和内容，并向社会公布。 -/
def norm_e37694a748cb_13 : Norm := ⟨"县级以上人民政府", "建立政府购买公共文化服务机制，根据国家和本省制定的指导性意见和目录，结合当地经济社会发展水平、公共文化服务需求和财政预算安排，确定购买的具体项目和内容，并向社会公布", .require⟩
theorem cases_e37694a748cb_13 : Cases norm_e37694a748cb_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公益性文化单位应当完善公共文化服务项目、丰富服务内容，向公众提供免费或者优惠的文艺演出、陈列展览、电影放映、广播电视和网络视听节目、阅读服务、中华优秀传统文化传承体验、艺术普及、法治宣传、体育健身、科学普及等公共文化服务。 -/
def norm_e37694a748cb_14 : Norm := ⟨"公益性文化单位", "完善公共文化服务项目、丰富服务内容，向公众提供免费或者优惠的文艺演出、陈列展览、电影放映、广播电视和网络视听节目、阅读服务、中华优秀传统文化传承体验、艺术普及、法治宣传、体育健身、科学普及等公共文化服务", .require⟩
theorem cases_e37694a748cb_14 : Cases norm_e37694a748cb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当根据未成年人、老年人、残疾人等群体的特点与需求，配备适老化、适儿化设施和无障碍设施，采取多种形式，提供便利可及的公共文化服务。 -/
def norm_e37694a748cb_17 : Norm := ⟨"县级以上人民政府", "根据未成年人、老年人、残疾人等群体的特点与需求，配备适老化、适儿化设施和无障碍设施，采取多种形式，提供便利可及的公共文化服务", .require⟩
theorem cases_e37694a748cb_17 : Cases norm_e37694a748cb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府以及有关部门应当支持驻晋部队基层文化建设，开展文化拥军活动，助力强军文化建设，促进军民文化融合。 -/
def norm_e37694a748cb_18 : Norm := ⟨"各级人民政府以及有关部门", "支持驻晋部队基层文化建设，开展文化拥军活动，助力强军文化建设，促进军民文化融合", .require⟩
theorem cases_e37694a748cb_18 : Cases norm_e37694a748cb_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府文化和旅游主管部门应当建立健全公共文化志愿服务体系，完善公共文化志愿服务的组织、保障、培训、激励等机制。 -/
def norm_e37694a748cb_23 : Norm := ⟨"县级以上人民政府文化和旅游主管部门", "建立健全公共文化志愿服务体系，完善公共文化志愿服务的组织、保障、培训、激励等机制", .require⟩
theorem cases_e37694a748cb_23 : Cases norm_e37694a748cb_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府以及有关部门应当推动中华优秀传统文化传承发展，推进优秀传统文化创造性转化、创新性发展。 -/
def norm_e37694a748cb_24 : Norm := ⟨"县级以上人民政府以及有关部门", "推动中华优秀传统文化传承发展，推进优秀传统文化创造性转化、创新性发展", .require⟩
theorem cases_e37694a748cb_24 : Cases norm_e37694a748cb_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府以及有关部门应当围绕传承弘扬山西特色文化，组织开展公共文化活动，展现、阐释、传承历史文化遗产承载的文化价值和精神内涵。 -/
def norm_e37694a748cb_25 : Norm := ⟨"各级人民政府以及有关部门", "围绕传承弘扬山西特色文化，组织开展公共文化活动，展现、阐释、传承历史文化遗产承载的文化价值和精神内涵", .require⟩
theorem cases_e37694a748cb_25 : Cases norm_e37694a748cb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府以及有关部门应当完善红色文化传承、创新、传播、开发体系，利用红色文化遗址和爱国主义教育基地等红色资源，加强文艺创作，培育山西红色文化品牌。 -/
def norm_e37694a748cb_26 : Norm := ⟨"各级人民政府以及有关部门", "完善红色文化传承、创新、传播、开发体系，利用红色文化遗址和爱国主义教育基地等红色资源，加强文艺创作，培育山西红色文化品牌", .require⟩
theorem cases_e37694a748cb_26 : Cases norm_e37694a748cb_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府以及有关部门应当组织开展百姓大舞台、大家唱、村晚等公共文化活动，引导和支持群众在中国传统节日、法定假日期间，开展具有地方特色的民俗活动。 -/
def norm_e37694a748cb_27 : Norm := ⟨"各级人民政府以及有关部门", "组织开展百姓大舞台、大家唱、村晚等公共文化活动，引导和支持群众在中国传统节日、法定假日期间，开展具有地方特色的民俗活动", .require⟩
theorem cases_e37694a748cb_27 : Cases norm_e37694a748cb_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当将公共文化服务经费纳入本级财政预算，保障本行政区域公共文化服务经费。 -/
def norm_e37694a748cb_28 : Norm := ⟨"县级以上人民政府", "将公共文化服务经费纳入本级财政预算，保障本行政区域公共文化服务经费", .require⟩
theorem cases_e37694a748cb_28 : Cases norm_e37694a748cb_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当按照公共文化设施的功能、任务和服务人口规模，合理设置公共文化服务岗位，配备专业工作人员。 -/
def norm_e37694a748cb_30 : Norm := ⟨"县级以上人民政府", "按照公共文化设施的功能、任务和服务人口规模，合理设置公共文化服务岗位，配备专业工作人员", .require⟩
theorem cases_e37694a748cb_30 : Cases norm_e37694a748cb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府有关部门应当在项目申报、职称评定、学习培训、表彰奖励等方面，同等对待公益性文化单位及其人员和其他提供公共文化服务的单位及其人员。 -/
def norm_e37694a748cb_31 : Norm := ⟨"县级以上人民政府有关部门", "在项目申报、职称评定、学习培训、表彰奖励等方面，同等对待公益性文化单位及其人员和其他提供公共文化服务的单位及其人员", .require⟩
theorem cases_e37694a748cb_31 : Cases norm_e37694a748cb_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府以及有关部门应当建立促进民间文化人才发展的培养、评价机制，提供业务指导、信息咨询等服务，加强民间文化人才培养。 -/
def norm_e37694a748cb_32 : Norm := ⟨"县级以上人民政府以及有关部门", "建立促进民间文化人才发展的培养、评价机制，提供业务指导、信息咨询等服务，加强民间文化人才培养", .require⟩
theorem cases_e37694a748cb_32 : Cases norm_e37694a748cb_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当加强对公共文化服务工作的监督检查，建立有公众参与的公共文化服务考核评价制度，并将考核评价结果作为确定补贴或者奖励的依据。 -/
def norm_e37694a748cb_33 : Norm := ⟨"各级人民政府", "加强对公共文化服务工作的监督检查，建立有公众参与的公共文化服务考核评价制度，并将考核评价结果作为确定补贴或者奖励的依据", .require⟩
theorem cases_e37694a748cb_33 : Cases norm_e37694a748cb_33 .aligned .opposed := obligation _ _

end LocalLaw.Duty
