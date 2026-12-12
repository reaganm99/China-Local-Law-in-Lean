import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《阳泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
-/
/- 原文节选　第七条　村（居）民委员会应当加强文明行为的宣传、教育和引导，协助做好相关工作。 -/
def norm_4a9ba984cbda_7 : Norm := ⟨"村（居）民委员会", "加强文明行为的宣传、教育和引导，协助做好相关工作", .require⟩
theorem cases_4a9ba984cbda_7 : Cases norm_4a9ba984cbda_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　单位和个人应当遵守法律法规、公序良俗和文明行为规范，诚实守信，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为。 -/
def norm_4a9ba984cbda_10 : Norm := ⟨"单位和个人", "遵守法律法规、公序良俗和文明行为规范，诚实守信，积极参与社会公德、职业道德、家庭美德、个人品德建设，自觉抵制不文明行为", .require⟩
theorem cases_4a9ba984cbda_10 : Cases norm_4a9ba984cbda_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理综合执法部门应当对损害市容环境卫生、损坏市政基础设施、损毁园林绿地等不文明行为加强监管，依法处罚。 -/
def norm_4a9ba984cbda_26 : Norm := ⟨"城市管理综合执法部门", "对损害市容环境卫生、损坏市政基础设施、损毁园林绿地等不文明行为加强监管，依法处罚", .require⟩
theorem cases_4a9ba984cbda_26 : Cases norm_4a9ba984cbda_26 .aligned .opposed := obligation _ _

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
-/
/- 原文节选　第十条　商品住宅的业主应当在办理房屋入住手续前，将首期住宅专项维修资金交存至住宅专项维修资金专户。 -/
def norm_28d1f0f418bf_10 : Norm := ⟨"商品住宅的业主", "在办理房屋入住手续前，将首期住宅专项维修资金交存至住宅专项维修资金专户", .require⟩
theorem cases_28d1f0f418bf_10 : Cases norm_28d1f0f418bf_10 .aligned .opposed := obligation _ _

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
-/
/- 原文节选　第五条　市人民政府应当加强对全市农村自建房屋质量管理工作的领导，督促有关部门履行监督管理职责，建立健全相关制度机制。 -/
def norm_853157b2be41_5 : Norm := ⟨"市人民政府", "加强对全市农村自建房屋质量管理工作的领导，督促有关部门履行监督管理职责，建立健全相关制度机制", .require⟩
theorem cases_853157b2be41_5 : Cases norm_853157b2be41_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村民委员会应当在乡（镇）人民政府的指导下，制定农村自建房屋相关事项的村规民约，指导村民办理或者为村民代为办理自建房屋审批手续，配合乡（镇）人民政府做好农村自建房屋质量管理、监督服务等相关工作。 -/
def norm_853157b2be41_6 : Norm := ⟨"村民委员会", "在乡（镇）人民政府的指导下，制定农村自建房屋相关事项的村规民约，指导村民办理或者为村民代为办理自建房屋审批手续，配合乡（镇）人民政府做好农村自建房屋质量管理、监督服务等相关工作", .require⟩
theorem cases_853157b2be41_6 : Cases norm_853157b2be41_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府住房和城乡建设部门应当编制农村自建房屋设计通用图册。 -/
def norm_853157b2be41_10 : Norm := ⟨"市人民政府住房和城乡建设部门", "编制农村自建房屋设计通用图册", .require⟩
theorem cases_853157b2be41_10 : Cases norm_853157b2be41_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县（区）人民政府应当根据需要统一购买技术服务，为农村自建房屋建设提供技术支持，保障监督管理。 -/
def norm_853157b2be41_14 : Norm := ⟨"县（区）人民政府", "根据需要统一购买技术服务，为农村自建房屋建设提供技术支持，保障监督管理", .require⟩
theorem cases_853157b2be41_14 : Cases norm_853157b2be41_14 .aligned .opposed := obligation _ _

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_88a1a68cbcbc_9 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_88a1a68cbcbc_9 : Cases norm_88a1a68cbcbc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民代表大会常务委员会应当在本届任期第一年内编制五年立法规划，在每年的第四季度编制下年度立法计划，加强对立法工作的统筹安排。 -/
def norm_88a1a68cbcbc_14 : Norm := ⟨"市人民代表大会常务委员会", "在本届任期第一年内编制五年立法规划，在每年的第四季度编制下年度立法计划，加强对立法工作的统筹安排", .require⟩
theorem cases_88a1a68cbcbc_14 : Cases norm_88a1a68cbcbc_14 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市人民政府司法行政部门应当根据全市总体工作部署拟订市人民政府年度立法计划，报市人民政府常务会议批准。 -/
def norm_88a1a68cbcbc_63 : Norm := ⟨"市人民政府司法行政部门", "根据全市总体工作部署拟订市人民政府年度立法计划，报市人民政府常务会议批准", .require⟩
theorem cases_88a1a68cbcbc_63 : Cases norm_88a1a68cbcbc_63 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　市人民代表大会常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_88a1a68cbcbc_77 : Norm := ⟨"市人民代表大会常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_88a1a68cbcbc_77 : Cases norm_88a1a68cbcbc_77 .aligned .opposed := obligation _ _

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
-/
/- 原文节选　第十四条　城市供水单位应当与用水单位或者个人签订供用水合同。 -/
def norm_f00cbfab531b_14 : Norm := ⟨"城市供水单位", "与用水单位或者个人签订供用水合同", .require⟩
theorem cases_f00cbfab531b_14 : Cases norm_f00cbfab531b_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　生态环境行政主管部门应当建立健全饮用水水源水质监测预警机制，实现水质实时监控，并将水质监测数据与城市供水行政主管部门共享。 -/
def norm_f00cbfab531b_23 : Norm := ⟨"生态环境行政主管部门", "建立健全饮用水水源水质监测预警机制，实现水质实时监控，并将水质监测数据与城市供水行政主管部门共享", .require⟩
theorem cases_f00cbfab531b_23 : Cases norm_f00cbfab531b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　居民住宅二次供水设施管理单位应当严格执行二次供水有关法律法规和标准规范，建立健全安全运行维护管理工作制度，定期对水池（箱）等二次供水储水设施进行清洗消毒和水质检测，保证二次供水水质符合国家生活饮用水卫生标准。 -/
def norm_f00cbfab531b_29 : Norm := ⟨"居民住宅二次供水设施管理单位", "严格执行二次供水有关法律法规和标准规范，建立健全安全运行维护管理工作制度，定期对水池（箱）等二次供水储水设施进行清洗消毒和水质检测，保证二次供水水质符合国家生活饮用水卫生标准", .require⟩
theorem cases_f00cbfab531b_29 : Cases norm_f00cbfab531b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市节约用水行政主管部门应当建立健全城市供水管网漏损控制制度，完善漏损考核体系，提升城市供水管网漏损控制水平。 -/
def norm_f00cbfab531b_31 : Norm := ⟨"城市节约用水行政主管部门", "建立健全城市供水管网漏损控制制度，完善漏损考核体系，提升城市供水管网漏损控制水平", .require⟩
theorem cases_f00cbfab531b_31 : Cases norm_f00cbfab531b_31 .aligned .opposed := obligation _ _

/- 《阳泉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804607417534bf
-/
/- 原文节选　第七条　各级人民政府应当在预算内安排相应的城市绿化管理经费。 -/
def norm_6b9dbf899700_7 : Norm := ⟨"各级人民政府", "在预算内安排相应的城市绿化管理经费", .require⟩
theorem cases_6b9dbf899700_7 : Cases norm_6b9dbf899700_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市规划和自然资源行政主管部门和市城市绿化行政主管部门应当依据国土空间规划要求，共同编制城市绿地系统规划，报市人民政府批准后实施。 -/
def norm_6b9dbf899700_8 : Norm := ⟨"市规划和自然资源行政主管部门和市城市绿化行政主管部门", "依据国土空间规划要求，共同编制城市绿地系统规划，报市人民政府批准后实施", .require⟩
theorem cases_6b9dbf899700_8 : Cases norm_6b9dbf899700_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　城市绿化行政主管部门应当创新城市园林绿化市场管理方式，探索建立健全园林绿化企业信用评价、守信激励、失信惩戒等信用管理制度，实行绿化工程质量监督制度，加强事中事后监管，维护市场公平竞争秩序。 -/
def norm_6b9dbf899700_15 : Norm := ⟨"城市绿化行政主管部门", "创新城市园林绿化市场管理方式，探索建立健全园林绿化企业信用评价、守信激励、失信惩戒等信用管理制度，实行绿化工程质量监督制度，加强事中事后监管，维护市场公平竞争秩序", .require⟩
theorem cases_6b9dbf899700_15 : Cases norm_6b9dbf899700_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市绿化行政主管部门应当推行门前绿化管护承包责任制，与城市规划区内临街单位和居民签订门前绿化管护承包责任书。 -/
def norm_6b9dbf899700_25 : Norm := ⟨"城市绿化行政主管部门", "推行门前绿化管护承包责任制，与城市规划区内临街单位和居民签订门前绿化管护承包责任书", .require⟩
theorem cases_6b9dbf899700_25 : Cases norm_6b9dbf899700_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市绿化行政主管部门应当做好城市绿地植物病虫害的监测、预防和防治工作，建立有害生物预警、预防控制体系，推广无公害防治，防止环境污染，保护生态安全。 -/
def norm_6b9dbf899700_27 : Norm := ⟨"城市绿化行政主管部门", "做好城市绿地植物病虫害的监测、预防和防治工作，建立有害生物预警、预防控制体系，推广无公害防治，防止环境污染，保护生态安全", .require⟩
theorem cases_6b9dbf899700_27 : Cases norm_6b9dbf899700_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自占用城市绿地和绿化用地。 -/
def norm_6b9dbf899700_29 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地和绿化用地", .forbid⟩
theorem cases_6b9dbf899700_29 : Cases norm_6b9dbf899700_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　任何单位和个人不得擅自修剪城市规划区内的树木。 -/
def norm_6b9dbf899700_33 : Norm := ⟨"任何单位和个人", "擅自修剪城市规划区内的树木", .forbid⟩
theorem cases_6b9dbf899700_33 : Cases norm_6b9dbf899700_33 .opposed .aligned := prohibition _ _

/- 原文节选　第三十九条　城市绿化行政主管部门应当会同有关单位对城市古树名木进行鉴定、建立档案、设置明显保护标识，划定保护范围，制定保护措施，明确保护责任人。 -/
def norm_6b9dbf899700_39 : Norm := ⟨"城市绿化行政主管部门", "会同有关单位对城市古树名木进行鉴定、建立档案、设置明显保护标识，划定保护范围，制定保护措施，明确保护责任人", .require⟩
theorem cases_6b9dbf899700_39 : Cases norm_6b9dbf899700_39 .aligned .opposed := obligation _ _

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
-/
/- 原文节选　第三条　市人民政府应当实行大气环境质量目标责任制和考核评价制度，定期公示考核结果。 -/
def norm_e7df511470a1_3 : Norm := ⟨"市人民政府", "实行大气环境质量目标责任制和考核评价制度，定期公示考核结果", .require⟩
theorem cases_e7df511470a1_3 : Cases norm_e7df511470a1_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　企业事业单位和其他生产经营者应当按照国家有关规定和监测规范，对其排放的工业废气和有毒有害大气污染物进行监测，并保存原始监测记录。 -/
def norm_e7df511470a1_8 : Norm := ⟨"企业事业单位和其他生产经营者", "按照国家有关规定和监测规范，对其排放的工业废气和有毒有害大气污染物进行监测，并保存原始监测记录", .require⟩
theorem cases_e7df511470a1_8 : Cases norm_e7df511470a1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府生态环境主管部门和其他负有大气生态环境监督管理职责的部门应当建立大气环境污染举报制度，向社会公开举报电话、电子邮箱等，方便公众投诉举报。 -/
def norm_e7df511470a1_11 : Norm := ⟨"市人民政府生态环境主管部门和其他负有大气生态环境监督管理职责的部门", "建立大气环境污染举报制度，向社会公开举报电话、电子邮箱等，方便公众投诉举报", .require⟩
theorem cases_e7df511470a1_11 : Cases norm_e7df511470a1_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府生态环境主管部门应当会同气象主管机构等有关部门建立重污染天气监测预警、会商、信息通报和数据共享等机制，完善重污染天气预测预报体系，进行大气环境质量预报。 -/
def norm_e7df511470a1_39 : Norm := ⟨"市人民政府生态环境主管部门", "会同气象主管机构等有关部门建立重污染天气监测预警、会商、信息通报和数据共享等机制，完善重污染天气预测预报体系，进行大气环境质量预报", .require⟩
theorem cases_e7df511470a1_39 : Cases norm_e7df511470a1_39 .aligned .opposed := obligation _ _

/- 《阳泉市富硒农业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbadcda87e5f
-/
/- 原文节选　第四条　市人民政府应当将富硒农业发展纳入本级国民经济和社会发展规划并编制专项规划，研究制定政策措施，建立健全工作机制，协调解决富硒农业发展工作中的重大问题。 -/
def norm_ae9c86965c4f_4 : Norm := ⟨"市人民政府", "将富硒农业发展纳入本级国民经济和社会发展规划并编制专项规划，研究制定政策措施，建立健全工作机制，协调解决富硒农业发展工作中的重大问题", .require⟩
theorem cases_ae9c86965c4f_4 : Cases norm_ae9c86965c4f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当加快富硒农业产业体系建设，加强富硒农业产业园区和功能食品产业集群建设，促进富硒农业全产业链协调发展。 -/
def norm_ae9c86965c4f_6 : Norm := ⟨"市人民政府", "加快富硒农业产业体系建设，加强富硒农业产业园区和功能食品产业集群建设，促进富硒农业全产业链协调发展", .require⟩
theorem cases_ae9c86965c4f_6 : Cases norm_ae9c86965c4f_6 .aligned .opposed := obligation _ _

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
-/
/- 原文节选　第五条　县（区）人民政府应当根据区域资源禀赋和产业发展需求，组织推进本辖区智能网联汽车产业发展工作。 -/
def norm_682d85304e29_5 : Norm := ⟨"县（区）人民政府", "根据区域资源禀赋和产业发展需求，组织推进本辖区智能网联汽车产业发展工作", .require⟩
theorem cases_682d85304e29_5 : Cases norm_682d85304e29_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市工业和信息化主管部门应当会同公安机关交通管理、交通运输主管部门，在保障公共安全的前提下，选择划定典型路段、区域、时段供智能网联汽车开展道路测试、示范应用和示范运营，按照风险等级实行分级管理，根据实际需求逐步扩大路段、区域和时段范围，并设置相应的标识，发布安全注意事项等提示信息。 -/
def norm_682d85304e29_11 : Norm := ⟨"市工业和信息化主管部门", "会同公安机关交通管理、交通运输主管部门，在保障公共安全的前提下，选择划定典型路段、区域、时段供智能网联汽车开展道路测试、示范应用和示范运营，按照风险等级实行分级管理，根据实际需求逐步扩大路段、区域和时段范围，并设置相应的标识，发布安全注意事项等提示信息", .require⟩
theorem cases_682d85304e29_11 : Cases norm_682d85304e29_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当建立集态势感知、风险预警、应急处置和联动指挥为一体的网络安全支撑平台，推进智能网联汽车网络安全监测，开展网络安全威胁、事件的监测预警通报和安全保障服务。 -/
def norm_682d85304e29_15 : Norm := ⟨"市人民政府", "建立集态势感知、风险预警、应急处置和联动指挥为一体的网络安全支撑平台，推进智能网联汽车网络安全监测，开展网络安全威胁、事件的监测预警通报和安全保障服务", .require⟩
theorem cases_682d85304e29_15 : Cases norm_682d85304e29_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当统筹规划建设市智能网联汽车云控平台、信息安全平台和动态高精地图平台等新型基础平台，实现车、路、云、网、图一体化发展。 -/
def norm_682d85304e29_22 : Norm := ⟨"市人民政府", "统筹规划建设市智能网联汽车云控平台、信息安全平台和动态高精地图平台等新型基础平台，实现车、路、云、网、图一体化发展", .require⟩
theorem cases_682d85304e29_22 : Cases norm_682d85304e29_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当结合智能网联汽车通行需要，统筹规划通信设施、感知设施、计算设施和存储设施等车路协同基础设施的建设。 -/
def norm_682d85304e29_24 : Norm := ⟨"市人民政府", "结合智能网联汽车通行需要，统筹规划通信设施、感知设施、计算设施和存储设施等车路协同基础设施的建设", .require⟩
theorem cases_682d85304e29_24 : Cases norm_682d85304e29_24 .aligned .opposed := obligation _ _

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
-/
/- 原文节选　第十八条　生产建设单位应当明确要求施工单位使用符合污染物排放标准的非道路移动机械。 -/
def norm_206f65518703_18 : Norm := ⟨"生产建设单位", "明确要求施工单位使用符合污染物排放标准的非道路移动机械", .require⟩
theorem cases_206f65518703_18 : Cases norm_206f65518703_18 .aligned .opposed := obligation _ _

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
-/
/- 原文节选　第七条　物业管理行业协会应当加强行业自律管理，促进行业诚信经营和规范发展，推进行业标准化建设，协助调解物业管理纠纷。 -/
def norm_464a96bedbd1_7 : Norm := ⟨"物业管理行业协会", "加强行业自律管理，促进行业诚信经营和规范发展，推进行业标准化建设，协助调解物业管理纠纷", .require⟩
theorem cases_464a96bedbd1_7 : Cases norm_464a96bedbd1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　业主应当按照法律法规、管理规约、业主大会依法作出的决定等，行使权利，履行义务。 -/
def norm_464a96bedbd1_12 : Norm := ⟨"业主", "按照法律法规、管理规约、业主大会依法作出的决定等，行使权利，履行义务", .require⟩
theorem cases_464a96bedbd1_12 : Cases norm_464a96bedbd1_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建设单位应当依照法律、法规规定的条件和程序，通过招投标方式选聘前期物业服务人，并签订前期物业服务合同。 -/
def norm_464a96bedbd1_30 : Norm := ⟨"建设单位", "依照法律、法规规定的条件和程序，通过招投标方式选聘前期物业服务人，并签订前期物业服务合同", .require⟩
theorem cases_464a96bedbd1_30 : Cases norm_464a96bedbd1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　业主应当根据物业服务合同的约定按时足额交纳物业服务费。 -/
def norm_464a96bedbd1_38 : Norm := ⟨"业主", "根据物业服务合同的约定按时足额交纳物业服务费", .require⟩
theorem cases_464a96bedbd1_38 : Cases norm_464a96bedbd1_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府住房和城乡建设主管部门应当建立健全物业服务企业信用评价系统，将物业服务质量纳入信用评价标准，开展物业服务企业信用等级评价和星级认定并向社会公布。 -/
def norm_464a96bedbd1_44 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "建立健全物业服务企业信用评价系统，将物业服务质量纳入信用评价标准，开展物业服务企业信用等级评价和星级认定并向社会公布", .require⟩
theorem cases_464a96bedbd1_44 : Cases norm_464a96bedbd1_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府住房和城乡建设主管部门应当建立物业管理数字化平台，推进智慧物业建设，提高物业管理水平。 -/
def norm_464a96bedbd1_45 : Norm := ⟨"市人民政府住房和城乡建设主管部门", "建立物业管理数字化平台，推进智慧物业建设，提高物业管理水平", .require⟩
theorem cases_464a96bedbd1_45 : Cases norm_464a96bedbd1_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　建设单位应当建立健全物业售后维修服务制度，按照国家和省有关规定的保修期限、范围，承担物业保修维护责任。 -/
def norm_464a96bedbd1_49 : Norm := ⟨"建设单位", "建立健全物业售后维修服务制度，按照国家和省有关规定的保修期限、范围，承担物业保修维护责任", .require⟩
theorem cases_464a96bedbd1_49 : Cases norm_464a96bedbd1_49 .aligned .opposed := obligation _ _

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
-/
/- 原文节选　第八条　公安机关交通管理等部门应当加强电动自行车管理信息化建设，运用大数据、云计算、区块链、人工智能等技术手段，提升电动自行车管理水平。 -/
def norm_6d4f4192b9b5_8 : Norm := ⟨"公安机关交通管理等部门", "加强电动自行车管理信息化建设，运用大数据、云计算、区块链、人工智能等技术手段，提升电动自行车管理水平", .require⟩
theorem cases_6d4f4192b9b5_8 : Cases norm_6d4f4192b9b5_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公安机关交通管理部门应当向社会公布登记的流程和途径，采取增设登记办理点、简化办理程序、逐步推行带牌销售等方式，为电动自行车所有人办理电动自行车登记提供便利。 -/
def norm_6d4f4192b9b5_18 : Norm := ⟨"公安机关交通管理部门", "向社会公布登记的流程和途径，采取增设登记办理点、简化办理程序、逐步推行带牌销售等方式，为电动自行车所有人办理电动自行车登记提供便利", .require⟩
theorem cases_6d4f4192b9b5_18 : Cases norm_6d4f4192b9b5_18 .aligned .opposed := obligation _ _

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
-/
/- 原文节选　第六条　电梯行业协会应当加强行业自律，推进行业诚信体系建设，促进行业有序竞争。 -/
def norm_5b0652b90ba5_6 : Norm := ⟨"电梯行业协会", "加强行业自律，推进行业诚信体系建设，促进行业有序竞争", .require⟩
theorem cases_5b0652b90ba5_6 : Cases norm_5b0652b90ba5_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　电梯维护保养单位应当使用具有相应资格的维护保养作业人员，并定期对作业人员进行安全教育和技术培训。 -/
def norm_5b0652b90ba5_18 : Norm := ⟨"电梯维护保养单位", "使用具有相应资格的维护保养作业人员，并定期对作业人员进行安全教育和技术培训", .require⟩
theorem cases_5b0652b90ba5_18 : Cases norm_5b0652b90ba5_18 .aligned .opposed := obligation _ _

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
-/
/- 原文节选　第十二条　公安机关交通管理部门应当为有关单位和个人查询道路交通违法、机动车驾驶证审验、变更机动车登记等信息提供便利。 -/
def norm_aaa2613985c0_12 : Norm := ⟨"公安机关交通管理部门", "为有关单位和个人查询道路交通违法、机动车驾驶证审验、变更机动车登记等信息提供便利", .require⟩
theorem cases_aaa2613985c0_12 : Cases norm_aaa2613985c0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关交通管理部门应当合理设置、优化调整道路交通标志、标线、信号灯，优先保证行人通行并提高车辆的通行效率。 -/
def norm_aaa2613985c0_15 : Norm := ⟨"公安机关交通管理部门", "合理设置、优化调整道路交通标志、标线、信号灯，优先保证行人通行并提高车辆的通行效率", .require⟩
theorem cases_aaa2613985c0_15 : Cases norm_aaa2613985c0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公安机关交通管理部门应当对全市公共停车场、道路临时停车泊位进行备案登记。 -/
def norm_aaa2613985c0_18 : Norm := ⟨"公安机关交通管理部门", "对全市公共停车场、道路临时停车泊位进行备案登记", .require⟩
theorem cases_aaa2613985c0_18 : Cases norm_aaa2613985c0_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各县（区）人民政府应当加强农村道路交通安全管理工作，建立乡（镇）、村庄道路交通安全管理基层组织，划拨专项资金，提供办公场所，配备道路交通安全管理人员，配合公安机关交通管理部门做好农村道路交通安全管理工作。 -/
def norm_aaa2613985c0_21 : Norm := ⟨"各县（区）人民政府", "加强农村道路交通安全管理工作，建立乡（镇）、村庄道路交通安全管理基层组织，划拨专项资金，提供办公场所，配备道路交通安全管理人员，配合公安机关交通管理部门做好农村道路交通安全管理工作", .require⟩
theorem cases_aaa2613985c0_21 : Cases norm_aaa2613985c0_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　公安机关交通管理部门应当对交通警察进行职业道德教育、法制教育和交通安全管理业务培训、考核。 -/
def norm_aaa2613985c0_37 : Norm := ⟨"公安机关交通管理部门", "对交通警察进行职业道德教育、法制教育和交通安全管理业务培训、考核", .require⟩
theorem cases_aaa2613985c0_37 : Cases norm_aaa2613985c0_37 .aligned .opposed := obligation _ _

/- 《阳泉市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747b0bb12d136e
-/
/- 原文节选　第十四条　热源企业和供热企业应当对其负责管理的供热设施进行定期检查、养护、维修、改造、更新，确保热源充足供应，保障供热设施安全运行。 -/
def norm_574e8e95fe28_14 : Norm := ⟨"热源企业和供热企业", "对其负责管理的供热设施进行定期检查、养护、维修、改造、更新，确保热源充足供应，保障供热设施安全运行", .require⟩
theorem cases_574e8e95fe28_14 : Cases norm_574e8e95fe28_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　供热企业应当与热用户签订供用热合同。 -/
def norm_574e8e95fe28_23 : Norm := ⟨"供热企业", "与热用户签订供用热合同", .require⟩
theorem cases_574e8e95fe28_23 : Cases norm_574e8e95fe28_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热企业应当按照市、县人民政府价格行政主管部门公布的标准收取热费。 -/
def norm_574e8e95fe28_27 : Norm := ⟨"供热企业", "按照市、县人民政府价格行政主管部门公布的标准收取热费", .require⟩
theorem cases_574e8e95fe28_27 : Cases norm_574e8e95fe28_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　供热企业应当制定事故抢修和应急处理预案。 -/
def norm_574e8e95fe28_32 : Norm := ⟨"供热企业", "制定事故抢修和应急处理预案", .require⟩
theorem cases_574e8e95fe28_32 : Cases norm_574e8e95fe28_32 .aligned .opposed := obligation _ _

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
-/
/- 原文节选　第七条　村（居）民委员会应当依法组织村民、居民开展黑热病预防和控制活动，引导、督促养犬人遵守养犬行为规范。 -/
def norm_1ee0c16b754a_7 : Norm := ⟨"村（居）民委员会", "依法组织村民、居民开展黑热病预防和控制活动，引导、督促养犬人遵守养犬行为规范", .require⟩
theorem cases_1ee0c16b754a_7 : Cases norm_1ee0c16b754a_7 .aligned .opposed := obligation _ _

end LocalLaw.Duty
