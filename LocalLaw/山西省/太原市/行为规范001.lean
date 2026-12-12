import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
-/
/- 原文节选　第九条　市人民政府应当在太原科技奖中设立专利转化奖项目。 -/
def norm_1a7ec86dc159_9 : Norm := ⟨"市人民政府", "在太原科技奖中设立专利转化奖项目", .require⟩
theorem cases_1a7ec86dc159_9 : Cases norm_1a7ec86dc159_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　企业应当制定和实施专利战略，明确专利工作目标，在专利转化中发挥主体作用。 -/
def norm_1a7ec86dc159_14 : Norm := ⟨"企业", "制定和实施专利战略，明确专利工作目标，在专利转化中发挥主体作用", .require⟩
theorem cases_1a7ec86dc159_14 : Cases norm_1a7ec86dc159_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　被授予专利权的单位应当依据法律、法规的规定，对职务发明人或者设计人给予奖励。 -/
def norm_1a7ec86dc159_19 : Norm := ⟨"被授予专利权的单位", "依据法律、法规的规定，对职务发明人或者设计人给予奖励", .require⟩
theorem cases_1a7ec86dc159_19 : Cases norm_1a7ec86dc159_19 .aligned .opposed := obligation _ _

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
-/
/- 原文节选　第十五条　市人民政府应当建立和完善文化产业发展技术平台，按照资源共享的原则，为文化企业发展提供服务。 -/
def norm_d51a232df57c_15 : Norm := ⟨"市人民政府", "建立和完善文化产业发展技术平台，按照资源共享的原则，为文化企业发展提供服务", .require⟩
theorem cases_d51a232df57c_15 : Cases norm_d51a232df57c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当建立文化产业统计制度，形成统计指标体系，公开统计信息。 -/
def norm_d51a232df57c_16 : Norm := ⟨"市人民政府", "建立文化产业统计制度，形成统计指标体系，公开统计信息", .require⟩
theorem cases_d51a232df57c_16 : Cases norm_d51a232df57c_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当支持文化产业园区建设，引导文化企业和中介机构进入文化产业园区。 -/
def norm_d51a232df57c_33 : Norm := ⟨"市人民政府", "支持文化产业园区建设，引导文化企业和中介机构进入文化产业园区", .require⟩
theorem cases_d51a232df57c_33 : Cases norm_d51a232df57c_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　文化行政部门应当会同发展与改革、财政、国土资源、税务等有关部门根据国家和省有关文化产业的政策，编制并公布文化企业享受优惠政策目录，公开文化企业享受优惠政策的条件和办理程序，为文化企业及时享受优惠政策提供便利。 -/
def norm_d51a232df57c_41 : Norm := ⟨"文化行政部门", "会同发展与改革、财政、国土资源、税务等有关部门根据国家和省有关文化产业的政策，编制并公布文化企业享受优惠政策目录，公开文化企业享受优惠政策的条件和办理程序，为文化企业及时享受优惠政策提供便利", .require⟩
theorem cases_d51a232df57c_41 : Cases norm_d51a232df57c_41 .aligned .opposed := obligation _ _

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
-/
/- 原文节选　第八条　统计部门应当建立科技服务业统计调查制度，完善统计方法和指标体系，开展行业发展分析、监测和信息发布。 -/
def norm_c37173d4ef99_8 : Norm := ⟨"统计部门", "建立科技服务业统计调查制度，完善统计方法和指标体系，开展行业发展分析、监测和信息发布", .require⟩
theorem cases_c37173d4ef99_8 : Cases norm_c37173d4ef99_8 .aligned .opposed := obligation _ _

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
-/
/- 原文节选　第二十条　农业行政主管部门和农业资源专业管理部门应当将农业资源数据、资料整理归档并妥善保存。 -/
def norm_6b77e4da44fc_20 : Norm := ⟨"农业行政主管部门和农业资源专业管理部门", "将农业资源数据、资料整理归档并妥善保存", .require⟩
theorem cases_6b77e4da44fc_20 : Cases norm_6b77e4da44fc_20 .aligned .opposed := obligation _ _

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
-/
/- 原文节选　第二十八条　发展和改革部门应当在农业项目资金上优先扶持农民专业合作社。 -/
def norm_e843eefbe43f_28 : Norm := ⟨"发展和改革部门", "在农业项目资金上优先扶持农民专业合作社", .require⟩
theorem cases_e843eefbe43f_28 : Cases norm_e843eefbe43f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　财政出资的政策性担保机构应当为农民专业合作社提供贷款担保。 -/
def norm_e843eefbe43f_30 : Norm := ⟨"财政出资的政策性担保机构", "为农民专业合作社提供贷款担保", .require⟩
theorem cases_e843eefbe43f_30 : Cases norm_e843eefbe43f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　政府及有关部门应当对农民专业合作社通过自建、共建和其他方式建设的农产品超市和批发市场给予资金和政策扶持。 -/
def norm_e843eefbe43f_32 : Norm := ⟨"政府及有关部门", "对农民专业合作社通过自建、共建和其他方式建设的农产品超市和批发市场给予资金和政策扶持", .require⟩
theorem cases_e843eefbe43f_32 : Cases norm_e843eefbe43f_32 .aligned .opposed := obligation _ _

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
-/
/- 原文节选　第二十三条　建设单位应当按建设用地规划许可证载明的用地性质和规划要求使用土地。 -/
def norm_177735afc76c_23 : Norm := ⟨"建设单位", "按建设用地规划许可证载明的用地性质和规划要求使用土地", .require⟩
theorem cases_177735afc76c_23 : Cases norm_177735afc76c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　规划主管部门应当对拟收购土地进行规划审查，出具拟收购土地的选址意见书。 -/
def norm_177735afc76c_24 : Norm := ⟨"规划主管部门", "对拟收购土地进行规划审查，出具拟收购土地的选址意见书", .require⟩
theorem cases_177735afc76c_24 : Cases norm_177735afc76c_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　规划主管部门及其工作人员应当忠于职守、廉洁自律、秉公执法、提高办事效率，在规定的时限内办结有关审批手续。 -/
def norm_177735afc76c_42 : Norm := ⟨"规划主管部门及其工作人员", "忠于职守、廉洁自律、秉公执法、提高办事效率，在规定的时限内办结有关审批手续", .require⟩
theorem cases_177735afc76c_42 : Cases norm_177735afc76c_42 .aligned .opposed := obligation _ _

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
-/
/- 原文节选　第七条　各级人民政府应当加强天然林保护的宣传教育工作，提高公民保护天然林的意识。 -/
def norm_66330a78c297_7 : Norm := ⟨"各级人民政府", "加强天然林保护的宣传教育工作，提高公民保护天然林的意识", .require⟩
theorem cases_66330a78c297_7 : Cases norm_66330a78c297_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当加强天然林火灾的预防、扑救工作。 -/
def norm_66330a78c297_11 : Norm := ⟨"各级人民政府", "加强天然林火灾的预防、扑救工作", .require⟩
theorem cases_66330a78c297_11 : Cases norm_66330a78c297_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　森林经营单位应当建立天然林保护监测网站，设置瞭望台，修筑林道，开通防火隔离带，配备必要的监测设备。 -/
def norm_66330a78c297_16 : Norm := ⟨"森林经营单位", "建立天然林保护监测网站，设置瞭望台，修筑林道，开通防火隔离带，配备必要的监测设备", .require⟩
theorem cases_66330a78c297_16 : Cases norm_66330a78c297_16 .aligned .opposed := obligation _ _

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
-/
/- 原文节选　第五条　市人民政府应当支持市见义勇为协会的工作,充分发挥其作用。 -/
def norm_86a89776543f_5 : Norm := ⟨"市人民政府", "支持市见义勇为协会的工作,充分发挥其作用", .require⟩
theorem cases_86a89776543f_5 : Cases norm_86a89776543f_5 .aligned .opposed := obligation _ _

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
-/
/- 原文节选　第四条　市人民政府应当将晋阳古城遗址保护列入本市国民经济和社会发展规划及城市总体规划。 -/
def norm_ce1786100d58_4 : Norm := ⟨"市人民政府", "将晋阳古城遗址保护列入本市国民经济和社会发展规划及城市总体规划", .require⟩
theorem cases_ce1786100d58_4 : Cases norm_ce1786100d58_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当按照省人民政府划定的晋阳古城遗址保护范围设立界桩和标志碑。 -/
def norm_ce1786100d58_9 : Norm := ⟨"市人民政府", "按照省人民政府划定的晋阳古城遗址保护范围设立界桩和标志碑", .require⟩
theorem cases_ce1786100d58_9 : Cases norm_ce1786100d58_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市规划行政主管部门应当会同市文物行政部门、国土资源部门组织编制晋阳古城遗址保护规划及专项控制性详细规划，并按程序报批。 -/
def norm_ce1786100d58_11 : Norm := ⟨"市规划行政主管部门", "会同市文物行政部门、国土资源部门组织编制晋阳古城遗址保护规划及专项控制性详细规划，并按程序报批", .require⟩
theorem cases_ce1786100d58_11 : Cases norm_ce1786100d58_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市文物行政部门应当加强对考古发掘工作的科学研究，开展广泛的交流与合作，采用先进科技手段对晋阳古城遗址进行考古调查、发掘、展示。 -/
def norm_ce1786100d58_20 : Norm := ⟨"市文物行政部门", "加强对考古发掘工作的科学研究，开展广泛的交流与合作，采用先进科技手段对晋阳古城遗址进行考古调查、发掘、展示", .require⟩
theorem cases_ce1786100d58_20 : Cases norm_ce1786100d58_20 .aligned .opposed := obligation _ _

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
-/
/- 原文节选　第十七条　研究开发机构应当从总收入中提取一定比例的经费作为科技开发基金。 -/
def norm_7aa0757f96b2_17 : Norm := ⟨"研究开发机构", "从总收入中提取一定比例的经费作为科技开发基金", .require⟩
theorem cases_7aa0757f96b2_17 : Cases norm_7aa0757f96b2_17 .aligned .opposed := obligation _ _

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
-/
/- 原文节选　第六条　市人民政府应当建设以太原地区大型科学仪器设备协作共用，科技文献、科技数据和科技成果开放共享为基本内容的科技基础条件平台，加强与国家有关部门及其他省市的合作，逐步形成连接各方、发挥中介作用的开放系统。 -/
def norm_1e83094b3ac4_6 : Norm := ⟨"市人民政府", "建设以太原地区大型科学仪器设备协作共用，科技文献、科技数据和科技成果开放共享为基本内容的科技基础条件平台，加强与国家有关部门及其他省市的合作，逐步形成连接各方、发挥中介作用的开放系统", .require⟩
theorem cases_1e83094b3ac4_6 : Cases norm_1e83094b3ac4_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　科技主管部门应当组织编制开放共享的科技资源目录，经市人民政府确定后，通过科技基础条件平台公布。 -/
def norm_1e83094b3ac4_8 : Norm := ⟨"科技主管部门", "组织编制开放共享的科技资源目录，经市人民政府确定后，通过科技基础条件平台公布", .require⟩
theorem cases_1e83094b3ac4_8 : Cases norm_1e83094b3ac4_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府及其相关部门应当对围绕本市支柱产业和重点领域的需求，面向社会开放的研究试验基地等建设项目，优先列入各类计划予以支持。 -/
def norm_1e83094b3ac4_16 : Norm := ⟨"市人民政府及其相关部门", "对围绕本市支柱产业和重点领域的需求，面向社会开放的研究试验基地等建设项目，优先列入各类计划予以支持", .require⟩
theorem cases_1e83094b3ac4_16 : Cases norm_1e83094b3ac4_16 .aligned .opposed := obligation _ _

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
-/
/- 原文节选　第十二条　科技风险投资机构应当建立项目筛选、评价、决策、实施等科学的运行机制，控制投资风险。 -/
def norm_4bca7d91571b_12 : Norm := ⟨"科技风险投资机构", "建立项目筛选、评价、决策、实施等科学的运行机制，控制投资风险", .require⟩
theorem cases_4bca7d91571b_12 : Cases norm_4bca7d91571b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　科技风险投资机构应当发挥各类专业人才的作用，建立风险投资项目专家咨询和管理制度。 -/
def norm_4bca7d91571b_13 : Norm := ⟨"科技风险投资机构", "发挥各类专业人才的作用，建立风险投资项目专家咨询和管理制度", .require⟩
theorem cases_4bca7d91571b_13 : Cases norm_4bca7d91571b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　科技风险投资机构应当与科技型创业企业通过合同明确有关知识产权的归属。 -/
def norm_4bca7d91571b_14 : Norm := ⟨"科技风险投资机构", "与科技型创业企业通过合同明确有关知识产权的归属", .require⟩
theorem cases_4bca7d91571b_14 : Cases norm_4bca7d91571b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当在财政预算中设立科技风险投资专项资金（以下简称专项资金），并随着财政收入的增长逐年增加。 -/
def norm_4bca7d91571b_19 : Norm := ⟨"市人民政府", "在财政预算中设立科技风险投资专项资金（以下简称专项资金），并随着财政收入的增长逐年增加", .require⟩
theorem cases_4bca7d91571b_19 : Cases norm_4bca7d91571b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市科技行政管理部门应当发挥专项资金的导向性作用，吸引社会资本进行科技风险投资。 -/
def norm_4bca7d91571b_25 : Norm := ⟨"市科技行政管理部门", "发挥专项资金的导向性作用，吸引社会资本进行科技风险投资", .require⟩
theorem cases_4bca7d91571b_25 : Cases norm_4bca7d91571b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市科技行政管理部门应当建立健全风险评估与控制的监控机制，降低专项资金的投资风险。 -/
def norm_4bca7d91571b_26 : Norm := ⟨"市科技行政管理部门", "建立健全风险评估与控制的监控机制，降低专项资金的投资风险", .require⟩
theorem cases_4bca7d91571b_26 : Cases norm_4bca7d91571b_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市人民政府及其相关部门应当加强科技风险投资信息公共平台建设，统筹规划和建设本行政区域内与高新技术产业有关的科技风险投资项目数据库和科技风险投资项目网络交易平台。 -/
def norm_4bca7d91571b_42 : Norm := ⟨"市人民政府及其相关部门", "加强科技风险投资信息公共平台建设，统筹规划和建设本行政区域内与高新技术产业有关的科技风险投资项目数据库和科技风险投资项目网络交易平台", .require⟩
theorem cases_4bca7d91571b_42 : Cases norm_4bca7d91571b_42 .aligned .opposed := obligation _ _

/- 《太原市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128136a8453f9
-/
/- 原文节选　第二十二条　企业应当按照职工工资总额的百分之一点五至百分之二点五足额提取职工教育经费，并可依法在税前扣除。 -/
def norm_13ee6d05dd8e_22 : Norm := ⟨"企业", "按照职工工资总额的百分之一点五至百分之二点五足额提取职工教育经费，并可依法在税前扣除", .require⟩
theorem cases_13ee6d05dd8e_22 : Cases norm_13ee6d05dd8e_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得侵占、截留或者挪用终身教育经费。 -/
def norm_13ee6d05dd8e_31 : Norm := ⟨"任何单位和个人", "侵占、截留或者挪用终身教育经费", .forbid⟩
theorem cases_13ee6d05dd8e_31 : Cases norm_13ee6d05dd8e_31 .opposed .aligned := prohibition _ _

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
-/
/- 原文节选　第十一条　赡养人及其家庭成员应当营造和睦友爱的家庭氛围，给予老年人精神慰藉。 -/
def norm_8a3ff8ccc4bd_11 : Norm := ⟨"赡养人及其家庭成员", "营造和睦友爱的家庭氛围，给予老年人精神慰藉", .require⟩
theorem cases_8a3ff8ccc4bd_11 : Cases norm_8a3ff8ccc4bd_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当逐步完善职工养老保险制度，保障与改善老年人的基本生活。 -/
def norm_8a3ff8ccc4bd_17 : Norm := ⟨"市人民政府", "逐步完善职工养老保险制度，保障与改善老年人的基本生活", .require⟩
theorem cases_8a3ff8ccc4bd_17 : Cases norm_8a3ff8ccc4bd_17 .aligned .opposed := obligation _ _

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
-/
/- 原文节选　第五条　市人民政府应当制定东西山绿化总体规划，并将东西山绿化工作纳入国民经济和社会发展规划。 -/
def norm_12753e8c963d_5 : Norm := ⟨"市人民政府", "制定东西山绿化总体规划，并将东西山绿化工作纳入国民经济和社会发展规划", .require⟩
theorem cases_12753e8c963d_5 : Cases norm_12753e8c963d_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市林业行政管理部门应当根据总体规划编制东西山绿化分期规划，报市人民政府批准后实施。 -/
def norm_12753e8c963d_8 : Norm := ⟨"市林业行政管理部门", "根据总体规划编制东西山绿化分期规划，报市人民政府批准后实施", .require⟩
theorem cases_12753e8c963d_8 : Cases norm_12753e8c963d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　林权单位应当对管辖范围内的林地、林木以及绿化设施加强保护和管理。 -/
def norm_12753e8c963d_19 : Norm := ⟨"林权单位", "对管辖范围内的林地、林木以及绿化设施加强保护和管理", .require⟩
theorem cases_12753e8c963d_19 : Cases norm_12753e8c963d_19 .aligned .opposed := obligation _ _

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
-/
/- 原文节选　第十七条　教育行政部门应当根据中小学校、幼儿园布局专项规划和入学需求，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入当年建设计划。 -/
def norm_664e89766914_17 : Norm := ⟨"教育行政部门", "根据中小学校、幼儿园布局专项规划和入学需求，提出中小学校、幼儿园年度建设计划，报请本级人民政府批准后列入当年建设计划", .require⟩
theorem cases_664e89766914_17 : Cases norm_664e89766914_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当组织有关部门编制中小学校、幼儿园建设需要缴纳的行政事业性收费和服务性收费清单，并向社会公布。 -/
def norm_664e89766914_22 : Norm := ⟨"市人民政府", "组织有关部门编制中小学校、幼儿园建设需要缴纳的行政事业性收费和服务性收费清单，并向社会公布", .require⟩
theorem cases_664e89766914_22 : Cases norm_664e89766914_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　建设单位应当在住宅建设项目施工现场和房屋销售现场，公示配建中小学校、幼儿园的办学性质、规模和标准、开工和竣工日期等信息。 -/
def norm_664e89766914_28 : Norm := ⟨"建设单位", "在住宅建设项目施工现场和房屋销售现场，公示配建中小学校、幼儿园的办学性质、规模和标准、开工和竣工日期等信息", .require⟩
theorem cases_664e89766914_28 : Cases norm_664e89766914_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　教育行政部门应当会同规划、国土、住建、发展改革、房管等有关部门对中小学校、幼儿园规划建设情况进行监督检查，对监督检查中发现的问题及时提出整改意见和建议。 -/
def norm_664e89766914_37 : Norm := ⟨"教育行政部门", "会同规划、国土、住建、发展改革、房管等有关部门对中小学校、幼儿园规划建设情况进行监督检查，对监督检查中发现的问题及时提出整改意见和建议", .require⟩
theorem cases_664e89766914_37 : Cases norm_664e89766914_37 .aligned .opposed := obligation _ _

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
-/
/- 原文节选　第十四条　单位应当到市住房公积金管理中心办理住房公积金缴存登记和账户设立手续。 -/
def norm_9910a0d76cfa_14 : Norm := ⟨"单位", "到市住房公积金管理中心办理住房公积金缴存登记和账户设立手续", .require⟩
theorem cases_9910a0d76cfa_14 : Cases norm_9910a0d76cfa_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　新参加工作的职工应当从参加工作的第二个月开始缴存住房公积金。 -/
def norm_9910a0d76cfa_17 : Norm := ⟨"新参加工作的职工", "从参加工作的第二个月开始缴存住房公积金", .require⟩
theorem cases_9910a0d76cfa_17 : Cases norm_9910a0d76cfa_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市财政部门应当加强对住房公积金归集、提取和使用情况的监督，并向太原住房公积金管理委员会通报。 -/
def norm_9910a0d76cfa_30 : Norm := ⟨"市财政部门", "加强对住房公积金归集、提取和使用情况的监督，并向太原住房公积金管理委员会通报", .require⟩
theorem cases_9910a0d76cfa_30 : Cases norm_9910a0d76cfa_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　单位应当将住房公积金的缴存情况定期向职工公布。 -/
def norm_9910a0d76cfa_34 : Norm := ⟨"单位", "将住房公积金的缴存情况定期向职工公布", .require⟩
theorem cases_9910a0d76cfa_34 : Cases norm_9910a0d76cfa_34 .aligned .opposed := obligation _ _

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
-/
/- 原文节选　第十四条　市人民政府应当每四年举办一次市运会、残运会和老年人运动会。 -/
def norm_c7284fbcbe79_14 : Norm := ⟨"市人民政府", "每四年举办一次市运会、残运会和老年人运动会", .require⟩
theorem cases_c7284fbcbe79_14 : Cases norm_c7284fbcbe79_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　体育设施的管理和受赠单位应当建立健全体育设施使用、维修、安全等管理制度，在醒目位置标明安全使用方法和注意事项等，定期对体育设施进行维修保养，并配备具有急救技能的安全管理人员、自动体外除颤器等具有急救功能的用品和设施。 -/
def norm_c7284fbcbe79_21 : Norm := ⟨"体育设施的管理和受赠单位", "建立健全体育设施使用、维修、安全等管理制度，在醒目位置标明安全使用方法和注意事项等，定期对体育设施进行维修保养，并配备具有急救技能的安全管理人员、自动体外除颤器等具有急救功能的用品和设施", .require⟩
theorem cases_c7284fbcbe79_21 : Cases norm_c7284fbcbe79_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　学校必须按照国家有关规定开齐开足体育课，保障学生在校期间每天参加不少于一小时体育锻炼，促进青少年身心健康和体魄强健。 -/
def norm_c7284fbcbe79_26 : Norm := ⟨"学校", "按照国家有关规定开齐开足体育课，保障学生在校期间每天参加不少于一小时体育锻炼，促进青少年身心健康和体魄强健", .require⟩
theorem cases_c7284fbcbe79_26 : Cases norm_c7284fbcbe79_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府教育行政部门应当建立健全政府、学校、家庭共同参与的学校体育运动伤害风险防范和处理机制。 -/
def norm_c7284fbcbe79_35 : Norm := ⟨"市人民政府教育行政部门", "建立健全政府、学校、家庭共同参与的学校体育运动伤害风险防范和处理机制", .require⟩
theorem cases_c7284fbcbe79_35 : Cases norm_c7284fbcbe79_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市人民政府应当积极申办国际以及全国、全省的综合性运动会和单项体育比赛。 -/
def norm_c7284fbcbe79_36 : Norm := ⟨"市人民政府", "积极申办国际以及全国、全省的综合性运动会和单项体育比赛", .require⟩
theorem cases_c7284fbcbe79_36 : Cases norm_c7284fbcbe79_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市人民政府体育行政部门应当开展体育产业、体育消费、体育场地等专项调查，形成长效监测机制，定期公布体育产业数据。 -/
def norm_c7284fbcbe79_49 : Norm := ⟨"市人民政府体育行政部门", "开展体育产业、体育消费、体育场地等专项调查，形成长效监测机制，定期公布体育产业数据", .require⟩
theorem cases_c7284fbcbe79_49 : Cases norm_c7284fbcbe79_49 .aligned .opposed := obligation _ _

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
-/
/- 原文节选　第二十一条　体育设施的管理单位应当建立健全使用、维修、安全、卫生等管理制度，配备专人进行管理。 -/
def norm_4d6bf2d4a39f_21 : Norm := ⟨"体育设施的管理单位", "建立健全使用、维修、安全、卫生等管理制度，配备专人进行管理", .require⟩
theorem cases_4d6bf2d4a39f_21 : Cases norm_4d6bf2d4a39f_21 .aligned .opposed := obligation _ _

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
-/
/- 原文节选　第四条　各级人民政府应当加强对教育环境保护工作的领导，有计划地设立爱国主义、革命传统教育基地，为中小学生开辟科技、文化、体育等社会活动场所。 -/
def norm_4a7065597de8_4 : Norm := ⟨"各级人民政府", "加强对教育环境保护工作的领导，有计划地设立爱国主义、革命传统教育基地，为中小学生开辟科技、文化、体育等社会活动场所", .require⟩
theorem cases_4a7065597de8_4 : Cases norm_4a7065597de8_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　学校应当把对中小学生爱护环境的教育列入思想品德教育之中。 -/
def norm_4a7065597de8_8 : Norm := ⟨"学校", "把对中小学生爱护环境的教育列入思想品德教育之中", .require⟩
theorem cases_4a7065597de8_8 : Cases norm_4a7065597de8_8 .aligned .opposed := obligation _ _

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
-/
/- 原文节选　第四条　市人民政府应当按照保护历史文化名城和改善人居环境的要求，发展公园事业。 -/
def norm_22daefde6d10_4 : Norm := ⟨"市人民政府", "按照保护历史文化名城和改善人居环境的要求，发展公园事业", .require⟩
theorem cases_22daefde6d10_4 : Cases norm_22daefde6d10_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市园林行政主管部门应当会同市有关行政主管部门根据城市总体规划、城市绿地系统规划编制公园发展和建设计划，经市人民政府批准公布后实施。 -/
def norm_22daefde6d10_8 : Norm := ⟨"市园林行政主管部门", "会同市有关行政主管部门根据城市总体规划、城市绿地系统规划编制公园发展和建设计划，经市人民政府批准公布后实施", .require⟩
theorem cases_22daefde6d10_8 : Cases norm_22daefde6d10_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　园林行政主管部门及其他有关部门应当加强对公园建设项目过程的监督，发现问题及时纠正。 -/
def norm_22daefde6d10_27 : Norm := ⟨"园林行政主管部门及其他有关部门", "加强对公园建设项目过程的监督，发现问题及时纠正", .require⟩
theorem cases_22daefde6d10_27 : Cases norm_22daefde6d10_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　公园管理机构应当按照公园规定的游人容量接待游人。 -/
def norm_22daefde6d10_37 : Norm := ⟨"公园管理机构", "按照公园规定的游人容量接待游人", .require⟩
theorem cases_22daefde6d10_37 : Cases norm_22daefde6d10_37 .aligned .opposed := obligation _ _

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
-/
/- 原文节选　第十八条　兰村泉域水资源管理机构应当做好泉域水资源的评价和地下水资源动态监测工作。 -/
def norm_d37420083469_18 : Norm := ⟨"兰村泉域水资源管理机构", "做好泉域水资源的评价和地下水资源动态监测工作", .require⟩
theorem cases_d37420083469_18 : Cases norm_d37420083469_18 .aligned .opposed := obligation _ _

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
-/
/- 原文节选　第三十条　市人民政府应当统筹规划建设犬只无害化处理场所，并向社会公布。 -/
def norm_8d9d6755b5dc_30 : Norm := ⟨"市人民政府", "统筹规划建设犬只无害化处理场所，并向社会公布", .require⟩
theorem cases_8d9d6755b5dc_30 : Cases norm_8d9d6755b5dc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当规划建设犬只交易市场。 -/
def norm_8d9d6755b5dc_32 : Norm := ⟨"市人民政府", "规划建设犬只交易市场", .require⟩
theorem cases_8d9d6755b5dc_32 : Cases norm_8d9d6755b5dc_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　公安机关应当建立养犬管理信息系统和养犬管理电子档案，与农业农村、卫生健康、城乡管理、市场监管等部门实行登记、免疫和监管等信息共享。 -/
def norm_8d9d6755b5dc_47 : Norm := ⟨"公安机关", "建立养犬管理信息系统和养犬管理电子档案，与农业农村、卫生健康、城乡管理、市场监管等部门实行登记、免疫和监管等信息共享", .require⟩
theorem cases_8d9d6755b5dc_47 : Cases norm_8d9d6755b5dc_47 .aligned .opposed := obligation _ _

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
-/
/- 原文节选　第九条　养老机构行业协会应当加强行业自律和诚信建设，引导和规范养老机构提供符合社会需求的养老服务，调解养老机构运营、服务过程中产生的争议，维护入住老年人和养老机构的合法权益。 -/
def norm_b05487710c02_9 : Norm := ⟨"养老机构行业协会", "加强行业自律和诚信建设，引导和规范养老机构提供符合社会需求的养老服务，调解养老机构运营、服务过程中产生的争议，维护入住老年人和养老机构的合法权益", .require⟩
theorem cases_b05487710c02_9 : Cases norm_b05487710c02_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　民政部门应当将申请设立养老机构需要提交的材料目录和申请书示范文本，在办事服务窗口及政务网站上公开。 -/
def norm_b05487710c02_20 : Norm := ⟨"民政部门", "将申请设立养老机构需要提交的材料目录和申请书示范文本，在办事服务窗口及政务网站上公开", .require⟩
theorem cases_b05487710c02_20 : Cases norm_b05487710c02_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　民政部门应当建立健全养老机构设立、变更、终止信息公示制度，并在办事服务窗口和政务网站公布相关信息，提供查询服务，接受社会监督。 -/
def norm_b05487710c02_25 : Norm := ⟨"民政部门", "建立健全养老机构设立、变更、终止信息公示制度，并在办事服务窗口和政务网站公布相关信息，提供查询服务，接受社会监督", .require⟩
theorem cases_b05487710c02_25 : Cases norm_b05487710c02_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府应当推动建立老年人长期医疗照护保险制度，鼓励养老机构投保责任保险以及入住老年人投保个人意外伤害保险。 -/
def norm_b05487710c02_32 : Norm := ⟨"市人民政府", "推动建立老年人长期医疗照护保险制度，鼓励养老机构投保责任保险以及入住老年人投保个人意外伤害保险", .require⟩
theorem cases_b05487710c02_32 : Cases norm_b05487710c02_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　政府应当通过购买服务等方式，鼓励有条件的养老机构利用专业设施、场地、人员和技术等资源优势，为符合条件的城乡困难老人提供日托照料护理和上门助餐、助浴、助洁、助医等服务，培训和指导社区养老服务组织和人员。 -/
def norm_b05487710c02_34 : Norm := ⟨"政府", "通过购买服务等方式，鼓励有条件的养老机构利用专业设施、场地、人员和技术等资源优势，为符合条件的城乡困难老人提供日托照料护理和上门助餐、助浴、助洁、助医等服务，培训和指导社区养老服务组织和人员", .require⟩
theorem cases_b05487710c02_34 : Cases norm_b05487710c02_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　养老机构应当根据老年人能力评估标准和入住老年人的身体健康状况，确定照料护理等级。 -/
def norm_b05487710c02_35 : Norm := ⟨"养老机构", "根据老年人能力评估标准和入住老年人的身体健康状况，确定照料护理等级", .require⟩
theorem cases_b05487710c02_35 : Cases norm_b05487710c02_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　养老机构应当与入住老年人或者其代理人签订服务合同，明确各自的权利、义务和争议的处理方式，依法保障各方合法权益。 -/
def norm_b05487710c02_37 : Norm := ⟨"养老机构", "与入住老年人或者其代理人签订服务合同，明确各自的权利、义务和争议的处理方式，依法保障各方合法权益", .require⟩
theorem cases_b05487710c02_37 : Cases norm_b05487710c02_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　养老机构应当按照服务合同载明的照料护理等级以及约定内容，向入住老年人提供相应服务。 -/
def norm_b05487710c02_38 : Norm := ⟨"养老机构", "按照服务合同载明的照料护理等级以及约定内容，向入住老年人提供相应服务", .require⟩
theorem cases_b05487710c02_38 : Cases norm_b05487710c02_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　养老机构应当为入住老年人提供符合国家标准和建设规范的住房，配备日常生活用具和安全保护设施、设备，并建立卫生消毒制度，定期对入住老年人日常起居和活动场所及使用物品进行清洁、消毒。 -/
def norm_b05487710c02_39 : Norm := ⟨"养老机构", "为入住老年人提供符合国家标准和建设规范的住房，配备日常生活用具和安全保护设施、设备，并建立卫生消毒制度，定期对入住老年人日常起居和活动场所及使用物品进行清洁、消毒", .require⟩
theorem cases_b05487710c02_39 : Cases norm_b05487710c02_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　养老机构应当为入住老年人建立健康档案，定期检查身体，宣传日常保健知识，做好疾病预防工作。 -/
def norm_b05487710c02_41 : Norm := ⟨"养老机构", "为入住老年人建立健康档案，定期检查身体，宣传日常保健知识，做好疾病预防工作", .require⟩
theorem cases_b05487710c02_41 : Cases norm_b05487710c02_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　养老机构应当为入住老年人疾病诊疗提供便利条件。 -/
def norm_b05487710c02_42 : Norm := ⟨"养老机构", "为入住老年人疾病诊疗提供便利条件", .require⟩
theorem cases_b05487710c02_42 : Cases norm_b05487710c02_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　养老机构应当组织开展适合入住老年人的文化、娱乐和健身活动，丰富入住老年人精神文化生活，并为参与活动的入住老年人提供安全防护措施。 -/
def norm_b05487710c02_43 : Norm := ⟨"养老机构", "组织开展适合入住老年人的文化、娱乐和健身活动，丰富入住老年人精神文化生活，并为参与活动的入住老年人提供安全防护措施", .require⟩
theorem cases_b05487710c02_43 : Cases norm_b05487710c02_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　养老机构应当根据需要为入住老年人提供情绪疏导、心理咨询、危机干预等精神慰藉服务。 -/
def norm_b05487710c02_44 : Norm := ⟨"养老机构", "根据需要为入住老年人提供情绪疏导、心理咨询、危机干预等精神慰藉服务", .require⟩
theorem cases_b05487710c02_44 : Cases norm_b05487710c02_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　养老机构应当建立健全日常运营、人力资源、财务收费、信息档案等管理制度，制定并公开服务标准、工作流程和应急预案。 -/
def norm_b05487710c02_46 : Norm := ⟨"养老机构", "建立健全日常运营、人力资源、财务收费、信息档案等管理制度，制定并公开服务标准、工作流程和应急预案", .require⟩
theorem cases_b05487710c02_46 : Cases norm_b05487710c02_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　养老机构应当按照标准和规范配备管理人员、服务人员以及其他专业人员。 -/
def norm_b05487710c02_47 : Norm := ⟨"养老机构", "按照标准和规范配备管理人员、服务人员以及其他专业人员", .require⟩
theorem cases_b05487710c02_47 : Cases norm_b05487710c02_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　养老机构应当加强对工作人员的专业技能培训和职业道德教育。 -/
def norm_b05487710c02_48 : Norm := ⟨"养老机构", "加强对工作人员的专业技能培训和职业道德教育", .require⟩
theorem cases_b05487710c02_48 : Cases norm_b05487710c02_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　养老机构应当建立健全财务制度，加强财务管理，使用规范的财务票据，每年定期公布财务情况。 -/
def norm_b05487710c02_52 : Norm := ⟨"养老机构", "建立健全财务制度，加强财务管理，使用规范的财务票据，每年定期公布财务情况", .require⟩
theorem cases_b05487710c02_52 : Cases norm_b05487710c02_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　养老机构应当建立健全消防、设施设备、食品药品等安全管理制度，实行二十四小时值班，定期开展安全检查，消除安全隐患。 -/
def norm_b05487710c02_53 : Norm := ⟨"养老机构", "建立健全消防、设施设备、食品药品等安全管理制度，实行二十四小时值班，定期开展安全检查，消除安全隐患", .require⟩
theorem cases_b05487710c02_53 : Cases norm_b05487710c02_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　养老机构应当定期向入住老年人或者其代理人通报养老机构服务情况、入住老年人健康状况，听取意见、建议，核实处理有关问题。 -/
def norm_b05487710c02_55 : Norm := ⟨"养老机构", "定期向入住老年人或者其代理人通报养老机构服务情况、入住老年人健康状况，听取意见、建议，核实处理有关问题", .require⟩
theorem cases_b05487710c02_55 : Cases norm_b05487710c02_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　民政部门应当建立对养老机构管理的举报和投诉制度。 -/
def norm_b05487710c02_59 : Norm := ⟨"民政部门", "建立对养老机构管理的举报和投诉制度", .require⟩
theorem cases_b05487710c02_59 : Cases norm_b05487710c02_59 .aligned .opposed := obligation _ _

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
-/
/- 原文节选　第七条　村级组织应当协助乡（镇）人民政府做好农村自建房的审批、巡查等工作，将农村自建房建设行为纳入村规民约，建立帮助村民代办农村自建房审批手续制度。 -/
def norm_76cfd516c917_7 : Norm := ⟨"村级组织", "协助乡（镇）人民政府做好农村自建房的审批、巡查等工作，将农村自建房建设行为纳入村规民约，建立帮助村民代办农村自建房审批手续制度", .require⟩
theorem cases_76cfd516c917_7 : Cases norm_76cfd516c917_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　乡（镇）人民政府应当建立农村自建房信息公开制度，通过政府网站、政务大厅、村级服务平台等，公开村庄规划或者乡（镇）国土空间规划等相关规划以及农村自建房建设的申请条件、申请资料清单、申请受理地点、审批窗口、审批程序、审批时限、审批结果、投诉举报方式等信息。 -/
def norm_76cfd516c917_12 : Norm := ⟨"乡（镇）人民政府", "建立农村自建房信息公开制度，通过政府网站、政务大厅、村级服务平台等，公开村庄规划或者乡（镇）国土空间规划等相关规划以及农村自建房建设的申请条件、申请资料清单、申请受理地点、审批窗口、审批程序、审批时限、审批结果、投诉举报方式等信息", .require⟩
theorem cases_76cfd516c917_12 : Cases norm_76cfd516c917_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　乡（镇）人民政府应当建立宅基地审批和自建房规划审批档案管理制度。 -/
def norm_76cfd516c917_21 : Norm := ⟨"乡（镇）人民政府", "建立宅基地审批和自建房规划审批档案管理制度", .require⟩
theorem cases_76cfd516c917_21 : Cases norm_76cfd516c917_21 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　市人民政府住房和城乡建设部门应当会同有关部门制作审批表、意见书、承诺书、合同等示范文本，由县（市、区）人民政府制发，供乡（镇）人民政府、村级组织、建房人使用。 -/
def norm_76cfd516c917_51 : Norm := ⟨"市人民政府住房和城乡建设部门", "会同有关部门制作审批表、意见书、承诺书、合同等示范文本，由县（市、区）人民政府制发，供乡（镇）人民政府、村级组织、建房人使用", .require⟩
theorem cases_76cfd516c917_51 : Cases norm_76cfd516c917_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　乡（镇）人民政府应当建立农村自建房长效巡查机制和动态巡查制度，加强对农村自建房活动的监督管理。 -/
def norm_76cfd516c917_55 : Norm := ⟨"乡（镇）人民政府", "建立农村自建房长效巡查机制和动态巡查制度，加强对农村自建房活动的监督管理", .require⟩
theorem cases_76cfd516c917_55 : Cases norm_76cfd516c917_55 .aligned .opposed := obligation _ _

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
-/
/- 原文节选　第十一条　市卫生健康主管部门应当会同规划和自然资源部门根据本市医疗机构设置规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗机构分布情况、接诊能力和传染病患者转运、隔离以及综合封闭管理等因素，编制本市医疗急救网络设置规划，报市人民政府批准后实施。 -/
def norm_02613bc8e383_11 : Norm := ⟨"市卫生健康主管部门", "会同规划和自然资源部门根据本市医疗机构设置规划，综合考虑城乡布局、区域人口数量、服务半径、交通状况、医疗机构分布情况、接诊能力和传染病患者转运、隔离以及综合封闭管理等因素，编制本市医疗急救网络设置规划，报市人民政府批准后实施", .require⟩
theorem cases_02613bc8e383_11 : Cases norm_02613bc8e383_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市卫生健康主管部门应当组织对全市医疗急救工作进行评估考核，统筹、协调重大社会活动医疗急救保障工作和突发事件紧急医疗救援工作。 -/
def norm_02613bc8e383_13 : Norm := ⟨"市卫生健康主管部门", "组织对全市医疗急救工作进行评估考核，统筹、协调重大社会活动医疗急救保障工作和突发事件紧急医疗救援工作", .require⟩
theorem cases_02613bc8e383_13 : Cases norm_02613bc8e383_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　急救人员应当及时接听调度派车电话，根据指令在规定时间内出车，及时与患者或者其家属取得联系，询问病情、酌情指导自救。 -/
def norm_02613bc8e383_22 : Norm := ⟨"急救人员", "及时接听调度派车电话，根据指令在规定时间内出车，及时与患者或者其家属取得联系，询问病情、酌情指导自救", .require⟩
theorem cases_02613bc8e383_22 : Cases norm_02613bc8e383_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　医疗机构应当设置专线电话，并保持二十四小时畅通，保证与卫生健康主管部门、急救中心（站）、急救网络医院及时沟通医疗急救相关信息。 -/
def norm_02613bc8e383_26 : Norm := ⟨"医疗机构", "设置专线电话，并保持二十四小时畅通，保证与卫生健康主管部门、急救中心（站）、急救网络医院及时沟通医疗急救相关信息", .require⟩
theorem cases_02613bc8e383_26 : Cases norm_02613bc8e383_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市卫生健康主管部门应当根据区域服务人口、服务半径、交通状况、急救中心（站）、急救网络医院、医疗机构分布情况以及业务需求增长量等因素，合理确定救护车配备数量。 -/
def norm_02613bc8e383_27 : Norm := ⟨"市卫生健康主管部门", "根据区域服务人口、服务半径、交通状况、急救中心（站）、急救网络医院、医疗机构分布情况以及业务需求增长量等因素，合理确定救护车配备数量", .require⟩
theorem cases_02613bc8e383_27 : Cases norm_02613bc8e383_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市医疗保障部门应当会同市卫生健康、发展改革、财政等部门，根据医疗急救成本和居民收入水平等因素确定医疗急救收费项目和标准，经依法批准后向社会公布。 -/
def norm_02613bc8e383_31 : Norm := ⟨"市医疗保障部门", "会同市卫生健康、发展改革、财政等部门，根据医疗急救成本和居民收入水平等因素确定医疗急救收费项目和标准，经依法批准后向社会公布", .require⟩
theorem cases_02613bc8e383_31 : Cases norm_02613bc8e383_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当加强医疗急救信息化建设，运用移动通信数据、云计算、大数据、人工智能等现代信息技术，实现医疗急救调度系统、特殊人群识别系统、导航系统与医疗机构实时传输患者信息的区域协同系统等的信息化。 -/
def norm_02613bc8e383_35 : Norm := ⟨"市人民政府", "加强医疗急救信息化建设，运用移动通信数据、云计算、大数据、人工智能等现代信息技术，实现医疗急救调度系统、特殊人群识别系统、导航系统与医疗机构实时传输患者信息的区域协同系统等的信息化", .require⟩
theorem cases_02613bc8e383_35 : Cases norm_02613bc8e383_35 .aligned .opposed := obligation _ _

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
-/
/- 原文节选　第八条　市人民政府文物主管部门应当会同规划和自然资源部门，根据国民经济和社会发展规划、国土空间规划编制博物馆发展规划，报市人民政府批准后实施。 -/
def norm_d61fdf7a08d0_8 : Norm := ⟨"市人民政府文物主管部门", "会同规划和自然资源部门，根据国民经济和社会发展规划、国土空间规划编制博物馆发展规划，报市人民政府批准后实施", .require⟩
theorem cases_d61fdf7a08d0_8 : Cases norm_d61fdf7a08d0_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府文物主管部门应当定期公布本市博物馆名录。 -/
def norm_d61fdf7a08d0_21 : Norm := ⟨"市人民政府文物主管部门", "定期公布本市博物馆名录", .require⟩
theorem cases_d61fdf7a08d0_21 : Cases norm_d61fdf7a08d0_21 .aligned .opposed := obligation _ _

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
-/
/- 原文节选　第八条　市人民政府应当建立历史文化名城保护专家咨询机制，为历史文化名城保护重大事项提供评审、论证、咨询等服务。 -/
def norm_0484d56bea63_8 : Norm := ⟨"市人民政府", "建立历史文化名城保护专家咨询机制，为历史文化名城保护重大事项提供评审、论证、咨询等服务", .require⟩
theorem cases_0484d56bea63_8 : Cases norm_0484d56bea63_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市住房和城乡建设主管部门应当会同市文物主管部门对历史文化名镇、名村、传统村落、历史文化街区、历史建筑和文物等历史文化资源组织开展普查工作。 -/
def norm_0484d56bea63_15 : Norm := ⟨"市住房和城乡建设主管部门", "会同市文物主管部门对历史文化名镇、名村、传统村落、历史文化街区、历史建筑和文物等历史文化资源组织开展普查工作", .require⟩
theorem cases_0484d56bea63_15 : Cases norm_0484d56bea63_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市住房和城乡建设主管部门应当会同市文物主管部门建立历史文化名城保护名录档案。 -/
def norm_0484d56bea63_19 : Norm := ⟨"市住房和城乡建设主管部门", "会同市文物主管部门建立历史文化名城保护名录档案", .require⟩
theorem cases_0484d56bea63_19 : Cases norm_0484d56bea63_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。 -/
def norm_0484d56bea63_33 : Norm := ⟨"任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", .forbid⟩
theorem cases_0484d56bea63_33 : Cases norm_0484d56bea63_33 .opposed .aligned := prohibition _ _

/- 原文节选　第四十二条　市住房和城乡建设主管部门应当会同市文物主管部门组织建立城乡历史文化保护传承信息平台，整合现有各类管理平台，优化功能，满足历史文化名城保护的科学决策、信息管理、动态监测以及公众服务等需求，实现多层次精细化管理。 -/
def norm_0484d56bea63_42 : Norm := ⟨"市住房和城乡建设主管部门", "会同市文物主管部门组织建立城乡历史文化保护传承信息平台，整合现有各类管理平台，优化功能，满足历史文化名城保护的科学决策、信息管理、动态监测以及公众服务等需求，实现多层次精细化管理", .require⟩
theorem cases_0484d56bea63_42 : Cases norm_0484d56bea63_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当建立历史文化名城保护评估考核和监督检查机制。 -/
def norm_0484d56bea63_43 : Norm := ⟨"市人民政府", "建立历史文化名城保护评估考核和监督检查机制", .require⟩
theorem cases_0484d56bea63_43 : Cases norm_0484d56bea63_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　审计机关应当依法对历史文化名城、名镇负责人任职期间履行经济责任情况进行审计。 -/
def norm_0484d56bea63_44 : Norm := ⟨"审计机关", "依法对历史文化名城、名镇负责人任职期间履行经济责任情况进行审计", .require⟩
theorem cases_0484d56bea63_44 : Cases norm_0484d56bea63_44 .aligned .opposed := obligation _ _

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
-/
/- 原文节选　第六条　市人民政府应当加强发展新型墙体材料的组织领导，将发展新型墙体材料纳入国民经济和社会发展规划，协调解决新型墙体材料发展中的重大问题。 -/
def norm_fa05841297a5_6 : Norm := ⟨"市人民政府", "加强发展新型墙体材料的组织领导，将发展新型墙体材料纳入国民经济和社会发展规划，协调解决新型墙体材料发展中的重大问题", .require⟩
theorem cases_fa05841297a5_6 : Cases norm_fa05841297a5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　新型墙体材料生产企业应当加强产品质量管理，对其产品质量负责，严格产品出厂检验。 -/
def norm_fa05841297a5_12 : Norm := ⟨"新型墙体材料生产企业", "加强产品质量管理，对其产品质量负责，严格产品出厂检验", .require⟩
theorem cases_fa05841297a5_12 : Cases norm_fa05841297a5_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当设立发展新型墙体材料专项资金。 -/
def norm_fa05841297a5_25 : Norm := ⟨"市人民政府", "设立发展新型墙体材料专项资金", .require⟩
theorem cases_fa05841297a5_25 : Cases norm_fa05841297a5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市新型墙体材料行政主管部门应当适时举办新产品、新技术、新工艺推介活动，交流情况、发布信息、总结经验。 -/
def norm_fa05841297a5_27 : Norm := ⟨"市新型墙体材料行政主管部门", "适时举办新产品、新技术、新工艺推介活动，交流情况、发布信息、总结经验", .require⟩
theorem cases_fa05841297a5_27 : Cases norm_fa05841297a5_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市新型墙体材料管理机构应当对新型墙体材料生产、销售、使用情况进行统计，综合分析。 -/
def norm_fa05841297a5_29 : Norm := ⟨"市新型墙体材料管理机构", "对新型墙体材料生产、销售、使用情况进行统计，综合分析", .require⟩
theorem cases_fa05841297a5_29 : Cases norm_fa05841297a5_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市场监管部门应当加强对生产销售的新型墙体材料产品质量的监督管理，对新型墙体材料产品质量进行监督抽查，依法查处生产销售不合格产品的行为。 -/
def norm_fa05841297a5_32 : Norm := ⟨"市场监管部门", "加强对生产销售的新型墙体材料产品质量的监督管理，对新型墙体材料产品质量进行监督抽查，依法查处生产销售不合格产品的行为", .require⟩
theorem cases_fa05841297a5_32 : Cases norm_fa05841297a5_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　住房和城乡建设行政部门应当加强建筑工程使用新型墙体材料情况的监督管理，依法查处设计、施工、监理中的违法行为。 -/
def norm_fa05841297a5_33 : Norm := ⟨"住房和城乡建设行政部门", "加强建筑工程使用新型墙体材料情况的监督管理，依法查处设计、施工、监理中的违法行为", .require⟩
theorem cases_fa05841297a5_33 : Cases norm_fa05841297a5_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　规划和自然资源行政部门应当加强粘土砖生产企业取土行为的监督管理，依法查处违法取土行为。 -/
def norm_fa05841297a5_34 : Norm := ⟨"规划和自然资源行政部门", "加强粘土砖生产企业取土行为的监督管理，依法查处违法取土行为", .require⟩
theorem cases_fa05841297a5_34 : Cases norm_fa05841297a5_34 .aligned .opposed := obligation _ _

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
-/
/- 原文节选　第九条　市古树名木行政主管部门应当对树龄在一百年以下八十年以上的树木作为古树后续资源进行保护。 -/
def norm_0b4e1c458090_9 : Norm := ⟨"市古树名木行政主管部门", "对树龄在一百年以下八十年以上的树木作为古树后续资源进行保护", .require⟩
theorem cases_0b4e1c458090_9 : Cases norm_0b4e1c458090_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市古树名木行政主管部门应当对古树名木设置保护标志，标明编号、名称、学名、科属、树龄、保护级别、管护责任单位、管护责任人以及投诉电话等内容。 -/
def norm_0b4e1c458090_11 : Norm := ⟨"市古树名木行政主管部门", "对古树名木设置保护标志，标明编号、名称、学名、科属、树龄、保护级别、管护责任单位、管护责任人以及投诉电话等内容", .require⟩
theorem cases_0b4e1c458090_11 : Cases norm_0b4e1c458090_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市古树名木行政主管部门应当组织编制古树名木年度保护计划，制定保护管理技术规范，作为古树名木保护管理的依据。 -/
def norm_0b4e1c458090_17 : Norm := ⟨"市古树名木行政主管部门", "组织编制古树名木年度保护计划，制定保护管理技术规范，作为古树名木保护管理的依据", .require⟩
theorem cases_0b4e1c458090_17 : Cases norm_0b4e1c458090_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市古树名木行政主管部门应当将古树名木的分布情况，提供给市城乡规划主管部门。 -/
def norm_0b4e1c458090_22 : Norm := ⟨"市古树名木行政主管部门", "将古树名木的分布情况，提供给市城乡规划主管部门", .require⟩
theorem cases_0b4e1c458090_22 : Cases norm_0b4e1c458090_22 .aligned .opposed := obligation _ _

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
-/
/- 原文节选　第十二条　建设单位应当在建设工程竣工验收合格之日起六个月内，向城乡建设档案管理机构报送一套符合国家规定的建设工程档案。 -/
def norm_3241ce50f9c9_12 : Norm := ⟨"建设单位", "在建设工程竣工验收合格之日起六个月内，向城乡建设档案管理机构报送一套符合国家规定的建设工程档案", .require⟩
theorem cases_3241ce50f9c9_12 : Cases norm_3241ce50f9c9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城乡建设档案管理机构应当将城乡建设档案信息及时导入城乡建设档案数据信息动态管理系统，整合城乡建设档案信息资源，并采取措施保障档案数据资源的安全保存和有效利用。 -/
def norm_3241ce50f9c9_18 : Norm := ⟨"城乡建设档案管理机构", "将城乡建设档案信息及时导入城乡建设档案数据信息动态管理系统，整合城乡建设档案信息资源，并采取措施保障档案数据资源的安全保存和有效利用", .require⟩
theorem cases_3241ce50f9c9_18 : Cases norm_3241ce50f9c9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城乡建设档案管理机构应当按照国家有关规定，向社会公开馆藏结构、案卷目录信息，方便社会公众利用。 -/
def norm_3241ce50f9c9_22 : Norm := ⟨"城乡建设档案管理机构", "按照国家有关规定，向社会公开馆藏结构、案卷目录信息，方便社会公众利用", .require⟩
theorem cases_3241ce50f9c9_22 : Cases norm_3241ce50f9c9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市城乡建设档案管理机构应当参与并指导重点建设工程和重大公共基础设施建设工程档案的编制、整理工作，确保建设工程档案准确、完整并及时归档。 -/
def norm_3241ce50f9c9_24 : Norm := ⟨"市城乡建设档案管理机构", "参与并指导重点建设工程和重大公共基础设施建设工程档案的编制、整理工作，确保建设工程档案准确、完整并及时归档", .require⟩
theorem cases_3241ce50f9c9_24 : Cases norm_3241ce50f9c9_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城乡建设档案工作人员应当忠于职守，遵纪守法，具备相应的专业知识与技能。 -/
def norm_3241ce50f9c9_26 : Norm := ⟨"城乡建设档案工作人员", "忠于职守，遵纪守法，具备相应的专业知识与技能", .require⟩
theorem cases_3241ce50f9c9_26 : Cases norm_3241ce50f9c9_26 .aligned .opposed := obligation _ _

/- 《太原市城乡环境卫生设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740b1206a156a5
-/
/- 原文节选　第十条　市人民政府城乡环境卫生主管部门应当会同规划和自然资源部门以及其他有关部门编制城乡环境卫生设施建设专项规划，报市人民政府批准后组织实施。 -/
def norm_a40f2a7cf73e_10 : Norm := ⟨"市人民政府城乡环境卫生主管部门", "会同规划和自然资源部门以及其他有关部门编制城乡环境卫生设施建设专项规划，报市人民政府批准后组织实施", .require⟩
theorem cases_a40f2a7cf73e_10 : Cases norm_a40f2a7cf73e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府规划和自然资源部门应当按照城乡环境卫生设施建设专项规划和建设标准的要求，划定公共厕所、垃圾转运站、环卫车辆停车场、环卫工人休息场所、环卫加水点等城乡环境卫生设施的具体位置以及用地范围。 -/
def norm_a40f2a7cf73e_11 : Norm := ⟨"市人民政府规划和自然资源部门", "按照城乡环境卫生设施建设专项规划和建设标准的要求，划定公共厕所、垃圾转运站、环卫车辆停车场、环卫工人休息场所、环卫加水点等城乡环境卫生设施的具体位置以及用地范围", .require⟩
theorem cases_a40f2a7cf73e_11 : Cases norm_a40f2a7cf73e_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　单位和个人不得擅自关闭、拆除城乡环境卫生设施，或者改变其使用性质以及内部结构。 -/
def norm_a40f2a7cf73e_23 : Norm := ⟨"单位和个人", "擅自关闭、拆除城乡环境卫生设施，或者改变其使用性质以及内部结构", .forbid⟩
theorem cases_a40f2a7cf73e_23 : Cases norm_a40f2a7cf73e_23 .opposed .aligned := prohibition _ _

/- 《太原市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
-/
/- 原文节选　第七条　居（村）民委员会应当在基层党组织的领导下，以服务居民为宗旨，发挥基层群众性自治组织作用，履行法定职责，依照法律法规协助人民政府及其派出机关做好与居民利益相关的社区公共服务、公共管理、公共安全等工作。 -/
def norm_d8e921adfebe_7 : Norm := ⟨"居（村）民委员会", "在基层党组织的领导下，以服务居民为宗旨，发挥基层群众性自治组织作用，履行法定职责，依照法律法规协助人民政府及其派出机关做好与居民利益相关的社区公共服务、公共管理、公共安全等工作", .require⟩
theorem cases_d8e921adfebe_7 : Cases norm_d8e921adfebe_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当组织编制城乡社区服务体系建设规划，依法制定城乡社区综合服务地方标准。 -/
def norm_d8e921adfebe_11 : Norm := ⟨"市人民政府", "组织编制城乡社区服务体系建设规划，依法制定城乡社区综合服务地方标准", .require⟩
theorem cases_d8e921adfebe_11 : Cases norm_d8e921adfebe_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　居（村）民委员会应当推进社区自治工作制度化、规范化，培育居民自治意识，组织居民依法规范和完善居民公约、村规民约，发挥居民公约、村规民约在城乡社区治理中的作用。 -/
def norm_d8e921adfebe_26 : Norm := ⟨"居（村）民委员会", "推进社区自治工作制度化、规范化，培育居民自治意识，组织居民依法规范和完善居民公约、村规民约，发挥居民公约、村规民约在城乡社区治理中的作用", .require⟩
theorem cases_d8e921adfebe_26 : Cases norm_d8e921adfebe_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　居（村）民委员会应当通过设立宣传栏、电子屏等社区公共文化设施，宣传社会主义核心价值观，弘扬优秀中华传统文化、革命文化和社会主义文化，传播身边好人好事，提升公共文化服务水平。 -/
def norm_d8e921adfebe_30 : Norm := ⟨"居（村）民委员会", "通过设立宣传栏、电子屏等社区公共文化设施，宣传社会主义核心价值观，弘扬优秀中华传统文化、革命文化和社会主义文化，传播身边好人好事，提升公共文化服务水平", .require⟩
theorem cases_d8e921adfebe_30 : Cases norm_d8e921adfebe_30 .aligned .opposed := obligation _ _

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
-/
/- 原文节选　第二十六条　城市公共供水企业应当按照价格主管部门确定的城市供水价格收取水费，确保同一公共供水企业同质、同价、同服务。 -/
def norm_ab59f7882512_26 : Norm := ⟨"城市公共供水企业", "按照价格主管部门确定的城市供水价格收取水费，确保同一公共供水企业同质、同价、同服务", .require⟩
theorem cases_ab59f7882512_26 : Cases norm_ab59f7882512_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　二次供水设施运行管理单位应当每半年至少对储水等相关设施进行一次清洗消毒，并建立清洗消毒档案。 -/
def norm_ab59f7882512_31 : Norm := ⟨"二次供水设施运行管理单位", "每半年至少对储水等相关设施进行一次清洗消毒，并建立清洗消毒档案", .require⟩
theorem cases_ab59f7882512_31 : Cases norm_ab59f7882512_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市供水企业应当接受用户监督。 -/
def norm_ab59f7882512_36 : Norm := ⟨"城市供水企业", "接受用户监督", .require⟩
theorem cases_ab59f7882512_36 : Cases norm_ab59f7882512_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市供水企业应当定期检查维修所属供水设施，确保安全运行。 -/
def norm_ab59f7882512_37 : Norm := ⟨"城市供水企业", "定期检查维修所属供水设施，确保安全运行", .require⟩
theorem cases_ab59f7882512_37 : Cases norm_ab59f7882512_37 .aligned .opposed := obligation _ _

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
-/
/- 原文节选　第五条　市人民政府应当加强对城市供热工作的领导，协调解决供热工作中的重大问题。 -/
def norm_0d7fe684ef23_5 : Norm := ⟨"市人民政府", "加强对城市供热工作的领导，协调解决供热工作中的重大问题", .require⟩
theorem cases_0d7fe684ef23_5 : Cases norm_0d7fe684ef23_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市供热行政主管部门应当会同有关部门编制城市供热专项规划，经市人民政府批准并公布后实施。 -/
def norm_0d7fe684ef23_6 : Norm := ⟨"市供热行政主管部门", "会同有关部门编制城市供热专项规划，经市人民政府批准并公布后实施", .require⟩
theorem cases_0d7fe684ef23_6 : Cases norm_0d7fe684ef23_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市供热行政主管部门应当根据城市供热专项规划、近期建设计划，制定集中供热扩网计划。 -/
def norm_0d7fe684ef23_8 : Norm := ⟨"市供热行政主管部门", "根据城市供热专项规划、近期建设计划，制定集中供热扩网计划", .require⟩
theorem cases_0d7fe684ef23_8 : Cases norm_0d7fe684ef23_8 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　政府应当设立供热设施更新改造专项资金，专门用于对公共供热设施的更新改造。 -/
def norm_0d7fe684ef23_17 : Norm := ⟨"政府", "设立供热设施更新改造专项资金，专门用于对公共供热设施的更新改造", .require⟩
theorem cases_0d7fe684ef23_17 : Cases norm_0d7fe684ef23_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　政府应当建立供热应急保障制度，确保城市供热安全。 -/
def norm_0d7fe684ef23_19 : Norm := ⟨"政府", "建立供热应急保障制度，确保城市供热安全", .require⟩
theorem cases_0d7fe684ef23_19 : Cases norm_0d7fe684ef23_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　热源单位应当与供热单位签定供热合同。 -/
def norm_0d7fe684ef23_20 : Norm := ⟨"热源单位", "与供热单位签定供热合同", .require⟩
theorem cases_0d7fe684ef23_20 : Cases norm_0d7fe684ef23_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供热单位应当建立承诺制度，自觉接受社会监督。 -/
def norm_0d7fe684ef23_24 : Norm := ⟨"供热单位", "建立承诺制度，自觉接受社会监督", .require⟩
theorem cases_0d7fe684ef23_24 : Cases norm_0d7fe684ef23_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　政府应当建立城市供热煤炭价格联动机制和供热煤炭价格监测系统。 -/
def norm_0d7fe684ef23_29 : Norm := ⟨"政府", "建立城市供热煤炭价格联动机制和供热煤炭价格监测系统", .require⟩
theorem cases_0d7fe684ef23_29 : Cases norm_0d7fe684ef23_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　政府应当对享受城市最低生活保障待遇和其他困难家庭给予热费补助。 -/
def norm_0d7fe684ef23_33 : Norm := ⟨"政府", "对享受城市最低生活保障待遇和其他困难家庭给予热费补助", .require⟩
theorem cases_0d7fe684ef23_33 : Cases norm_0d7fe684ef23_33 .aligned .opposed := obligation _ _

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
-/
/- 原文节选　第五条　市人民政府应当将地下管网的建设纳入国民经济和社会发展规划，推进综合管廊建设，建立地下管网综合协调制度，协调解决地下管网规划、建设、维护和管理中的重大事项。 -/
def norm_95e8e9156565_5 : Norm := ⟨"市人民政府", "将地下管网的建设纳入国民经济和社会发展规划，推进综合管廊建设，建立地下管网综合协调制度，协调解决地下管网规划、建设、维护和管理中的重大事项", .require⟩
theorem cases_95e8e9156565_5 : Cases norm_95e8e9156565_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市规划主管部门应当根据城市总体规划，组织编制地下管网综合规划，报市人民政府批准后实施。 -/
def norm_95e8e9156565_9 : Norm := ⟨"市规划主管部门", "根据城市总体规划，组织编制地下管网综合规划，报市人民政府批准后实施", .require⟩
theorem cases_95e8e9156565_9 : Cases norm_95e8e9156565_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市建设主管部门应当根据城市总体规划和地下管网综合规划，编制地下管线建设计划，并与城市道路建设计划相衔接和协调。 -/
def norm_95e8e9156565_15 : Norm := ⟨"市建设主管部门", "根据城市总体规划和地下管网综合规划，编制地下管线建设计划，并与城市道路建设计划相衔接和协调", .require⟩
theorem cases_95e8e9156565_15 : Cases norm_95e8e9156565_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　地下管线工程施工单位应当核实建设单位提供的地下管线现状资料。 -/
def norm_95e8e9156565_21 : Norm := ⟨"地下管线工程施工单位", "核实建设单位提供的地下管线现状资料", .require⟩
theorem cases_95e8e9156565_21 : Cases norm_95e8e9156565_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市城市管理主管部门应当组织编制市地下管网安全应急预案，报市人民政府批准后实施。 -/
def norm_95e8e9156565_31 : Norm := ⟨"市城市管理主管部门", "组织编制市地下管网安全应急预案，报市人民政府批准后实施", .require⟩
theorem cases_95e8e9156565_31 : Cases norm_95e8e9156565_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　任何单位和个人不得擅自接装、改装、挪移、拆除地下管线设施。 -/
def norm_95e8e9156565_35 : Norm := ⟨"任何单位和个人", "擅自接装、改装、挪移、拆除地下管线设施", .forbid⟩
theorem cases_95e8e9156565_35 : Cases norm_95e8e9156565_35 .opposed .aligned := prohibition _ _

/- 原文节选　第四十八条　市规划主管部门应当会同有关部门制定地下管线普查实施方案，编制地下管线普查工作的技术规程、规范和标准，并组织相关部门及管线产权单位或者管理单位对已有的地下管线开展普查和补测补绘工作。 -/
def norm_95e8e9156565_48 : Norm := ⟨"市规划主管部门", "会同有关部门制定地下管线普查实施方案，编制地下管线普查工作的技术规程、规范和标准，并组织相关部门及管线产权单位或者管理单位对已有的地下管线开展普查和补测补绘工作", .require⟩
theorem cases_95e8e9156565_48 : Cases norm_95e8e9156565_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　市城乡建设档案管理机构应当建立地下管网综合信息管理系统，及时将地下管线普查资料、竣工资料、补测补绘资料输入系统，实行动态管理。 -/
def norm_95e8e9156565_49 : Norm := ⟨"市城乡建设档案管理机构", "建立地下管网综合信息管理系统，及时将地下管线普查资料、竣工资料、补测补绘资料输入系统，实行动态管理", .require⟩
theorem cases_95e8e9156565_49 : Cases norm_95e8e9156565_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民政府有关部门和城区人民政府应当建立地下管网监督检查制度,依法检查地下管网规划、建设和管理的保障措施及其信息管理等情况。 -/
def norm_95e8e9156565_58 : Norm := ⟨"市人民政府有关部门和城区人民政府", "建立地下管网监督检查制度,依法检查地下管网规划、建设和管理的保障措施及其信息管理等情况", .require⟩
theorem cases_95e8e9156565_58 : Cases norm_95e8e9156565_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　地下管网管理部门和行业主管部门应当向社会公布投诉举报电话、电子邮箱和通信地址，接受社会公众监督。 -/
def norm_95e8e9156565_61 : Norm := ⟨"地下管网管理部门和行业主管部门", "向社会公布投诉举报电话、电子邮箱和通信地址，接受社会公众监督", .require⟩
theorem cases_95e8e9156565_61 : Cases norm_95e8e9156565_61 .aligned .opposed := obligation _ _

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
-/
/- 原文节选　第五条　市人民政府应当建立房地产信息系统，对新建商品房、存量房交易合同备案、违法行为处罚决定等实行网上管理。 -/
def norm_e25811167d23_5 : Norm := ⟨"市人民政府", "建立房地产信息系统，对新建商品房、存量房交易合同备案、违法行为处罚决定等实行网上管理", .require⟩
theorem cases_e25811167d23_5 : Cases norm_e25811167d23_5 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市房产管理部门应当对符合条件的房地产开发企业销售的商品房发放商品房预（销）售许可证，并将待售商品房信息输入房地产信息系统。 -/
def norm_e25811167d23_16 : Norm := ⟨"市房产管理部门", "对符合条件的房地产开发企业销售的商品房发放商品房预（销）售许可证，并将待售商品房信息输入房地产信息系统", .require⟩
theorem cases_e25811167d23_16 : Cases norm_e25811167d23_16 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　房产管理部门应当与公安、税务、工商等部门建立信息共享制度，互通房屋租赁信息。 -/
def norm_e25811167d23_42 : Norm := ⟨"房产管理部门", "与公安、税务、工商等部门建立信息共享制度，互通房屋租赁信息", .require⟩
theorem cases_e25811167d23_42 : Cases norm_e25811167d23_42 .aligned .opposed := obligation _ _

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
-/
/- 原文节选　第五条　市人民政府应当在财政预算中安排城市排水设施建设资金。 -/
def norm_67c417e9b154_5 : Norm := ⟨"市人民政府", "在财政预算中安排城市排水设施建设资金", .require⟩
theorem cases_67c417e9b154_5 : Cases norm_67c417e9b154_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当制定城市排水专项规划。 -/
def norm_67c417e9b154_7 : Norm := ⟨"市人民政府", "制定城市排水专项规划", .require⟩
theorem cases_67c417e9b154_7 : Cases norm_67c417e9b154_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城市排水主管部门应当根据城市排水专项规划，制定城市排水设施年度建设计划并组织实施。 -/
def norm_67c417e9b154_9 : Norm := ⟨"市城市排水主管部门", "根据城市排水专项规划，制定城市排水设施年度建设计划并组织实施", .require⟩
theorem cases_67c417e9b154_9 : Cases norm_67c417e9b154_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市污水集中处理设施的运营单位应当保证城市污水集中处理设施的正常运行。 -/
def norm_67c417e9b154_18 : Norm := ⟨"城市污水集中处理设施的运营单位", "保证城市污水集中处理设施的正常运行", .require⟩
theorem cases_67c417e9b154_18 : Cases norm_67c417e9b154_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市污水集中处理设施的运营单位应当对城市污水集中处理设施的出水水质负责，按月向市城市排水主管部门和市环保主管部门上报有关本单位运营情况的报表。 -/
def norm_67c417e9b154_20 : Norm := ⟨"城市污水集中处理设施的运营单位", "对城市污水集中处理设施的出水水质负责，按月向市城市排水主管部门和市环保主管部门上报有关本单位运营情况的报表", .require⟩
theorem cases_67c417e9b154_20 : Cases norm_67c417e9b154_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市环保主管部门应当对城市污水集中处理设施的出水水质、水量和污泥进行监督检查。 -/
def norm_67c417e9b154_21 : Norm := ⟨"市环保主管部门", "对城市污水集中处理设施的出水水质、水量和污泥进行监督检查", .require⟩
theorem cases_67c417e9b154_21 : Cases norm_67c417e9b154_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市污水集中处理设施的运营单位应当建立安全生产制度，编制突发事件应急预案。 -/
def norm_67c417e9b154_22 : Norm := ⟨"城市污水集中处理设施的运营单位", "建立安全生产制度，编制突发事件应急预案", .require⟩
theorem cases_67c417e9b154_22 : Cases norm_67c417e9b154_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市城市排水主管部门应当编制城市排水设施突发事件应急预案，建立突发事件的协调机制，制定城市污水集中处理设施的临时接管措施。 -/
def norm_67c417e9b154_23 : Norm := ⟨"市城市排水主管部门", "编制城市排水设施突发事件应急预案，建立突发事件的协调机制，制定城市污水集中处理设施的临时接管措施", .require⟩
theorem cases_67c417e9b154_23 : Cases norm_67c417e9b154_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市污水集中处理区域内的单位应当优先使用再生水。 -/
def norm_67c417e9b154_25 : Norm := ⟨"城市污水集中处理区域内的单位", "优先使用再生水", .require⟩
theorem cases_67c417e9b154_25 : Cases norm_67c417e9b154_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市城市排水主管部门应当编制城市公共排水设施年度维护计划，报市人民政府批准后实施。 -/
def norm_67c417e9b154_29 : Norm := ⟨"市城市排水主管部门", "编制城市公共排水设施年度维护计划，报市人民政府批准后实施", .require⟩
theorem cases_67c417e9b154_29 : Cases norm_67c417e9b154_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市排水设施的维护机构和单位应当建立日常巡查制度，按照规定的技术标准及操作规程，定期对城市排水设施进行维护。 -/
def norm_67c417e9b154_30 : Norm := ⟨"城市排水设施的维护机构和单位", "建立日常巡查制度，按照规定的技术标准及操作规程，定期对城市排水设施进行维护", .require⟩
theorem cases_67c417e9b154_30 : Cases norm_67c417e9b154_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市城市排水主管部门应当委托具有计量认证资格的排水监测机构定期对排水户排放污水的水质进行检测，并向社会公开检测结果。 -/
def norm_67c417e9b154_40 : Norm := ⟨"市城市排水主管部门", "委托具有计量认证资格的排水监测机构定期对排水户排放污水的水质进行检测，并向社会公开检测结果", .require⟩
theorem cases_67c417e9b154_40 : Cases norm_67c417e9b154_40 .aligned .opposed := obligation _ _

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
-/
/- 原文节选　第十四条　城市桥梁行政主管部门应当对移交桥梁和备案桥梁向社会公示，接受监督。 -/
def norm_51625aff058f_14 : Norm := ⟨"城市桥梁行政主管部门", "对移交桥梁和备案桥梁向社会公示，接受监督", .require⟩
theorem cases_51625aff058f_14 : Cases norm_51625aff058f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　城市桥梁管理机构和管理单位应当对管理的城市桥梁制定年度养护维修和检测评估计划。 -/
def norm_51625aff058f_16 : Norm := ⟨"城市桥梁管理机构和管理单位", "对管理的城市桥梁制定年度养护维修和检测评估计划", .require⟩
theorem cases_51625aff058f_16 : Cases norm_51625aff058f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市桥梁管理机构和管理单位应当按照城市桥梁养护技术规范规定的养护类别，对城市桥梁进行养护。 -/
def norm_51625aff058f_17 : Norm := ⟨"城市桥梁管理机构和管理单位", "按照城市桥梁养护技术规范规定的养护类别，对城市桥梁进行养护", .require⟩
theorem cases_51625aff058f_17 : Cases norm_51625aff058f_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市桥梁行政主管部门应当定期组织对城市桥梁进行安全监督检查，并及时制止影响城市桥梁安全的行为。 -/
def norm_51625aff058f_34 : Norm := ⟨"城市桥梁行政主管部门", "定期组织对城市桥梁进行安全监督检查，并及时制止影响城市桥梁安全的行为", .require⟩
theorem cases_51625aff058f_34 : Cases norm_51625aff058f_34 .aligned .opposed := obligation _ _

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
-/
/- 原文节选　第十三条　市人民政府城市绿化主管部门应当会同有关部门加强汾河太原城区段、晋阳湖片区、东西北山等重点区域及周边规划管控，保护其自然环境和生态系统。 -/
def norm_c2ddfae5d921_13 : Norm := ⟨"市人民政府城市绿化主管部门", "会同有关部门加强汾河太原城区段、晋阳湖片区、东西北山等重点区域及周边规划管控，保护其自然环境和生态系统", .require⟩
theorem cases_c2ddfae5d921_13 : Cases norm_c2ddfae5d921_13 .aligned .opposed := obligation _ _

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
-/
/- 原文节选　第十三条　政府和企业应当加强污水净化处理设施的建设，提高水的重复利用率。 -/
def norm_eb9b05a7743c_13 : Norm := ⟨"政府和企业", "加强污水净化处理设施的建设，提高水的重复利用率", .require⟩
theorem cases_eb9b05a7743c_13 : Cases norm_eb9b05a7743c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市节约用水主管部门应当依据省人民政府公布的行业综合用水定额，结合本市实际，加强对行业综合用水定额和单项用水定额的管理。 -/
def norm_eb9b05a7743c_18 : Norm := ⟨"城市节约用水主管部门", "依据省人民政府公布的行业综合用水定额，结合本市实际，加强对行业综合用水定额和单项用水定额的管理", .require⟩
theorem cases_eb9b05a7743c_18 : Cases norm_eb9b05a7743c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　用水单位应当按照国家标准每三年进行一次水平衡测试。 -/
def norm_eb9b05a7743c_22 : Norm := ⟨"用水单位", "按照国家标准每三年进行一次水平衡测试", .require⟩
theorem cases_eb9b05a7743c_22 : Cases norm_eb9b05a7743c_22 .aligned .opposed := obligation _ _

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
-/
/- 原文节选　第四条　市城市道路主管部门应当根据城市道路发展规划，编制年度道路建设计划。 -/
def norm_4875b17260ec_4 : Norm := ⟨"市城市道路主管部门", "根据城市道路发展规划，编制年度道路建设计划", .require⟩
theorem cases_4875b17260ec_4 : Cases norm_4875b17260ec_4 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　挖掘城市道路的单位应当于每年三月底前将本年度的管线敷设计划报市城市道路主管部门。 -/
def norm_4875b17260ec_17 : Norm := ⟨"挖掘城市道路的单位", "于每年三月底前将本年度的管线敷设计划报市城市道路主管部门", .require⟩
theorem cases_4875b17260ec_17 : Cases norm_4875b17260ec_17 .aligned .opposed := obligation _ _

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
-/
/- 原文节选　第七条　市人民政府应当统筹规划建设太原市大数据应用服务平台，用于公共数据资源的归集、存储、交换、共享和开放。 -/
def norm_6f42d9794473_7 : Norm := ⟨"市人民政府", "统筹规划建设太原市大数据应用服务平台，用于公共数据资源的归集、存储、交换、共享和开放", .require⟩
theorem cases_6f42d9794473_7 : Cases norm_6f42d9794473_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市大数据发展应用主管部门应当会同各行业主管部门结合行业特性，推动建立多元化的行业数据合作交流机制，促进行业数据的多维度开放和融合应用。 -/
def norm_6f42d9794473_19 : Norm := ⟨"市大数据发展应用主管部门", "会同各行业主管部门结合行业特性，推动建立多元化的行业数据合作交流机制，促进行业数据的多维度开放和融合应用", .require⟩
theorem cases_6f42d9794473_19 : Cases norm_6f42d9794473_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府及其有关部门应当加强与山西中部城市群其他地市在大数据领域的交流合作，促进人才、技术、资本、数据等市场要素的相互融通、有序流动、高效配置。 -/
def norm_6f42d9794473_25 : Norm := ⟨"市人民政府及其有关部门", "加强与山西中部城市群其他地市在大数据领域的交流合作，促进人才、技术、资本、数据等市场要素的相互融通、有序流动、高效配置", .require⟩
theorem cases_6f42d9794473_25 : Cases norm_6f42d9794473_25 .aligned .opposed := obligation _ _

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
-/
/- 原文节选　第九条　市人民政府应当按照有关规定发布大气污染物排放清单。 -/
def norm_a835eea91058_9 : Norm := ⟨"市人民政府", "按照有关规定发布大气污染物排放清单", .require⟩
theorem cases_a835eea91058_9 : Cases norm_a835eea91058_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当按照国土空间规划以及主体功能区管控要求，制定规划，统筹安排，对重污染企业实施关停搬迁。 -/
def norm_a835eea91058_26 : Norm := ⟨"市人民政府", "按照国土空间规划以及主体功能区管控要求，制定规划，统筹安排，对重污染企业实施关停搬迁", .require⟩
theorem cases_a835eea91058_26 : Cases norm_a835eea91058_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当鼓励、支持制造和使用以清洁能源为动力的机动车，推进配套设施建设。 -/
def norm_a835eea91058_27 : Norm := ⟨"市人民政府", "鼓励、支持制造和使用以清洁能源为动力的机动车，推进配套设施建设", .require⟩
theorem cases_a835eea91058_27 : Cases norm_a835eea91058_27 .aligned .opposed := obligation _ _

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
-/
/- 原文节选　第六条　各级人民政府应当根据本行政区社会经济发展状况，制定学前教育事业规划，积极发展学前教育。 -/
def norm_b700a3725558_6 : Norm := ⟨"各级人民政府", "根据本行政区社会经济发展状况，制定学前教育事业规划，积极发展学前教育", .require⟩
theorem cases_b700a3725558_6 : Cases norm_b700a3725558_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　举办者申请举办学前教育机构应当依法向县级以上人民政府教育行政部门提出。 -/
def norm_b700a3725558_11 : Norm := ⟨"举办者申请举办学前教育机构", "依法向县级以上人民政府教育行政部门提出", .require⟩
theorem cases_b700a3725558_11 : Cases norm_b700a3725558_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学前教育机构应当为学龄前儿童提供健康的生活、教育、户外活动、动手操作的条件与环境，满足学龄前儿童多方面发展的需要。 -/
def norm_b700a3725558_15 : Norm := ⟨"学前教育机构", "为学龄前儿童提供健康的生活、教育、户外活动、动手操作的条件与环境，满足学龄前儿童多方面发展的需要", .require⟩
theorem cases_b700a3725558_15 : Cases norm_b700a3725558_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学前教育机构应当建立健全卫生保健管理制度。 -/
def norm_b700a3725558_19 : Norm := ⟨"学前教育机构", "建立健全卫生保健管理制度", .require⟩
theorem cases_b700a3725558_19 : Cases norm_b700a3725558_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学前教育机构应当建立防止食物中毒及传染病传播的应急预案。 -/
def norm_b700a3725558_21 : Norm := ⟨"学前教育机构", "建立防止食物中毒及传染病传播的应急预案", .require⟩
theorem cases_b700a3725558_21 : Cases norm_b700a3725558_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学前教育机构应当建立安全制度，保证学龄前儿童的人身安全。 -/
def norm_b700a3725558_22 : Norm := ⟨"学前教育机构", "建立安全制度，保证学龄前儿童的人身安全", .require⟩
theorem cases_b700a3725558_22 : Cases norm_b700a3725558_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当办好幼儿师范院校，培养合格的幼儿教师，满足学前教育事业发展的要求。 -/
def norm_b700a3725558_23 : Norm := ⟨"市人民政府", "办好幼儿师范院校，培养合格的幼儿教师，满足学前教育事业发展的要求", .require⟩
theorem cases_b700a3725558_23 : Cases norm_b700a3725558_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　学前教育机构不得克扣、挪用学龄前儿童的伙食费。 -/
def norm_b700a3725558_31 : Norm := ⟨"学前教育机构", "克扣、挪用学龄前儿童的伙食费", .forbid⟩
theorem cases_b700a3725558_31 : Cases norm_b700a3725558_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　任何单位和个人不得在学前教育机构周围设置有危险、有严重污染、影响采光或者通风的建筑与设施。 -/
def norm_b700a3725558_35 : Norm := ⟨"任何单位和个人", "在学前教育机构周围设置有危险、有严重污染、影响采光或者通风的建筑与设施", .forbid⟩
theorem cases_b700a3725558_35 : Cases norm_b700a3725558_35 .opposed .aligned := prohibition _ _

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
-/
/- 原文节选　第九条　学校应当将社会主义核心价值观融入教育教学全过程，加强宪法、法律和安全知识教育。 -/
def norm_be0e44880a10_9 : Norm := ⟨"学校", "将社会主义核心价值观融入教育教学全过程，加强宪法、法律和安全知识教育", .require⟩
theorem cases_be0e44880a10_9 : Cases norm_be0e44880a10_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校应当依法履行安全管理主体责任，加强组织领导，建立健全安全工作制度和安全工作台账，实施安全管理岗位责任制。 -/
def norm_be0e44880a10_18 : Norm := ⟨"学校", "依法履行安全管理主体责任，加强组织领导，建立健全安全工作制度和安全工作台账，实施安全管理岗位责任制", .require⟩
theorem cases_be0e44880a10_18 : Cases norm_be0e44880a10_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当制定安全培训计划，对学校负责人、教职员工、安全管理人员、安全保卫人员进行安全知识培训。 -/
def norm_be0e44880a10_19 : Norm := ⟨"学校", "制定安全培训计划，对学校负责人、教职员工、安全管理人员、安全保卫人员进行安全知识培训", .require⟩
theorem cases_be0e44880a10_19 : Cases norm_be0e44880a10_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当开展安全教育，定期组织师生进行应急演练。 -/
def norm_be0e44880a10_20 : Norm := ⟨"学校", "开展安全教育，定期组织师生进行应急演练", .require⟩
theorem cases_be0e44880a10_20 : Cases norm_be0e44880a10_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　学校应当建立家校联系制度，及时向未成年人的监护人告知学校安全制度和学生遵守学校安全制度的情况，听取学生监护人对学校安全工作的意见建议。 -/
def norm_be0e44880a10_21 : Norm := ⟨"学校", "建立家校联系制度，及时向未成年人的监护人告知学校安全制度和学生遵守学校安全制度的情况，听取学生监护人对学校安全工作的意见建议", .require⟩
theorem cases_be0e44880a10_21 : Cases norm_be0e44880a10_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当建立健全安全保卫制度，按照规定配备经过专业培训并取得相应资质的专职安全保卫人员。 -/
def norm_be0e44880a10_22 : Norm := ⟨"学校", "建立健全安全保卫制度，按照规定配备经过专业培训并取得相应资质的专职安全保卫人员", .require⟩
theorem cases_be0e44880a10_22 : Cases norm_be0e44880a10_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当在校内高地、水池、通道、楼梯、出入口等容易发生危险的地方设置警示标志或者疏散标志，并采取相应防护措施。 -/
def norm_be0e44880a10_27 : Norm := ⟨"学校", "在校内高地、水池、通道、楼梯、出入口等容易发生危险的地方设置警示标志或者疏散标志，并采取相应防护措施", .require⟩
theorem cases_be0e44880a10_27 : Cases norm_be0e44880a10_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校应当加强对校园内道路和通行车辆的交通安全管理，根据需要设置规范的交通标志标牌、安全警示牌、停车设施以及减速装置等。 -/
def norm_be0e44880a10_28 : Norm := ⟨"学校", "加强对校园内道路和通行车辆的交通安全管理，根据需要设置规范的交通标志标牌、安全警示牌、停车设施以及减速装置等", .require⟩
theorem cases_be0e44880a10_28 : Cases norm_be0e44880a10_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　学校应当按照国家规定设置卫生室或者保健室，配备具有执业资格的医务人员或者卫生保健教师，购置必需的急救器材和药品，落实学生定期健康体检制度。 -/
def norm_be0e44880a10_32 : Norm := ⟨"学校", "按照国家规定设置卫生室或者保健室，配备具有执业资格的医务人员或者卫生保健教师，购置必需的急救器材和药品，落实学生定期健康体检制度", .require⟩
theorem cases_be0e44880a10_32 : Cases norm_be0e44880a10_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　学校应当建立健全公共卫生管理制度，制定公共卫生事件应急预案，开展公共卫生安全教育，做好日常体温监测、通风消毒、学生因病缺勤登记追访等工作。 -/
def norm_be0e44880a10_33 : Norm := ⟨"学校", "建立健全公共卫生管理制度，制定公共卫生事件应急预案，开展公共卫生安全教育，做好日常体温监测、通风消毒、学生因病缺勤登记追访等工作", .require⟩
theorem cases_be0e44880a10_33 : Cases norm_be0e44880a10_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　学校应当将上下学、放假以及校外活动时间和地点提前告知监护人。 -/
def norm_be0e44880a10_39 : Norm := ⟨"学校", "将上下学、放假以及校外活动时间和地点提前告知监护人", .require⟩
theorem cases_be0e44880a10_39 : Cases norm_be0e44880a10_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　学校应当制定学生日常行为规范，建立健全预防和处理校园欺凌、暴力工作机制，设立学生求助电话和联系人。 -/
def norm_be0e44880a10_40 : Norm := ⟨"学校", "制定学生日常行为规范，建立健全预防和处理校园欺凌、暴力工作机制，设立学生求助电话和联系人", .require⟩
theorem cases_be0e44880a10_40 : Cases norm_be0e44880a10_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　学校应当建立健全教职员工与学生交往行为准则，开展适合学生年龄的性教育，依法对遭受性侵害和性骚扰的学生采取保护措施。 -/
def norm_be0e44880a10_41 : Norm := ⟨"学校", "建立健全教职员工与学生交往行为准则，开展适合学生年龄的性教育，依法对遭受性侵害和性骚扰的学生采取保护措施", .require⟩
theorem cases_be0e44880a10_41 : Cases norm_be0e44880a10_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　学校应当按照有关规定投保校园综合责任保险。 -/
def norm_be0e44880a10_44 : Norm := ⟨"学校", "按照有关规定投保校园综合责任保险", .require⟩
theorem cases_be0e44880a10_44 : Cases norm_be0e44880a10_44 .aligned .opposed := obligation _ _

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
-/
/- 原文节选　第九条　客运出租汽车行业协会应当遵守国家法律法规，加强行业自律，服务会员，维护行业合法权益。 -/
def norm_3d90e3285a65_9 : Norm := ⟨"客运出租汽车行业协会", "遵守国家法律法规，加强行业自律，服务会员，维护行业合法权益", .require⟩
theorem cases_3d90e3285a65_9 : Cases norm_3d90e3285a65_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　客运出租汽车经营者应当依法办理工商登记等相关手续后，方可办理客运出租汽车经营许可证。 -/
def norm_3d90e3285a65_15 : Norm := ⟨"客运出租汽车经营者", "依法办理工商登记等相关手续后，方可办理客运出租汽车经营许可证", .require⟩
theorem cases_3d90e3285a65_15 : Cases norm_3d90e3285a65_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　客运出租汽车管理机构执法人员应当接受行政执法业务培训、考核。 -/
def norm_3d90e3285a65_32 : Norm := ⟨"客运出租汽车管理机构执法人员", "接受行政执法业务培训、考核", .require⟩
theorem cases_3d90e3285a65_32 : Cases norm_3d90e3285a65_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　客运出租汽车管理机构和客运出租汽车经营者应当建立投诉举报和失物招领受理制度，公开投诉举报电话、电子邮箱，及时受理投诉。 -/
def norm_3d90e3285a65_35 : Norm := ⟨"客运出租汽车管理机构和客运出租汽车经营者", "建立投诉举报和失物招领受理制度，公开投诉举报电话、电子邮箱，及时受理投诉", .require⟩
theorem cases_3d90e3285a65_35 : Cases norm_3d90e3285a65_35 .aligned .opposed := obligation _ _

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
-/
/- 原文节选　第五条　市人民政府应当将景区的规划、建设、保护和管理纳入国民经济和社会发展计划，所需经费列入财政预算。 -/
def norm_bf479d4cf2c6_5 : Norm := ⟨"市人民政府", "将景区的规划、建设、保护和管理纳入国民经济和社会发展计划，所需经费列入财政预算", .require⟩
theorem cases_bf479d4cf2c6_5 : Cases norm_bf479d4cf2c6_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当对在景区规划、建设、保护和管理工作中作出突出成绩的单位和个人给予表彰和奖励。 -/
def norm_bf479d4cf2c6_9 : Norm := ⟨"市人民政府", "对在景区规划、建设、保护和管理工作中作出突出成绩的单位和个人给予表彰和奖励", .require⟩
theorem cases_bf479d4cf2c6_9 : Cases norm_bf479d4cf2c6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当组织规划等行政部门编制景区总体规划和详细规划。 -/
def norm_bf479d4cf2c6_11 : Norm := ⟨"市人民政府", "组织规划等行政部门编制景区总体规划和详细规划", .require⟩
theorem cases_bf479d4cf2c6_11 : Cases norm_bf479d4cf2c6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　任何单位和个人不得擅自改变景区总体规划和详细规划。 -/
def norm_bf479d4cf2c6_12 : Norm := ⟨"任何单位和个人", "擅自改变景区总体规划和详细规划", .forbid⟩
theorem cases_bf479d4cf2c6_12 : Cases norm_bf479d4cf2c6_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　市人民政府应当加强景区内道路、通讯、旅游设施等基础设施建设，开发建设与景区自然景观和人文景观相协调的建筑物、构筑物，改善游览条件。 -/
def norm_bf479d4cf2c6_13 : Norm := ⟨"市人民政府", "加强景区内道路、通讯、旅游设施等基础设施建设，开发建设与景区自然景观和人文景观相协调的建筑物、构筑物，改善游览条件", .require⟩
theorem cases_bf479d4cf2c6_13 : Cases norm_bf479d4cf2c6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当组织有关部门制定多福寺、净因寺、窦大夫祠等文物保护单位的具体保护措施，组织有关单位和专家，加强对窦犨、傅山等历史文化名人的研究，丰富景区文化内涵，提升景区品质。 -/
def norm_bf479d4cf2c6_14 : Norm := ⟨"市人民政府", "组织有关部门制定多福寺、净因寺、窦大夫祠等文物保护单位的具体保护措施，组织有关单位和专家，加强对窦犨、傅山等历史文化名人的研究，丰富景区文化内涵，提升景区品质", .require⟩
theorem cases_bf479d4cf2c6_14 : Cases norm_bf479d4cf2c6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当组织有关部门对动物资源、植物资源进行普查登记，并制定、实施相应的专项保护和发展规划。 -/
def norm_bf479d4cf2c6_15 : Norm := ⟨"市人民政府", "组织有关部门对动物资源、植物资源进行普查登记，并制定、实施相应的专项保护和发展规划", .require⟩
theorem cases_bf479d4cf2c6_15 : Cases norm_bf479d4cf2c6_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当按照保护生态兼顾观赏的原则，进行绿化造林。 -/
def norm_bf479d4cf2c6_16 : Norm := ⟨"市人民政府", "按照保护生态兼顾观赏的原则，进行绿化造林", .require⟩
theorem cases_bf479d4cf2c6_16 : Cases norm_bf479d4cf2c6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当制定优惠政策，采取多种形式，鼓励投资者、经营者参加景区建设和经营。 -/
def norm_bf479d4cf2c6_17 : Norm := ⟨"市人民政府", "制定优惠政策，采取多种形式，鼓励投资者、经营者参加景区建设和经营", .require⟩
theorem cases_bf479d4cf2c6_17 : Cases norm_bf479d4cf2c6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当设置景区标志和路标、安全警示等标牌。 -/
def norm_bf479d4cf2c6_21 : Norm := ⟨"市人民政府", "设置景区标志和路标、安全警示等标牌", .require⟩
theorem cases_bf479d4cf2c6_21 : Cases norm_bf479d4cf2c6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当根据景区的规划、建设情况，及时组织申报风景名胜区。 -/
def norm_bf479d4cf2c6_22 : Norm := ⟨"市人民政府", "根据景区的规划、建设情况，及时组织申报风景名胜区", .require⟩
theorem cases_bf479d4cf2c6_22 : Cases norm_bf479d4cf2c6_22 .aligned .opposed := obligation _ _

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
-/
/- 原文节选　第四条　各级人民政府应当把市容和环境卫生事业纳入国民经济和社会发展计划及城市总体规划。 -/
def norm_978e1ca95937_4 : Norm := ⟨"各级人民政府", "把市容和环境卫生事业纳入国民经济和社会发展计划及城市总体规划", .require⟩
theorem cases_978e1ca95937_4 : Cases norm_978e1ca95937_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当加强市容和环境卫生方面的科学研究，推广先进技术，提高城市市容和环境卫生水平。 -/
def norm_978e1ca95937_6 : Norm := ⟨"各级人民政府", "加强市容和环境卫生方面的科学研究，推广先进技术，提高城市市容和环境卫生水平", .require⟩
theorem cases_978e1ca95937_6 : Cases norm_978e1ca95937_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　政府对在市容和环境卫生工作中做出突出贡献的单位和个人应当给予表彰、奖励。 -/
def norm_978e1ca95937_10 : Norm := ⟨"政府对在市容和环境卫生工作中做出突出贡献的单位和个人", "给予表彰、奖励", .require⟩
theorem cases_978e1ca95937_10 : Cases norm_978e1ca95937_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得在建筑物、构筑物、设施及树木上涂写、刻画和张贴小广告等宣传品。 -/
def norm_978e1ca95937_21 : Norm := ⟨"任何单位和个人", "在建筑物、构筑物、设施及树木上涂写、刻画和张贴小广告等宣传品", .forbid⟩
theorem cases_978e1ca95937_21 : Cases norm_978e1ca95937_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　任何单位和个人不得在街道两侧和公共场地堆放物料和搭建建筑物、构筑物及其他设施。 -/
def norm_978e1ca95937_24 : Norm := ⟨"任何单位和个人", "在街道两侧和公共场地堆放物料和搭建建筑物、构筑物及其他设施", .forbid⟩
theorem cases_978e1ca95937_24 : Cases norm_978e1ca95937_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　任何单位和个人不得在城市道路、桥梁及其他公共场所设摊经营、兜售物品，影响市容环境卫生。 -/
def norm_978e1ca95937_26 : Norm := ⟨"任何单位和个人", "在城市道路、桥梁及其他公共场所设摊经营、兜售物品，影响市容环境卫生", .forbid⟩
theorem cases_978e1ca95937_26 : Cases norm_978e1ca95937_26 .opposed .aligned := prohibition _ _

/- 原文节选　第四十五条　产生并自行清运垃圾的单位和个人应当到市容环境卫生主管部门办理城市垃圾准运证，并按照城市垃圾准运证上签注的时间、路线和处置场倾倒垃圾。 -/
def norm_978e1ca95937_45 : Norm := ⟨"产生并自行清运垃圾的单位和个人", "到市容环境卫生主管部门办理城市垃圾准运证，并按照城市垃圾准运证上签注的时间、路线和处置场倾倒垃圾", .require⟩
theorem cases_978e1ca95937_45 : Cases norm_978e1ca95937_45 .aligned .opposed := obligation _ _

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
-/
/- 原文节选　第十四条　规划行政部门应当制定户外广告设施阵地使用权公开出让计划，报同级人民政府批准后，由规划行政部门组织实施。 -/
def norm_ade98f2ce3fb_14 : Norm := ⟨"规划行政部门", "制定户外广告设施阵地使用权公开出让计划，报同级人民政府批准后，由规划行政部门组织实施", .require⟩
theorem cases_ade98f2ce3fb_14 : Cases norm_ade98f2ce3fb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当按照规划设置一定比例的公益性户外广告设施。 -/
def norm_ade98f2ce3fb_18 : Norm := ⟨"市人民政府", "按照规划设置一定比例的公益性户外广告设施", .require⟩
theorem cases_ade98f2ce3fb_18 : Cases norm_ade98f2ce3fb_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　规划行政部门应当对户外广告设施阵地进行检查，发现问题，及时纠正。 -/
def norm_ade98f2ce3fb_28 : Norm := ⟨"规划行政部门", "对户外广告设施阵地进行检查，发现问题，及时纠正", .require⟩
theorem cases_ade98f2ce3fb_28 : Cases norm_ade98f2ce3fb_28 .aligned .opposed := obligation _ _

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
-/
/- 原文节选　第七条　政府工作部门应当按照各自职责做好文明行为促进工作。 -/
def norm_d817394c7037_7 : Norm := ⟨"政府工作部门", "按照各自职责做好文明行为促进工作", .require⟩
theorem cases_d817394c7037_7 : Cases norm_d817394c7037_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当做到爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献。 -/
def norm_d817394c7037_9 : Norm := ⟨"公民", "做到爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献", .require⟩
theorem cases_d817394c7037_9 : Cases norm_d817394c7037_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　政府工作部门应当根据相关法律、法规和本条例规定，完善检查监督、投诉举报、教育指导、奖励惩戒等文明行为促进工作机制，及时发现、制止、纠正和处罚不文明行为。 -/
def norm_d817394c7037_24 : Norm := ⟨"政府工作部门", "根据相关法律、法规和本条例规定，完善检查监督、投诉举报、教育指导、奖励惩戒等文明行为促进工作机制，及时发现、制止、纠正和处罚不文明行为", .require⟩
theorem cases_d817394c7037_24 : Cases norm_d817394c7037_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　交通运输管理部门应当根据公民出行需求、城市承载能力和停放设施资源，科学设定互联网租赁自行车运营总量，引导企业合理投放车辆，防止盲目扩张，干扰城市正常运行，实现有序发展。 -/
def norm_d817394c7037_25 : Norm := ⟨"交通运输管理部门", "根据公民出行需求、城市承载能力和停放设施资源，科学设定互联网租赁自行车运营总量，引导企业合理投放车辆，防止盲目扩张，干扰城市正常运行，实现有序发展", .require⟩
theorem cases_d817394c7037_25 : Cases norm_d817394c7037_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育部门和各类教育机构应当将文明行为纳入教育、教学内容，并结合文明校园创建活动，培育教师、学生的文明习惯和文明风气。 -/
def norm_d817394c7037_26 : Norm := ⟨"教育部门和各类教育机构", "将文明行为纳入教育、教学内容，并结合文明校园创建活动，培育教师、学生的文明习惯和文明风气", .require⟩
theorem cases_d817394c7037_26 : Cases norm_d817394c7037_26 .aligned .opposed := obligation _ _

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
-/
/- 原文节选　第七条　市文物主管部门应当加强对文物保护科学研究工作的管理，组织专家对文物利用的合理性进行科学论证，实施有效保护，充分发挥文物的社会效益。 -/
def norm_b305528cc6c1_7 : Norm := ⟨"市文物主管部门", "加强对文物保护科学研究工作的管理，组织专家对文物利用的合理性进行科学论证，实施有效保护，充分发挥文物的社会效益", .require⟩
theorem cases_b305528cc6c1_7 : Cases norm_b305528cc6c1_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　建设主管部门应当会同规划、文物主管部门编制历史文化名城和历史文化街区、村镇保护规划，并按照国家规定做好申报工作。 -/
def norm_b305528cc6c1_9 : Norm := ⟨"建设主管部门", "会同规划、文物主管部门编制历史文化名城和历史文化街区、村镇保护规划，并按照国家规定做好申报工作", .require⟩
theorem cases_b305528cc6c1_9 : Cases norm_b305528cc6c1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　文物主管部门应当会同规划主管部门对不同级别的文物保护单位，制定文物保护规划，提出具体保护方案，分别划定建设控制地带，按规定报批。 -/
def norm_b305528cc6c1_13 : Norm := ⟨"文物主管部门", "会同规划主管部门对不同级别的文物保护单位，制定文物保护规划，提出具体保护方案，分别划定建设控制地带，按规定报批", .require⟩
theorem cases_b305528cc6c1_13 : Cases norm_b305528cc6c1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市文物主管部门应当组织专家对县（市、区）文物主管部门公布的尚未核定公布为文物保护单位的不可移动文物进行鉴定，经鉴定确认具有较高历史、艺术、科学价值的不可移动文物，由市人民政府公布为文物单位。 -/
def norm_b305528cc6c1_17 : Norm := ⟨"市文物主管部门", "组织专家对县（市、区）文物主管部门公布的尚未核定公布为文物保护单位的不可移动文物进行鉴定，经鉴定确认具有较高历史、艺术、科学价值的不可移动文物，由市人民政府公布为文物单位", .require⟩
theorem cases_b305528cc6c1_17 : Cases norm_b305528cc6c1_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当对本市历史上影响较大的文化遗址设立纪念标志。 -/
def norm_b305528cc6c1_19 : Norm := ⟨"市人民政府", "对本市历史上影响较大的文化遗址设立纪念标志", .require⟩
theorem cases_b305528cc6c1_19 : Cases norm_b305528cc6c1_19 .aligned .opposed := obligation _ _

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
-/
/- 原文节选　第七条　市人民政府应当对在保护和管理晋祠文物工作中做出突出贡献的单位和个人，给予表彰和奖励。 -/
def norm_b1be7eda5f05_7 : Norm := ⟨"市人民政府", "对在保护和管理晋祠文物工作中做出突出贡献的单位和个人，给予表彰和奖励", .require⟩
theorem cases_b1be7eda5f05_7 : Cases norm_b1be7eda5f05_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市文物行政管理部门应当运用先进科学技术，建立严密的防范机制，切实加强防火、防盗，提高保护管理文物的水平。 -/
def norm_b1be7eda5f05_8 : Norm := ⟨"市文物行政管理部门", "运用先进科学技术，建立严密的防范机制，切实加强防火、防盗，提高保护管理文物的水平", .require⟩
theorem cases_b1be7eda5f05_8 : Cases norm_b1be7eda5f05_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市文物行政管理部门应当对圣母殿、鱼沼飞梁、献殿、周柏、唐槐、难老泉、宋塑侍女像等重点文物逐一制定出具体保护措施，给予特殊保护，并建立保护维修档案。 -/
def norm_b1be7eda5f05_9 : Norm := ⟨"市文物行政管理部门", "对圣母殿、鱼沼飞梁、献殿、周柏、唐槐、难老泉、宋塑侍女像等重点文物逐一制定出具体保护措施，给予特殊保护，并建立保护维修档案", .require⟩
theorem cases_b1be7eda5f05_9 : Cases norm_b1be7eda5f05_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市文物行政管理部门应当在晋祠重点保护区和建设控制区设置明显保护标志，作出标志说明，建立记录档案。 -/
def norm_b1be7eda5f05_10 : Norm := ⟨"市文物行政管理部门", "在晋祠重点保护区和建设控制区设置明显保护标志，作出标志说明，建立记录档案", .require⟩
theorem cases_b1be7eda5f05_10 : Cases norm_b1be7eda5f05_10 .aligned .opposed := obligation _ _

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
-/
/- 原文节选　第十九条　晋祠泉域水资源管理机构应当做好泉域水资源的评价和地下水资源动态监测工作。 -/
def norm_5289593fbb88_19 : Norm := ⟨"晋祠泉域水资源管理机构", "做好泉域水资源的评价和地下水资源动态监测工作", .require⟩
theorem cases_5289593fbb88_19 : Cases norm_5289593fbb88_19 .aligned .opposed := obligation _ _

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
-/
/- 原文节选　第四条　市人民政府应当加强对晋阳湖生态保护与修复工作的领导，建立联席会议制度，统筹协调晋阳湖生态保护与修复工作中的重大事项。 -/
def norm_d7d3b02e592c_4 : Norm := ⟨"市人民政府", "加强对晋阳湖生态保护与修复工作的领导，建立联席会议制度，统筹协调晋阳湖生态保护与修复工作中的重大事项", .require⟩
theorem cases_d7d3b02e592c_4 : Cases norm_d7d3b02e592c_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当组织水务、园林、规划和自然资源以及其他有关部门编制晋阳湖生态保护与修复规划，并按照规定程序报批后实施。 -/
def norm_d7d3b02e592c_9 : Norm := ⟨"市人民政府", "组织水务、园林、规划和自然资源以及其他有关部门编制晋阳湖生态保护与修复规划，并按照规定程序报批后实施", .require⟩
theorem cases_d7d3b02e592c_9 : Cases norm_d7d3b02e592c_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府园林部门应当根据本条例确定的晋阳湖保护区范围和界线，设置一、二级保护区界标。 -/
def norm_d7d3b02e592c_22 : Norm := ⟨"市人民政府园林部门", "根据本条例确定的晋阳湖保护区范围和界线，设置一、二级保护区界标", .require⟩
theorem cases_d7d3b02e592c_22 : Cases norm_d7d3b02e592c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府水务部门应当采取措施优化晋阳湖水资源配置，实现多源互补。 -/
def norm_d7d3b02e592c_27 : Norm := ⟨"市人民政府水务部门", "采取措施优化晋阳湖水资源配置，实现多源互补", .require⟩
theorem cases_d7d3b02e592c_27 : Cases norm_d7d3b02e592c_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当组织有关部门对晋阳湖生态保护与修复情况进行监督检查。 -/
def norm_d7d3b02e592c_31 : Norm := ⟨"市人民政府", "组织有关部门对晋阳湖生态保护与修复情况进行监督检查", .require⟩
theorem cases_d7d3b02e592c_31 : Cases norm_d7d3b02e592c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当组织水务、园林、规划和自然资源、生态环境、农业农村、文旅等部门，按照国家统一规划布局、统一标准方法、统一信息发布的要求，建立晋阳湖保护与修复监测体系和信息共享平台，实施数据共享。 -/
def norm_d7d3b02e592c_33 : Norm := ⟨"市人民政府", "组织水务、园林、规划和自然资源、生态环境、农业农村、文旅等部门，按照国家统一规划布局、统一标准方法、统一信息发布的要求，建立晋阳湖保护与修复监测体系和信息共享平台，实施数据共享", .require⟩
theorem cases_d7d3b02e592c_33 : Cases norm_d7d3b02e592c_33 .aligned .opposed := obligation _ _

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
-/
/- 原文节选　第四条　市人民政府应当加强对机动车和非道路移动机械排气污染防治工作的领导，研究解决机动车和非道路移动机械排气污染防治工作中的重大问题。 -/
def norm_6ba9e0822b7a_4 : Norm := ⟨"市人民政府", "加强对机动车和非道路移动机械排气污染防治工作的领导，研究解决机动车和非道路移动机械排气污染防治工作中的重大问题", .require⟩
theorem cases_6ba9e0822b7a_4 : Cases norm_6ba9e0822b7a_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市生态环境主管部门应当会同有关部门制定机动车和非道路移动机械排气污染防治计划，报市人民政府批准后组织实施。 -/
def norm_6ba9e0822b7a_9 : Norm := ⟨"市生态环境主管部门", "会同有关部门制定机动车和非道路移动机械排气污染防治计划，报市人民政府批准后组织实施", .require⟩
theorem cases_6ba9e0822b7a_9 : Cases norm_6ba9e0822b7a_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当组织市生态环境、公安、交通运输、市场监督管理、商务等部门建立机动车和非道路移动机械排气污染防治信息共享机制。 -/
def norm_6ba9e0822b7a_29 : Norm := ⟨"市人民政府", "组织市生态环境、公安、交通运输、市场监督管理、商务等部门建立机动车和非道路移动机械排气污染防治信息共享机制", .require⟩
theorem cases_6ba9e0822b7a_29 : Cases norm_6ba9e0822b7a_29 .aligned .opposed := obligation _ _

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
-/
/- 原文节选　第四十七条　任何单位和个人不得擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施。 -/
def norm_5adcd3d18e69_47 : Norm := ⟨"任何单位和个人", "擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施", .forbid⟩
theorem cases_5adcd3d18e69_47 : Cases norm_5adcd3d18e69_47 .opposed .aligned := prohibition _ _

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
-/
/- 原文节选　第二十三条　殡葬管理机构和服务单位应当加强管理，完善服务措施，开展文明服务。 -/
def norm_da2ff37411b1_23 : Norm := ⟨"殡葬管理机构和服务单位", "加强管理，完善服务措施，开展文明服务", .require⟩
theorem cases_da2ff37411b1_23 : Cases norm_da2ff37411b1_23 .aligned .opposed := obligation _ _

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
-/
/- 原文节选　第三十一条　法律援助机构应当按照相关规定向法律援助人员支付办案补贴。 -/
def norm_7b021c09fea8_31 : Norm := ⟨"法律援助机构", "按照相关规定向法律援助人员支付办案补贴", .require⟩
theorem cases_7b021c09fea8_31 : Cases norm_7b021c09fea8_31 .aligned .opposed := obligation _ _

end LocalLaw.Duty
