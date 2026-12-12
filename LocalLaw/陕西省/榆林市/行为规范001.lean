import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
-/
/- 原文节选　第五十条　市人民政府应当加强对征集立法建议项目和执行立法规划、立法计划的统筹协调。 -/
def norm_ddab9aed31ca_50 : Norm := ⟨"市人民政府", "加强对征集立法建议项目和执行立法规划、立法计划的统筹协调", .require⟩
theorem cases_ddab9aed31ca_50 : Cases norm_ddab9aed31ca_50 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民代表大会常务委员会应当建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制。 -/
def norm_ddab9aed31ca_60 : Norm := ⟨"市人民代表大会常务委员会", "建立立法专家咨询制度、立法协商制度和基层立法联系点制度，健全立法工作与社会公众的沟通机制", .require⟩
theorem cases_ddab9aed31ca_60 : Cases norm_ddab9aed31ca_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　市人民代表大会常务委员会应当根据国家和本省的立法情况、全国人民代表大会常务委员会和省人民代表大会常务委员会要求、本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的委员会的建议，组织开展市地方性法规的清理工作。 -/
def norm_ddab9aed31ca_62 : Norm := ⟨"市人民代表大会常务委员会", "根据国家和本省的立法情况、全国人民代表大会常务委员会和省人民代表大会常务委员会要求、本市经济社会发展需要或者执法检查、立法后评估的情况以及有关的委员会的建议，组织开展市地方性法规的清理工作", .require⟩
theorem cases_ddab9aed31ca_62 : Cases norm_ddab9aed31ca_62 .aligned .opposed := obligation _ _

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
-/
/- 原文节选　第十一条　环境卫生主管部门应当会同有关部门，根据城镇总体规划和国家规定的环境卫生标准，结合本地实际，编制环境卫生专业规划和年度建设计划，报本级人民政府批准后组织实施。 -/
def norm_58291c31fa99_11 : Norm := ⟨"环境卫生主管部门", "会同有关部门，根据城镇总体规划和国家规定的环境卫生标准，结合本地实际，编制环境卫生专业规划和年度建设计划，报本级人民政府批准后组织实施", .require⟩
theorem cases_58291c31fa99_11 : Cases norm_58291c31fa99_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　环境卫生主管部门应当建立环境卫生责任的问责制度，并定期组织检查评比，对不按责任区要求履行责任的，给予通报批评，并责令改正。 -/
def norm_58291c31fa99_22 : Norm := ⟨"环境卫生主管部门", "建立环境卫生责任的问责制度，并定期组织检查评比，对不按责任区要求履行责任的，给予通报批评，并责令改正", .require⟩
theorem cases_58291c31fa99_22 : Cases norm_58291c31fa99_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　环境卫生主管部门应当加强对城镇环境卫生设施的管护工作和环境卫生清扫保洁工作的监督检查，建立考核和监督机制，对环境卫生作业情况进行考核和评估，并定期向社会公布环境卫生状况。 -/
def norm_58291c31fa99_25 : Norm := ⟨"环境卫生主管部门", "加强对城镇环境卫生设施的管护工作和环境卫生清扫保洁工作的监督检查，建立考核和监督机制，对环境卫生作业情况进行考核和评估，并定期向社会公布环境卫生状况", .require⟩
theorem cases_58291c31fa99_25 : Cases norm_58291c31fa99_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　单位和个人应当缴纳城镇生活垃圾处理费，具体收费标准由市价格主管部门会同环境卫生主管部门制定，报本级人民政府批准后执行。 -/
def norm_58291c31fa99_30 : Norm := ⟨"单位和个人", "缴纳城镇生活垃圾处理费，具体收费标准由市价格主管部门会同环境卫生主管部门制定，报本级人民政府批准后执行", .require⟩
theorem cases_58291c31fa99_30 : Cases norm_58291c31fa99_30 .aligned .opposed := obligation _ _

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
-/
/- 原文节选　第七条　供水行政主管部门应当会同有关部门编制城镇供水专项规划，经上级供水行政主管部门同意后，报本级人民政府批准实施。 -/
def norm_294fc514050a_7 : Norm := ⟨"供水行政主管部门", "会同有关部门编制城镇供水专项规划，经上级供水行政主管部门同意后，报本级人民政府批准实施", .require⟩
theorem cases_294fc514050a_7 : Cases norm_294fc514050a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　二次供水设施管理人员应当具备相应的专业技能，熟悉设施的技术性能和运行要求，严格遵守操作规程。 -/
def norm_294fc514050a_17 : Norm := ⟨"二次供水设施管理人员", "具备相应的专业技能，熟悉设施的技术性能和运行要求，严格遵守操作规程", .require⟩
theorem cases_294fc514050a_17 : Cases norm_294fc514050a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　二次供水设施管理单位应当保持不间断供水。 -/
def norm_294fc514050a_18 : Norm := ⟨"二次供水设施管理单位", "保持不间断供水", .require⟩
theorem cases_294fc514050a_18 : Cases norm_294fc514050a_18 .aligned .opposed := obligation _ _

/- 《榆林市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a18601a08a9
-/
/- 原文节选　第九条　生态环境主管部门应当充分利用科技信息手段加强扬尘污染监督，定期发布扬尘污染信息，实现各监督管理部门之间的信息共享。 -/
def norm_c17c298c4dee_9 : Norm := ⟨"生态环境主管部门", "充分利用科技信息手段加强扬尘污染监督，定期发布扬尘污染信息，实现各监督管理部门之间的信息共享", .require⟩
theorem cases_c17c298c4dee_9 : Cases norm_c17c298c4dee_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　工程建设单位应当在施工前向工程主管部门、生态环境主管部门提交工地扬尘污染防治方案，所需费用列入工程预算，并在工程承包合同中明确施工单位防治扬尘污染的责任，督促施工单位落实扬尘污染防治措施。 -/
def norm_c17c298c4dee_12 : Norm := ⟨"工程建设单位", "在施工前向工程主管部门、生态环境主管部门提交工地扬尘污染防治方案，所需费用列入工程预算，并在工程承包合同中明确施工单位防治扬尘污染的责任，督促施工单位落实扬尘污染防治措施", .require⟩
theorem cases_c17c298c4dee_12 : Cases norm_c17c298c4dee_12 .aligned .opposed := obligation _ _

/- 《榆林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186151f99037bc7
-/
/- 原文节选　第七条　公民应当牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结。 -/
def norm_e047652abb26_7 : Norm := ⟨"公民", "牢固树立国家观念，爱党爱国爱社会主义，维护国家安全、荣誉和利益，维护国家统一和民族团结", .require⟩
theorem cases_e047652abb26_7 : Cases norm_e047652abb26_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当传承中华民族传统美德，遵守社会公德、恪守职业道德、践行家庭美德、提升个人品德，弘扬榆林治沙精神，积极参与文明榆林建设，做文明有礼榆林人。 -/
def norm_e047652abb26_8 : Norm := ⟨"公民", "传承中华民族传统美德，遵守社会公德、恪守职业道德、践行家庭美德、提升个人品德，弘扬榆林治沙精神，积极参与文明榆林建设，做文明有礼榆林人", .require⟩
theorem cases_e047652abb26_8 : Cases norm_e047652abb26_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公民应当遵守网络信息管理的法律法规，自觉维护网络安全和秩序。 -/
def norm_e047652abb26_19 : Norm := ⟨"公民", "遵守网络信息管理的法律法规，自觉维护网络安全和秩序", .require⟩
theorem cases_e047652abb26_19 : Cases norm_e047652abb26_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　互联网租赁自行车运营企业应当落实对车辆停放管理的责任，采取有效措施规范用户停车行为，及时清理违规停放、存在安全隐患和不能提供服务的车辆，维护城市市容和交通安全秩序。 -/
def norm_e047652abb26_31 : Norm := ⟨"互联网租赁自行车运营企业", "落实对车辆停放管理的责任，采取有效措施规范用户停车行为，及时清理违规停放、存在安全隐患和不能提供服务的车辆，维护城市市容和交通安全秩序", .require⟩
theorem cases_e047652abb26_31 : Cases norm_e047652abb26_31 .aligned .opposed := obligation _ _

/- 《榆林市无定河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb10df111be7
-/
/- 原文节选　第十三条　市人民政府应当根据依法批准的无定河流域水污染防治规划，组织制定本市的无定河流域水污染防治规划。 -/
def norm_4454751c6179_13 : Norm := ⟨"市人民政府", "根据依法批准的无定河流域水污染防治规划，组织制定本市的无定河流域水污染防治规划", .require⟩
theorem cases_4454751c6179_13 : Cases norm_4454751c6179_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府生态环境主管部门应当定期组织开展无定河流域河流断面水质监测，并将监测结果及时通报市水行政主管部门和流域内的县（市、区）人民政府。 -/
def norm_4454751c6179_17 : Norm := ⟨"市人民政府生态环境主管部门", "定期组织开展无定河流域河流断面水质监测，并将监测结果及时通报市水行政主管部门和流域内的县（市、区）人民政府", .require⟩
theorem cases_4454751c6179_17 : Cases norm_4454751c6179_17 .aligned .opposed := obligation _ _

/- 《榆林市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
-/
/- 原文节选　第二十三条　公共停车场和经营性专用停车场的经营服务单位应当办理营业执照等相关手续，并依法在市、县（市、区）城市管理执法部门备案。 -/
def norm_1e93dbdc540a_23 : Norm := ⟨"公共停车场和经营性专用停车场的经营服务单位", "办理营业执照等相关手续，并依法在市、县（市、区）城市管理执法部门备案", .require⟩
theorem cases_1e93dbdc540a_23 : Cases norm_1e93dbdc540a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市城市管理执法部门应当会同市公安机关交通管理部门组织建立、完善统一的智慧停车综合管理信息服务系统，实时公布停车场分布位置、泊位数量、使用状况和收费标准等信息，向社会提供停车指引服务。 -/
def norm_1e93dbdc540a_24 : Norm := ⟨"市城市管理执法部门", "会同市公安机关交通管理部门组织建立、完善统一的智慧停车综合管理信息服务系统，实时公布停车场分布位置、泊位数量、使用状况和收费标准等信息，向社会提供停车指引服务", .require⟩
theorem cases_1e93dbdc540a_24 : Cases norm_1e93dbdc540a_24 .aligned .opposed := obligation _ _

/- 《榆林市气象灾害防御重点单位气象安全管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913c2e17f5935
-/
/- 原文节选　第十一条　重点单位应当将气象灾害防御工作纳入本单位安全生产责任体系，按照规定明确气象灾害防御责任部门、责任人及其职责，保障本单位气象灾害防御工作所需经费，建立健全气象灾害防御工作制度。 -/
def norm_bfac67d6177d_11 : Norm := ⟨"重点单位", "将气象灾害防御工作纳入本单位安全生产责任体系，按照规定明确气象灾害防御责任部门、责任人及其职责，保障本单位气象灾害防御工作所需经费，建立健全气象灾害防御工作制度", .require⟩
theorem cases_bfac67d6177d_11 : Cases norm_bfac67d6177d_11 .aligned .opposed := obligation _ _

/- 《榆林市生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b214fec60034e
-/
/- 原文节选　第九条　发展和改革部门应当会同有关部门，根据本行政区域内人口、地域、生活垃圾产生量、处理目标等情况，组织编制生活垃圾分类和处理设施建设专项规划，报本级人民政府批准后实施。 -/
def norm_470d261d03ac_9 : Norm := ⟨"发展和改革部门", "会同有关部门，根据本行政区域内人口、地域、生活垃圾产生量、处理目标等情况，组织编制生活垃圾分类和处理设施建设专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_470d261d03ac_9 : Cases norm_470d261d03ac_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　环境卫生主管部门应当会同有关部门建立生活垃圾分类激励机制。 -/
def norm_470d261d03ac_23 : Norm := ⟨"环境卫生主管部门", "会同有关部门建立生活垃圾分类激励机制", .require⟩
theorem cases_470d261d03ac_23 : Cases norm_470d261d03ac_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　环境卫生主管部门应当建立生活垃圾分类管理信息系统，实现生活垃圾分类投放、收集、运输和处理全过程管理。 -/
def norm_470d261d03ac_24 : Norm := ⟨"环境卫生主管部门", "建立生活垃圾分类管理信息系统，实现生活垃圾分类投放、收集、运输和处理全过程管理", .require⟩
theorem cases_470d261d03ac_24 : Cases norm_470d261d03ac_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　环境卫生主管部门应当公布举报和投诉电话、信箱和电子邮件等，依法处理有关生活垃圾分类管理事项的举报和投诉。 -/
def norm_470d261d03ac_25 : Norm := ⟨"环境卫生主管部门", "公布举报和投诉电话、信箱和电子邮件等，依法处理有关生活垃圾分类管理事项的举报和投诉", .require⟩
theorem cases_470d261d03ac_25 : Cases norm_470d261d03ac_25 .aligned .opposed := obligation _ _

/- 《榆林市红碱淖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818196d3993601970f799f8d72a5
-/
/- 原文节选　第十三条　红碱淖保护区管理机构应当加强遗鸥等珍稀濒危鸟类及其他野生动物的保护，强化栖息地修复治理，构建生态廊道，开展野外巡护和监测，有效遏制人为干扰和破坏，促进野生动物自然繁育和种群复壮。 -/
def norm_78dccac06942_13 : Norm := ⟨"红碱淖保护区管理机构", "加强遗鸥等珍稀濒危鸟类及其他野生动物的保护，强化栖息地修复治理，构建生态廊道，开展野外巡护和监测，有效遏制人为干扰和破坏，促进野生动物自然繁育和种群复壮", .require⟩
theorem cases_78dccac06942_13 : Cases norm_78dccac06942_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　林业和草原主管部门应当建立鸟类及其他野生动物救护机制。 -/
def norm_78dccac06942_14 : Norm := ⟨"林业和草原主管部门", "建立鸟类及其他野生动物救护机制", .require⟩
theorem cases_78dccac06942_14 : Cases norm_78dccac06942_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　红碱淖保护区管理机构应当利用高科技手段和现代化设备，提升红碱淖保护区自然保育、巡护和监测等信息化、智能化水平，建设智慧自然保护区。 -/
def norm_78dccac06942_16 : Norm := ⟨"红碱淖保护区管理机构", "利用高科技手段和现代化设备，提升红碱淖保护区自然保育、巡护和监测等信息化、智能化水平，建设智慧自然保护区", .require⟩
theorem cases_78dccac06942_16 : Cases norm_78dccac06942_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　神木市人民政府应当加强入湖河道综合治理，采取河道清障、清淤疏浚、岸坡整治、闸坝调度等措施，恢复入湖河道生态功能，提高水体自然净化能力，涵养和保护水资源。 -/
def norm_78dccac06942_19 : Norm := ⟨"神木市人民政府", "加强入湖河道综合治理，采取河道清障、清淤疏浚、岸坡整治、闸坝调度等措施，恢复入湖河道生态功能，提高水体自然净化能力，涵养和保护水资源", .require⟩
theorem cases_78dccac06942_19 : Cases norm_78dccac06942_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　神木市人民政府应当组织发展高效节水农业，加强农业节水设施和农业用水计量设施建设，选育推广低耗水、高耐旱农作物，降低农业耗水量。 -/
def norm_78dccac06942_21 : Norm := ⟨"神木市人民政府", "组织发展高效节水农业，加强农业节水设施和农业用水计量设施建设，选育推广低耗水、高耐旱农作物，降低农业耗水量", .require⟩
theorem cases_78dccac06942_21 : Cases norm_78dccac06942_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　神木市人民政府应当组织林业和草原、公安、自然资源和规划、生态环境、农业农村等部门以及红碱淖保护区管理机构建立执法协作机制，根据需要开展联合执法。 -/
def norm_78dccac06942_24 : Norm := ⟨"神木市人民政府", "组织林业和草原、公安、自然资源和规划、生态环境、农业农村等部门以及红碱淖保护区管理机构建立执法协作机制，根据需要开展联合执法", .require⟩
theorem cases_78dccac06942_24 : Cases norm_78dccac06942_24 .aligned .opposed := obligation _ _

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
-/
/- 原文节选　第二十条　统万城遗址保护管理机构应当建立健全数字化综合信息管理系统，保存遗址相关数据，对遗址本体保护状况和周边环境实施智慧监测。 -/
def norm_e57a31b82af3_20 : Norm := ⟨"统万城遗址保护管理机构", "建立健全数字化综合信息管理系统，保存遗址相关数据，对遗址本体保护状况和周边环境实施智慧监测", .require⟩
theorem cases_e57a31b82af3_20 : Cases norm_e57a31b82af3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　统万城遗址保护管理机构应当按照统万城遗址保护要求，建立健全安全制度，落实安全责任，配备防火、防盗、防洪、避雷、防破坏、防自然损坏等设施设备并保持完好，开展经常性安全检查，及时消除安全隐患。 -/
def norm_e57a31b82af3_21 : Norm := ⟨"统万城遗址保护管理机构", "按照统万城遗址保护要求，建立健全安全制度，落实安全责任，配备防火、防盗、防洪、避雷、防破坏、防自然损坏等设施设备并保持完好，开展经常性安全检查，及时消除安全隐患", .require⟩
theorem cases_e57a31b82af3_21 : Cases norm_e57a31b82af3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　靖边县文物行政部门应当制定应急预案，报靖边县人民政府批准，并定期组织开展应急演练。 -/
def norm_e57a31b82af3_22 : Norm := ⟨"靖边县文物行政部门", "制定应急预案，报靖边县人民政府批准，并定期组织开展应急演练", .require⟩
theorem cases_e57a31b82af3_22 : Cases norm_e57a31b82af3_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　靖边县人民政府及其有关部门应当在确保文物安全的前提下，因地制宜推进统万城遗址文物资源的活化利用，促进文化创意产品研发，拓展文化服务内容，发展特色文化旅游产业，促进文旅融合发展。 -/
def norm_e57a31b82af3_28 : Norm := ⟨"靖边县人民政府及其有关部门", "在确保文物安全的前提下，因地制宜推进统万城遗址文物资源的活化利用，促进文化创意产品研发，拓展文化服务内容，发展特色文化旅游产业，促进文旅融合发展", .require⟩
theorem cases_e57a31b82af3_28 : Cases norm_e57a31b82af3_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　统万城遗址保护管理机构应当根据统万城遗址保护的需要，确定开放区域和参观路线，根据承载能力严格控制游客接待规模，确保游客和文物安全。 -/
def norm_e57a31b82af3_29 : Norm := ⟨"统万城遗址保护管理机构", "根据统万城遗址保护的需要，确定开放区域和参观路线，根据承载能力严格控制游客接待规模，确保游客和文物安全", .require⟩
theorem cases_e57a31b82af3_29 : Cases norm_e57a31b82af3_29 .aligned .opposed := obligation _ _

/- 《榆林市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c35985072957
-/
/- 原文节选　第二十条　用水单位和个人应当按照法律、法规和有关技术标准要求安装计量设施，并保证计量设施正常运行。 -/
def norm_749cf656eb43_20 : Norm := ⟨"用水单位和个人", "按照法律、法规和有关技术标准要求安装计量设施，并保证计量设施正常运行", .require⟩
theorem cases_749cf656eb43_20 : Cases norm_749cf656eb43_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　供水企业应当加强制水环节的管理，采用先进制水技术，减少制水水量损耗。 -/
def norm_749cf656eb43_28 : Norm := ⟨"供水企业", "加强制水环节的管理，采用先进制水技术，减少制水水量损耗", .require⟩
theorem cases_749cf656eb43_28 : Cases norm_749cf656eb43_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供水企业和自建供水设施的单位应当制定和实施供水管网等供水设施改造计划，加强供水设施的改造、检查、维护，降低漏损率。 -/
def norm_749cf656eb43_31 : Norm := ⟨"供水企业和自建供水设施的单位", "制定和实施供水管网等供水设施改造计划，加强供水设施的改造、检查、维护，降低漏损率", .require⟩
theorem cases_749cf656eb43_31 : Cases norm_749cf656eb43_31 .aligned .opposed := obligation _ _

/- 《榆林市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2151ec72646d
-/
/- 原文节选　第六条　陕北民歌相关行业协会应当建立健全行业规范，加强行业自律，反映行业诉求，为陕北民歌相关从业人员提供创作、传承、传播、权益保护等方面的服务。 -/
def norm_ec45eede29ec_6 : Norm := ⟨"陕北民歌相关行业协会", "建立健全行业规范，加强行业自律，反映行业诉求，为陕北民歌相关从业人员提供创作、传承、传播、权益保护等方面的服务", .require⟩
theorem cases_ec45eede29ec_6 : Cases norm_ec45eede29ec_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　文化和旅游主管部门应当组织开展陕北民歌资源调查，运用图文、影音等数字化多媒体方式，开展陕北民歌档案资料、口述历史、传承人情况、代表性实物以及相关技艺的收集归档、记录保存，建立陕北民歌资源数据库和信息共享平台。 -/
def norm_ec45eede29ec_10 : Norm := ⟨"文化和旅游主管部门", "组织开展陕北民歌资源调查，运用图文、影音等数字化多媒体方式，开展陕北民歌档案资料、口述历史、传承人情况、代表性实物以及相关技艺的收集归档、记录保存，建立陕北民歌资源数据库和信息共享平台", .require⟩
theorem cases_ec45eede29ec_10 : Cases norm_ec45eede29ec_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　文化和旅游主管部门应当建立濒危陕北民歌抢救性保护制度，制定认定标准，规范抢救流程，对濒临消失的原生态陕北民歌、革命歌曲进行抢救性保护。 -/
def norm_ec45eede29ec_12 : Norm := ⟨"文化和旅游主管部门", "建立濒危陕北民歌抢救性保护制度，制定认定标准，规范抢救流程，对濒临消失的原生态陕北民歌、革命歌曲进行抢救性保护", .require⟩
theorem cases_ec45eede29ec_12 : Cases norm_ec45eede29ec_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　文化和旅游主管部门应当依法认定陕北民歌代表性传承人，建立健全陕北民歌代表性传承人体系，对陕北民歌代表性传承人给予场所、经费等支持，保障其开展传承传播活动。 -/
def norm_ec45eede29ec_14 : Norm := ⟨"文化和旅游主管部门", "依法认定陕北民歌代表性传承人，建立健全陕北民歌代表性传承人体系，对陕北民歌代表性传承人给予场所、经费等支持，保障其开展传承传播活动", .require⟩
theorem cases_ec45eede29ec_14 : Cases norm_ec45eede29ec_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　文化和旅游主管部门应当组织开展陕北民歌创作、导演、表演、评论人才的教育培训，通过汇演、展演、评比等方式，推动人才培养与创作实践相结合，选拔优秀人才，建立陕北民歌艺术人才库。 -/
def norm_ec45eede29ec_18 : Norm := ⟨"文化和旅游主管部门", "组织开展陕北民歌创作、导演、表演、评论人才的教育培训，通过汇演、展演、评比等方式，推动人才培养与创作实践相结合，选拔优秀人才，建立陕北民歌艺术人才库", .require⟩
theorem cases_ec45eede29ec_18 : Cases norm_ec45eede29ec_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　人力资源和社会保障部门应当加强陕北民歌人才职称评审管理，规范职称评审程序，科学公正评价陕北民歌艺术人才政治品德、职业道德、专业水平、创新能力和业绩贡献。 -/
def norm_ec45eede29ec_19 : Norm := ⟨"人力资源和社会保障部门", "加强陕北民歌人才职称评审管理，规范职称评审程序，科学公正评价陕北民歌艺术人才政治品德、职业道德、专业水平、创新能力和业绩贡献", .require⟩
theorem cases_ec45eede29ec_19 : Cases norm_ec45eede29ec_19 .aligned .opposed := obligation _ _

end LocalLaw.Duty
