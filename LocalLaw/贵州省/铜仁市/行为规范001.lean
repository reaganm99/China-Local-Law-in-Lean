import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
-/
/- 原文节选　第四条　市人民政府应当加强铜仁古城保护工作的组织领导，负责古城保护利用、监督管理、规划管控等工作，完善体制机制和政策保障。 -/
def norm_4e55d11009e5_4 : Norm := ⟨"市人民政府", "加强铜仁古城保护工作的组织领导，负责古城保护利用、监督管理、规划管控等工作，完善体制机制和政策保障", .require⟩
theorem cases_4e55d11009e5_4 : Cases norm_4e55d11009e5_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当建立铜仁古城保护专家咨询制度，设立由文物、文史、规划、设计、古建、消防、园林等方面专业人才组成的咨询专家库。 -/
def norm_4e55d11009e5_6 : Norm := ⟨"市人民政府", "建立铜仁古城保护专家咨询制度，设立由文物、文史、规划、设计、古建、消防、园林等方面专业人才组成的咨询专家库", .require⟩
theorem cases_4e55d11009e5_6 : Cases norm_4e55d11009e5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　古城保护机构应当对列入保护名录的保护对象建立档案、电子数据库，进行动态监管。 -/
def norm_4e55d11009e5_12 : Norm := ⟨"古城保护机构", "对列入保护名录的保护对象建立档案、电子数据库，进行动态监管", .require⟩
theorem cases_4e55d11009e5_12 : Cases norm_4e55d11009e5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　古城保护机构应当对保护对象分类设置含有数字信息的标志牌，标明保护对象的名称、年代、保护范围、保护责任单位、重点历史信息等内容。 -/
def norm_4e55d11009e5_13 : Norm := ⟨"古城保护机构", "对保护对象分类设置含有数字信息的标志牌，标明保护对象的名称、年代、保护范围、保护责任单位、重点历史信息等内容", .require⟩
theorem cases_4e55d11009e5_13 : Cases norm_4e55d11009e5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　古城保护机构应当与文物保护单位的所有权人、使用人或者管理人签订文物安全责任书，明确保护和管理责任，并设置保护责任公示牌。 -/
def norm_4e55d11009e5_16 : Norm := ⟨"古城保护机构", "与文物保护单位的所有权人、使用人或者管理人签订文物安全责任书，明确保护和管理责任，并设置保护责任公示牌", .require⟩
theorem cases_4e55d11009e5_16 : Cases norm_4e55d11009e5_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　古城保护机构应当会同城乡建设主管部门按照不改原貌、最小干预的原则，制定历史建筑形态和构造图集，明确高度、体量、外观形象、色彩、材料、细部特征、工艺手法等要求。 -/
def norm_4e55d11009e5_17 : Norm := ⟨"古城保护机构", "会同城乡建设主管部门按照不改原貌、最小干预的原则，制定历史建筑形态和构造图集，明确高度、体量、外观形象、色彩、材料、细部特征、工艺手法等要求", .require⟩
theorem cases_4e55d11009e5_17 : Cases norm_4e55d11009e5_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　消防救援机构应当会同古城保护机构加强消防救援力量建设，检查、督促消防安全责任单位、建筑物所有权人或者使用人建立消防安全制度，落实消防安全责任，组织开展消防安全宣传、教育、培训和演练。 -/
def norm_4e55d11009e5_22 : Norm := ⟨"消防救援机构", "会同古城保护机构加强消防救援力量建设，检查、督促消防安全责任单位、建筑物所有权人或者使用人建立消防安全制度，落实消防安全责任，组织开展消防安全宣传、教育、培训和演练", .require⟩
theorem cases_4e55d11009e5_22 : Cases norm_4e55d11009e5_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　古城保护机构应当会同城市管理等主管部门加强对古城内装修装饰行为的监督指导，制定管线管道、店铺门面、广告招牌、景观灯光、空调外机、遮阳棚（伞）等装修装饰标准。 -/
def norm_4e55d11009e5_23 : Norm := ⟨"古城保护机构", "会同城市管理等主管部门加强对古城内装修装饰行为的监督指导，制定管线管道、店铺门面、广告招牌、景观灯光、空调外机、遮阳棚（伞）等装修装饰标准", .require⟩
theorem cases_4e55d11009e5_23 : Cases norm_4e55d11009e5_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市管理主管部门应当加强铜仁古城内环境卫生的监督管理，督促责任人落实环境卫生责任，保持古城干净整洁。 -/
def norm_4e55d11009e5_24 : Norm := ⟨"城市管理主管部门", "加强铜仁古城内环境卫生的监督管理，督促责任人落实环境卫生责任，保持古城干净整洁", .require⟩
theorem cases_4e55d11009e5_24 : Cases norm_4e55d11009e5_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　古城保护机构应当加强对铜仁古城内举办民俗、节庆、演出、影视拍摄等大型活动的监督管理，督促承办单位制定突发事件应急预案、维护现场安全秩序。 -/
def norm_4e55d11009e5_25 : Norm := ⟨"古城保护机构", "加强对铜仁古城内举办民俗、节庆、演出、影视拍摄等大型活动的监督管理，督促承办单位制定突发事件应急预案、维护现场安全秩序", .require⟩
theorem cases_4e55d11009e5_25 : Cases norm_4e55d11009e5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　古城保护机构应当会同相关部门建立定期集中办公制度，对铜仁古城内的公共基础设施建设、修缮、装修、经营等有关事项开展政务服务，制定车辆通行、货物运输等便民措施，为居民和经营者生产生活提供便利。 -/
def norm_4e55d11009e5_26 : Norm := ⟨"古城保护机构", "会同相关部门建立定期集中办公制度，对铜仁古城内的公共基础设施建设、修缮、装修、经营等有关事项开展政务服务，制定车辆通行、货物运输等便民措施，为居民和经营者生产生活提供便利", .require⟩
theorem cases_4e55d11009e5_26 : Cases norm_4e55d11009e5_26 .aligned .opposed := obligation _ _

/- 《铜仁市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc0186301923563392
-/
/- 原文节选　第四条　市人民政府应当加强对山体保护工作的领导，建立山体保护工作机制，解决山体保护工作中的重大问题。 -/
def norm_aa4f062b9e25_4 : Norm := ⟨"市人民政府", "加强对山体保护工作的领导，建立山体保护工作机制，解决山体保护工作中的重大问题", .require⟩
theorem cases_aa4f062b9e25_4 : Cases norm_aa4f062b9e25_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市自然资源主管部门应当会同市林业、城市绿化、城乡建设等主管部门按照山水相依、风道通畅、预防灾害的要求编制山体保护规划。 -/
def norm_aa4f062b9e25_7 : Norm := ⟨"市自然资源主管部门", "会同市林业、城市绿化、城乡建设等主管部门按照山水相依、风道通畅、预防灾害的要求编制山体保护规划", .require⟩
theorem cases_aa4f062b9e25_7 : Cases norm_aa4f062b9e25_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　区自然资源主管部门应当在山体保护边界线设置界桩、界碑，标明山体名称、保护级别、保护范围、责任单位及投诉举报电话等内容。 -/
def norm_aa4f062b9e25_14 : Norm := ⟨"区自然资源主管部门", "在山体保护边界线设置界桩、界碑，标明山体名称、保护级别、保护范围、责任单位及投诉举报电话等内容", .require⟩
theorem cases_aa4f062b9e25_14 : Cases norm_aa4f062b9e25_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　区人民政府应当建立山体保护监测预警体系和数据共享机制，利用现代监测预警技术，对山体地质灾害隐患、森林火险、生物灾害等进行监测预警。 -/
def norm_aa4f062b9e25_19 : Norm := ⟨"区人民政府", "建立山体保护监测预警体系和数据共享机制，利用现代监测预警技术，对山体地质灾害隐患、森林火险、生物灾害等进行监测预警", .require⟩
theorem cases_aa4f062b9e25_19 : Cases norm_aa4f062b9e25_19 .aligned .opposed := obligation _ _

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
-/
/- 原文节选　第七条　市人民政府应当加强对中心城区燃放烟花爆竹管理工作的统一领导和监督。 -/
def norm_f8ee2873cc6e_7 : Norm := ⟨"市人民政府", "加强对中心城区燃放烟花爆竹管理工作的统一领导和监督", .require⟩
theorem cases_f8ee2873cc6e_7 : Cases norm_f8ee2873cc6e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　学校应当将燃放烟花爆竹的有关知识纳入法制教育内容，加强对学生安全燃放烟花爆竹的宣传。 -/
def norm_f8ee2873cc6e_10 : Norm := ⟨"学校", "将燃放烟花爆竹的有关知识纳入法制教育内容，加强对学生安全燃放烟花爆竹的宣传", .require⟩
theorem cases_f8ee2873cc6e_10 : Cases norm_f8ee2873cc6e_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生态环境部门应当会同气象主管机构依法开展大气环境质量预报和大气污染扩散条件预报。 -/
def norm_f8ee2873cc6e_11 : Norm := ⟨"生态环境部门", "会同气象主管机构依法开展大气环境质量预报和大气污染扩散条件预报", .require⟩
theorem cases_f8ee2873cc6e_11 : Cases norm_f8ee2873cc6e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公安机关应当会同有关部门和村（居）民委员会，在中心城区划定升空类、礼花类、组合烟花类烟花爆竹的燃放地点和范围，并在村（居）民住宅区、主要街道、广场和路口设置燃放烟花爆竹管理标识标牌。 -/
def norm_f8ee2873cc6e_12 : Norm := ⟨"公安机关", "会同有关部门和村（居）民委员会，在中心城区划定升空类、礼花类、组合烟花类烟花爆竹的燃放地点和范围，并在村（居）民住宅区、主要街道、广场和路口设置燃放烟花爆竹管理标识标牌", .require⟩
theorem cases_f8ee2873cc6e_12 : Cases norm_f8ee2873cc6e_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得在中心城区生产烟花爆竹。 -/
def norm_f8ee2873cc6e_16 : Norm := ⟨"任何单位和个人", "在中心城区生产烟花爆竹", .forbid⟩
theorem cases_f8ee2873cc6e_16 : Cases norm_f8ee2873cc6e_16 .opposed .aligned := prohibition _ _

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
-/
/- 原文节选　第八条　各级人民政府及相关单位应当加强传统村落保护的宣传教育，增强公众保护意识。 -/
def norm_04718a3f0212_8 : Norm := ⟨"各级人民政府及相关单位", "加强传统村落保护的宣传教育，增强公众保护意识", .require⟩
theorem cases_04718a3f0212_8 : Cases norm_04718a3f0212_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级人民政府住房和城乡建设主管部门应当会同文化旅游、档案等主管部门和乡镇人民政府、街道办事处对传统村落保护对象开展详细调查，建立一村（居）一档，并及时录入传统村落管理信息系统。 -/
def norm_04718a3f0212_11 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "会同文化旅游、档案等主管部门和乡镇人民政府、街道办事处对传统村落保护对象开展详细调查，建立一村（居）一档，并及时录入传统村落管理信息系统", .require⟩
theorem cases_04718a3f0212_11 : Cases norm_04718a3f0212_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级人民政府应当按照有关要求在传统村落主要入口设立传统村落保护标志，并对传统村落保护对象实行挂牌保护。 -/
def norm_04718a3f0212_12 : Norm := ⟨"县级人民政府", "按照有关要求在传统村落主要入口设立传统村落保护标志，并对传统村落保护对象实行挂牌保护", .require⟩
theorem cases_04718a3f0212_12 : Cases norm_04718a3f0212_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级人民政府应当优先安排建设与传统村落整体风貌和自然景观相协调的基础设施和公共服务设施，改善村（居）民人居环境。 -/
def norm_04718a3f0212_15 : Norm := ⟨"县级人民政府", "优先安排建设与传统村落整体风貌和自然景观相协调的基础设施和公共服务设施，改善村（居）民人居环境", .require⟩
theorem cases_04718a3f0212_15 : Cases norm_04718a3f0212_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级人民政府消防救援机构应当指导乡镇人民政府、街道办事处在传统村落按照消防技术标准和规范设置消防设施，督促相关单位开展消防安全检查、及时消除安全隐患。 -/
def norm_04718a3f0212_19 : Norm := ⟨"县级人民政府消防救援机构", "指导乡镇人民政府、街道办事处在传统村落按照消防技术标准和规范设置消防设施，督促相关单位开展消防安全检查、及时消除安全隐患", .require⟩
theorem cases_04718a3f0212_19 : Cases norm_04718a3f0212_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级人民政府住房和城乡建设主管部门应当会同有关单位建立传统村落动态监督管理机制，对保护状况、保护发展规划实施情况等进行定期检查和跟踪监测。 -/
def norm_04718a3f0212_20 : Norm := ⟨"县级人民政府住房和城乡建设主管部门", "会同有关单位建立传统村落动态监督管理机制，对保护状况、保护发展规划实施情况等进行定期检查和跟踪监测", .require⟩
theorem cases_04718a3f0212_20 : Cases norm_04718a3f0212_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级人民政府应当加强传统村落集中连片保护利用工作，统筹布局基础设施、公共服务设施和产业发展，推动资源整合与创新利用，提升整体保护和综合利用水平。 -/
def norm_04718a3f0212_26 : Norm := ⟨"县级人民政府", "加强传统村落集中连片保护利用工作，统筹布局基础设施、公共服务设施和产业发展，推动资源整合与创新利用，提升整体保护和综合利用水平", .require⟩
theorem cases_04718a3f0212_26 : Cases norm_04718a3f0212_26 .aligned .opposed := obligation _ _

/- 《铜仁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191969c7a4d16fe
-/
/- 原文节选　第三条　市人民政府应当加强对物业管理工作的领导，将其纳入基层社会治理体系，建立共建共治共享机制，组织相关部门和单位统筹推进物业管理工作。 -/
def norm_adebd5adb14a_3 : Norm := ⟨"市人民政府", "加强对物业管理工作的领导，将其纳入基层社会治理体系，建立共建共治共享机制，组织相关部门和单位统筹推进物业管理工作", .require⟩
theorem cases_adebd5adb14a_3 : Cases norm_adebd5adb14a_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级人民政府应当建立物业管理执法协作机制，由有关执法部门定期进入住宅小区巡查，依法查处违法行为。 -/
def norm_adebd5adb14a_5 : Norm := ⟨"县级人民政府", "建立物业管理执法协作机制，由有关执法部门定期进入住宅小区巡查，依法查处违法行为", .require⟩
theorem cases_adebd5adb14a_5 : Cases norm_adebd5adb14a_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级住房和城乡建设主管部门应当会同司法行政、物业服务行业协会等单位成立物业纠纷行业调解组织，发挥行业调解优势，化解物业纠纷。 -/
def norm_adebd5adb14a_7 : Norm := ⟨"县级住房和城乡建设主管部门", "会同司法行政、物业服务行业协会等单位成立物业纠纷行业调解组织，发挥行业调解优势，化解物业纠纷", .require⟩
theorem cases_adebd5adb14a_7 : Cases norm_adebd5adb14a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　业主委员会应当维护业主合法权益，督促业主履行支付物业费、交纳维修资金等义务，监督、支持物业服务人做好物业服务相关工作。 -/
def norm_adebd5adb14a_15 : Norm := ⟨"业主委员会", "维护业主合法权益，督促业主履行支付物业费、交纳维修资金等义务，监督、支持物业服务人做好物业服务相关工作", .require⟩
theorem cases_adebd5adb14a_15 : Cases norm_adebd5adb14a_15 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市人民政府应当根据本条例制定具体办法。 -/
def norm_adebd5adb14a_40 : Norm := ⟨"市人民政府", "根据本条例制定具体办法", .require⟩
theorem cases_adebd5adb14a_40 : Cases norm_adebd5adb14a_40 .aligned .opposed := obligation _ _

/- 《铜仁市农村饮用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f6f41a0373
-/
/- 原文节选　第四条　市人民政府应当加强对农村饮用水管理工作的领导，将农村饮用水管理工作纳入全市国民经济和社会发展规划，建立农村饮用水管理工作考核评价制度。 -/
def norm_d65ba0f938fb_4 : Norm := ⟨"市人民政府", "加强对农村饮用水管理工作的领导，将农村饮用水管理工作纳入全市国民经济和社会发展规划，建立农村饮用水管理工作考核评价制度", .require⟩
theorem cases_d65ba0f938fb_4 : Cases norm_d65ba0f938fb_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级人民政府应当对农村饮用水水源地实行名录管理，并公布饮用水水源地名称及其保护范围。 -/
def norm_d65ba0f938fb_7 : Norm := ⟨"县级人民政府", "对农村饮用水水源地实行名录管理，并公布饮用水水源地名称及其保护范围", .require⟩
theorem cases_d65ba0f938fb_7 : Cases norm_d65ba0f938fb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级人民政府水行政主管部门应当会同乡级人民政府在农村饮用水水源地保护范围的边界处设立界碑、界桩和警示标牌，根据保护需要设置隔离防护设施，对取水口实行封闭式管理。 -/
def norm_d65ba0f938fb_10 : Norm := ⟨"县级人民政府水行政主管部门", "会同乡级人民政府在农村饮用水水源地保护范围的边界处设立界碑、界桩和警示标牌，根据保护需要设置隔离防护设施，对取水口实行封闭式管理", .require⟩
theorem cases_d65ba0f938fb_10 : Cases norm_d65ba0f938fb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得在农村饮用水水源地保护范围内擅自安装取水设施。 -/
def norm_d65ba0f938fb_11 : Norm := ⟨"任何单位和个人", "在农村饮用水水源地保护范围内擅自安装取水设施", .forbid⟩
theorem cases_d65ba0f938fb_11 : Cases norm_d65ba0f938fb_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　县级人民政府水行政主管部门和乡级人民政府应当及时化解本行政区域内的农村饮用水水源纠纷。 -/
def norm_d65ba0f938fb_14 : Norm := ⟨"县级人民政府水行政主管部门和乡级人民政府", "及时化解本行政区域内的农村饮用水水源纠纷", .require⟩
theorem cases_d65ba0f938fb_14 : Cases norm_d65ba0f938fb_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府水行政主管部门应当对农村饮用水经营管理主体进行监督指导。 -/
def norm_d65ba0f938fb_16 : Norm := ⟨"县级人民政府水行政主管部门", "对农村饮用水经营管理主体进行监督指导", .require⟩
theorem cases_d65ba0f938fb_16 : Cases norm_d65ba0f938fb_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级人民政府应当整合水行政、卫生健康和生态环境主管部门的水质监（检）测资源，应用大数据平台，建立资源共用、数据共享的农村饮用水水质监（检）测机制。 -/
def norm_d65ba0f938fb_21 : Norm := ⟨"县级人民政府", "整合水行政、卫生健康和生态环境主管部门的水质监（检）测资源，应用大数据平台，建立资源共用、数据共享的农村饮用水水质监（检）测机制", .require⟩
theorem cases_d65ba0f938fb_21 : Cases norm_d65ba0f938fb_21 .aligned .opposed := obligation _ _

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
-/
/- 原文节选　第七条　各级人民政府和有关部门应当加强文明行为宣传教育，普及文明行为规范，提高全社会文明意识。 -/
def norm_3a95945bff37_7 : Norm := ⟨"各级人民政府和有关部门", "加强文明行为宣传教育，普及文明行为规范，提高全社会文明意识", .require⟩
theorem cases_3a95945bff37_7 : Cases norm_3a95945bff37_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公民应当践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律、法规和公序良俗以及其他文明行为规范。 -/
def norm_3a95945bff37_8 : Norm := ⟨"公民", "践行社会主义核心价值观，遵守社会公德，恪守职业道德，弘扬家庭美德，提升个人品德，遵守法律、法规和公序良俗以及其他文明行为规范", .require⟩
theorem cases_3a95945bff37_8 : Cases norm_3a95945bff37_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公民应当自觉遵守生态环境保护法律法规，履行生态环境保护义务，爱护山体、森林、河流、绿地、湿地、公园等自然生态，减少环境污染和生态破坏，维护人与自然和谐共生。 -/
def norm_3a95945bff37_13 : Norm := ⟨"公民", "自觉遵守生态环境保护法律法规，履行生态环境保护义务，爱护山体、森林、河流、绿地、湿地、公园等自然生态，减少环境污染和生态破坏，维护人与自然和谐共生", .require⟩
theorem cases_3a95945bff37_13 : Cases norm_3a95945bff37_13 .aligned .opposed := obligation _ _

/- 《铜仁市梵净山保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167307e44b21635
-/
/- 原文节选　第五条　市人民政府应当加强梵净山保护工作的领导，建立梵净山保护协调机制，对相关主管部门和梵净山所在地县级人民政府实行年度目标考核评价制度。 -/
def norm_8ecb6571db9f_5 : Norm := ⟨"市人民政府", "加强梵净山保护工作的领导，建立梵净山保护协调机制，对相关主管部门和梵净山所在地县级人民政府实行年度目标考核评价制度", .require⟩
theorem cases_8ecb6571db9f_5 : Cases norm_8ecb6571db9f_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当定期向市人民代表大会常务委员会报告梵净山保护管理工作情况。 -/
def norm_8ecb6571db9f_8 : Norm := ⟨"市人民政府", "定期向市人民代表大会常务委员会报告梵净山保护管理工作情况", .require⟩
theorem cases_8ecb6571db9f_8 : Cases norm_8ecb6571db9f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　梵净山管理机构应当会同市人民政府相关主管部门和县级人民政府编制梵净山保护规划，经市人民政府批准后实施。 -/
def norm_8ecb6571db9f_10 : Norm := ⟨"梵净山管理机构", "会同市人民政府相关主管部门和县级人民政府编制梵净山保护规划，经市人民政府批准后实施", .require⟩
theorem cases_8ecb6571db9f_10 : Cases norm_8ecb6571db9f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府相关主管部门和乡级人民政府应当优先在梵净山内的村寨建设生活污水处理设施和垃圾收集设施，并保障其正常运转。 -/
def norm_8ecb6571db9f_16 : Norm := ⟨"县级人民政府相关主管部门和乡级人民政府", "优先在梵净山内的村寨建设生活污水处理设施和垃圾收集设施，并保障其正常运转", .require⟩
theorem cases_8ecb6571db9f_16 : Cases norm_8ecb6571db9f_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　梵净山管理机构应当加强梵净山生态系统、生物多样性研究，建立生物多样性保护基地，利用综合信息监控管理系统，对植物、动物、大气、水体等实施动态监测，为梵净山生态环境保护提供科学依据。 -/
def norm_8ecb6571db9f_17 : Norm := ⟨"梵净山管理机构", "加强梵净山生态系统、生物多样性研究，建立生物多样性保护基地，利用综合信息监控管理系统，对植物、动物、大气、水体等实施动态监测，为梵净山生态环境保护提供科学依据", .require⟩
theorem cases_8ecb6571db9f_17 : Cases norm_8ecb6571db9f_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　梵净山管理机构和县级人民政府林业主管部门应当加强梵净山野生植物特别是梵净山冷杉、珙桐等珍稀野生植物的保护，做好封山育林、植树造林、林业有害生物防治等工作，提高森林覆盖率和森林资源质量。 -/
def norm_8ecb6571db9f_19 : Norm := ⟨"梵净山管理机构和县级人民政府林业主管部门", "加强梵净山野生植物特别是梵净山冷杉、珙桐等珍稀野生植物的保护，做好封山育林、植树造林、林业有害生物防治等工作，提高森林覆盖率和森林资源质量", .require⟩
theorem cases_8ecb6571db9f_19 : Cases norm_8ecb6571db9f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　梵净山管理机构和县级人民政府相关主管部门应当加强梵净山野生动物特别是黔金丝猴、大鲵等珍稀野生动物的保护，防止人为破坏和干扰野生动物生存环境。 -/
def norm_8ecb6571db9f_20 : Norm := ⟨"梵净山管理机构和县级人民政府相关主管部门", "加强梵净山野生动物特别是黔金丝猴、大鲵等珍稀野生动物的保护，防止人为破坏和干扰野生动物生存环境", .require⟩
theorem cases_8ecb6571db9f_20 : Cases norm_8ecb6571db9f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市气象主管机构应当会同梵净山管理机构建设梵净山气候资源监测设施，为气候资源保护提供科学依据。 -/
def norm_8ecb6571db9f_23 : Norm := ⟨"市气象主管机构", "会同梵净山管理机构建设梵净山气候资源监测设施，为气候资源保护提供科学依据", .require⟩
theorem cases_8ecb6571db9f_23 : Cases norm_8ecb6571db9f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　梵净山管理机构应当会同市、县级人民政府相关主管部门，依托铜仁市大数据平台，建立森林防火、建设活动审核审批、违法行为查处、旅游安全管理、气象灾害预警等管控平台。 -/
def norm_8ecb6571db9f_29 : Norm := ⟨"梵净山管理机构", "会同市、县级人民政府相关主管部门，依托铜仁市大数据平台，建立森林防火、建设活动审核审批、违法行为查处、旅游安全管理、气象灾害预警等管控平台", .require⟩
theorem cases_8ecb6571db9f_29 : Cases norm_8ecb6571db9f_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　梵净山管理机构应当加强梵净山景区旅游基础设施建设、经营服务等方面的监督检查。 -/
def norm_8ecb6571db9f_30 : Norm := ⟨"梵净山管理机构", "加强梵净山景区旅游基础设施建设、经营服务等方面的监督检查", .require⟩
theorem cases_8ecb6571db9f_30 : Cases norm_8ecb6571db9f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　梵净山景区经营企业应当通过展览展示、讲解咨询、智慧服务等方式，向游客提供相关的旅游信息，配备必要的安全管理人员和安全设备设施，设置安全须知标牌和警示标志，加强易燃易爆物品安全管理，定期组织开展安全检查。 -/
def norm_8ecb6571db9f_31 : Norm := ⟨"梵净山景区经营企业", "通过展览展示、讲解咨询、智慧服务等方式，向游客提供相关的旅游信息，配备必要的安全管理人员和安全设备设施，设置安全须知标牌和警示标志，加强易燃易爆物品安全管理，定期组织开展安全检查", .require⟩
theorem cases_8ecb6571db9f_31 : Cases norm_8ecb6571db9f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级人民政府应当对一级保护区内国家级自然保护区的原有居民实施整体搬迁，并予以妥善安置。 -/
def norm_8ecb6571db9f_34 : Norm := ⟨"县级人民政府", "对一级保护区内国家级自然保护区的原有居民实施整体搬迁，并予以妥善安置", .require⟩
theorem cases_8ecb6571db9f_34 : Cases norm_8ecb6571db9f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级人民政府民政主管部门和乡级人民政府应当加强梵净山原有居民殡葬活动的管理，依法规划建设公墓，并建立相应管理制度。 -/
def norm_8ecb6571db9f_35 : Norm := ⟨"县级人民政府民政主管部门和乡级人民政府", "加强梵净山原有居民殡葬活动的管理，依法规划建设公墓，并建立相应管理制度", .require⟩
theorem cases_8ecb6571db9f_35 : Cases norm_8ecb6571db9f_35 .aligned .opposed := obligation _ _

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
-/
/- 原文节选　第十四条　县级人民政府有关主管部门应当建立红色遗址遗迹保护县级保护责任制，与保护责任人签订保护责任书，明确保护责任人及其职责。 -/
def norm_810167d00c5b_14 : Norm := ⟨"县级人民政府有关主管部门", "建立红色遗址遗迹保护县级保护责任制，与保护责任人签订保护责任书，明确保护责任人及其职责", .require⟩
theorem cases_810167d00c5b_14 : Cases norm_810167d00c5b_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当全方位、多渠道、多形式加强对红色遗址遗迹保护的宣传，增强全民保护意识，营造全社会关注、支持红色遗址遗迹保护工作的良好氛围。 -/
def norm_810167d00c5b_21 : Norm := ⟨"各级人民政府", "全方位、多渠道、多形式加强对红色遗址遗迹保护的宣传，增强全民保护意识，营造全社会关注、支持红色遗址遗迹保护工作的良好氛围", .require⟩
theorem cases_810167d00c5b_21 : Cases norm_810167d00c5b_21 .aligned .opposed := obligation _ _

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
-/
/- 原文节选　第十二条　县级人民政府自然资源主管部门应当会同林业、水行政、生态环境、文体旅游等主管部门推进大江沿岸山水林田草自然生态系统的保护和修复治理，保护沿岸自然风貌、人文遗迹，打造层次分明、四季多彩的生态景观。 -/
def norm_fb2863c7aff1_12 : Norm := ⟨"县级人民政府自然资源主管部门", "会同林业、水行政、生态环境、文体旅游等主管部门推进大江沿岸山水林田草自然生态系统的保护和修复治理，保护沿岸自然风貌、人文遗迹，打造层次分明、四季多彩的生态景观", .require⟩
theorem cases_fb2863c7aff1_12 : Cases norm_fb2863c7aff1_12 .aligned .opposed := obligation _ _

/- 《铜仁市锦江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f668a10361
-/
/- 原文节选　第八条　锦江流域各级人民政府及有关部门应当加强对锦江流域保护的宣传教育，增强全民保护意识。 -/
def norm_93fc3bbf704f_8 : Norm := ⟨"锦江流域各级人民政府及有关部门", "加强对锦江流域保护的宣传教育，增强全民保护意识", .require⟩
theorem cases_93fc3bbf704f_8 : Cases norm_93fc3bbf704f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级人民政府应当加强饮用水水源保护，在饮用水水源保护区边界设置地理界标及警示标志。 -/
def norm_93fc3bbf704f_11 : Norm := ⟨"县级人民政府", "加强饮用水水源保护，在饮用水水源保护区边界设置地理界标及警示标志", .require⟩
theorem cases_93fc3bbf704f_11 : Cases norm_93fc3bbf704f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生态环境主管部门应当会同水行政、卫生健康等主管部门建立健全锦江流域水质监测网络，重点监测锦江流域行政区域出入境断面、河道控制断面和重要排污口的水质、水污染状况，并定期公布监测结果。 -/
def norm_93fc3bbf704f_18 : Norm := ⟨"生态环境主管部门", "会同水行政、卫生健康等主管部门建立健全锦江流域水质监测网络，重点监测锦江流域行政区域出入境断面、河道控制断面和重要排污口的水质、水污染状况，并定期公布监测结果", .require⟩
theorem cases_93fc3bbf704f_18 : Cases norm_93fc3bbf704f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生态环境主管部门应当加强对污水处理企业的监督管理，对锦江流域污水处理设施的出水水质和水量进行监督检查。 -/
def norm_93fc3bbf704f_20 : Norm := ⟨"生态环境主管部门", "加强对污水处理企业的监督管理，对锦江流域污水处理设施的出水水质和水量进行监督检查", .require⟩
theorem cases_93fc3bbf704f_20 : Cases norm_93fc3bbf704f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　农业农村主管部门应当根据锦江流域内农业生产需要，推广使用安全、高效、低毒和低残留的农药以及易降解的农膜，指导科学、合理施用化肥和农药，防止和减少农业面源污染。 -/
def norm_93fc3bbf704f_28 : Norm := ⟨"农业农村主管部门", "根据锦江流域内农业生产需要，推广使用安全、高效、低毒和低残留的农药以及易降解的农膜，指导科学、合理施用化肥和农药，防止和减少农业面源污染", .require⟩
theorem cases_93fc3bbf704f_28 : Cases norm_93fc3bbf704f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级人民政府渔业渔政主管部门应当定期在锦江流域放流鱼种，划定禁渔区，设立禁渔标志。 -/
def norm_93fc3bbf704f_34 : Norm := ⟨"县级人民政府渔业渔政主管部门", "定期在锦江流域放流鱼种，划定禁渔区，设立禁渔标志", .require⟩
theorem cases_93fc3bbf704f_34 : Cases norm_93fc3bbf704f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府交通运输主管部门应当会同渔业渔政、旅游、城市管理等主管部门制定锦江流域各类船舶总量控制方案，并按照各自职责对船舶实行分类管理。 -/
def norm_93fc3bbf704f_35 : Norm := ⟨"市人民政府交通运输主管部门", "会同渔业渔政、旅游、城市管理等主管部门制定锦江流域各类船舶总量控制方案，并按照各自职责对船舶实行分类管理", .require⟩
theorem cases_93fc3bbf704f_35 : Cases norm_93fc3bbf704f_35 .aligned .opposed := obligation _ _

/- 《铜仁市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017843385a455d51
-/
/- 原文节选　第八条　县级人民政府文化主管部门应当会同其他有关部门开展非物质文化遗产调查，掌握其种类、数量、分布、存续以及保护等情况，挖掘非物质文化遗产资源，建立和完善档案、数据库。 -/
def norm_98f66b22d8a6_8 : Norm := ⟨"县级人民政府文化主管部门", "会同其他有关部门开展非物质文化遗产调查，掌握其种类、数量、分布、存续以及保护等情况，挖掘非物质文化遗产资源，建立和完善档案、数据库", .require⟩
theorem cases_98f66b22d8a6_8 : Cases norm_98f66b22d8a6_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府文化主管部门应当将符合申报条件的项目，依照有关规定申报国家级、省级非物质文化遗产代表性项目。 -/
def norm_98f66b22d8a6_9 : Norm := ⟨"市人民政府文化主管部门", "将符合申报条件的项目，依照有关规定申报国家级、省级非物质文化遗产代表性项目", .require⟩
theorem cases_98f66b22d8a6_9 : Cases norm_98f66b22d8a6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级人民政府应当加强对非物质文化遗产代表性项目组成部分的建筑物、构筑物、场所、遗迹及其附属设施的保护，设立保护标识、标牌。 -/
def norm_98f66b22d8a6_14 : Norm := ⟨"县级人民政府", "加强对非物质文化遗产代表性项目组成部分的建筑物、构筑物、场所、遗迹及其附属设施的保护，设立保护标识、标牌", .require⟩
theorem cases_98f66b22d8a6_14 : Cases norm_98f66b22d8a6_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级人民政府文化主管部门应当建立代表性传承人考核制度，对代表性传承人履行义务情况进行考核,考核结果作为享有资格和给予补助、资助、奖励等方面的依据。 -/
def norm_98f66b22d8a6_20 : Norm := ⟨"县级人民政府文化主管部门", "建立代表性传承人考核制度，对代表性传承人履行义务情况进行考核,考核结果作为享有资格和给予补助、资助、奖励等方面的依据", .require⟩
theorem cases_98f66b22d8a6_20 : Cases norm_98f66b22d8a6_20 .aligned .opposed := obligation _ _

end LocalLaw.Duty
