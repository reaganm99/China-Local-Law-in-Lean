import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
-/
/- 原文节选　第十一条　市政务服务数据管理部门应当推动数字政府建设，加强省政务大数据中心湛江分节点管理和运营工作，建立公共数据资源共享机制，推进各地、各部门、各层级政务服务平台业务流程、服务资源、数据信息的整合集成，实现联动协同。 -/
def norm_5f37970b3d5d_11 : Norm := ⟨"市政务服务数据管理部门", "推动数字政府建设，加强省政务大数据中心湛江分节点管理和运营工作，建立公共数据资源共享机制，推进各地、各部门、各层级政务服务平台业务流程、服务资源、数据信息的整合集成，实现联动协同", .require⟩
theorem cases_5f37970b3d5d_11 : Cases norm_5f37970b3d5d_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公共资源交易管理部门应当完善公共资源交易平台体系，依法公开公共资源交易的目录、程序、结果、监管和信用等信息。 -/
def norm_5f37970b3d5d_26 : Norm := ⟨"公共资源交易管理部门", "完善公共资源交易平台体系，依法公开公共资源交易的目录、程序、结果、监管和信用等信息", .require⟩
theorem cases_5f37970b3d5d_26 : Cases norm_5f37970b3d5d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　人力资源社会保障部门应当支持市场主体采用灵活用工机制，引导有需求的企业开展共享用工合作，健全劳动人事争议联合调解工作机制，推进市场主体内部集体协商制度建设。 -/
def norm_5f37970b3d5d_28 : Norm := ⟨"人力资源社会保障部门", "支持市场主体采用灵活用工机制，引导有需求的企业开展共享用工合作，健全劳动人事争议联合调解工作机制，推进市场主体内部集体协商制度建设", .require⟩
theorem cases_5f37970b3d5d_28 : Cases norm_5f37970b3d5d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　投资促进部门应当强化全球招商推介，加强投资促进服务，建立健全招商引资统筹协调、考核激励、跟踪服务机制，建立招商项目落地保障和承诺办结责任制，对重大招商项目提供绿色通道服务。 -/
def norm_5f37970b3d5d_32 : Norm := ⟨"投资促进部门", "强化全球招商推介，加强投资促进服务，建立健全招商引资统筹协调、考核激励、跟踪服务机制，建立招商项目落地保障和承诺办结责任制，对重大招商项目提供绿色通道服务", .require⟩
theorem cases_5f37970b3d5d_32 : Cases norm_5f37970b3d5d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当建立健全风险防控补偿机制，加强资金支持，促进政府性融资担保机构发展，加强政银担合作，为企业融资提供增信服务，提高企业融资获得率。 -/
def norm_5f37970b3d5d_39 : Norm := ⟨"市人民政府", "建立健全风险防控补偿机制，加强资金支持，促进政府性融资担保机构发展，加强政银担合作，为企业融资提供增信服务，提高企业融资获得率", .require⟩
theorem cases_5f37970b3d5d_39 : Cases norm_5f37970b3d5d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　商务主管部门及有关主管部门应当协调海关、海事、边防检查等单位持续推进通关模式、口岸收费等制度改革，深化主动披露制度和容缺机制，推行电子单证、线上受理等便利化口岸通关措施，实现港口作业单证无纸化、全程一站式服务。 -/
def norm_5f37970b3d5d_41 : Norm := ⟨"商务主管部门及有关主管部门", "协调海关、海事、边防检查等单位持续推进通关模式、口岸收费等制度改革，深化主动披露制度和容缺机制，推行电子单证、线上受理等便利化口岸通关措施，实现港口作业单证无纸化、全程一站式服务", .require⟩
theorem cases_5f37970b3d5d_41 : Cases norm_5f37970b3d5d_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府有关主管部门应当坚持处罚与教育相结合、教育与强制相结合。 -/
def norm_5f37970b3d5d_46 : Norm := ⟨"市人民政府有关主管部门", "坚持处罚与教育相结合、教育与强制相结合", .require⟩
theorem cases_5f37970b3d5d_46 : Cases norm_5f37970b3d5d_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　政府及其有关部门应当整合律师、公证、司法鉴定、仲裁、调解、法律援助等公共法律服务资源，在劳动争议、知识产权、环境保护、金融、商事等领域创新公共法律服务内容、形式和供给模式，推动信息技术在公共法律服务领域的应用，建立全面覆盖的法律服务网。 -/
def norm_5f37970b3d5d_50 : Norm := ⟨"政府及其有关部门", "整合律师、公证、司法鉴定、仲裁、调解、法律援助等公共法律服务资源，在劳动争议、知识产权、环境保护、金融、商事等领域创新公共法律服务内容、形式和供给模式，推动信息技术在公共法律服务领域的应用，建立全面覆盖的法律服务网", .require⟩
theorem cases_5f37970b3d5d_50 : Cases norm_5f37970b3d5d_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　有关主管部门应当通过多元途径，宣传优化营商环境的法律法规、规章政策，深化行业依法治理，推进企业法治文化示范创建，支持和引导企业依法合规治企、自我约束管理。 -/
def norm_5f37970b3d5d_56 : Norm := ⟨"有关主管部门", "通过多元途径，宣传优化营商环境的法律法规、规章政策，深化行业依法治理，推进企业法治文化示范创建，支持和引导企业依法合规治企、自我约束管理", .require⟩
theorem cases_5f37970b3d5d_56 : Cases norm_5f37970b3d5d_56 .aligned .opposed := obligation _ _

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
-/
/- 原文节选　第六条　公园相关行业协会应当建立健全行业自律制度，加强行业培训和交流，协助园林行政主管部门开展行业监督管理。 -/
def norm_ef5102b19337_6 : Norm := ⟨"公园相关行业协会", "建立健全行业自律制度，加强行业培训和交流，协助园林行政主管部门开展行业监督管理", .require⟩
theorem cases_ef5102b19337_6 : Cases norm_ef5102b19337_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　园林行政主管部门应当会同城乡规划、自然资源等行政主管部门编制公园建设与保护专项规划，报本级人民政府批准后实施。 -/
def norm_ef5102b19337_8 : Norm := ⟨"园林行政主管部门", "会同城乡规划、自然资源等行政主管部门编制公园建设与保护专项规划，报本级人民政府批准后实施", .require⟩
theorem cases_ef5102b19337_8 : Cases norm_ef5102b19337_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　任何单位和个人不得擅自改变公园用地的公益性质和使用属性。 -/
def norm_ef5102b19337_9 : Norm := ⟨"任何单位和个人", "擅自改变公园用地的公益性质和使用属性", .forbid⟩
theorem cases_ef5102b19337_9 : Cases norm_ef5102b19337_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　任何单位和个人不得擅自占用公园绿地，因建设或者其他特殊需要临时占用公园绿地，须经园林行政主管部门同意，并按照有关规定办理临时用地手续。 -/
def norm_ef5102b19337_14 : Norm := ⟨"任何单位和个人", "擅自占用公园绿地，因建设或者其他特殊需要临时占用公园绿地，须经园林行政主管部门同意，并按照有关规定办理临时用地手续", .forbid⟩
theorem cases_ef5102b19337_14 : Cases norm_ef5102b19337_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　公园管理机构应当依法向不动产登记机构申请办理公园的不动产登记。 -/
def norm_ef5102b19337_16 : Norm := ⟨"公园管理机构", "依法向不动产登记机构申请办理公园的不动产登记", .require⟩
theorem cases_ef5102b19337_16 : Cases norm_ef5102b19337_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公园管理机构应当制定应急预案，并定期组织演练。 -/
def norm_ef5102b19337_19 : Norm := ⟨"公园管理机构", "制定应急预案，并定期组织演练", .require⟩
theorem cases_ef5102b19337_19 : Cases norm_ef5102b19337_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公园管理机构应当保护园内水域生态环境，保持公园景观水体清洁，配合相关职能部门对具有防洪排涝功能的湖泊或者景观水体进行防汛调度和污水处理。 -/
def norm_ef5102b19337_21 : Norm := ⟨"公园管理机构", "保护园内水域生态环境，保持公园景观水体清洁，配合相关职能部门对具有防洪排涝功能的湖泊或者景观水体进行防汛调度和污水处理", .require⟩
theorem cases_ef5102b19337_21 : Cases norm_ef5102b19337_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自迁移、砍伐和破坏公园内的树木。 -/
def norm_ef5102b19337_24 : Norm := ⟨"任何单位和个人", "擅自迁移、砍伐和破坏公园内的树木", .forbid⟩
theorem cases_ef5102b19337_24 : Cases norm_ef5102b19337_24 .opposed .aligned := prohibition _ _

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
-/
/- 原文节选　第十九条　市人民代表大会常务委员会法制工作机构应当研究人民代表大会代表的意见，对立法规划草案和立法计划草案进行修改。 -/
def norm_8f14e4ea4198_19 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "研究人民代表大会代表的意见，对立法规划草案和立法计划草案进行修改", .require⟩
theorem cases_8f14e4ea4198_19 : Cases norm_8f14e4ea4198_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　有关部门和单位应当根据立法计划的安排，按照起草工作要求，做好有关地方性法规草案的起草工作，按时提出地方性法规草案。 -/
def norm_8f14e4ea4198_25 : Norm := ⟨"有关部门和单位", "根据立法计划的安排，按照起草工作要求，做好有关地方性法规草案的起草工作，按时提出地方性法规草案", .require⟩
theorem cases_8f14e4ea4198_25 : Cases norm_8f14e4ea4198_25 .aligned .opposed := obligation _ _

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
-/
/- 原文节选　第九条　自然资源主管部门应当开展建筑物、构筑物的现状普查调查，加强历史建筑的申报工作。 -/
def norm_80df0ed8ef3c_9 : Norm := ⟨"自然资源主管部门", "开展建筑物、构筑物的现状普查调查，加强历史建筑的申报工作", .require⟩
theorem cases_80df0ed8ef3c_9 : Cases norm_80df0ed8ef3c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　自然资源主管部门应当建立历史建筑档案，并纳入历史文化保护信息管理和查询系统。 -/
def norm_80df0ed8ef3c_15 : Norm := ⟨"自然资源主管部门", "建立历史建筑档案，并纳入历史文化保护信息管理和查询系统", .require⟩
theorem cases_80df0ed8ef3c_15 : Cases norm_80df0ed8ef3c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得损坏或者擅自迁移、拆除历史建筑。 -/
def norm_80df0ed8ef3c_19 : Norm := ⟨"任何单位和个人", "损坏或者擅自迁移、拆除历史建筑", .forbid⟩
theorem cases_80df0ed8ef3c_19 : Cases norm_80df0ed8ef3c_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　自然资源主管部门应当根据历史建筑保护责任人的需要，及时提供保护、维护修缮等方面的信息和技术指导。 -/
def norm_80df0ed8ef3c_25 : Norm := ⟨"自然资源主管部门", "根据历史建筑保护责任人的需要，及时提供保护、维护修缮等方面的信息和技术指导", .require⟩
theorem cases_80df0ed8ef3c_25 : Cases norm_80df0ed8ef3c_25 .aligned .opposed := obligation _ _

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
-/
/- 原文节选　第九条　环境卫生协会应当协助政府主管部门规范我市市容和环境卫生管理，加强行业自律，建立健全行规行约，提高行业服务质量。 -/
def norm_da9342de2aa1_9 : Norm := ⟨"环境卫生协会", "协助政府主管部门规范我市市容和环境卫生管理，加强行业自律，建立健全行规行约，提高行业服务质量", .require⟩
theorem cases_da9342de2aa1_9 : Cases norm_da9342de2aa1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市容环境卫生主管部门应当建立和完善市容和环境卫生责任区的监督检查制度，对责任区的市容和环境卫生进行巡查和监管。 -/
def norm_da9342de2aa1_14 : Norm := ⟨"市容环境卫生主管部门", "建立和完善市容和环境卫生责任区的监督检查制度，对责任区的市容和环境卫生进行巡查和监管", .require⟩
theorem cases_da9342de2aa1_14 : Cases norm_da9342de2aa1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市容环境卫生主管部门应当会同有关部门制定垃圾清扫、收集、运输和处置应急预案，建立垃圾应急处理系统，确保在台风、洪涝等自然灾害或者其他紧急情况下，市容环境卫生工作顺利进行。 -/
def norm_da9342de2aa1_15 : Norm := ⟨"市容环境卫生主管部门", "会同有关部门制定垃圾清扫、收集、运输和处置应急预案，建立垃圾应急处理系统，确保在台风、洪涝等自然灾害或者其他紧急情况下，市容环境卫生工作顺利进行", .require⟩
theorem cases_da9342de2aa1_15 : Cases norm_da9342de2aa1_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市绿地养护管理单位应当保持城市绿地的整洁、美观，并及时组织人员清除绿地内的垃圾杂物。 -/
def norm_da9342de2aa1_22 : Norm := ⟨"城市绿地养护管理单位", "保持城市绿地的整洁、美观，并及时组织人员清除绿地内的垃圾杂物", .require⟩
theorem cases_da9342de2aa1_22 : Cases norm_da9342de2aa1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得擅自占用城市道路、人行天桥、人行地下通道以及其他公共场所摆摊设点、堆放物料、搭建建（构）筑物或者其他设施。 -/
def norm_da9342de2aa1_28 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、人行天桥、人行地下通道以及其他公共场所摆摊设点、堆放物料、搭建建（构）筑物或者其他设施", .forbid⟩
theorem cases_da9342de2aa1_28 : Cases norm_da9342de2aa1_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　市容环境卫生主管部门应当会同自然资源、住房城乡建设等主管部门，根据国土空间规划要求，编制城市环境卫生设施专项规划，经市人民政府批准后公布实施。 -/
def norm_da9342de2aa1_31 : Norm := ⟨"市容环境卫生主管部门", "会同自然资源、住房城乡建设等主管部门，根据国土空间规划要求，编制城市环境卫生设施专项规划，经市人民政府批准后公布实施", .require⟩
theorem cases_da9342de2aa1_31 : Cases norm_da9342de2aa1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市容环境卫生主管部门应当在城市道路、广场等公共场所按照国家有关规定设置公共厕所、封闭式垃圾容器等环境卫生设施。 -/
def norm_da9342de2aa1_32 : Norm := ⟨"市容环境卫生主管部门", "在城市道路、广场等公共场所按照国家有关规定设置公共厕所、封闭式垃圾容器等环境卫生设施", .require⟩
theorem cases_da9342de2aa1_32 : Cases norm_da9342de2aa1_32 .aligned .opposed := obligation _ _

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
-/
/- 原文节选　第十二条　人民政府及有关部门应当加强文明行为宣传教育，普及文明行为规范，引导全社会提高文明行为意识。 -/
def norm_ac42e859a8df_12 : Norm := ⟨"人民政府及有关部门", "加强文明行为宣传教育，普及文明行为规范，引导全社会提高文明行为意识", .require⟩
theorem cases_ac42e859a8df_12 : Cases norm_ac42e859a8df_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　任何单位和个人应当支持和积极参与文明行为促进工作，有权对不文明行为进行劝阻、投诉和举报。 -/
def norm_ac42e859a8df_17 : Norm := ⟨"任何单位和个人", "支持和积极参与文明行为促进工作，有权对不文明行为进行劝阻、投诉和举报", .require⟩
theorem cases_ac42e859a8df_17 : Cases norm_ac42e859a8df_17 .aligned .opposed := obligation _ _

/- 《湛江市湖光岩景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdb87a38f30b0
-/
/- 原文节选　第四条　市人民政府应当将湖光岩景区的保护管理纳入国民经济与社会发展规划，保护管理经费纳入财政预算。 -/
def norm_d16a7ba4c34c_4 : Norm := ⟨"市人民政府", "将湖光岩景区的保护管理纳入国民经济与社会发展规划，保护管理经费纳入财政预算", .require⟩
theorem cases_d16a7ba4c34c_4 : Cases norm_d16a7ba4c34c_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　景区管理机构应当按照湖光岩景区总体规划确定的湖光岩景区范围的坐标设立界碑、界桩，并在景区内设置风景名胜区标志和路标、安全警示等标牌。 -/
def norm_d16a7ba4c34c_9 : Norm := ⟨"景区管理机构", "按照湖光岩景区总体规划确定的湖光岩景区范围的坐标设立界碑、界桩，并在景区内设置风景名胜区标志和路标、安全警示等标牌", .require⟩
theorem cases_d16a7ba4c34c_9 : Cases norm_d16a7ba4c34c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　景区管理机构应当对湖光岩景区内的重要景观进行调查、鉴定，制定相应的保护措施，建立健全风景名胜资源保护的各项管理制度。 -/
def norm_d16a7ba4c34c_10 : Norm := ⟨"景区管理机构", "对湖光岩景区内的重要景观进行调查、鉴定，制定相应的保护措施，建立健全风景名胜资源保护的各项管理制度", .require⟩
theorem cases_d16a7ba4c34c_10 : Cases norm_d16a7ba4c34c_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　景区管理机构应当加强地质遗迹保护，建设地质遗迹保护设施，在重要地质遗迹点设置标志牌、宣传牌。 -/
def norm_d16a7ba4c34c_21 : Norm := ⟨"景区管理机构", "加强地质遗迹保护，建设地质遗迹保护设施，在重要地质遗迹点设置标志牌、宣传牌", .require⟩
theorem cases_d16a7ba4c34c_21 : Cases norm_d16a7ba4c34c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　景区管理机构应当编制湖光岩景区植物景观保育专项规划，规范挂名植树活动，维护原生种群及区系，保护古树名木和树龄在五十年以上的树木，培育地带性树种和特有植物群落，提高植被覆盖率。 -/
def norm_d16a7ba4c34c_22 : Norm := ⟨"景区管理机构", "编制湖光岩景区植物景观保育专项规划，规范挂名植树活动，维护原生种群及区系，保护古树名木和树龄在五十年以上的树木，培育地带性树种和特有植物群落，提高植被覆盖率", .require⟩
theorem cases_d16a7ba4c34c_22 : Cases norm_d16a7ba4c34c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　景区管理机构应当加强对具有历史、艺术、科学价值的建筑、石刻、墓葬、雕刻、题碑、塑像等文物古迹和景物景观的管理和维护。 -/
def norm_d16a7ba4c34c_23 : Norm := ⟨"景区管理机构", "加强对具有历史、艺术、科学价值的建筑、石刻、墓葬、雕刻、题碑、塑像等文物古迹和景物景观的管理和维护", .require⟩
theorem cases_d16a7ba4c34c_23 : Cases norm_d16a7ba4c34c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当建设湖光岩景区、景区外围保护地带自来水供水管网、污水处理设施及配套管网。 -/
def norm_d16a7ba4c34c_25 : Norm := ⟨"市人民政府", "建设湖光岩景区、景区外围保护地带自来水供水管网、污水处理设施及配套管网", .require⟩
theorem cases_d16a7ba4c34c_25 : Cases norm_d16a7ba4c34c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　景区管理机构应当根据湖光岩景区总体规划，合理利用风景名胜资源，改善交通、服务设施和游览条件。 -/
def norm_d16a7ba4c34c_28 : Norm := ⟨"景区管理机构", "根据湖光岩景区总体规划，合理利用风景名胜资源，改善交通、服务设施和游览条件", .require⟩
theorem cases_d16a7ba4c34c_28 : Cases norm_d16a7ba4c34c_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　景区管理机构应当建立健全安全保障制度，加强安全管理，保障游览安全，保持良好的公共秩序。 -/
def norm_d16a7ba4c34c_30 : Norm := ⟨"景区管理机构", "建立健全安全保障制度，加强安全管理，保障游览安全，保持良好的公共秩序", .require⟩
theorem cases_d16a7ba4c34c_30 : Cases norm_d16a7ba4c34c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　景区管理机构应当根据湖光岩景区的环境容量核定最大承载量，制定旅游旺季疏导游客的具体方案，适时对外公布游客接待情况，避免超量接待游客。 -/
def norm_d16a7ba4c34c_31 : Norm := ⟨"景区管理机构", "根据湖光岩景区的环境容量核定最大承载量，制定旅游旺季疏导游客的具体方案，适时对外公布游客接待情况，避免超量接待游客", .require⟩
theorem cases_d16a7ba4c34c_31 : Cases norm_d16a7ba4c34c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　景区管理机构应当依照湖光岩景区总体规划严格控制在湖光岩景区内从事经营活动的单位和个人的数量，监督其依法经营。 -/
def norm_d16a7ba4c34c_32 : Norm := ⟨"景区管理机构", "依照湖光岩景区总体规划严格控制在湖光岩景区内从事经营活动的单位和个人的数量，监督其依法经营", .require⟩
theorem cases_d16a7ba4c34c_32 : Cases norm_d16a7ba4c34c_32 .aligned .opposed := obligation _ _

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
-/
/- 原文节选　第二十九条　建设单位应当将物业服务用房、物业共用部位、共用设施设备管理权移交物业服务人，并签订书面交接记录。 -/
def norm_fe565ba2ea69_29 : Norm := ⟨"建设单位", "将物业服务用房、物业共用部位、共用设施设备管理权移交物业服务人，并签订书面交接记录", .require⟩
theorem cases_fe565ba2ea69_29 : Cases norm_fe565ba2ea69_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　建设单位应当依法承担物业的保修责任，建立健全质量保修期内物业售后维修服务体系，在物业管理区域内公示维保单位的名称、维保联系人和维保电话，处理建设遗留问题和接受业主报修。 -/
def norm_fe565ba2ea69_36 : Norm := ⟨"建设单位", "依法承担物业的保修责任，建立健全质量保修期内物业售后维修服务体系，在物业管理区域内公示维保单位的名称、维保联系人和维保电话，处理建设遗留问题和接受业主报修", .require⟩
theorem cases_fe565ba2ea69_36 : Cases norm_fe565ba2ea69_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府住房城乡建设主管部门应当建设物业管理信息平台，实现电子投票、信息查询、服务质量评价、信用监管、投诉举报等功能。 -/
def norm_fe565ba2ea69_41 : Norm := ⟨"市人民政府住房城乡建设主管部门", "建设物业管理信息平台，实现电子投票、信息查询、服务质量评价、信用监管、投诉举报等功能", .require⟩
theorem cases_fe565ba2ea69_41 : Cases norm_fe565ba2ea69_41 .aligned .opposed := obligation _ _

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
-/
/- 原文节选　第十一条　市城市管理和综合执法部门应当根据国家、省和本条例有关规定，制定、调整、公布生活垃圾分类指引。 -/
def norm_2c29fa8beeac_11 : Norm := ⟨"市城市管理和综合执法部门", "根据国家、省和本条例有关规定，制定、调整、公布生活垃圾分类指引", .require⟩
theorem cases_2c29fa8beeac_11 : Cases norm_2c29fa8beeac_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　任何单位和个人应当在指定的地点按照可回收物、有害垃圾、厨余垃圾、其他垃圾的分类，将生活垃圾分别投入相应标识的收集容器。 -/
def norm_2c29fa8beeac_12 : Norm := ⟨"任何单位和个人", "在指定的地点按照可回收物、有害垃圾、厨余垃圾、其他垃圾的分类，将生活垃圾分别投入相应标识的收集容器", .require⟩
theorem cases_2c29fa8beeac_12 : Cases norm_2c29fa8beeac_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　物业服务企业应当开展生活垃圾分类知识宣传，引导居民分类投放，指导、督促保洁人员做好生活垃圾分类工作。 -/
def norm_2c29fa8beeac_29 : Norm := ⟨"物业服务企业", "开展生活垃圾分类知识宣传，引导居民分类投放，指导、督促保洁人员做好生活垃圾分类工作", .require⟩
theorem cases_2c29fa8beeac_29 : Cases norm_2c29fa8beeac_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　环境卫生行业协会应当加强行业自律，开展企业信用评价、行业技术指导和技术培训，参与推进生活垃圾管理工作。 -/
def norm_2c29fa8beeac_30 : Norm := ⟨"环境卫生行业协会", "加强行业自律，开展企业信用评价、行业技术指导和技术培训，参与推进生活垃圾管理工作", .require⟩
theorem cases_2c29fa8beeac_30 : Cases norm_2c29fa8beeac_30 .aligned .opposed := obligation _ _

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
-/
/- 原文节选　第五条　电动自行车行业协会应当建立健全行业自律制度，开展对电动自行车销售的指导、服务以及安全知识方面的宣传等工作，引导行业健康发展，协助人民政府有关部门做好电动自行车的管理工作。 -/
def norm_78d00f07eaef_5 : Norm := ⟨"电动自行车行业协会", "建立健全行业自律制度，开展对电动自行车销售的指导、服务以及安全知识方面的宣传等工作，引导行业健康发展，协助人民政府有关部门做好电动自行车的管理工作", .require⟩
theorem cases_78d00f07eaef_5 : Cases norm_78d00f07eaef_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公安机关交通管理部门应当运用大数据、人工智能等现代信息技术手段，提高电动自行车的信息化管理水平。 -/
def norm_78d00f07eaef_8 : Norm := ⟨"公安机关交通管理部门", "运用大数据、人工智能等现代信息技术手段，提高电动自行车的信息化管理水平", .require⟩
theorem cases_78d00f07eaef_8 : Cases norm_78d00f07eaef_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公安机关交通管理部门应当通过合理设置牌证办理点、提供互联网线上办理渠道、推行带牌销售等方式，方便群众办理牌证。 -/
def norm_78d00f07eaef_11 : Norm := ⟨"公安机关交通管理部门", "通过合理设置牌证办理点、提供互联网线上办理渠道、推行带牌销售等方式，方便群众办理牌证", .require⟩
theorem cases_78d00f07eaef_11 : Cases norm_78d00f07eaef_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　消防救援机构应当对机关、企业事业单位、社会团体等单位的电动自行车消防安全管理工作依法进行监督检查。 -/
def norm_78d00f07eaef_24 : Norm := ⟨"消防救援机构", "对机关、企业事业单位、社会团体等单位的电动自行车消防安全管理工作依法进行监督检查", .require⟩
theorem cases_78d00f07eaef_24 : Cases norm_78d00f07eaef_24 .aligned .opposed := obligation _ _

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
-/
/- 原文节选　第六条　市人民政府应当组织编制市红树林湿地保护专项规划，采取有效措施保护红树林湿地。 -/
def norm_40ff8699c5b7_6 : Norm := ⟨"市人民政府", "组织编制市红树林湿地保护专项规划，采取有效措施保护红树林湿地", .require⟩
theorem cases_40ff8699c5b7_6 : Cases norm_40ff8699c5b7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　自然资源部门应当加强有害生物防治，控制红树林外来树种，保护乡土树种。 -/
def norm_40ff8699c5b7_11 : Norm := ⟨"自然资源部门", "加强有害生物防治，控制红树林外来树种，保护乡土树种", .require⟩
theorem cases_40ff8699c5b7_11 : Cases norm_40ff8699c5b7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　自然资源部门应当对本行政区域内的红树林湿地资源进行监测，建立红树林湿地资源数据档案，并定期向社会公布红树林湿地资源状况。 -/
def norm_40ff8699c5b7_15 : Norm := ⟨"自然资源部门", "对本行政区域内的红树林湿地资源进行监测，建立红树林湿地资源数据档案，并定期向社会公布红树林湿地资源状况", .require⟩
theorem cases_40ff8699c5b7_15 : Cases norm_40ff8699c5b7_15 .aligned .opposed := obligation _ _

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
-/
/- 原文节选　第三条　市人民政府应当将鹤地水库饮用水水源保护工作纳入国民经济和社会发展规划，制定保护中长期规划和年度计划，将保护经费纳入本级财政预算，建立联防联治制度、保护目标责任制度和考核评价制度。 -/
def norm_ee0619a55864_3 : Norm := ⟨"市人民政府", "将鹤地水库饮用水水源保护工作纳入国民经济和社会发展规划，制定保护中长期规划和年度计划，将保护经费纳入本级财政预算，建立联防联治制度、保护目标责任制度和考核评价制度", .require⟩
theorem cases_ee0619a55864_3 : Cases norm_ee0619a55864_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当与玉林市人民政府、茂名市人民政府协商建立九洲江–鹤地水库流域水质保护协作机制，依法开展环境监测、预警、执法、应急、纠纷解决等合作。 -/
def norm_ee0619a55864_6 : Norm := ⟨"市人民政府", "与玉林市人民政府、茂名市人民政府协商建立九洲江–鹤地水库流域水质保护协作机制，依法开展环境监测、预警、执法、应急、纠纷解决等合作", .require⟩
theorem cases_ee0619a55864_6 : Cases norm_ee0619a55864_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当在鹤地水库饮用水水源一级保护区、二级保护区、准保护区的边界设立明确的地理界标和明显的警示标志，在一级保护区周边人类活动频繁的区域设置隔离防护设施，在取水口周围安装监控设备。 -/
def norm_ee0619a55864_11 : Norm := ⟨"市人民政府", "在鹤地水库饮用水水源一级保护区、二级保护区、准保护区的边界设立明确的地理界标和明显的警示标志，在一级保护区周边人类活动频繁的区域设置隔离防护设施，在取水口周围安装监控设备", .require⟩
theorem cases_ee0619a55864_11 : Cases norm_ee0619a55864_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立鹤地水库饮用水水源保护区生态保护补偿资金，制定生态保护补偿资金的筹集、管理和使用办法。 -/
def norm_ee0619a55864_17 : Norm := ⟨"市人民政府", "建立鹤地水库饮用水水源保护区生态保护补偿资金，制定生态保护补偿资金的筹集、管理和使用办法", .require⟩
theorem cases_ee0619a55864_17 : Cases norm_ee0619a55864_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　廉江市人民政府应当将石角镇、河唇镇、红湖农场生活垃圾的收集、转运、处置纳入本市生活垃圾处理工作统一管理。 -/
def norm_ee0619a55864_24 : Norm := ⟨"廉江市人民政府", "将石角镇、河唇镇、红湖农场生活垃圾的收集、转运、处置纳入本市生活垃圾处理工作统一管理", .require⟩
theorem cases_ee0619a55864_24 : Cases norm_ee0619a55864_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市生态环境主管部门应当科学布局水质监测点，建立监测预警系统，对水库、入库河流口水质状况进行动态监测。 -/
def norm_ee0619a55864_26 : Norm := ⟨"市生态环境主管部门", "科学布局水质监测点，建立监测预警系统，对水库、入库河流口水质状况进行动态监测", .require⟩
theorem cases_ee0619a55864_26 : Cases norm_ee0619a55864_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当组织编制鹤地水库饮用水水源污染事故应急预案。 -/
def norm_ee0619a55864_29 : Norm := ⟨"市人民政府", "组织编制鹤地水库饮用水水源污染事故应急预案", .require⟩
theorem cases_ee0619a55864_29 : Cases norm_ee0619a55864_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　鹤地水库管理机构应当建立水库保护监督管理网络平台，设立公开举报电话、信箱和电子邮箱等。 -/
def norm_ee0619a55864_30 : Norm := ⟨"鹤地水库管理机构", "建立水库保护监督管理网络平台，设立公开举报电话、信箱和电子邮箱等", .require⟩
theorem cases_ee0619a55864_30 : Cases norm_ee0619a55864_30 .aligned .opposed := obligation _ _

end LocalLaw.Duty
