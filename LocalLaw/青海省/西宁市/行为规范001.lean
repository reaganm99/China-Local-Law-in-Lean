import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《西宁市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d4a9789ec754e
-/
/- 原文节选　第十三条　林草主管部门应当对各单位的义务植树工作进行检查验收，确认植树任务完成情况。 -/
def norm_57a001b8b52d_13 : Norm := ⟨"林草主管部门", "对各单位的义务植树工作进行检查验收，确认植树任务完成情况", .require⟩
theorem cases_57a001b8b52d_13 : Cases norm_57a001b8b52d_13 .aligned .opposed := obligation _ _

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
-/
/- 原文节选　第六条　文化旅游广电等部门应当做好殡葬改革宣传教育工作。 -/
def norm_907ec1880fad_6 : Norm := ⟨"文化旅游广电等部门", "做好殡葬改革宣传教育工作", .require⟩
theorem cases_907ec1880fad_6 : Cases norm_907ec1880fad_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　殡葬服务单位应当加强对殡葬服务设施的管理，更新、改造陈旧的火化设备，防止污染环境。 -/
def norm_907ec1880fad_13 : Norm := ⟨"殡葬服务单位", "加强对殡葬服务设施的管理，更新、改造陈旧的火化设备，防止污染环境", .require⟩
theorem cases_907ec1880fad_13 : Cases norm_907ec1880fad_13 .aligned .opposed := obligation _ _

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
-/
/- 原文节选　第十四条　市人民政府生态环境主管部门应当会同其他相关部门建立健全企事业单位环境信用评价制度，依法开展评价工作，依据评价结果实施分级分类监管。 -/
def norm_666ea80f18bf_14 : Norm := ⟨"市人民政府生态环境主管部门", "会同其他相关部门建立健全企事业单位环境信用评价制度，依法开展评价工作，依据评价结果实施分级分类监管", .require⟩
theorem cases_666ea80f18bf_14 : Cases norm_666ea80f18bf_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当根据国家、本省有关规定以及本市生态环境状况，建立以生态保护红线、环境质量底线、资源利用上线和生态环境准入清单为核心的生态环境分区管控体系，发布、实施生态环境分区管控方案。 -/
def norm_666ea80f18bf_15 : Norm := ⟨"市人民政府", "根据国家、本省有关规定以及本市生态环境状况，建立以生态保护红线、环境质量底线、资源利用上线和生态环境准入清单为核心的生态环境分区管控体系，发布、实施生态环境分区管控方案", .require⟩
theorem cases_666ea80f18bf_15 : Cases norm_666ea80f18bf_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府生态环境保护主管部门应当会同有关部门，根据本市经济社会发展和生态环境保护等需要，划定大气、水、噪声等功能区划，明确相应的环境质量标准和管控要求，报市人民政府批准后公布实施。 -/
def norm_666ea80f18bf_16 : Norm := ⟨"市人民政府生态环境保护主管部门", "会同有关部门，根据本市经济社会发展和生态环境保护等需要，划定大气、水、噪声等功能区划，明确相应的环境质量标准和管控要求，报市人民政府批准后公布实施", .require⟩
theorem cases_666ea80f18bf_16 : Cases norm_666ea80f18bf_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府生态环境主管部门应当会同自然资源规划、水行政主管部门、相关县（区）人民政府确定跨行政区域河流交接断面，制定交接断面水质阶段性控制目标，明确上下游水质交接、左右岸共同治理责任。 -/
def norm_666ea80f18bf_32 : Norm := ⟨"市人民政府生态环境主管部门", "会同自然资源规划、水行政主管部门、相关县（区）人民政府确定跨行政区域河流交接断面，制定交接断面水质阶段性控制目标，明确上下游水质交接、左右岸共同治理责任", .require⟩
theorem cases_666ea80f18bf_32 : Cases norm_666ea80f18bf_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求排放污染物，依法开展自行监测，保存原始监测记录并向社会公开监测结果，建立健全污染防治管理制度，落实排污单位主体责任。 -/
def norm_666ea80f18bf_40 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照排污许可证的要求排放污染物，依法开展自行监测，保存原始监测记录并向社会公开监测结果，建立健全污染防治管理制度，落实排污单位主体责任", .require⟩
theorem cases_666ea80f18bf_40 : Cases norm_666ea80f18bf_40 .aligned .opposed := obligation _ _

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
-/
/- 原文节选　第十八条　饲养犬只的个人应当具有完全民事行为能力，在本市有固定居住场所。 -/
def norm_b4919a16664c_18 : Norm := ⟨"饲养犬只的个人", "具有完全民事行为能力，在本市有固定居住场所", .require⟩
theorem cases_b4919a16664c_18 : Cases norm_b4919a16664c_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　饲养犬只的单位应当能够独立承担法律责任，配备犬笼、犬舍、围墙等封闭安全防护设施，安排专人饲养和管理犬只。 -/
def norm_b4919a16664c_19 : Norm := ⟨"饲养犬只的单位", "能够独立承担法律责任，配备犬笼、犬舍、围墙等封闭安全防护设施，安排专人饲养和管理犬只", .require⟩
theorem cases_b4919a16664c_19 : Cases norm_b4919a16664c_19 .aligned .opposed := obligation _ _

/- 《西宁市出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efc43a625b2c
-/
/- 原文节选　第二十条　任何单位和个人不得伪造、涂改、转让、出租或者使用伪造、涂改、转让、出租的道路运输经营许可证、道路运输证。 -/
def norm_8dfa612722eb_20 : Norm := ⟨"任何单位和个人", "伪造、涂改、转让、出租或者使用伪造、涂改、转让、出租的道路运输经营许可证、道路运输证", .forbid⟩
theorem cases_8dfa612722eb_20 : Cases norm_8dfa612722eb_20 .opposed .aligned := prohibition _ _

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
-/
/- 原文节选　第二十二条　南北山绿化主管部门和市林草主管部门应当建立南北山林业有害生物疫情监测预报网络，编制灾害事件应急预案，健全林业有害生物预警预防控制体系。 -/
def norm_313ea1f1c963_22 : Norm := ⟨"南北山绿化主管部门和市林草主管部门", "建立南北山林业有害生物疫情监测预报网络，编制灾害事件应急预案，健全林业有害生物预警预防控制体系", .require⟩
theorem cases_313ea1f1c963_22 : Cases norm_313ea1f1c963_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　林草主管部门应当加强南北山绿化规划区域内的林木资源和野生动植物资源的保护，及时制止和查处侵占林地、破坏林木和绿化基础设施等违法行为。 -/
def norm_313ea1f1c963_23 : Norm := ⟨"林草主管部门", "加强南北山绿化规划区域内的林木资源和野生动植物资源的保护，及时制止和查处侵占林地、破坏林木和绿化基础设施等违法行为", .require⟩
theorem cases_313ea1f1c963_23 : Cases norm_313ea1f1c963_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水务主管部门应当按照有关规定统筹安排绿化和农业用水，保障南北山绿化用水。 -/
def norm_313ea1f1c963_24 : Norm := ⟨"水务主管部门", "按照有关规定统筹安排绿化和农业用水，保障南北山绿化用水", .require⟩
theorem cases_313ea1f1c963_24 : Cases norm_313ea1f1c963_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　水务和自然资源规划主管部门应当指导和协助承包方做好防汛抗旱工作和地质灾害预防工作。 -/
def norm_313ea1f1c963_25 : Norm := ⟨"水务和自然资源规划主管部门", "指导和协助承包方做好防汛抗旱工作和地质灾害预防工作", .require⟩
theorem cases_313ea1f1c963_25 : Cases norm_313ea1f1c963_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　南北山绿化主管部门应当会同文物等主管部门依法保护南北山绿化规划区域内的自然、人文景观和文化遗产。 -/
def norm_313ea1f1c963_26 : Norm := ⟨"南北山绿化主管部门", "会同文物等主管部门依法保护南北山绿化规划区域内的自然、人文景观和文化遗产", .require⟩
theorem cases_313ea1f1c963_26 : Cases norm_313ea1f1c963_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　南北山绿化主管部门应当会同有关部门制定南北山绿化规划区域内的安全管理制度，加强休闲游览安全管理，逐步完善服务设施。 -/
def norm_313ea1f1c963_27 : Norm := ⟨"南北山绿化主管部门", "会同有关部门制定南北山绿化规划区域内的安全管理制度，加强休闲游览安全管理，逐步完善服务设施", .require⟩
theorem cases_313ea1f1c963_27 : Cases norm_313ea1f1c963_27 .aligned .opposed := obligation _ _

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
-/
/- 原文节选　第十条　建设单位应当按照规定将噪声污染防治费用列入工程造价，在施工合同中明确施工单位的噪声污染防治责任。 -/
def norm_c2cb99ba4d3c_10 : Norm := ⟨"建设单位", "按照规定将噪声污染防治费用列入工程造价，在施工合同中明确施工单位的噪声污染防治责任", .require⟩
theorem cases_c2cb99ba4d3c_10 : Cases norm_c2cb99ba4d3c_10 .aligned .opposed := obligation _ _

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
-/
/- 原文节选　第十二条　城乡规划组织编制机关应当委托具有相应资质等级的规划设计单位承担城乡规划的具体编制工作。 -/
def norm_162beafa22b5_12 : Norm := ⟨"城乡规划组织编制机关", "委托具有相应资质等级的规划设计单位承担城乡规划的具体编制工作", .require⟩
theorem cases_162beafa22b5_12 : Cases norm_162beafa22b5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　自然资源规划主管部门不得在城乡规划确定的建设用地范围以外作出规划许可。 -/
def norm_162beafa22b5_17 : Norm := ⟨"自然资源规划主管部门", "在城乡规划确定的建设用地范围以外作出规划许可", .forbid⟩
theorem cases_162beafa22b5_17 : Cases norm_162beafa22b5_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　建设单位应当依据自然资源规划主管部门提出的规划条件编制修建性详细规划或者规划方案。 -/
def norm_162beafa22b5_21 : Norm := ⟨"建设单位", "依据自然资源规划主管部门提出的规划条件编制修建性详细规划或者规划方案", .require⟩
theorem cases_162beafa22b5_21 : Cases norm_162beafa22b5_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当建立城乡规划督察制度。 -/
def norm_162beafa22b5_38 : Norm := ⟨"市人民政府", "建立城乡规划督察制度", .require⟩
theorem cases_162beafa22b5_38 : Cases norm_162beafa22b5_38 .aligned .opposed := obligation _ _

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
-/
/- 原文节选　第二十二条　城市供水主管部门应当制定城市供水突发事件应急预案。 -/
def norm_a9b90ffd6e59_22 : Norm := ⟨"城市供水主管部门", "制定城市供水突发事件应急预案", .require⟩
theorem cases_a9b90ffd6e59_22 : Cases norm_a9b90ffd6e59_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市供水主管部门应当建立健全城市供水水质检查和督察制度，加强对供水水质的监督检查，并向社会公布城市供水水质监督检查年度报告。 -/
def norm_a9b90ffd6e59_23 : Norm := ⟨"城市供水主管部门", "建立健全城市供水水质检查和督察制度，加强对供水水质的监督检查，并向社会公布城市供水水质监督检查年度报告", .require⟩
theorem cases_a9b90ffd6e59_23 : Cases norm_a9b90ffd6e59_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供水企业应当保持不间断供水。 -/
def norm_a9b90ffd6e59_25 : Norm := ⟨"供水企业", "保持不间断供水", .require⟩
theorem cases_a9b90ffd6e59_25 : Cases norm_a9b90ffd6e59_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市供水主管部门应当建立供水企业、用户信用记录，将供水企业经营服务违法行为以及用户恶意欠缴水费的行为纳入信用记录。 -/
def norm_a9b90ffd6e59_35 : Norm := ⟨"城市供水主管部门", "建立供水企业、用户信用记录，将供水企业经营服务违法行为以及用户恶意欠缴水费的行为纳入信用记录", .require⟩
theorem cases_a9b90ffd6e59_35 : Cases norm_a9b90ffd6e59_35 .aligned .opposed := obligation _ _

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
-/
/- 原文节选　第十二条　市园林绿化行政主管部门应当会同市规划行政主管部门确定永久保护绿地，向社会公布，并在永久保护绿地的显著位置设立告示牌。 -/
def norm_1afd785b7837_12 : Norm := ⟨"市园林绿化行政主管部门", "会同市规划行政主管部门确定永久保护绿地，向社会公布，并在永久保护绿地的显著位置设立告示牌", .require⟩
theorem cases_1afd785b7837_12 : Cases norm_1afd785b7837_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得擅自砍伐、移植城市园林树木，占用和临时占用城市园林绿地。 -/
def norm_1afd785b7837_27 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植城市园林树木，占用和临时占用城市园林绿地", .forbid⟩
theorem cases_1afd785b7837_27 : Cases norm_1afd785b7837_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　市园林绿化行政主管部门应当对古树名木及古树后备资源进行调查、鉴定、定级、登记、编号，建立档案，设立标志，并按照规定备案。 -/
def norm_1afd785b7837_32 : Norm := ⟨"市园林绿化行政主管部门", "对古树名木及古树后备资源进行调查、鉴定、定级、登记、编号，建立档案，设立标志，并按照规定备案", .require⟩
theorem cases_1afd785b7837_32 : Cases norm_1afd785b7837_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市园林绿化行政主管部门应当建立健全城市园林绿化建设和养护管理制度，制定城市园林绿化导则，细化相关标准和技术规范，加强行业监督和技术指导。 -/
def norm_1afd785b7837_36 : Norm := ⟨"市园林绿化行政主管部门", "建立健全城市园林绿化建设和养护管理制度，制定城市园林绿化导则，细化相关标准和技术规范，加强行业监督和技术指导", .require⟩
theorem cases_1afd785b7837_36 : Cases norm_1afd785b7837_36 .aligned .opposed := obligation _ _

/- 《西宁市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019443a064176cde
-/
/- 原文节选　第七条　市城乡建设部门应当会同市发展改革、自然资源和规划等有关部门组织编制管廊专项规划，报市人民政府批准后公布实施。 -/
def norm_fc1a75d9e9cf_7 : Norm := ⟨"市城乡建设部门", "会同市发展改革、自然资源和规划等有关部门组织编制管廊专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_fc1a75d9e9cf_7 : Cases norm_fc1a75d9e9cf_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　管廊运营管理单位应当与入廊管线单位签订入廊协议，明确入廊管线的种类、时间、费用以及各方权利义务等内容。 -/
def norm_fc1a75d9e9cf_20 : Norm := ⟨"管廊运营管理单位", "与入廊管线单位签订入廊协议，明确入廊管线的种类、时间、费用以及各方权利义务等内容", .require⟩
theorem cases_fc1a75d9e9cf_20 : Cases norm_fc1a75d9e9cf_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　管廊运营管理单位应当建立标准统一、信息共享、动态更新、综合利用的管廊运营维护管理系统，逐步实现管廊实时动态监测，保障入廊管线安全运行，并及时接入市级相关信息化管理平台。 -/
def norm_fc1a75d9e9cf_23 : Norm := ⟨"管廊运营管理单位", "建立标准统一、信息共享、动态更新、综合利用的管廊运营维护管理系统，逐步实现管廊实时动态监测，保障入廊管线安全运行，并及时接入市级相关信息化管理平台", .require⟩
theorem cases_fc1a75d9e9cf_23 : Cases norm_fc1a75d9e9cf_23 .aligned .opposed := obligation _ _

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
-/
/- 原文节选　第十一条　房地产开发企业应当持人民政府住房保障房产主管部门出具的项目资本金缴存通知，在银行设立资本金专户，并足额缴存资本金。 -/
def norm_9fb75a0608cc_11 : Norm := ⟨"房地产开发企业", "持人民政府住房保障房产主管部门出具的项目资本金缴存通知，在银行设立资本金专户，并足额缴存资本金", .require⟩
theorem cases_9fb75a0608cc_11 : Cases norm_9fb75a0608cc_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　房地产开发企业及代理销售机构不得进行虚假广告宣传。 -/
def norm_9fb75a0608cc_23 : Norm := ⟨"房地产开发企业及代理销售机构", "进行虚假广告宣传", .forbid⟩
theorem cases_9fb75a0608cc_23 : Cases norm_9fb75a0608cc_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　房地产开发企业应当在商品房交付使用时，向买受人提供住宅质量保证书和住宅使用说明书。 -/
def norm_9fb75a0608cc_29 : Norm := ⟨"房地产开发企业", "在商品房交付使用时，向买受人提供住宅质量保证书和住宅使用说明书", .require⟩
theorem cases_9fb75a0608cc_29 : Cases norm_9fb75a0608cc_29 .aligned .opposed := obligation _ _

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
-/
/- 原文节选　第五条　市人民政府应当建立统一有效、分工明确的监管治理体系，并加强整体统筹协调。 -/
def norm_28e72d5853b2_5 : Norm := ⟨"市人民政府", "建立统一有效、分工明确的监管治理体系，并加强整体统筹协调", .require⟩
theorem cases_28e72d5853b2_5 : Cases norm_28e72d5853b2_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当加强与周边市（州）的大气污染联防联控工作，建立重大污染事项通报制度，逐步实现重大监测信息和污染防治技术共享，推进区域联防联控与应急联动。 -/
def norm_28e72d5853b2_10 : Norm := ⟨"市人民政府", "加强与周边市（州）的大气污染联防联控工作，建立重大污染事项通报制度，逐步实现重大监测信息和污染防治技术共享，推进区域联防联控与应急联动", .require⟩
theorem cases_28e72d5853b2_10 : Cases norm_28e72d5853b2_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生态环境主管部门应当建立和完善大气环境质量监测网络，组织开展大气环境质量和污染源监测。 -/
def norm_28e72d5853b2_18 : Norm := ⟨"生态环境主管部门", "建立和完善大气环境质量监测网络，组织开展大气环境质量和污染源监测", .require⟩
theorem cases_28e72d5853b2_18 : Cases norm_28e72d5853b2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市工业和信息化主管部门应当根据本市国土空间总体规划，按照大气污染防治要求，制定经营性煤炭堆场和民用煤配送网点的布局和总量控制计划。 -/
def norm_28e72d5853b2_26 : Norm := ⟨"市工业和信息化主管部门", "根据本市国土空间总体规划，按照大气污染防治要求，制定经营性煤炭堆场和民用煤配送网点的布局和总量控制计划", .require⟩
theorem cases_28e72d5853b2_26 : Cases norm_28e72d5853b2_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得生产、销售或者进口污染物排放超过规定排放标准的机动车和非道路移动机械。 -/
def norm_28e72d5853b2_30 : Norm := ⟨"任何单位和个人", "生产、销售或者进口污染物排放超过规定排放标准的机动车和非道路移动机械", .forbid⟩
theorem cases_28e72d5853b2_30 : Cases norm_28e72d5853b2_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　机动车维修企业应当经交通运输主管部门备案，并按照国家有关标准和技术规范对排气污染机动车进行维修，使维修后的机动车达到规定的排放标准。 -/
def norm_28e72d5853b2_35 : Norm := ⟨"机动车维修企业", "经交通运输主管部门备案，并按照国家有关标准和技术规范对排气污染机动车进行维修，使维修后的机动车达到规定的排放标准", .require⟩
theorem cases_28e72d5853b2_35 : Cases norm_28e72d5853b2_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　机动车排气污染检验机构应当按照规定的检测方法和技术规范进行检测，建立检验数据传输网络，并向生态环境主管部门实时传送检验数据。 -/
def norm_28e72d5853b2_36 : Norm := ⟨"机动车排气污染检验机构", "按照规定的检测方法和技术规范进行检测，建立检验数据传输网络，并向生态环境主管部门实时传送检验数据", .require⟩
theorem cases_28e72d5853b2_36 : Cases norm_28e72d5853b2_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城管主管部门应当制定道路清扫冲洗保洁标准。 -/
def norm_28e72d5853b2_44 : Norm := ⟨"城管主管部门", "制定道路清扫冲洗保洁标准", .require⟩
theorem cases_28e72d5853b2_44 : Cases norm_28e72d5853b2_44 .aligned .opposed := obligation _ _

/- 《西宁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019f07250cce707c
-/
/- 原文节选　第九条　生产经营单位应当建立健全并落实安全风险分级管控制度，进行安全风险辨识、评估和分级，按照风险等级编制安全风险分级管控清单，落实分级管控措施。 -/
def norm_19e1887cc19d_9 : Norm := ⟨"生产经营单位", "建立健全并落实安全风险分级管控制度，进行安全风险辨识、评估和分级，按照风险等级编制安全风险分级管控清单，落实分级管控措施", .require⟩
theorem cases_19e1887cc19d_9 : Cases norm_19e1887cc19d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　生产经营单位应当建立健全并落实生产安全事故隐患排查治理制度，采取技术、管理措施，及时发现并消除事故隐患。 -/
def norm_19e1887cc19d_10 : Norm := ⟨"生产经营单位", "建立健全并落实生产安全事故隐患排查治理制度，采取技术、管理措施，及时发现并消除事故隐患", .require⟩
theorem cases_19e1887cc19d_10 : Cases norm_19e1887cc19d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生产经营单位应当关注从业人员的身体、心理状况和行为习惯，采取调整工作岗位、安排休假、心理疏导、精神慰藉等方式，加强对从业人员的关怀，严格落实岗位安全生产责任，防范从业人员行为异常导致事故发生。 -/
def norm_19e1887cc19d_11 : Norm := ⟨"生产经营单位", "关注从业人员的身体、心理状况和行为习惯，采取调整工作岗位、安排休假、心理疏导、精神慰藉等方式，加强对从业人员的关怀，严格落实岗位安全生产责任，防范从业人员行为异常导致事故发生", .require⟩
theorem cases_19e1887cc19d_11 : Cases norm_19e1887cc19d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生产经营单位不得将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人。 -/
def norm_19e1887cc19d_13 : Norm := ⟨"生产经营单位", "将生产经营项目、场所、设备发包或者出租给不具备安全生产条件或者相应资质的单位或者个人", .forbid⟩
theorem cases_19e1887cc19d_13 : Cases norm_19e1887cc19d_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十四条　生产经营单位应当及时落实具备国家规定资质条件的承担安全评价、认证、检测、检验职责的机构依法提出的事故预防、隐患整改意见。 -/
def norm_19e1887cc19d_14 : Norm := ⟨"生产经营单位", "及时落实具备国家规定资质条件的承担安全评价、认证、检测、检验职责的机构依法提出的事故预防、隐患整改意见", .require⟩
theorem cases_19e1887cc19d_14 : Cases norm_19e1887cc19d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　生产经营单位应当对涉及安全生产的设备设施进行经常性维护、保养，并定期检测，保证正常运转。 -/
def norm_19e1887cc19d_15 : Norm := ⟨"生产经营单位", "对涉及安全生产的设备设施进行经常性维护、保养，并定期检测，保证正常运转", .require⟩
theorem cases_19e1887cc19d_15 : Cases norm_19e1887cc19d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生产经营单位应当结合本单位危险源状况、危险性分析情况和可能发生的事故特点，编制综合应急预案、专项应急预案和现场处置方案，并组织相应的应急预案演练和评估。 -/
def norm_19e1887cc19d_18 : Norm := ⟨"生产经营单位", "结合本单位危险源状况、危险性分析情况和可能发生的事故特点，编制综合应急预案、专项应急预案和现场处置方案，并组织相应的应急预案演练和评估", .require⟩
theorem cases_19e1887cc19d_18 : Cases norm_19e1887cc19d_18 .aligned .opposed := obligation _ _

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
-/
/- 原文节选　第七条　市市容环境卫生行政主管部门应当会同区（县）人民政府及其有关部门，根据国家和本省的有关规定，结合实际制定本市及所属县的城市容貌和环境卫生标准，报市人民政府批准后公布实施。 -/
def norm_c1b654bc03ab_7 : Norm := ⟨"市市容环境卫生行政主管部门", "会同区（县）人民政府及其有关部门，根据国家和本省的有关规定，结合实际制定本市及所属县的城市容貌和环境卫生标准，报市人民政府批准后公布实施", .require⟩
theorem cases_c1b654bc03ab_7 : Cases norm_c1b654bc03ab_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　单位和个人不得擅自在道路两侧和其他公共场所堆放物料，搭建建筑物、构筑物或者其他设施。 -/
def norm_c1b654bc03ab_16 : Norm := ⟨"单位和个人", "擅自在道路两侧和其他公共场所堆放物料，搭建建筑物、构筑物或者其他设施", .forbid⟩
theorem cases_c1b654bc03ab_16 : Cases norm_c1b654bc03ab_16 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　单位和个人应当按照规定密闭、分类收集、运输和处理各类垃圾，并按照规定的时间清运到指定的场所，做到日产日清。 -/
def norm_c1b654bc03ab_30 : Norm := ⟨"单位和个人", "按照规定密闭、分类收集、运输和处理各类垃圾，并按照规定的时间清运到指定的场所，做到日产日清", .require⟩
theorem cases_c1b654bc03ab_30 : Cases norm_c1b654bc03ab_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市容环境卫生行政主管部门应当按照国家标准组织建设或者督促有关单位建设水冲式或者节能环保式公共厕所。 -/
def norm_c1b654bc03ab_39 : Norm := ⟨"市容环境卫生行政主管部门", "按照国家标准组织建设或者督促有关单位建设水冲式或者节能环保式公共厕所", .require⟩
theorem cases_c1b654bc03ab_39 : Cases norm_c1b654bc03ab_39 .aligned .opposed := obligation _ _

/- 《西宁市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f10959292252
-/
/- 原文节选　第十条　任何单位和个人应当依法使用市政设施，有权对盗窃、损坏、侵占以及其他影响市政设施正常使用的行为进行劝阻和举报。 -/
def norm_972e51a6eb71_10 : Norm := ⟨"任何单位和个人", "依法使用市政设施，有权对盗窃、损坏、侵占以及其他影响市政设施正常使用的行为进行劝阻和举报", .require⟩
theorem cases_972e51a6eb71_10 : Cases norm_972e51a6eb71_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市政设施管理维护机构和养护维修单位应当根据相关技术规范，加强日常巡查，定期养护维修市政设施，并接受市、县（区）市政设施行政主管部门的监督、检查，保障市政设施正常运行。 -/
def norm_972e51a6eb71_22 : Norm := ⟨"市政设施管理维护机构和养护维修单位", "根据相关技术规范，加强日常巡查，定期养护维修市政设施，并接受市、县（区）市政设施行政主管部门的监督、检查，保障市政设施正常运行", .require⟩
theorem cases_972e51a6eb71_22 : Cases norm_972e51a6eb71_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市政设施管理维护机构和养护维修单位应当按照市政设施养护技术规范，建立市政设施养护技术档案，确保技术档案资料的真实、准确、完整。 -/
def norm_972e51a6eb71_25 : Norm := ⟨"市政设施管理维护机构和养护维修单位", "按照市政设施养护技术规范，建立市政设施养护技术档案，确保技术档案资料的真实、准确、完整", .require⟩
theorem cases_972e51a6eb71_25 : Cases norm_972e51a6eb71_25 .aligned .opposed := obligation _ _

/- 《西宁市建设工程抗震设防要求和地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d0c13ec81e49
-/
/- 原文节选　第八条　各区（县）人民政府及有关部门应当加强对农村民居建设工作的监督管理，指导村民建设具有抗震性能的房屋。 -/
def norm_1d9a8cfb5862_8 : Norm := ⟨"各区（县）人民政府及有关部门", "加强对农村民居建设工作的监督管理，指导村民建设具有抗震性能的房屋", .require⟩
theorem cases_1d9a8cfb5862_8 : Cases norm_1d9a8cfb5862_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　地震安全性评价单位不得以其他单位的名义或者允许其他单位以本单位的名义承揽地震安全性评价业务。 -/
def norm_1d9a8cfb5862_13 : Norm := ⟨"地震安全性评价单位", "以其他单位的名义或者允许其他单位以本单位的名义承揽地震安全性评价业务", .forbid⟩
theorem cases_1d9a8cfb5862_13 : Cases norm_1d9a8cfb5862_13 .opposed .aligned := prohibition _ _

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
-/
/- 原文节选　第九条　市人民政府发展改革部门应当会同工业和信息化、自然资源和规划、生态环境、农业农村、林业和草原等部门，编制建设示范中心城市专项规划和实施方案，报市人民政府批准后实施。 -/
def norm_97d706d20909_9 : Norm := ⟨"市人民政府发展改革部门", "会同工业和信息化、自然资源和规划、生态环境、农业农村、林业和草原等部门，编制建设示范中心城市专项规划和实施方案，报市人民政府批准后实施", .require⟩
theorem cases_97d706d20909_9 : Cases norm_97d706d20909_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府及其有关部门应当加强与省内清洁能源富集区域的沟通协作，推动绿电入宁通道建设和能源基础设施互联互通，扩大跨地区清洁能源入宁消纳规模。 -/
def norm_97d706d20909_14 : Norm := ⟨"市人民政府及其有关部门", "加强与省内清洁能源富集区域的沟通协作，推动绿电入宁通道建设和能源基础设施互联互通，扩大跨地区清洁能源入宁消纳规模", .require⟩
theorem cases_97d706d20909_14 : Cases norm_97d706d20909_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府发展改革部门应当根据省级储能规划和要求，科学布局储能，引导企业在电力负荷中心或者新能源富集区投资建设储能电站，加强与电网调度系统的协同运行。 -/
def norm_97d706d20909_18 : Norm := ⟨"市人民政府发展改革部门", "根据省级储能规划和要求，科学布局储能，引导企业在电力负荷中心或者新能源富集区投资建设储能电站，加强与电网调度系统的协同运行", .require⟩
theorem cases_97d706d20909_18 : Cases norm_97d706d20909_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　园区管理机构应当联合电力企业推进重点行业、传统产业、高载能企业等用能转型，通过虚拟电厂和微电网等形式合理调配电力资源，实施节能改造、能效提升等节能降碳措施，系统推进工业领域用能绿色低碳转型，建设零碳产业园区。 -/
def norm_97d706d20909_22 : Norm := ⟨"园区管理机构", "联合电力企业推进重点行业、传统产业、高载能企业等用能转型，通过虚拟电厂和微电网等形式合理调配电力资源，实施节能改造、能效提升等节能降碳措施，系统推进工业领域用能绿色低碳转型，建设零碳产业园区", .require⟩
theorem cases_97d706d20909_22 : Cases norm_97d706d20909_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当加强源网荷储一体化新型电力系统创新平台建设。 -/
def norm_97d706d20909_30 : Norm := ⟨"市人民政府", "加强源网荷储一体化新型电力系统创新平台建设", .require⟩
theorem cases_97d706d20909_30 : Cases norm_97d706d20909_30 .aligned .opposed := obligation _ _

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
-/
/- 原文节选　第十七条　市人民政府应当推进智慧城市建设，综合运用现代科学技术、整合信息资源、统筹业务应用系统，加强城市规划、建设和管理方面的信息化支撑和大数据应用，促进城市和谐、可持续发展。 -/
def norm_1445905ad4fa_17 : Norm := ⟨"市人民政府", "推进智慧城市建设，综合运用现代科学技术、整合信息资源、统筹业务应用系统，加强城市规划、建设和管理方面的信息化支撑和大数据应用，促进城市和谐、可持续发展", .require⟩
theorem cases_1445905ad4fa_17 : Cases norm_1445905ad4fa_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　国家机关和使用财政资金的其他组织应当优先采购列入节能产品、设备政府采购名录中的产品、设备，使用低碳、节能、节水、节地、节材和有利于保护环境的产品以及再生产品，节约使用办公用品。 -/
def norm_1445905ad4fa_35 : Norm := ⟨"国家机关和使用财政资金的其他组织", "优先采购列入节能产品、设备政府采购名录中的产品、设备，使用低碳、节能、节水、节地、节材和有利于保护环境的产品以及再生产品，节约使用办公用品", .require⟩
theorem cases_1445905ad4fa_35 : Cases norm_1445905ad4fa_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当建立绿色发展指标体系。 -/
def norm_1445905ad4fa_37 : Norm := ⟨"市人民政府", "建立绿色发展指标体系", .require⟩
theorem cases_1445905ad4fa_37 : Cases norm_1445905ad4fa_37 .aligned .opposed := obligation _ _

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
-/
/- 原文节选　第八条　技术交易当事人应当依照《中华人民共和国合同法》的规定订立技术合同。 -/
def norm_c66e1fa99fdb_8 : Norm := ⟨"技术交易当事人", "依照《中华人民共和国合同法》的规定订立技术合同", .require⟩
theorem cases_c66e1fa99fdb_8 : Cases norm_c66e1fa99fdb_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　转让职务技术成果的单位应当从技术交易的净收入中提取不低于百分之二十比例，奖励直接参加技术研究、开发、咨询和服务的人员。 -/
def norm_c66e1fa99fdb_25 : Norm := ⟨"转让职务技术成果的单位", "从技术交易的净收入中提取不低于百分之二十比例，奖励直接参加技术研究、开发、咨询和服务的人员", .require⟩
theorem cases_c66e1fa99fdb_25 : Cases norm_c66e1fa99fdb_25 .aligned .opposed := obligation _ _

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
-/
/- 原文节选　第十五条　卫生健康主管部门应当组织医疗机构开展对吸烟有害健康的干预工作，设立咨询热线，开展咨询服务。 -/
def norm_6468c4915423_15 : Norm := ⟨"卫生健康主管部门", "组织医疗机构开展对吸烟有害健康的干预工作，设立咨询热线，开展咨询服务", .require⟩
theorem cases_6468c4915423_15 : Cases norm_6468c4915423_15 .aligned .opposed := obligation _ _

/- 《西宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d2473f95425de
-/
/- 原文节选　第八条　单位和个人应当遵守法律法规、公序良俗和文明行为规范，做到爱国敬业、明礼崇德、团结友善、勤俭自强、包容诚信、务实创新。 -/
def norm_c36ce0762149_8 : Norm := ⟨"单位和个人", "遵守法律法规、公序良俗和文明行为规范，做到爱国敬业、明礼崇德、团结友善、勤俭自强、包容诚信、务实创新", .require⟩
theorem cases_c36ce0762149_8 : Cases norm_c36ce0762149_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　单位和个人应当遵守生态保护法律法规，履行生态文明、绿色发展义务。 -/
def norm_c36ce0762149_22 : Norm := ⟨"单位和个人", "遵守生态保护法律法规，履行生态文明、绿色发展义务", .require⟩
theorem cases_c36ce0762149_22 : Cases norm_c36ce0762149_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　网信等部门应当加强网络空间治理，净化网络环境，推动网络文明建设。 -/
def norm_c36ce0762149_26 : Norm := ⟨"网信等部门", "加强网络空间治理，净化网络环境，推动网络文明建设", .require⟩
theorem cases_c36ce0762149_26 : Cases norm_c36ce0762149_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　教育行政主管部门和教育机构应当将文明行为教育纳入教育教学内容，建立健全校园文明公约，创建文明校园。 -/
def norm_c36ce0762149_27 : Norm := ⟨"教育行政主管部门和教育机构", "将文明行为教育纳入教育教学内容，建立健全校园文明公约，创建文明校园", .require⟩
theorem cases_c36ce0762149_27 : Cases norm_c36ce0762149_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市管理行政主管部门应当完善市容环境管理网络，加强生活垃圾分类处理、污水处理设施和公共厕所的建设，对城市管理中的不文明行为加强监管，及时制止，依法查处。 -/
def norm_c36ce0762149_28 : Norm := ⟨"城市管理行政主管部门", "完善市容环境管理网络，加强生活垃圾分类处理、污水处理设施和公共厕所的建设，对城市管理中的不文明行为加强监管，及时制止，依法查处", .require⟩
theorem cases_c36ce0762149_28 : Cases norm_c36ce0762149_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公安机关应当在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，加强法治教育，制止和纠正不文明行为。 -/
def norm_c36ce0762149_29 : Norm := ⟨"公安机关", "在依法打击违法犯罪、开展治安防范、处置矛盾纠纷的过程中，加强法治教育，制止和纠正不文明行为", .require⟩
theorem cases_c36ce0762149_29 : Cases norm_c36ce0762149_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　交通运输行政主管部门应当加强对公交车、出租车驾驶员的文明行为规范教育，提高从业者职业道德和文明素质，提升文明服务水平。 -/
def norm_c36ce0762149_30 : Norm := ⟨"交通运输行政主管部门", "加强对公交车、出租车驾驶员的文明行为规范教育，提高从业者职业道德和文明素质，提升文明服务水平", .require⟩
theorem cases_c36ce0762149_30 : Cases norm_c36ce0762149_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　卫生健康行政主管部门和医疗卫生机构应当推进医疗卫生行业文明建设，将文明行医纳入医疗卫生管理工作规范，加强医护人员医德医风建设，优化服务流程，促进医患沟通，维护良好就医环境。 -/
def norm_c36ce0762149_31 : Norm := ⟨"卫生健康行政主管部门和医疗卫生机构", "推进医疗卫生行业文明建设，将文明行医纳入医疗卫生管理工作规范，加强医护人员医德医风建设，优化服务流程，促进医患沟通，维护良好就医环境", .require⟩
theorem cases_c36ce0762149_31 : Cases norm_c36ce0762149_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　执法人员应当严格、规范、公正、文明执法。 -/
def norm_c36ce0762149_41 : Norm := ⟨"执法人员", "严格、规范、公正、文明执法", .require⟩
theorem cases_c36ce0762149_41 : Cases norm_c36ce0762149_41 .aligned .opposed := obligation _ _

/- 《西宁市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192700a348173d0
-/
/- 原文节选　第六条　旅游市场行业组织应当加强行业自律，建立行业诚信规则和诚信档案，发挥提供服务、规范行为等作用，维护行业合法权益和公平竞争，并接受文化旅游、民政等主管部门的指导和监督。 -/
def norm_282bce5024c0_6 : Norm := ⟨"旅游市场行业组织", "加强行业自律，建立行业诚信规则和诚信档案，发挥提供服务、规范行为等作用，维护行业合法权益和公平竞争，并接受文化旅游、民政等主管部门的指导和监督", .require⟩
theorem cases_282bce5024c0_6 : Cases norm_282bce5024c0_6 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　文化旅游主管部门应当依法加强旅游市场诚信体系建设，对旅游市场严重失信主体适当提高抽查比例和频次，纳入重点监管对象，并依法开展失信惩戒。 -/
def norm_282bce5024c0_19 : Norm := ⟨"文化旅游主管部门", "依法加强旅游市场诚信体系建设，对旅游市场严重失信主体适当提高抽查比例和频次，纳入重点监管对象，并依法开展失信惩戒", .require⟩
theorem cases_282bce5024c0_19 : Cases norm_282bce5024c0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得以提供交通、餐饮、住宿、免费导游、优惠门票等服务为由，非法拦截车辆，纠缠、围堵旅游者，诱导或者强迫消费。 -/
def norm_282bce5024c0_29 : Norm := ⟨"任何单位和个人", "以提供交通、餐饮、住宿、免费导游、优惠门票等服务为由，非法拦截车辆，纠缠、围堵旅游者，诱导或者强迫消费", .forbid⟩
theorem cases_282bce5024c0_29 : Cases norm_282bce5024c0_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　旅游经营者应当承担旅游安全的主体责任，加强安全管理，建立健全安全管理制度，关注安全风险预警和提示，对直接为旅游者提供服务的从业人员开展经常性应急救助技能培训，妥善应对旅游突发事件。 -/
def norm_282bce5024c0_34 : Norm := ⟨"旅游经营者", "承担旅游安全的主体责任，加强安全管理，建立健全安全管理制度，关注安全风险预警和提示，对直接为旅游者提供服务的从业人员开展经常性应急救助技能培训，妥善应对旅游突发事件", .require⟩
theorem cases_282bce5024c0_34 : Cases norm_282bce5024c0_34 .aligned .opposed := obligation _ _

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
-/
/- 原文节选　第五条　市人民政府应当加强有诉必应马上办工作保障，研究办理、协调解决疑难复杂诉求，统筹解决工作中的重大问题，加强监督检查，督促责任落实。 -/
def norm_2940e00c9d87_5 : Norm := ⟨"市人民政府", "加强有诉必应马上办工作保障，研究办理、协调解决疑难复杂诉求，统筹解决工作中的重大问题，加强监督检查，督促责任落实", .require⟩
theorem cases_2940e00c9d87_5 : Cases norm_2940e00c9d87_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　承办单位应当建立健全本单位有诉必应马上办工作机制，规范和优化工作流程，依法及时办理诉求。 -/
def norm_2940e00c9d87_12 : Norm := ⟨"承办单位", "建立健全本单位有诉必应马上办工作机制，规范和优化工作流程，依法及时办理诉求", .require⟩
theorem cases_2940e00c9d87_12 : Cases norm_2940e00c9d87_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市政务服务主管部门应当在保守国家秘密、工作秘密和保护商业秘密、个人隐私的前提下，运用大数据、云计算、人工智能等技术，对相关诉求数据进行动态监测、汇总分析，为基层治理提供科学决策、精准施策的建议。 -/
def norm_2940e00c9d87_24 : Norm := ⟨"市政务服务主管部门", "在保守国家秘密、工作秘密和保护商业秘密、个人隐私的前提下，运用大数据、云计算、人工智能等技术，对相关诉求数据进行动态监测、汇总分析，为基层治理提供科学决策、精准施策的建议", .require⟩
theorem cases_2940e00c9d87_24 : Cases norm_2940e00c9d87_24 .aligned .opposed := obligation _ _

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
-/
/- 原文节选　第六条　生态环境等主管部门应当依法保护单位和个人的环境权利。 -/
def norm_61f8618d7f65_6 : Norm := ⟨"生态环境等主管部门", "依法保护单位和个人的环境权利", .require⟩
theorem cases_61f8618d7f65_6 : Cases norm_61f8618d7f65_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　服务项目经营者应当按照法律法规的有关规定委托具有相应资质的机构编制环境影响评价文件。 -/
def norm_61f8618d7f65_11 : Norm := ⟨"服务项目经营者", "按照法律法规的有关规定委托具有相应资质的机构编制环境影响评价文件", .require⟩
theorem cases_61f8618d7f65_11 : Cases norm_61f8618d7f65_11 .aligned .opposed := obligation _ _

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
-/
/- 原文节选　第十九条　取水单位和个人应当依照国家技术标准安装计量设施，保证计量设施正常运行，并按照规定填报取水统计报表。 -/
def norm_87d5b40165a1_19 : Norm := ⟨"取水单位和个人", "依照国家技术标准安装计量设施，保证计量设施正常运行，并按照规定填报取水统计报表", .require⟩
theorem cases_87d5b40165a1_19 : Cases norm_87d5b40165a1_19 .aligned .opposed := obligation _ _

/- 《西宁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c6266e2ec70d4
-/
/- 原文节选　第十七条　电信业务经营者应当加强火警、指挥调度等语音、图像、数据通信专用线路的维护，保障消防通信畅通，为消防救援机构提供相关技术支撑。 -/
def norm_628a85878e3b_17 : Norm := ⟨"电信业务经营者", "加强火警、指挥调度等语音、图像、数据通信专用线路的维护，保障消防通信畅通，为消防救援机构提供相关技术支撑", .require⟩
theorem cases_628a85878e3b_17 : Cases norm_628a85878e3b_17 .aligned .opposed := obligation _ _

/- 《西宁市湟水流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194438ef0106e6d
-/
/- 原文节选　第七条　市人民政府应当对考核断面水环境质量涉及的有关县（区）开展年度考核。 -/
def norm_6ace1ba4279a_7 : Norm := ⟨"市人民政府", "对考核断面水环境质量涉及的有关县（区）开展年度考核", .require⟩
theorem cases_6ace1ba4279a_7 : Cases norm_6ace1ba4279a_7 .aligned .opposed := obligation _ _

/- 《西宁市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857ba2b0986a01
-/
/- 原文节选　第十一条　建设单位应当按照规定配置物业服务用房。 -/
def norm_0e50ab69a8e7_11 : Norm := ⟨"建设单位", "按照规定配置物业服务用房", .require⟩
theorem cases_0e50ab69a8e7_11 : Cases norm_0e50ab69a8e7_11 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　物业服务企业应当具有独立法人资格，拥有相应的专业技术人员，具备为业主提供物业管理专业服务的能力，有条件在物业管理区域设立独立核算的服务机构。 -/
def norm_0e50ab69a8e7_37 : Norm := ⟨"物业服务企业", "具有独立法人资格，拥有相应的专业技术人员，具备为业主提供物业管理专业服务的能力，有条件在物业管理区域设立独立核算的服务机构", .require⟩
theorem cases_0e50ab69a8e7_37 : Cases norm_0e50ab69a8e7_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　物业服务企业应当参加信用等级评价，按照信用评价等级提供相应的星级服务。 -/
def norm_0e50ab69a8e7_44 : Norm := ⟨"物业服务企业", "参加信用等级评价，按照信用评价等级提供相应的星级服务", .require⟩
theorem cases_0e50ab69a8e7_44 : Cases norm_0e50ab69a8e7_44 .aligned .opposed := obligation _ _

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
-/
/- 原文节选　第十三条　市城市管理主管部门应当会同市发展改革、自然资源和规划、生态环境等部门，组织编制生活垃圾分类规划，并纳入城市管理发展规划，报市人民政府批准后实施。 -/
def norm_31c67b253720_13 : Norm := ⟨"市城市管理主管部门", "会同市发展改革、自然资源和规划、生态环境等部门，组织编制生活垃圾分类规划，并纳入城市管理发展规划，报市人民政府批准后实施", .require⟩
theorem cases_31c67b253720_13 : Cases norm_31c67b253720_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市城市管理主管部门应当制定生活垃圾分类收集容器的设置和使用指南。 -/
def norm_31c67b253720_16 : Norm := ⟨"市城市管理主管部门", "制定生活垃圾分类收集容器的设置和使用指南", .require⟩
theorem cases_31c67b253720_16 : Cases norm_31c67b253720_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　产生生活垃圾的单位和个人应当依法履行生活垃圾源头减量和分类投放义务，承担生活垃圾产生者责任。 -/
def norm_31c67b253720_21 : Norm := ⟨"产生生活垃圾的单位和个人", "依法履行生活垃圾源头减量和分类投放义务，承担生活垃圾产生者责任", .require⟩
theorem cases_31c67b253720_21 : Cases norm_31c67b253720_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当根据经济社会发展水平和生活垃圾处理需要，制定并公布分地域、场所、单位的生活垃圾具体分类指导目录、工作指引和设施设置导则。 -/
def norm_31c67b253720_26 : Norm := ⟨"市人民政府", "根据经济社会发展水平和生活垃圾处理需要，制定并公布分地域、场所、单位的生活垃圾具体分类指导目录、工作指引和设施设置导则", .require⟩
theorem cases_31c67b253720_26 : Cases norm_31c67b253720_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市城市管理主管部门应当会同市大数据、商务、生态环境等主管部门建设生活垃圾分类监管信息系统，实现全流程监管，向公众提供分类投放、预约回收等查询及咨询服务，并与商务、生态环境等管理信息系统互联互通、数据资源共享。 -/
def norm_31c67b253720_44 : Norm := ⟨"市城市管理主管部门", "会同市大数据、商务、生态环境等主管部门建设生活垃圾分类监管信息系统，实现全流程监管，向公众提供分类投放、预约回收等查询及咨询服务，并与商务、生态环境等管理信息系统互联互通、数据资源共享", .require⟩
theorem cases_31c67b253720_44 : Cases norm_31c67b253720_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县（区）人民政府应当充分发挥网格长、街长、楼长以及督导员和志愿者的作用，开展生活垃圾分类宣传、指导。 -/
def norm_31c67b253720_48 : Norm := ⟨"县（区）人民政府", "充分发挥网格长、街长、楼长以及督导员和志愿者的作用，开展生活垃圾分类宣传、指导", .require⟩
theorem cases_31c67b253720_48 : Cases norm_31c67b253720_48 .aligned .opposed := obligation _ _

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
-/
/- 原文节选　第五条　市人民政府应当设立专项资金，建立电梯应急处置服务平台，保障平台正常运行。 -/
def norm_fa6a11f072a8_5 : Norm := ⟨"市人民政府", "设立专项资金，建立电梯应急处置服务平台，保障平台正常运行", .require⟩
theorem cases_fa6a11f072a8_5 : Cases norm_fa6a11f072a8_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电梯行业协会应当建立健全行业自律机制，制定行业规范，推进行业诚信体系建设，配合负责特种设备安全监督管理的部门和其他有关部门做好电梯安全监督管理工作。 -/
def norm_fa6a11f072a8_7 : Norm := ⟨"电梯行业协会", "建立健全行业自律机制，制定行业规范，推进行业诚信体系建设，配合负责特种设备安全监督管理的部门和其他有关部门做好电梯安全监督管理工作", .require⟩
theorem cases_fa6a11f072a8_7 : Cases norm_fa6a11f072a8_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　负责特种设备安全监督管理的部门和有关部门应当加强电梯安全工作的宣传教育，普及电梯安全知识，增强公众安全意识和自我保护能力。 -/
def norm_fa6a11f072a8_9 : Norm := ⟨"负责特种设备安全监督管理的部门和有关部门", "加强电梯安全工作的宣传教育，普及电梯安全知识，增强公众安全意识和自我保护能力", .require⟩
theorem cases_fa6a11f072a8_9 : Cases norm_fa6a11f072a8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　电梯销售单位应当依法开展电梯销售业务，建立检查验收和销售记录制度，对其销售的电梯及安全保护装置的安全性能负责。 -/
def norm_fa6a11f072a8_16 : Norm := ⟨"电梯销售单位", "依法开展电梯销售业务，建立检查验收和销售记录制度，对其销售的电梯及安全保护装置的安全性能负责", .require⟩
theorem cases_fa6a11f072a8_16 : Cases norm_fa6a11f072a8_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　电梯使用单位应当按照相关技术规范要求，配备电梯安全管理人员。 -/
def norm_fa6a11f072a8_21 : Norm := ⟨"电梯使用单位", "按照相关技术规范要求，配备电梯安全管理人员", .require⟩
theorem cases_fa6a11f072a8_21 : Cases norm_fa6a11f072a8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公众聚集场所和住宅小区电梯的使用单位应当为电梯配备视频监控设施，并保证正常使用。 -/
def norm_fa6a11f072a8_24 : Norm := ⟨"公众聚集场所和住宅小区电梯的使用单位", "为电梯配备视频监控设施，并保证正常使用", .require⟩
theorem cases_fa6a11f072a8_24 : Cases norm_fa6a11f072a8_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　电梯维护保养单位不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包。 -/
def norm_fa6a11f072a8_28 : Norm := ⟨"电梯维护保养单位", "将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包", .forbid⟩
theorem cases_fa6a11f072a8_28 : Cases norm_fa6a11f072a8_28 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　电梯维护保养单位应当采取电子信息化手段，加强对人员和工作过程的管理，对电梯维护保养质量和维护保养行为实施监控。 -/
def norm_fa6a11f072a8_31 : Norm := ⟨"电梯维护保养单位", "采取电子信息化手段，加强对人员和工作过程的管理，对电梯维护保养质量和维护保养行为实施监控", .require⟩
theorem cases_fa6a11f072a8_31 : Cases norm_fa6a11f072a8_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　电梯使用单位和维护保养单位应当制定电梯事故应急专项预案，使用单位每年至少演练一次，维护保养单位每季度至少演练一次。 -/
def norm_fa6a11f072a8_41 : Norm := ⟨"电梯使用单位和维护保养单位", "制定电梯事故应急专项预案，使用单位每年至少演练一次，维护保养单位每季度至少演练一次", .require⟩
theorem cases_fa6a11f072a8_41 : Cases norm_fa6a11f072a8_41 .aligned .opposed := obligation _ _

/- 《西宁市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864f23e23db
-/
/- 原文节选　第十四条　工商行政管理部门应当会同公安部门做好集贸市场的治安防范工作。 -/
def norm_bafad276c53f_14 : Norm := ⟨"工商行政管理部门", "会同公安部门做好集贸市场的治安防范工作", .require⟩
theorem cases_bafad276c53f_14 : Cases norm_bafad276c53f_14 .aligned .opposed := obligation _ _

/- 《西宁市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c
-/
/- 原文节选　第十四条　用水单位和个人应当按照国家技术标准分级安装计量设施，保证计量设施的正常运行，并按规定进行周期检验。 -/
def norm_10aa276102e6_14 : Norm := ⟨"用水单位和个人", "按照国家技术标准分级安装计量设施，保证计量设施的正常运行，并按规定进行周期检验", .require⟩
theorem cases_10aa276102e6_14 : Cases norm_10aa276102e6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　供水企业应当定期向本级人民政府水行政主管部门报送供水统计资料。 -/
def norm_10aa276102e6_16 : Norm := ⟨"供水企业", "定期向本级人民政府水行政主管部门报送供水统计资料", .require⟩
theorem cases_10aa276102e6_16 : Cases norm_10aa276102e6_16 .aligned .opposed := obligation _ _

/- 《西宁市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cfc4c1951fb7
-/
/- 原文节选　第四条　各级人民政府应当加强对防雷减灾工作的领导，组织有关部门采取有效措施，做好防雷减灾工作，提高防雷减灾的能力，保障公共安全。 -/
def norm_c9ecac3a64b9_4 : Norm := ⟨"各级人民政府", "加强对防雷减灾工作的领导，组织有关部门采取有效措施，做好防雷减灾工作，提高防雷减灾的能力，保障公共安全", .require⟩
theorem cases_c9ecac3a64b9_4 : Cases norm_c9ecac3a64b9_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　施工单位必须按照经相关主管部门同意的雷电防护工程施工图设计文件进行施工，接受相关主管部门根据施工进度进行的雷电防护工程质量监督。 -/
def norm_c9ecac3a64b9_9 : Norm := ⟨"施工单位", "按照经相关主管部门同意的雷电防护工程施工图设计文件进行施工，接受相关主管部门根据施工进度进行的雷电防护工程质量监督", .require⟩
theorem cases_c9ecac3a64b9_9 : Cases norm_c9ecac3a64b9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　雷电防护装置所有单位应当做好雷电防护装置的日常维护工作，发现问题，及时报告承担该装置检测的机构进行技术处理，并接受气象主管机构及城乡建设、应急等主管部门的监督检查。 -/
def norm_c9ecac3a64b9_12 : Norm := ⟨"雷电防护装置所有单位", "做好雷电防护装置的日常维护工作，发现问题，及时报告承担该装置检测的机构进行技术处理，并接受气象主管机构及城乡建设、应急等主管部门的监督检查", .require⟩
theorem cases_c9ecac3a64b9_12 : Cases norm_c9ecac3a64b9_12 .aligned .opposed := obligation _ _

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
-/
/- 原文节选　第九条　市市容环境卫生主管部门应当会同有关部门，依据城市总体规划和本市国民经济和社会发展规划等，制定餐厨垃圾治理规划，统筹安排餐厨垃圾收集、处置设施的布局、用地和规模。 -/
def norm_d4c7f8dc6bba_9 : Norm := ⟨"市市容环境卫生主管部门", "会同有关部门，依据城市总体规划和本市国民经济和社会发展规划等，制定餐厨垃圾治理规划，统筹安排餐厨垃圾收集、处置设施的布局、用地和规模", .require⟩
theorem cases_d4c7f8dc6bba_9 : Cases norm_d4c7f8dc6bba_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　餐厨垃圾产生单位应当于每半年的前十日内向所在地区市容环境卫生主管部门预申报备案餐厨垃圾产生基本情况并取得回执。 -/
def norm_d4c7f8dc6bba_12 : Norm := ⟨"餐厨垃圾产生单位", "于每半年的前十日内向所在地区市容环境卫生主管部门预申报备案餐厨垃圾产生基本情况并取得回执", .require⟩
theorem cases_d4c7f8dc6bba_12 : Cases norm_d4c7f8dc6bba_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市市容环境卫生主管部门应当通过招标投标等公平竞争方式作出餐厨垃圾收集、运输许可的决定，向中标企业颁发餐厨垃圾收集、运输服务许可证。 -/
def norm_d4c7f8dc6bba_16 : Norm := ⟨"市市容环境卫生主管部门", "通过招标投标等公平竞争方式作出餐厨垃圾收集、运输许可的决定，向中标企业颁发餐厨垃圾收集、运输服务许可证", .require⟩
theorem cases_d4c7f8dc6bba_16 : Cases norm_d4c7f8dc6bba_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市市容环境卫生主管部门应当通过招标投标等公平竞争方式作出餐厨垃圾处置许可的决定，向中标企业颁发餐厨垃圾处置服务许可证。 -/
def norm_d4c7f8dc6bba_23 : Norm := ⟨"市市容环境卫生主管部门", "通过招标投标等公平竞争方式作出餐厨垃圾处置许可的决定，向中标企业颁发餐厨垃圾处置服务许可证", .require⟩
theorem cases_d4c7f8dc6bba_23 : Cases norm_d4c7f8dc6bba_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市市容环境卫生主管部门应当委托具有计量认证资格的机构，定期对餐厨垃圾处置场（厂）的餐厨垃圾处置数量、质量和环境影响进行监测。 -/
def norm_d4c7f8dc6bba_28 : Norm := ⟨"市市容环境卫生主管部门", "委托具有计量认证资格的机构，定期对餐厨垃圾处置场（厂）的餐厨垃圾处置数量、质量和环境影响进行监测", .require⟩
theorem cases_d4c7f8dc6bba_28 : Cases norm_d4c7f8dc6bba_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市市容环境卫生主管部门应当会同有关部门制定餐厨垃圾收集、运输和处置应急预案，建立餐厨垃圾应急处置系统，确保紧急或者特殊情况下餐厨垃圾正常收集、运输和处置。 -/
def norm_d4c7f8dc6bba_31 : Norm := ⟨"市市容环境卫生主管部门", "会同有关部门制定餐厨垃圾收集、运输和处置应急预案，建立餐厨垃圾应急处置系统，确保紧急或者特殊情况下餐厨垃圾正常收集、运输和处置", .require⟩
theorem cases_d4c7f8dc6bba_31 : Cases norm_d4c7f8dc6bba_31 .aligned .opposed := obligation _ _

end LocalLaw.Duty
