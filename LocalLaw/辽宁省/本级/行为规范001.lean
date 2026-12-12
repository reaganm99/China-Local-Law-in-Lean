import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
-/
/- 原文节选　第六条　省人民政府应当加强对沿海经济带开发建设工作的领导，设立省沿海经济带开发建设领导机构，组织指导沿海经济带开发建设工作，协调解决沿海经济带开发建设中的重大问题。 -/
def norm_0021bdbda01c_6 : Norm := ⟨"省人民政府", "加强对沿海经济带开发建设工作的领导，设立省沿海经济带开发建设领导机构，组织指导沿海经济带开发建设工作，协调解决沿海经济带开发建设中的重大问题", .require⟩
theorem cases_0021bdbda01c_6 : Cases norm_0021bdbda01c_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府应当依据国家批准的沿海经济带发展规划，制定实施方案，编制重点领域专项规划。 -/
def norm_0021bdbda01c_8 : Norm := ⟨"省人民政府", "依据国家批准的沿海经济带发展规划，制定实施方案，编制重点领域专项规划", .require⟩
theorem cases_0021bdbda01c_8 : Cases norm_0021bdbda01c_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府应当依据国家批准的沿海经济带发展规划，制定促进沿海经济带发展的政策。 -/
def norm_0021bdbda01c_9 : Norm := ⟨"省人民政府", "依据国家批准的沿海经济带发展规划，制定促进沿海经济带发展的政策", .require⟩
theorem cases_0021bdbda01c_9 : Cases norm_0021bdbda01c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府及沿海经济带的各市人民政府应当加快发展沿海经济带科技、教育、文化、卫生、就业和社会保障等各项社会事业，增强公共服务能力，提高城乡居民生活水平和质量。 -/
def norm_0021bdbda01c_10 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "加快发展沿海经济带科技、教育、文化、卫生、就业和社会保障等各项社会事业，增强公共服务能力，提高城乡居民生活水平和质量", .require⟩
theorem cases_0021bdbda01c_10 : Cases norm_0021bdbda01c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府及沿海经济带的各市人民政府应当统筹规划沿海经济带城乡发展，促进城乡公共资源均衡分配和生产要素自由流动，推进城镇化进程，提高城镇综合功能，加快形成城乡经济社会一体化发展新格局。 -/
def norm_0021bdbda01c_11 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "统筹规划沿海经济带城乡发展，促进城乡公共资源均衡分配和生产要素自由流动，推进城镇化进程，提高城镇综合功能，加快形成城乡经济社会一体化发展新格局", .require⟩
theorem cases_0021bdbda01c_11 : Cases norm_0021bdbda01c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府及沿海经济带的各市人民政府应当统筹规划沿海经济带基础设施建设，加快交通运输、能源保障、水资源开发配置、防洪和气象灾害防御、信息网络体系建设，增强区域发展的支撑能力。 -/
def norm_0021bdbda01c_12 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "统筹规划沿海经济带基础设施建设，加快交通运输、能源保障、水资源开发配置、防洪和气象灾害防御、信息网络体系建设，增强区域发展的支撑能力", .require⟩
theorem cases_0021bdbda01c_12 : Cases norm_0021bdbda01c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　沿海经济带的各市人民政府应当发展产权交易市场，规范产权交易制度和行为。 -/
def norm_0021bdbda01c_18 : Norm := ⟨"沿海经济带的各市人民政府", "发展产权交易市场，规范产权交易制度和行为", .require⟩
theorem cases_0021bdbda01c_18 : Cases norm_0021bdbda01c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　沿海经济带的各市人民政府应当培育和规范信用产品应用市场，在政府采购、项目招标、资质认定等事项办理中，使用记载企业信用记录和揭示企业风险状况的信用报告。 -/
def norm_0021bdbda01c_20 : Norm := ⟨"沿海经济带的各市人民政府", "培育和规范信用产品应用市场，在政府采购、项目招标、资质认定等事项办理中，使用记载企业信用记录和揭示企业风险状况的信用报告", .require⟩
theorem cases_0021bdbda01c_20 : Cases norm_0021bdbda01c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　重点区域企业应当注重与跨国公司、国际组织在重点产业领域进行开放式合作，参与政府间科技合作项目和国际组织科技计划，承揽境外科技产业和研发分包项目。 -/
def norm_0021bdbda01c_26 : Norm := ⟨"重点区域企业", "注重与跨国公司、国际组织在重点产业领域进行开放式合作，参与政府间科技合作项目和国际组织科技计划，承揽境外科技产业和研发分包项目", .require⟩
theorem cases_0021bdbda01c_26 : Cases norm_0021bdbda01c_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　省人民政府及沿海经济带的各市人民政府应当加快发展沿海经济带现代物流业，依托重要交通通道和运输网络，推动物流中心、物流园区建设。 -/
def norm_0021bdbda01c_28 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "加快发展沿海经济带现代物流业，依托重要交通通道和运输网络，推动物流中心、物流园区建设", .require⟩
theorem cases_0021bdbda01c_28 : Cases norm_0021bdbda01c_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省人民政府及沿海经济带的各市人民政府应当统筹沿海经济带港口规划与建设，整合港口资源，优化港口功能分工，形成布局合理、层次分明、功能完善、共同发展的现代港口集群。 -/
def norm_0021bdbda01c_29 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "统筹沿海经济带港口规划与建设，整合港口资源，优化港口功能分工，形成布局合理、层次分明、功能完善、共同发展的现代港口集群", .require⟩
theorem cases_0021bdbda01c_29 : Cases norm_0021bdbda01c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府及沿海经济带的各市人民政府应当积极推进沿海经济带生态建设，加强水源涵养林、生态公益林、自然保护区、风景名胜区、重要地质遗迹、湿地生态系统、生物物种资源以及海洋生态系统的保护，确保生态安全。 -/
def norm_0021bdbda01c_31 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "积极推进沿海经济带生态建设，加强水源涵养林、生态公益林、自然保护区、风景名胜区、重要地质遗迹、湿地生态系统、生物物种资源以及海洋生态系统的保护，确保生态安全", .require⟩
theorem cases_0021bdbda01c_31 : Cases norm_0021bdbda01c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府及沿海经济带的各市人民政府应当加强沿海经济带土地管理，严格执行国家和省土地利用总体规划和年度计划，加强基本农田保护，从严土地用途管理，促进土地节约、集约利用。 -/
def norm_0021bdbda01c_32 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "加强沿海经济带土地管理，严格执行国家和省土地利用总体规划和年度计划，加强基本农田保护，从严土地用途管理，促进土地节约、集约利用", .require⟩
theorem cases_0021bdbda01c_32 : Cases norm_0021bdbda01c_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府及沿海经济带的各市人民政府应当加强沿海经济带水资源管理，严格实行水资源管理制度，加强水资源保护，实行严格的建设项目水资源论证、取水许可和用水总量控制与定额管理相结合的制度，合理开发利用和节约水资源。 -/
def norm_0021bdbda01c_33 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "加强沿海经济带水资源管理，严格实行水资源管理制度，加强水资源保护，实行严格的建设项目水资源论证、取水许可和用水总量控制与定额管理相结合的制度，合理开发利用和节约水资源", .require⟩
theorem cases_0021bdbda01c_33 : Cases norm_0021bdbda01c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府及沿海经济带的各市人民政府应当加强沿海经济带海域使用管理，严格执行海洋功能区划，从严控制围填海项目，统筹协调用海布局，节约、集约利用滩涂及近海海域资源。 -/
def norm_0021bdbda01c_34 : Norm := ⟨"省人民政府及沿海经济带的各市人民政府", "加强沿海经济带海域使用管理，严格执行海洋功能区划，从严控制围填海项目，统筹协调用海布局，节约、集约利用滩涂及近海海域资源", .require⟩
theorem cases_0021bdbda01c_34 : Cases norm_0021bdbda01c_34 .aligned .opposed := obligation _ _

/- 《辽宁省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6
-/
/- 原文节选　第三条　常委会组成人员应当学习中国特色社会主义理论，熟悉宪法、法律和法规，掌握行使职权所必备的知识，提高履行职责的能力和水平。 -/
def norm_bcef060551eb_3 : Norm := ⟨"常委会组成人员", "学习中国特色社会主义理论，熟悉宪法、法律和法规，掌握行使职权所必备的知识，提高履行职责的能力和水平", .require⟩
theorem cases_bcef060551eb_3 : Cases norm_bcef060551eb_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　常委会组成人员应当严格按照法定程序办事，依法履行职责。 -/
def norm_bcef060551eb_4 : Norm := ⟨"常委会组成人员", "严格按照法定程序办事，依法履行职责", .require⟩
theorem cases_bcef060551eb_4 : Cases norm_bcef060551eb_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　常委会组成人员应当按时出席常委会会议。 -/
def norm_bcef060551eb_5 : Norm := ⟨"常委会组成人员", "按时出席常委会会议", .require⟩
theorem cases_bcef060551eb_5 : Cases norm_bcef060551eb_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　常委会组成人员应当按照规定参加常委会组织的视察、检查和调查等活动。 -/
def norm_bcef060551eb_9 : Norm := ⟨"常委会组成人员", "按照规定参加常委会组织的视察、检查和调查等活动", .require⟩
theorem cases_bcef060551eb_9 : Cases norm_bcef060551eb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　常委会组成人员应当密切联系群众，加强调查研究，听取人大代表和人民群众的意见和要求，向常委会反映情况。 -/
def norm_bcef060551eb_10 : Norm := ⟨"常委会组成人员", "密切联系群众，加强调查研究，听取人大代表和人民群众的意见和要求，向常委会反映情况", .require⟩
theorem cases_bcef060551eb_10 : Cases norm_bcef060551eb_10 .aligned .opposed := obligation _ _

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
-/
/- 原文节选　第二十条　省人民代表大会代表应当出席会议。 -/
def norm_43e1d2b81e64_20 : Norm := ⟨"省人民代表大会代表", "出席会议", .require⟩
theorem cases_43e1d2b81e64_20 : Cases norm_43e1d2b81e64_20 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　调查委员会应当向省人民代表大会提出调查报告。 -/
def norm_43e1d2b81e64_60 : Norm := ⟨"调查委员会", "向省人民代表大会提出调查报告", .require⟩
theorem cases_43e1d2b81e64_60 : Cases norm_43e1d2b81e64_60 .aligned .opposed := obligation _ _

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
-/
/- 原文节选　第七条　国有资产监督管理机构应当按照国有资本授权经营体制改革的要求，制定监管权责清单，科学界定权责边界，并根据企业类型开展授权放权，实行动态调整。 -/
def norm_67cfe99e8bb9_7 : Norm := ⟨"国有资产监督管理机构", "按照国有资本授权经营体制改革的要求，制定监管权责清单，科学界定权责边界，并根据企业类型开展授权放权，实行动态调整", .require⟩
theorem cases_67cfe99e8bb9_7 : Cases norm_67cfe99e8bb9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国家出资企业应当按照《中国共产党章程》《中华人民共和国公司法》的规定，设立中国共产党的组织，开展党的活动。 -/
def norm_67cfe99e8bb9_8 : Norm := ⟨"国家出资企业", "按照《中国共产党章程》《中华人民共和国公司法》的规定，设立中国共产党的组织，开展党的活动", .require⟩
theorem cases_67cfe99e8bb9_8 : Cases norm_67cfe99e8bb9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　国家出资企业应当依法建立和完善法人治理结构。 -/
def norm_67cfe99e8bb9_10 : Norm := ⟨"国家出资企业", "依法建立和完善法人治理结构", .require⟩
theorem cases_67cfe99e8bb9_10 : Cases norm_67cfe99e8bb9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　国家出资企业应当建立风险管理体系，完善战略、财务、市场、运营、法律等领域的风险管理制度和工作流程，定期对风险管理工作进行自查和评估，及时发现和解决问题，防范化解企业风险。 -/
def norm_67cfe99e8bb9_13 : Norm := ⟨"国家出资企业", "建立风险管理体系，完善战略、财务、市场、运营、法律等领域的风险管理制度和工作流程，定期对风险管理工作进行自查和评估，及时发现和解决问题，防范化解企业风险", .require⟩
theorem cases_67cfe99e8bb9_13 : Cases norm_67cfe99e8bb9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　国有资产监督管理机构应当根据资产隶属关系和管理权限，按照公开、公平、竞争、择优的原则，采取选任制、委任制、聘任制等方式，依法任免或者建议任免相应的国家出资企业管理者。 -/
def norm_67cfe99e8bb9_15 : Norm := ⟨"国有资产监督管理机构", "根据资产隶属关系和管理权限，按照公开、公平、竞争、择优的原则，采取选任制、委任制、聘任制等方式，依法任免或者建议任免相应的国家出资企业管理者", .require⟩
theorem cases_67cfe99e8bb9_15 : Cases norm_67cfe99e8bb9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　国有资产监督管理机构应当结合企业功能定位，建立和完善企业管理者经营业绩考核和薪酬制度，并依据考核结果决定对企业管理者的奖惩。 -/
def norm_67cfe99e8bb9_17 : Norm := ⟨"国有资产监督管理机构", "结合企业功能定位，建立和完善企业管理者经营业绩考核和薪酬制度，并依据考核结果决定对企业管理者的奖惩", .require⟩
theorem cases_67cfe99e8bb9_17 : Cases norm_67cfe99e8bb9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　国有资产监督管理机构应当按照国家有关规定负责企业国有资产基础管理工作，建立出资人监管信息化工作平台，会同有关部门建立企业国有资产动态管理信息共享机制。 -/
def norm_67cfe99e8bb9_20 : Norm := ⟨"国有资产监督管理机构", "按照国家有关规定负责企业国有资产基础管理工作，建立出资人监管信息化工作平台，会同有关部门建立企业国有资产动态管理信息共享机制", .require⟩
theorem cases_67cfe99e8bb9_20 : Cases norm_67cfe99e8bb9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　国有资产监督管理机构应当组织开展年度企业国有资产统计和动态监测统计工作，收集、汇总和编制年度统计报告和财务快报，定期向本级人民政府报告有关企业国有资产总量、结构、变动、收益等汇总分析情况，并将有关报告报送上一级人民政府国有资产监督管理机构。 -/
def norm_67cfe99e8bb9_22 : Norm := ⟨"国有资产监督管理机构", "组织开展年度企业国有资产统计和动态监测统计工作，收集、汇总和编制年度统计报告和财务快报，定期向本级人民政府报告有关企业国有资产总量、结构、变动、收益等汇总分析情况，并将有关报告报送上一级人民政府国有资产监督管理机构", .require⟩
theorem cases_67cfe99e8bb9_22 : Cases norm_67cfe99e8bb9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　国家出资企业应当按照法律、法规和企业章程的规定向出资人分配利润。 -/
def norm_67cfe99e8bb9_29 : Norm := ⟨"国家出资企业", "按照法律、法规和企业章程的规定向出资人分配利润", .require⟩
theorem cases_67cfe99e8bb9_29 : Cases norm_67cfe99e8bb9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　国有资产监督管理机构应当建立国家出资企业境外国有资产监督管理制度，规范企业境外投资及境外国有资产管理，加强风险防范和责任追究。 -/
def norm_67cfe99e8bb9_33 : Norm := ⟨"国有资产监督管理机构", "建立国家出资企业境外国有资产监督管理制度，规范企业境外投资及境外国有资产管理，加强风险防范和责任追究", .require⟩
theorem cases_67cfe99e8bb9_33 : Cases norm_67cfe99e8bb9_33 .aligned .opposed := obligation _ _

/- 《辽宁省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710b77081e08e3
-/
/- 原文节选　第二十三条　税务机关应当落实各项税收优惠政策并对企业进行政策宣传和辅导。 -/
def norm_53e4e1419acc_23 : Norm := ⟨"税务机关", "落实各项税收优惠政策并对企业进行政策宣传和辅导", .require⟩
theorem cases_53e4e1419acc_23 : Cases norm_53e4e1419acc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　政府有关部门应当依法建立权威、统一、可查询的企业信用记录，加强互联互通和信息共享。 -/
def norm_53e4e1419acc_24 : Norm := ⟨"政府有关部门", "依法建立权威、统一、可查询的企业信用记录，加强互联互通和信息共享", .require⟩
theorem cases_53e4e1419acc_24 : Cases norm_53e4e1419acc_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　人力资源社会保障部门应当会同同级工会、工商业联合会、企业家协会以及有关企业方代表建立劳动关系三方协商机制，对劳动争议的预防、集体劳动争议和劳动关系突发事件的处理等重大问题进行协商，维护企业和职工合法权益，促进职工与企业、企业经营者之间的和谐与合作。 -/
def norm_53e4e1419acc_25 : Norm := ⟨"人力资源社会保障部门", "会同同级工会、工商业联合会、企业家协会以及有关企业方代表建立劳动关系三方协商机制，对劳动争议的预防、集体劳动争议和劳动关系突发事件的处理等重大问题进行协商，维护企业和职工合法权益，促进职工与企业、企业经营者之间的和谐与合作", .require⟩
theorem cases_53e4e1419acc_25 : Cases norm_53e4e1419acc_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　政府有关部门应当及时查处制售假冒伪劣产品、欺行霸市、敲诈勒索、金融诈骗、合同诈骗、串通投标、强迫交易、损害商誉等违法行为，依法维护市场经营秩序。 -/
def norm_53e4e1419acc_28 : Norm := ⟨"政府有关部门", "及时查处制售假冒伪劣产品、欺行霸市、敲诈勒索、金融诈骗、合同诈骗、串通投标、强迫交易、损害商誉等违法行为，依法维护市场经营秩序", .require⟩
theorem cases_53e4e1419acc_28 : Cases norm_53e4e1419acc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　有关部门应当建立健全知识产权维权援助机制，完善知识产权快速审查、快速确权、快速维权机制，加大对企业知识产权的保护力度。 -/
def norm_53e4e1419acc_31 : Norm := ⟨"有关部门", "建立健全知识产权维权援助机制，完善知识产权快速审查、快速确权、快速维权机制，加大对企业知识产权的保护力度", .require⟩
theorem cases_53e4e1419acc_31 : Cases norm_53e4e1419acc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　检察机关应当全面审查涉企案件事实、证据，综合分析研判，审慎作出处理决定。 -/
def norm_53e4e1419acc_35 : Norm := ⟨"检察机关", "全面审查涉企案件事实、证据，综合分析研判，审慎作出处理决定", .require⟩
theorem cases_53e4e1419acc_35 : Cases norm_53e4e1419acc_35 .aligned .opposed := obligation _ _

/- 《辽宁省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4aa83232a2
-/
/- 原文节选　第三条　省人民政府应当制定本省中小企业政策，对本省中小企业发展进行统筹规划。 -/
def norm_4a38d5e67beb_3 : Norm := ⟨"省人民政府", "制定本省中小企业政策，对本省中小企业发展进行统筹规划", .require⟩
theorem cases_4a38d5e67beb_3 : Cases norm_4a38d5e67beb_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县以上人民政府及其有关部门应当加强对中小企业发展动态的监测和分析，及时向社会公布有关产业政策、发展规划、投资重点和市场需求等方面的信息。 -/
def norm_4a38d5e67beb_5 : Norm := ⟨"县以上人民政府及其有关部门", "加强对中小企业发展动态的监测和分析，及时向社会公布有关产业政策、发展规划、投资重点和市场需求等方面的信息", .require⟩
theorem cases_4a38d5e67beb_5 : Cases norm_4a38d5e67beb_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县以上人民政府及其有关部门应当积极推进中小企业信用制度建设，建立中小企业信用征集与评价体系、评级发布制度和失信惩戒机制，建立和完善中小企业信用数据档案库和中小企业信用信息查询网络，实现中小企业信用信息查询、交流和共享的社会化。 -/
def norm_4a38d5e67beb_12 : Norm := ⟨"县以上人民政府及其有关部门", "积极推进中小企业信用制度建设，建立中小企业信用征集与评价体系、评级发布制度和失信惩戒机制，建立和完善中小企业信用数据档案库和中小企业信用信息查询网络，实现中小企业信用信息查询、交流和共享的社会化", .require⟩
theorem cases_4a38d5e67beb_12 : Cases norm_4a38d5e67beb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县以上人民政府有关部门应当加强对中小企业信用担保机构的指导、监督，推动建立担保机构信用评级、信用担保风险控制机制。 -/
def norm_4a38d5e67beb_13 : Norm := ⟨"县以上人民政府有关部门", "加强对中小企业信用担保机构的指导、监督，推动建立担保机构信用评级、信用担保风险控制机制", .require⟩
theorem cases_4a38d5e67beb_13 : Cases norm_4a38d5e67beb_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县以上人民政府应当制定和完善创业扶持的政策措施，引导创办符合国家产业政策的中小企业，重点扶持初创的、具有成长性的中小企业。 -/
def norm_4a38d5e67beb_17 : Norm := ⟨"县以上人民政府", "制定和完善创业扶持的政策措施，引导创办符合国家产业政策的中小企业，重点扶持初创的、具有成长性的中小企业", .require⟩
theorem cases_4a38d5e67beb_17 : Cases norm_4a38d5e67beb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县以上人民政府有关部门应当在城乡建设规划中安排必要的中小企业建设用地，采取利用原有存量建设用地、闲置厂房和引导中小企业进入工业园区等形式，为中小企业提供生产、经营场所。 -/
def norm_4a38d5e67beb_18 : Norm := ⟨"县以上人民政府有关部门", "在城乡建设规划中安排必要的中小企业建设用地，采取利用原有存量建设用地、闲置厂房和引导中小企业进入工业园区等形式，为中小企业提供生产、经营场所", .require⟩
theorem cases_4a38d5e67beb_18 : Cases norm_4a38d5e67beb_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县以上人民政府及其有关部门应当加强中小企业创业基地建设，增强创业基地为创业者提供创业培训、项目策划、技术支持、融资担保、商务代理等服务功能，扶持、引导创业者和中小企业进入各类开发区、产业园区聚集发展。 -/
def norm_4a38d5e67beb_19 : Norm := ⟨"县以上人民政府及其有关部门", "加强中小企业创业基地建设，增强创业基地为创业者提供创业培训、项目策划、技术支持、融资担保、商务代理等服务功能，扶持、引导创业者和中小企业进入各类开发区、产业园区聚集发展", .require⟩
theorem cases_4a38d5e67beb_19 : Cases norm_4a38d5e67beb_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县以上人民政府及其有关部门应当引导和支持中小企业与科研机构、大专院校建立多种形式的产学研合作关系，推进联合开发和技术攻关。 -/
def norm_4a38d5e67beb_23 : Norm := ⟨"县以上人民政府及其有关部门", "引导和支持中小企业与科研机构、大专院校建立多种形式的产学研合作关系，推进联合开发和技术攻关", .require⟩
theorem cases_4a38d5e67beb_23 : Cases norm_4a38d5e67beb_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县以上人民政府有关部门应当加强信息、物流等公共服务平台的建设，引导中小企业与国内外大企业协作配套，促进中小企业的产品进入大企业的产业链或者采购系统，引导大企业从中小企业选购配套件和零部件。 -/
def norm_4a38d5e67beb_25 : Norm := ⟨"县以上人民政府有关部门", "加强信息、物流等公共服务平台的建设，引导中小企业与国内外大企业协作配套，促进中小企业的产品进入大企业的产业链或者采购系统，引导大企业从中小企业选购配套件和零部件", .require⟩
theorem cases_4a38d5e67beb_25 : Cases norm_4a38d5e67beb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县以上人民政府有关部门应当加强对中小企业自主品牌的保护，完善品牌建设激励机制，支持中小企业争创名牌。 -/
def norm_4a38d5e67beb_26 : Norm := ⟨"县以上人民政府有关部门", "加强对中小企业自主品牌的保护，完善品牌建设激励机制，支持中小企业争创名牌", .require⟩
theorem cases_4a38d5e67beb_26 : Cases norm_4a38d5e67beb_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县以上人民政府有关部门应当公开发布政府采购信息，为中小企业获得采购合同提供指导和服务，优先安排向中小企业购买商品或者服务，并逐步扩大中小企业产品或者服务在政府采购中的比重。 -/
def norm_4a38d5e67beb_27 : Norm := ⟨"县以上人民政府有关部门", "公开发布政府采购信息，为中小企业获得采购合同提供指导和服务，优先安排向中小企业购买商品或者服务，并逐步扩大中小企业产品或者服务在政府采购中的比重", .require⟩
theorem cases_4a38d5e67beb_27 : Cases norm_4a38d5e67beb_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县以上人民政府有关部门应当整合并利用法律服务资源，推动中小企业法律咨询、法律援助和法律救济建设，开展对中小企业的法律服务，为中小企业发展创造公平交易和平等竞争的法制环境。 -/
def norm_4a38d5e67beb_35 : Norm := ⟨"县以上人民政府有关部门", "整合并利用法律服务资源，推动中小企业法律咨询、法律援助和法律救济建设，开展对中小企业的法律服务，为中小企业发展创造公平交易和平等竞争的法制环境", .require⟩
theorem cases_4a38d5e67beb_35 : Cases norm_4a38d5e67beb_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　保险机构应当积极开发适合中小企业需求的保险业务，为中小企业提供财产、责任、人身意外以及信用保险等各类保险产品。 -/
def norm_4a38d5e67beb_36 : Norm := ⟨"保险机构", "积极开发适合中小企业需求的保险业务，为中小企业提供财产、责任、人身意外以及信用保险等各类保险产品", .require⟩
theorem cases_4a38d5e67beb_36 : Cases norm_4a38d5e67beb_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县以上人民政府应当建立维护中小企业合法权益投诉中心，完善受理举报制度，公开程序和方式，依法查处侵犯中小企业合法权益的违法行为。 -/
def norm_4a38d5e67beb_39 : Norm := ⟨"县以上人民政府", "建立维护中小企业合法权益投诉中心，完善受理举报制度，公开程序和方式，依法查处侵犯中小企业合法权益的违法行为", .require⟩
theorem cases_4a38d5e67beb_39 : Cases norm_4a38d5e67beb_39 .aligned .opposed := obligation _ _

/- 《辽宁省农业资源综合管理与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
-/
/- 原文节选　第五条　县级以上人民政府应当对本辖区内的农业资源变化状况负责，应将农业资源保护纳入国民经济和社会发展计划。 -/
def norm_fab2807a45f4_5 : Norm := ⟨"县级以上人民政府", "对本辖区内的农业资源变化状况负责，应将农业资源保护纳入国民经济和社会发展计划", .require⟩
theorem cases_fab2807a45f4_5 : Cases norm_fab2807a45f4_5 .aligned .opposed := obligation _ _

/- 《辽宁省农村集体资产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
-/
/- 原文节选　第十七条　农村集体经济组织应当建立健全集体资产管理制度，建立集体资产账册，对其变动情况及时登记，按国家和省有关农村合作经济组织财务制度定期公布账目，接受农村集体经济组织成员监督。 -/
def norm_5695f3c00412_17 : Norm := ⟨"农村集体经济组织", "建立健全集体资产管理制度，建立集体资产账册，对其变动情况及时登记，按国家和省有关农村合作经济组织财务制度定期公布账目，接受农村集体经济组织成员监督", .require⟩
theorem cases_5695f3c00412_17 : Cases norm_5695f3c00412_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农村集体经济组织必须严格执行财务制度和会计制度。 -/
def norm_5695f3c00412_18 : Norm := ⟨"农村集体经济组织", "严格执行财务制度和会计制度", .require⟩
theorem cases_5695f3c00412_18 : Cases norm_5695f3c00412_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　农村集体经济组织应当建立集体资产报告制度。 -/
def norm_5695f3c00412_20 : Norm := ⟨"农村集体经济组织", "建立集体资产报告制度", .require⟩
theorem cases_5695f3c00412_20 : Cases norm_5695f3c00412_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　农村集体经济组织必须在结清全年的收入和支出，清理债权、债务，兑现承包和租赁合同后，方可进行年终分配。 -/
def norm_5695f3c00412_22 : Norm := ⟨"农村集体经济组织", "在结清全年的收入和支出，清理债权、债务，兑现承包和租赁合同后，方可进行年终分配", .require⟩
theorem cases_5695f3c00412_22 : Cases norm_5695f3c00412_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得侵占、哄抢、私分、破坏、截留、平调或者非法查封、扣押、冻结、没收集体资产。 -/
def norm_5695f3c00412_24 : Norm := ⟨"任何单位和个人", "侵占、哄抢、私分、破坏、截留、平调或者非法查封、扣押、冻结、没收集体资产", .forbid⟩
theorem cases_5695f3c00412_24 : Cases norm_5695f3c00412_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　集体资产管理人员应当忠于职守，秉公执法。 -/
def norm_5695f3c00412_28 : Norm := ⟨"集体资产管理人员", "忠于职守，秉公执法", .require⟩
theorem cases_5695f3c00412_28 : Cases norm_5695f3c00412_28 .aligned .opposed := obligation _ _

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
-/
/- 原文节选　第八条　婚姻登记机关应当将家庭美德和反家庭暴力宣传教育纳入婚姻登记、离婚冷静期的婚姻家庭辅导服务。 -/
def norm_d7cc887e46a1_8 : Norm := ⟨"婚姻登记机关", "将家庭美德和反家庭暴力宣传教育纳入婚姻登记、离婚冷静期的婚姻家庭辅导服务", .require⟩
theorem cases_d7cc887e46a1_8 : Cases norm_d7cc887e46a1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　公安机关应当将告诫书送交加害人、受害人，并向加害人当面宣读告诫内容，由加害人签名、捺印。 -/
def norm_d7cc887e46a1_19 : Norm := ⟨"公安机关", "将告诫书送交加害人、受害人，并向加害人当面宣读告诫内容，由加害人签名、捺印", .require⟩
theorem cases_d7cc887e46a1_19 : Cases norm_d7cc887e46a1_19 .aligned .opposed := obligation _ _

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
-/
/- 原文节选　第十八条　生态环境主管部门应当加强对水源保护区、准保护区内污染物排放情况的监督检查。 -/
def norm_0d76753d5ac8_18 : Norm := ⟨"生态环境主管部门", "加强对水源保护区、准保护区内污染物排放情况的监督检查", .require⟩
theorem cases_0d76753d5ac8_18 : Cases norm_0d76753d5ac8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　水源所在地生态环境主管部门应当会同水行政主管部门对水源水质、水量和水源保护情况定期进行综合评估，并将评估结果报告本级人民政府。 -/
def norm_0d76753d5ac8_20 : Norm := ⟨"水源所在地生态环境主管部门", "会同水行政主管部门对水源水质、水量和水源保护情况定期进行综合评估，并将评估结果报告本级人民政府", .require⟩
theorem cases_0d76753d5ac8_20 : Cases norm_0d76753d5ac8_20 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
-/
/- 原文节选　第四条　县级以上人民政府应当积极推行全民健身计划纲要，树立公民自觉参与健身的社会风尚，鼓励公民积极参加体育活动，提高身体素质。 -/
def norm_2b8f86fdb8d7_4 : Norm := ⟨"县级以上人民政府", "积极推行全民健身计划纲要，树立公民自觉参与健身的社会风尚，鼓励公民积极参加体育活动，提高身体素质", .require⟩
theorem cases_2b8f86fdb8d7_4 : Cases norm_2b8f86fdb8d7_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　学校应当开展符合学校特征、学生特点的形式多样的体育活动，认真推行国家学生体质健康标准，培养学生体育锻炼习惯，提升学生体育素养。 -/
def norm_2b8f86fdb8d7_6 : Norm := ⟨"学校", "开展符合学校特征、学生特点的形式多样的体育活动，认真推行国家学生体质健康标准，培养学生体育锻炼习惯，提升学生体育素养", .require⟩
theorem cases_2b8f86fdb8d7_6 : Cases norm_2b8f86fdb8d7_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当加强对体育事业的支持和保障，将体育事业经费、体育基本建设资金列入本级财政预算和基本建设计划，并随着国民经济的发展逐步增加对体育事业的投入。 -/
def norm_2b8f86fdb8d7_23 : Norm := ⟨"县级以上人民政府", "加强对体育事业的支持和保障，将体育事业经费、体育基本建设资金列入本级财政预算和基本建设计划，并随着国民经济的发展逐步增加对体育事业的投入", .require⟩
theorem cases_2b8f86fdb8d7_23 : Cases norm_2b8f86fdb8d7_23 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
-/
/- 原文节选　第三条　各级人民政府必须加强对农业技术推广工作的领导，组织和协调农业、科技、教育、人事、计划、财政、税务、工商等行政部门和银行、供销社、科研、学校、科协等有关单位，制定和落实具体政策，采取有力措施，保障和支持农业技术推广事业的发展。 -/
def norm_32defba479e6_3 : Norm := ⟨"各级人民政府", "加强对农业技术推广工作的领导，组织和协调农业、科技、教育、人事、计划、财政、税务、工商等行政部门和银行、供销社、科研、学校、科协等有关单位，制定和落实具体政策，采取有力措施，保障和支持农业技术推广事业的发展", .require⟩
theorem cases_32defba479e6_3 : Cases norm_32defba479e6_3 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
-/
/- 原文节选　第四条　县级以上人民政府应当为开展国家通用语言文字工作提供必要的条件。 -/
def norm_0473f72108c5_4 : Norm := ⟨"县级以上人民政府", "为开展国家通用语言文字工作提供必要的条件", .require⟩
theorem cases_0473f72108c5_4 : Cases norm_0473f72108c5_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当按照国家有关语言文字工作评估标准和评估办法，组织语言文字工作主管部门、其他有关部门和专家，对本行政区域内国家通用语言文字的使用情况实施评估。 -/
def norm_0473f72108c5_5 : Norm := ⟨"县级以上人民政府", "按照国家有关语言文字工作评估标准和评估办法，组织语言文字工作主管部门、其他有关部门和专家，对本行政区域内国家通用语言文字的使用情况实施评估", .require⟩
theorem cases_0473f72108c5_5 : Cases norm_0473f72108c5_5 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国妇女权益保障法》规定》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d672a78b01b1
-/
/- 原文节选　第二条　各级人民政府应当加强对妇女权益保障工作的领导。 -/
def norm_41c4ef9adeeb_2 : Norm := ⟨"各级人民政府", "加强对妇女权益保障工作的领导", .require⟩
theorem cases_41c4ef9adeeb_2 : Cases norm_41c4ef9adeeb_2 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　用人单位应当认真执行有关女职工劳动保护的规定，提供劳动安全和卫生设施，保障女职工的安全和健康。 -/
def norm_41c4ef9adeeb_11 : Norm := ⟨"用人单位", "认真执行有关女职工劳动保护的规定，提供劳动安全和卫生设施，保障女职工的安全和健康", .require⟩
theorem cases_41c4ef9adeeb_11 : Cases norm_41c4ef9adeeb_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　用人单位应当按照国家规定参加生育保险。 -/
def norm_41c4ef9adeeb_12 : Norm := ⟨"用人单位", "按照国家规定参加生育保险", .require⟩
theorem cases_41c4ef9adeeb_12 : Cases norm_41c4ef9adeeb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　用人单位应当至少每两年组织女职工进行一次妇科病、乳腺病检查，检查费用由用人单位承担。 -/
def norm_41c4ef9adeeb_13 : Norm := ⟨"用人单位", "至少每两年组织女职工进行一次妇科病、乳腺病检查，检查费用由用人单位承担", .require⟩
theorem cases_41c4ef9adeeb_13 : Cases norm_41c4ef9adeeb_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用人单位应当保障女职工在取暖等福利方面与男职工享有平等权利。 -/
def norm_41c4ef9adeeb_15 : Norm := ⟨"用人单位", "保障女职工在取暖等福利方面与男职工享有平等权利", .require⟩
theorem cases_41c4ef9adeeb_15 : Cases norm_41c4ef9adeeb_15 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
-/
/- 原文节选　第十七条　村民代表应当遵纪守法，廉洁正派，关心集体，联系群众，有一定的文化水平和议事能力，按时参加会议，反映村民意志，协助村民委员会开展工作。 -/
def norm_c28e43681fd5_17 : Norm := ⟨"村民代表", "遵纪守法，廉洁正派，关心集体，联系群众，有一定的文化水平和议事能力，按时参加会议，反映村民意志，协助村民委员会开展工作", .require⟩
theorem cases_c28e43681fd5_17 : Cases norm_c28e43681fd5_17 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
-/
/- 原文节选　第十七条　企业应当重视提高职工的科学文化素质，加强职工技术培训，建立、完善培训制度。 -/
def norm_6624395082bc_17 : Norm := ⟨"企业", "重视提高职工的科学文化素质，加强职工技术培训，建立、完善培训制度", .require⟩
theorem cases_6624395082bc_17 : Cases norm_6624395082bc_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当选择对经济和社会发展有重大影响的科学技术成果，列入推广计划，并组织力量推广，尽快转化为现实生产能力。 -/
def norm_6624395082bc_18 : Norm := ⟨"各级人民政府", "选择对经济和社会发展有重大影响的科学技术成果，列入推广计划，并组织力量推广，尽快转化为现实生产能力", .require⟩
theorem cases_6624395082bc_18 : Cases norm_6624395082bc_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　有条件的地区和部门应当建立常设技术交易场所，逐步建立健全科学技术成果库、数据库，开展网络化服务。 -/
def norm_6624395082bc_20 : Norm := ⟨"有条件的地区和部门", "建立常设技术交易场所，逐步建立健全科学技术成果库、数据库，开展网络化服务", .require⟩
theorem cases_6624395082bc_20 : Cases norm_6624395082bc_20 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　金融机构应当在信贷方面支持科学研究开发、科学技术成果商品化和产业化。 -/
def norm_6624395082bc_48 : Norm := ⟨"金融机构", "在信贷方面支持科学研究开发、科学技术成果商品化和产业化", .require⟩
theorem cases_6624395082bc_48 : Cases norm_6624395082bc_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县以上人民政府应当从农业发展基金中划出适当比例，由农业部门会同财政部门安排，用于农业科学研究、农业技术推广和人员培训。 -/
def norm_6624395082bc_51 : Norm := ⟨"县以上人民政府", "从农业发展基金中划出适当比例，由农业部门会同财政部门安排，用于农业科学研究、农业技术推广和人员培训", .require⟩
theorem cases_6624395082bc_51 : Cases norm_6624395082bc_51 .aligned .opposed := obligation _ _

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
-/
/- 原文节选　第十七条　任何组织和个人不得阻碍红十字会工作人员依法履行救援、救助、救护职责。 -/
def norm_1a986b50da23_17 : Norm := ⟨"任何组织和个人", "阻碍红十字会工作人员依法履行救援、救助、救护职责", .forbid⟩
theorem cases_1a986b50da23_17 : Cases norm_1a986b50da23_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　红十字会工作人员应当依法履行职责。 -/
def norm_1a986b50da23_20 : Norm := ⟨"红十字会工作人员", "依法履行职责", .require⟩
theorem cases_1a986b50da23_20 : Cases norm_1a986b50da23_20 .aligned .opposed := obligation _ _

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
-/
/- 原文节选　第十二条　建设单位不得强行为施工单位提供建筑材料、构配件及指定建筑材料、构配件生产厂家。 -/
def norm_9b8b0c46fd08_12 : Norm := ⟨"建设单位", "强行为施工单位提供建筑材料、构配件及指定建筑材料、构配件生产厂家", .forbid⟩
theorem cases_9b8b0c46fd08_12 : Cases norm_9b8b0c46fd08_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十三条　勘察设计单位必须按其资质等级承担相应的勘察设计项目。 -/
def norm_9b8b0c46fd08_13 : Norm := ⟨"勘察设计单位", "按其资质等级承担相应的勘察设计项目", .require⟩
theorem cases_9b8b0c46fd08_13 : Cases norm_9b8b0c46fd08_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　勘察设计单位不得为建设单位、施工单位指定工程所用建筑材料、构配件及设备生产厂家。 -/
def norm_9b8b0c46fd08_14 : Norm := ⟨"勘察设计单位", "为建设单位、施工单位指定工程所用建筑材料、构配件及设备生产厂家", .forbid⟩
theorem cases_9b8b0c46fd08_14 : Cases norm_9b8b0c46fd08_14 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　施工单位必须按其资质等级承担相应的工程项目。 -/
def norm_9b8b0c46fd08_16 : Norm := ⟨"施工单位", "按其资质等级承担相应的工程项目", .require⟩
theorem cases_9b8b0c46fd08_16 : Cases norm_9b8b0c46fd08_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　施工单位应当对竣工交付使用的工程进行回访和保修，向建设单位作出有关使用、保养、维护的说明，并签署工程保修证书。 -/
def norm_9b8b0c46fd08_21 : Norm := ⟨"施工单位", "对竣工交付使用的工程进行回访和保修，向建设单位作出有关使用、保养、维护的说明，并签署工程保修证书", .require⟩
theorem cases_9b8b0c46fd08_21 : Cases norm_9b8b0c46fd08_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建设行政管理部门和相关行业主管部门应当建立健全工程建设企业及其从业人员的信用档案，完善工程建设市场各方主体和从业人员信用评价标准，根据信用状况实行分级分类监管，健全工程建设领域守信激励和失信惩戒机制。 -/
def norm_9b8b0c46fd08_30 : Norm := ⟨"建设行政管理部门和相关行业主管部门", "建立健全工程建设企业及其从业人员的信用档案，完善工程建设市场各方主体和从业人员信用评价标准，根据信用状况实行分级分类监管，健全工程建设领域守信激励和失信惩戒机制", .require⟩
theorem cases_9b8b0c46fd08_30 : Cases norm_9b8b0c46fd08_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　建设工程质量监督机构应当按照有关法律、法规和有关质量标准对建设工程质量进行监督。 -/
def norm_9b8b0c46fd08_31 : Norm := ⟨"建设工程质量监督机构", "按照有关法律、法规和有关质量标准对建设工程质量进行监督", .require⟩
theorem cases_9b8b0c46fd08_31 : Cases norm_9b8b0c46fd08_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　建设工程质量监督机构应当在工程施工中对工程质量进行抽查，对重要部位随时进行监督，发现质量问题，以书面形式责令采取解决措施。 -/
def norm_9b8b0c46fd08_33 : Norm := ⟨"建设工程质量监督机构", "在工程施工中对工程质量进行抽查，对重要部位随时进行监督，发现质量问题，以书面形式责令采取解决措施", .require⟩
theorem cases_9b8b0c46fd08_33 : Cases norm_9b8b0c46fd08_33 .aligned .opposed := obligation _ _

/- 《辽宁省开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882ab90dc1771
-/
/- 原文节选　第八条　省人民政府应当建立开发区统一协调机制，解决开发区建设和发展中的重大问题，指导地方人民政府做好开发区整合工作，避免同质化和低水平，形成有特色、差异化的发展格局。 -/
def norm_520b224087ac_8 : Norm := ⟨"省人民政府", "建立开发区统一协调机制，解决开发区建设和发展中的重大问题，指导地方人民政府做好开发区整合工作，避免同质化和低水平，形成有特色、差异化的发展格局", .require⟩
theorem cases_520b224087ac_8 : Cases norm_520b224087ac_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府有关部门应当按照职责分工，加强对开发区的分类指导，建立健全开发区综合考核评价体系，并根据综合考核评价结果，对开发区实行动态管理。 -/
def norm_520b224087ac_11 : Norm := ⟨"省人民政府有关部门", "按照职责分工，加强对开发区的分类指导，建立健全开发区综合考核评价体系，并根据综合考核评价结果，对开发区实行动态管理", .require⟩
theorem cases_520b224087ac_11 : Cases norm_520b224087ac_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府应当组织编制省开发区发展规划，科学确定开发区的区域布局，明确开发区的数量、产业定位、管理体制和未来发展方向。 -/
def norm_520b224087ac_12 : Norm := ⟨"省人民政府", "组织编制省开发区发展规划，科学确定开发区的区域布局，明确开发区的数量、产业定位、管理体制和未来发展方向", .require⟩
theorem cases_520b224087ac_12 : Cases norm_520b224087ac_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府应当建立健全开发区土地集约利用评价制度，评价结果纳入开发区综合考核评价体系，对符合发展规划、集约用地成效显著的开发区，给予用地倾斜支持。 -/
def norm_520b224087ac_20 : Norm := ⟨"省人民政府", "建立健全开发区土地集约利用评价制度，评价结果纳入开发区综合考核评价体系，对符合发展规划、集约用地成效显著的开发区，给予用地倾斜支持", .require⟩
theorem cases_520b224087ac_20 : Cases norm_520b224087ac_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省级主管部门应当分类建立健全开发区统计体系和报送制度，并对各开发区统计工作进行跟踪检查。 -/
def norm_520b224087ac_27 : Norm := ⟨"省级主管部门", "分类建立健全开发区统计体系和报送制度，并对各开发区统计工作进行跟踪检查", .require⟩
theorem cases_520b224087ac_27 : Cases norm_520b224087ac_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　开发区管理机构应当完善公共服务体系，建立政务服务平台，优化服务流程，推行一个窗口受理、集中办理、限时办结，为区内企业、投资创业者提供优质、便捷服务。 -/
def norm_520b224087ac_35 : Norm := ⟨"开发区管理机构", "完善公共服务体系，建立政务服务平台，优化服务流程，推行一个窗口受理、集中办理、限时办结，为区内企业、投资创业者提供优质、便捷服务", .require⟩
theorem cases_520b224087ac_35 : Cases norm_520b224087ac_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　任何国家机关及其工作人员不得滥用职权干扰开发区管理机构正常行使管理职权。 -/
def norm_520b224087ac_36 : Norm := ⟨"任何国家机关及其工作人员", "滥用职权干扰开发区管理机构正常行使管理职权", .forbid⟩
theorem cases_520b224087ac_36 : Cases norm_520b224087ac_36 .opposed .aligned := prohibition _ _

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
-/
/- 原文节选　第十三条　司法行政部门应当加强律师、公证、法律援助、司法鉴定、人民调解等公共法律服务体系建设，建立公共法律服务平台，落实一村（社区）一法律顾问制度，为公众提供精准法律服务。 -/
def norm_5723ff26baf8_13 : Norm := ⟨"司法行政部门", "加强律师、公证、法律援助、司法鉴定、人民调解等公共法律服务体系建设，建立公共法律服务平台，落实一村（社区）一法律顾问制度，为公众提供精准法律服务", .require⟩
theorem cases_5723ff26baf8_13 : Cases norm_5723ff26baf8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　国家机关应当健全完善领导干部集体学法制度，建立领导干部任职前法律知识考察制度，推动领导干部带头学法、模范守法、严格执法，把尊法学法守法用法情况作为考核领导班子和领导干部的重要内容，不断提高领导干部运用法治思维和法治方式深化改革、推动发展、化解矛盾、维护稳定、应对风险的能力。 -/
def norm_5723ff26baf8_15 : Norm := ⟨"国家机关", "健全完善领导干部集体学法制度，建立领导干部任职前法律知识考察制度，推动领导干部带头学法、模范守法、严格执法，把尊法学法守法用法情况作为考核领导班子和领导干部的重要内容，不断提高领导干部运用法治思维和法治方式深化改革、推动发展、化解矛盾、维护稳定、应对风险的能力", .require⟩
theorem cases_5723ff26baf8_15 : Cases norm_5723ff26baf8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　中小学校应当确定专（兼）职人员负责法治宣传教育工作，聘请具有法律工作经验的人员担任兼职法治副校长、法治辅导员。 -/
def norm_5723ff26baf8_17 : Norm := ⟨"中小学校", "确定专（兼）职人员负责法治宣传教育工作，聘请具有法律工作经验的人员担任兼职法治副校长、法治辅导员", .require⟩
theorem cases_5723ff26baf8_17 : Cases norm_5723ff26baf8_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校应当遵循教育规律和学生身心发展规律，加强法治宣传教育与行为规范相结合，运用课堂教学、晨读宪法、现场观摩、模拟法庭等方式，把以宪法为核心的法治理念融入学校教育的各个阶段，在学生日常生活中提高法治观念和法律意识。 -/
def norm_5723ff26baf8_18 : Norm := ⟨"学校", "遵循教育规律和学生身心发展规律，加强法治宣传教育与行为规范相结合，运用课堂教学、晨读宪法、现场观摩、模拟法庭等方式，把以宪法为核心的法治理念融入学校教育的各个阶段，在学生日常生活中提高法治观念和法律意识", .require⟩
theorem cases_5723ff26baf8_18 : Cases norm_5723ff26baf8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　民族宗教事务部门应当组织民族宗教工作人员和宗教教职人员进行法律知识培训，开展对少数民族和信教公民的法治宣传教育，引导其自觉维护宪法法律权威，增强国家意识和法律意识，践行社会主义核心价值观。 -/
def norm_5723ff26baf8_21 : Norm := ⟨"民族宗教事务部门", "组织民族宗教工作人员和宗教教职人员进行法律知识培训，开展对少数民族和信教公民的法治宣传教育，引导其自觉维护宪法法律权威，增强国家意识和法律意识，践行社会主义核心价值观", .require⟩
theorem cases_5723ff26baf8_21 : Cases norm_5723ff26baf8_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　卫生健康等部门应当加大医疗卫生、疾病预防控制等相关法律知识宣传力度，提高公民的疾病预防、应对突发公共卫生事件的意识和能力。 -/
def norm_5723ff26baf8_24 : Norm := ⟨"卫生健康等部门", "加大医疗卫生、疾病预防控制等相关法律知识宣传力度，提高公民的疾病预防、应对突发公共卫生事件的意识和能力", .require⟩
theorem cases_5723ff26baf8_24 : Cases norm_5723ff26baf8_24 .aligned .opposed := obligation _ _

/- 《辽宁省流动人口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d80e41cb9
-/
/- 原文节选　第二十条　执行本条例的部门及其工作人员必须忠于职守、公正廉洁。 -/
def norm_b3c01b660b25_20 : Norm := ⟨"执行本条例的部门及其工作人员", "忠于职守、公正廉洁", .require⟩
theorem cases_b3c01b660b25_20 : Cases norm_b3c01b660b25_20 .aligned .opposed := obligation _ _

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
-/
/- 原文节选　第四条　各级人民政府应当采取有效措施，强化对渔政、渔港监督、渔船检验机构人员的教育、管理和监督，提高队伍的整体素质。 -/
def norm_4b4d8eff6f11_4 : Norm := ⟨"各级人民政府", "采取有效措施，强化对渔政、渔港监督、渔船检验机构人员的教育、管理和监督，提高队伍的整体素质", .require⟩
theorem cases_4b4d8eff6f11_4 : Cases norm_4b4d8eff6f11_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　任何单位和个人不得在航道、港池、锚地和停泊区，从事有碍海上交通安全的捕捞、养殖等生产活动。 -/
def norm_4b4d8eff6f11_38 : Norm := ⟨"任何单位和个人", "在航道、港池、锚地和停泊区，从事有碍海上交通安全的捕捞、养殖等生产活动", .forbid⟩
theorem cases_4b4d8eff6f11_38 : Cases norm_4b4d8eff6f11_38 .opposed .aligned := prohibition _ _

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
-/
/- 原文节选　第二十五条　通信管理部门应当组织、监督电信运营企业保障人民政府应急处置通信系统畅通。 -/
def norm_d8ce8b1f2201_25 : Norm := ⟨"通信管理部门", "组织、监督电信运营企业保障人民政府应急处置通信系统畅通", .require⟩
theorem cases_d8ce8b1f2201_25 : Cases norm_d8ce8b1f2201_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　突发事件发生地的人民政府应当根据应急需要，动员、组织公民、法人和其他组织开展应急救援，维护社会秩序。 -/
def norm_d8ce8b1f2201_39 : Norm := ⟨"突发事件发生地的人民政府", "根据应急需要，动员、组织公民、法人和其他组织开展应急救援，维护社会秩序", .require⟩
theorem cases_d8ce8b1f2201_39 : Cases norm_d8ce8b1f2201_39 .aligned .opposed := obligation _ _

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
-/
/- 原文节选　第二十八条　政府投资兴办的养老机构应当优先保障孤老优抚对象、特困供养人员、计划生育特殊家庭和经济困难的高龄、失能等老年人的养老服务需求。 -/
def norm_02b3454c6206_28 : Norm := ⟨"政府投资兴办的养老机构", "优先保障孤老优抚对象、特困供养人员、计划生育特殊家庭和经济困难的高龄、失能等老年人的养老服务需求", .require⟩
theorem cases_02b3454c6206_28 : Cases norm_02b3454c6206_28 .aligned .opposed := obligation _ _

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
-/
/- 原文节选　第五条　省及沙化土地所在地区的县以上人民政府应当在资金投入、政策措施、综合治理等方面加强防沙治沙工作，定期对防沙治沙规划的实施情况进行监督检查，支持、督促相关部门开展防沙治沙工作。 -/
def norm_d260a09f575a_5 : Norm := ⟨"省及沙化土地所在地区的县以上人民政府", "在资金投入、政策措施、综合治理等方面加强防沙治沙工作，定期对防沙治沙规划的实施情况进行监督检查，支持、督促相关部门开展防沙治沙工作", .require⟩
theorem cases_d260a09f575a_5 : Cases norm_d260a09f575a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　沙化土地所在地区的县以上人民政府应当每年向同级人民代表大会及其常务委员会报告防沙治沙工作。 -/
def norm_d260a09f575a_6 : Norm := ⟨"沙化土地所在地区的县以上人民政府", "每年向同级人民代表大会及其常务委员会报告防沙治沙工作", .require⟩
theorem cases_d260a09f575a_6 : Cases norm_d260a09f575a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　沙化土地所在地区的各级人民政府应当将防沙治沙宣传纳入公益性宣传范围，组织有关部门开展防沙治沙宣传教育，普及防沙治沙知识，动员社会各界关心和支持防沙治沙事业。 -/
def norm_d260a09f575a_7 : Norm := ⟨"沙化土地所在地区的各级人民政府", "将防沙治沙宣传纳入公益性宣传范围，组织有关部门开展防沙治沙宣传教育，普及防沙治沙知识，动员社会各界关心和支持防沙治沙事业", .require⟩
theorem cases_d260a09f575a_7 : Cases norm_d260a09f575a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　沙化土地所在地区的县以上人民政府应当建立健全沙化土地林草植被管护制度，确定管护人员，明确管护责任，落实管护经费。 -/
def norm_d260a09f575a_16 : Norm := ⟨"沙化土地所在地区的县以上人民政府", "建立健全沙化土地林草植被管护制度，确定管护人员，明确管护责任，落实管护经费", .require⟩
theorem cases_d260a09f575a_16 : Cases norm_d260a09f575a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　草原地区的各级人民政府应当加强草场管理和建设，由畜牧行政主管部门负责指导农牧民改良草、畜品种，开展草原围栏，推行舍饲圈养。 -/
def norm_d260a09f575a_17 : Norm := ⟨"草原地区的各级人民政府", "加强草场管理和建设，由畜牧行政主管部门负责指导农牧民改良草、畜品种，开展草原围栏，推行舍饲圈养", .require⟩
theorem cases_d260a09f575a_17 : Cases norm_d260a09f575a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　林业行政主管部门应当在重点沙化土地所在地区建立长期性沙化土地监测站点，加强土地沙化情况的监测。 -/
def norm_d260a09f575a_18 : Norm := ⟨"林业行政主管部门", "在重点沙化土地所在地区建立长期性沙化土地监测站点，加强土地沙化情况的监测", .require⟩
theorem cases_d260a09f575a_18 : Cases norm_d260a09f575a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　沙化土地所在地区的县以上水行政主管部门应当建立健全水资源监测体系，动态监测水量和水质变化，合理调配、科学管理水资源，防止过度开发利用，维护沙化土地区域生态系统平衡。 -/
def norm_d260a09f575a_19 : Norm := ⟨"沙化土地所在地区的县以上水行政主管部门", "建立健全水资源监测体系，动态监测水量和水质变化，合理调配、科学管理水资源，防止过度开发利用，维护沙化土地区域生态系统平衡", .require⟩
theorem cases_d260a09f575a_19 : Cases norm_d260a09f575a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　沙化土地所在地区的县以上人民政府应当制定重大沙尘暴灾害应急预案。 -/
def norm_d260a09f575a_21 : Norm := ⟨"沙化土地所在地区的县以上人民政府", "制定重大沙尘暴灾害应急预案", .require⟩
theorem cases_d260a09f575a_21 : Cases norm_d260a09f575a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府应当根据防沙治沙需要，组织设立防沙治沙重点科研项目和示范、推广项目，并予以优先立项、优先安排经费。 -/
def norm_d260a09f575a_25 : Norm := ⟨"省人民政府", "根据防沙治沙需要，组织设立防沙治沙重点科研项目和示范、推广项目，并予以优先立项、优先安排经费", .require⟩
theorem cases_d260a09f575a_25 : Cases norm_d260a09f575a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　省及沙化土地所在地区的县以上人民政府应当在本级财政预算中按照防沙治沙规划通过项目预算安排资金，用于本级人民政府确定的防沙治沙工程，并随着财力的增加，加大对防沙治沙的资金投入。 -/
def norm_d260a09f575a_29 : Norm := ⟨"省及沙化土地所在地区的县以上人民政府", "在本级财政预算中按照防沙治沙规划通过项目预算安排资金，用于本级人民政府确定的防沙治沙工程，并随着财力的增加，加大对防沙治沙的资金投入", .require⟩
theorem cases_d260a09f575a_29 : Cases norm_d260a09f575a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省及沙化土地所在地区的市人民政府应当安排一定资金，用于防沙治沙的科学研究、技术推广和服务体系建设，对履行公益性防沙治沙职能所需经费给予保障。 -/
def norm_d260a09f575a_30 : Norm := ⟨"省及沙化土地所在地区的市人民政府", "安排一定资金，用于防沙治沙的科学研究、技术推广和服务体系建设，对履行公益性防沙治沙职能所需经费给予保障", .require⟩
theorem cases_d260a09f575a_30 : Cases norm_d260a09f575a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省及沙化土地所在地区的县以上人民政府应当加强公益性防沙治沙技术推广服务体系建设。 -/
def norm_d260a09f575a_31 : Norm := ⟨"省及沙化土地所在地区的县以上人民政府", "加强公益性防沙治沙技术推广服务体系建设", .require⟩
theorem cases_d260a09f575a_31 : Cases norm_d260a09f575a_31 .aligned .opposed := obligation _ _

/- 《辽宁省风景名胜保护管理暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c942e2af9
-/
/- 原文节选　第九条　任何单位或个人不得侵占风景名胜区。 -/
def norm_0fb4fa168b77_9 : Norm := ⟨"任何单位或个人", "侵占风景名胜区", .forbid⟩
theorem cases_0fb4fa168b77_9 : Cases norm_0fb4fa168b77_9 .opposed .aligned := prohibition _ _

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
-/
/- 原文节选　第三十三条　金融监管部门应当完善自贸试验区金融风险监测、评估、防范和处置制度，健全风险监控指标和分类规则，建立跨境资金流动风险全面监管机制。 -/
def norm_717d784f77f3_33 : Norm := ⟨"金融监管部门", "完善自贸试验区金融风险监测、评估、防范和处置制度，健全风险监控指标和分类规则，建立跨境资金流动风险全面监管机制", .require⟩
theorem cases_717d784f77f3_33 : Cases norm_717d784f77f3_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　税务部门应当在自贸试验区营造有利于企业发展、公平竞争的税收法治环境。 -/
def norm_717d784f77f3_43 : Norm := ⟨"税务部门", "在自贸试验区营造有利于企业发展、公平竞争的税收法治环境", .require⟩
theorem cases_717d784f77f3_43 : Cases norm_717d784f77f3_43 .aligned .opposed := obligation _ _

/- 《辽宁省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018114067e850f18
-/
/- 原文节选　第九条　被授予专利权的单位应当对职务发明创造的发明人或者设计人给予奖励或者报酬。 -/
def norm_c68baed0e66b_9 : Norm := ⟨"被授予专利权的单位", "对职务发明创造的发明人或者设计人给予奖励或者报酬", .require⟩
theorem cases_c68baed0e66b_9 : Cases norm_c68baed0e66b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　财政等有关行政部门应当在专利专项资金和其他资金中安排一定资金，采取贷款贴息、风险补助等方式，引导金融机构开展专利权质押贷款业务，为专利技术产业化项目提供资金支持。 -/
def norm_c68baed0e66b_16 : Norm := ⟨"财政等有关行政部门", "在专利专项资金和其他资金中安排一定资金，采取贷款贴息、风险补助等方式，引导金融机构开展专利权质押贷款业务，为专利技术产业化项目提供资金支持", .require⟩
theorem cases_c68baed0e66b_16 : Cases norm_c68baed0e66b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当完善专利交易市场，建立专利技术网络交易平台，促进发展专利代理、咨询、评估等服务业，规范专利权交易行为。 -/
def norm_c68baed0e66b_19 : Norm := ⟨"市人民政府", "完善专利交易市场，建立专利技术网络交易平台，促进发展专利代理、咨询、评估等服务业，规范专利权交易行为", .require⟩
theorem cases_c68baed0e66b_19 : Cases norm_c68baed0e66b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　专利管理部门应当建立专利保护和维权援助制度，为专利权人提供及时、有效的求助渠道，并发挥行业协会、专利服务机构的作用，指导专利维权援助机构开展相关活动。 -/
def norm_c68baed0e66b_25 : Norm := ⟨"专利管理部门", "建立专利保护和维权援助制度，为专利权人提供及时、有效的求助渠道，并发挥行业协会、专利服务机构的作用，指导专利维权援助机构开展相关活动", .require⟩
theorem cases_c68baed0e66b_25 : Cases norm_c68baed0e66b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　专利管理部门应当建立专利信息公共服务平台，建立支柱产业和重点技术领域的专利信息数据库，促进专利信息的传播、开发和利用。 -/
def norm_c68baed0e66b_27 : Norm := ⟨"专利管理部门", "建立专利信息公共服务平台，建立支柱产业和重点技术领域的专利信息数据库，促进专利信息的传播、开发和利用", .require⟩
theorem cases_c68baed0e66b_27 : Cases norm_c68baed0e66b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　专利管理部门应当监测本地区重点行业、支柱产业和重点技术领域的国内外专利状况，建立专利预警通报制度，指导有关行政部门和行业协会、企业建立专利预警与应急机制。 -/
def norm_c68baed0e66b_28 : Norm := ⟨"专利管理部门", "监测本地区重点行业、支柱产业和重点技术领域的国内外专利状况，建立专利预警通报制度，指导有关行政部门和行业协会、企业建立专利预警与应急机制", .require⟩
theorem cases_c68baed0e66b_28 : Cases norm_c68baed0e66b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　专利管理部门应当建立假冒专利及侵犯他人专利权的企业和个人的信用档案，将有关信用情况通报信用主管部门，并与省信用数据交换平台实现信息共享。 -/
def norm_c68baed0e66b_34 : Norm := ⟨"专利管理部门", "建立假冒专利及侵犯他人专利权的企业和个人的信用档案，将有关信用情况通报信用主管部门，并与省信用数据交换平台实现信息共享", .require⟩
theorem cases_c68baed0e66b_34 : Cases norm_c68baed0e66b_34 .aligned .opposed := obligation _ _

/- 《辽宁省东水济辽工程管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c23e8b3282
-/
/- 原文节选　第七条　省人民政府确定的工程管理单位应当做好工程运营、管护等工作，加强工程运行成本控制，提高工程管理水平和服务质量，保证供水工程正常运行。 -/
def norm_16a55e2d1ea0_7 : Norm := ⟨"省人民政府确定的工程管理单位", "做好工程运营、管护等工作，加强工程运行成本控制，提高工程管理水平和服务质量，保证供水工程正常运行", .require⟩
theorem cases_16a55e2d1ea0_7 : Cases norm_16a55e2d1ea0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工程管理单位应当建立健全工程管护制度，开展水量、水质监测，对工程设施进行日常管护，排查安全隐患。 -/
def norm_16a55e2d1ea0_19 : Norm := ⟨"工程管理单位", "建立健全工程管护制度，开展水量、水质监测，对工程设施进行日常管护，排查安全隐患", .require⟩
theorem cases_16a55e2d1ea0_19 : Cases norm_16a55e2d1ea0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省发展改革部门应当会同省水行政主管部门等有关部门，建立完善工程供水价格确定和调整机制，根据供水成本、费用，兼顾经济社会发展状况和市场供求变化等因素，分类制定并适时调整工程供水价格，同时征求工程管理单位意见。 -/
def norm_16a55e2d1ea0_23 : Norm := ⟨"省发展改革部门", "会同省水行政主管部门等有关部门，建立完善工程供水价格确定和调整机制，根据供水成本、费用，兼顾经济社会发展状况和市场供求变化等因素，分类制定并适时调整工程供水价格，同时征求工程管理单位意见", .require⟩
theorem cases_16a55e2d1ea0_23 : Cases norm_16a55e2d1ea0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省水行政主管部门应当根据工程管理单位提出的工程年度供水计划建议，结合供水安全、生态保护，统筹安排好本省生活、生产经营和生态环境用水的供水调度管理。 -/
def norm_16a55e2d1ea0_25 : Norm := ⟨"省水行政主管部门", "根据工程管理单位提出的工程年度供水计划建议，结合供水安全、生态保护，统筹安排好本省生活、生产经营和生态环境用水的供水调度管理", .require⟩
theorem cases_16a55e2d1ea0_25 : Cases norm_16a55e2d1ea0_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　工程管理单位应当服从省人民政府有关应急指挥机构的应急调度，优先满足城乡居民生活用水，兼顾生产经营和生态环境用水。 -/
def norm_16a55e2d1ea0_26 : Norm := ⟨"工程管理单位", "服从省人民政府有关应急指挥机构的应急调度，优先满足城乡居民生活用水，兼顾生产经营和生态环境用水", .require⟩
theorem cases_16a55e2d1ea0_26 : Cases norm_16a55e2d1ea0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公安机关应当在水库、配水站等工程重要部位设置治安站点或者警务室，并配置警务、辅警人员，维护管理秩序，保护工程安全。 -/
def norm_16a55e2d1ea0_29 : Norm := ⟨"公安机关", "在水库、配水站等工程重要部位设置治安站点或者警务室，并配置警务、辅警人员，维护管理秩序，保护工程安全", .require⟩
theorem cases_16a55e2d1ea0_29 : Cases norm_16a55e2d1ea0_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　工程管理单位应当设立专职巡查队伍，建立日常巡查制度，完善重点部位视频监控等安全技术防范措施，与属地有关部门建立值班联络和工程管护联动机制，及时制止违法行为，并向有关部门报告，配合行政执法部门查处相关违法犯罪行为。 -/
def norm_16a55e2d1ea0_30 : Norm := ⟨"工程管理单位", "设立专职巡查队伍，建立日常巡查制度，完善重点部位视频监控等安全技术防范措施，与属地有关部门建立值班联络和工程管护联动机制，及时制止违法行为，并向有关部门报告，配合行政执法部门查处相关违法犯罪行为", .require⟩
theorem cases_16a55e2d1ea0_30 : Cases norm_16a55e2d1ea0_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　水行政主管部门和工程管理单位应当加强工程保护的宣传、教育工作，增强公众的保护意识，引导公众自觉保护工程安全。 -/
def norm_16a55e2d1ea0_31 : Norm := ⟨"水行政主管部门和工程管理单位", "加强工程保护的宣传、教育工作，增强公众的保护意识，引导公众自觉保护工程安全", .require⟩
theorem cases_16a55e2d1ea0_31 : Cases norm_16a55e2d1ea0_31 .aligned .opposed := obligation _ _

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
-/
/- 原文节选　第五条　中医药行业组织应当加强行业自律，开展行业诚信建设和服务，规范行业发展秩序，促进行业健康发展。 -/
def norm_83c1cf6cfbdb_5 : Norm := ⟨"中医药行业组织", "加强行业自律，开展行业诚信建设和服务，规范行业发展秩序，促进行业健康发展", .require⟩
theorem cases_83c1cf6cfbdb_5 : Cases norm_83c1cf6cfbdb_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　中医医疗机构配备的医务人员应当以中医药专业技术人员为主，主要提供中医药服务。 -/
def norm_83c1cf6cfbdb_10 : Norm := ⟨"中医医疗机构配备的医务人员", "以中医药专业技术人员为主，主要提供中医药服务", .require⟩
theorem cases_83c1cf6cfbdb_10 : Cases norm_83c1cf6cfbdb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　中医药主管部门应当完善中医药治未病服务体系，推进医疗机构治未病科室建设，组织制定并推广中医药治未病干预方案。 -/
def norm_83c1cf6cfbdb_17 : Norm := ⟨"中医药主管部门", "完善中医药治未病服务体系，推进医疗机构治未病科室建设，组织制定并推广中医药治未病干预方案", .require⟩
theorem cases_83c1cf6cfbdb_17 : Cases norm_83c1cf6cfbdb_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　中医药主管部门应当推动中医药服务在老年护理、安宁疗护中的应用，鼓励中医医疗机构与养老机构合作，增加中医药老年健康服务供给，创新中医药老年健康服务模式。 -/
def norm_83c1cf6cfbdb_18 : Norm := ⟨"中医药主管部门", "推动中医药服务在老年护理、安宁疗护中的应用，鼓励中医医疗机构与养老机构合作，增加中医药老年健康服务供给，创新中医药老年健康服务模式", .require⟩
theorem cases_83c1cf6cfbdb_18 : Cases norm_83c1cf6cfbdb_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　卫生健康部门应当支持综合医院、妇幼保健机构、专科医院等医疗机构建立健全中西医协同诊疗机制，创新中西医结合医疗模式，并将中西医结合工作纳入医院等级评审等考核体系。 -/
def norm_83c1cf6cfbdb_20 : Norm := ⟨"卫生健康部门", "支持综合医院、妇幼保健机构、专科医院等医疗机构建立健全中西医协同诊疗机制，创新中西医结合医疗模式，并将中西医结合工作纳入医院等级评审等考核体系", .require⟩
theorem cases_83c1cf6cfbdb_20 : Cases norm_83c1cf6cfbdb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省中医药主管部门应当会同发展改革、工业和信息化、农业农村、林业和草原等部门制定中药保护和产业发展规划，经省人民政府批准后实施。 -/
def norm_83c1cf6cfbdb_24 : Norm := ⟨"省中医药主管部门", "会同发展改革、工业和信息化、农业农村、林业和草原等部门制定中药保护和产业发展规划，经省人民政府批准后实施", .require⟩
theorem cases_83c1cf6cfbdb_24 : Cases norm_83c1cf6cfbdb_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省中医药主管部门应当会同农业农村、林业和草原等部门按照规定对药用野生动植物资源进行定期普查和动态监测，建立重点中药材物种保护名录，建立中药材种质基因库、种质资源保护地，完善中药材资源保护制度。 -/
def norm_83c1cf6cfbdb_25 : Norm := ⟨"省中医药主管部门", "会同农业农村、林业和草原等部门按照规定对药用野生动植物资源进行定期普查和动态监测，建立重点中药材物种保护名录，建立中药材种质基因库、种质资源保护地，完善中药材资源保护制度", .require⟩
theorem cases_83c1cf6cfbdb_25 : Cases norm_83c1cf6cfbdb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省中医药主管部门应当会同市场监督管理、药品监督管理、农业农村等部门制定本省道地中药材目录和标准质量评价体系，加强对本省道地中药材的原产地、种质资源和品牌保护。 -/
def norm_83c1cf6cfbdb_26 : Norm := ⟨"省中医药主管部门", "会同市场监督管理、药品监督管理、农业农村等部门制定本省道地中药材目录和标准质量评价体系，加强对本省道地中药材的原产地、种质资源和品牌保护", .require⟩
theorem cases_83c1cf6cfbdb_26 : Cases norm_83c1cf6cfbdb_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省药品监督管理部门应当结合本省道地、大宗中药材种养殖情况，遵循产地趁鲜切制传统加工习惯，制定本省产地趁鲜切制中药材目录和产地趁鲜切制中药材加工指导意见。 -/
def norm_83c1cf6cfbdb_30 : Norm := ⟨"省药品监督管理部门", "结合本省道地、大宗中药材种养殖情况，遵循产地趁鲜切制传统加工习惯，制定本省产地趁鲜切制中药材目录和产地趁鲜切制中药材加工指导意见", .require⟩
theorem cases_83c1cf6cfbdb_30 : Cases norm_83c1cf6cfbdb_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　中医药主管部门应当会同有关部门组织遴选本省中医药学术传承项目和传承人，并为传承活动提供必要条件。 -/
def norm_83c1cf6cfbdb_38 : Norm := ⟨"中医药主管部门", "会同有关部门组织遴选本省中医药学术传承项目和传承人，并为传承活动提供必要条件", .require⟩
theorem cases_83c1cf6cfbdb_38 : Cases norm_83c1cf6cfbdb_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　知识产权部门应当会同中医药主管部门、市场监督管理等部门加强中医药知识产权保护，完善中医药知识产权保护机制，为申请中医药专利、商标、地理标志、植物新品种等知识产权保护提供指导和帮助。 -/
def norm_83c1cf6cfbdb_41 : Norm := ⟨"知识产权部门", "会同中医药主管部门、市场监督管理等部门加强中医药知识产权保护，完善中医药知识产权保护机制，为申请中医药专利、商标、地理标志、植物新品种等知识产权保护提供指导和帮助", .require⟩
theorem cases_83c1cf6cfbdb_41 : Cases norm_83c1cf6cfbdb_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　中医药主管部门应当开展中医药文化科普活动，培育中医药文化科普队伍，宣传中医药文化核心价值和理念，开展公民中医药文化素养调查和评价。 -/
def norm_83c1cf6cfbdb_42 : Norm := ⟨"中医药主管部门", "开展中医药文化科普活动，培育中医药文化科普队伍，宣传中医药文化核心价值和理念，开展公民中医药文化素养调查和评价", .require⟩
theorem cases_83c1cf6cfbdb_42 : Cases norm_83c1cf6cfbdb_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　省教育部门应当会同中医药主管部门加强医教协同，推进中医药毕业后教育与专业学位教育相衔接，建立健全符合中医药特点的中医医师规范化培训制度。 -/
def norm_83c1cf6cfbdb_46 : Norm := ⟨"省教育部门", "会同中医药主管部门加强医教协同，推进中医药毕业后教育与专业学位教育相衔接，建立健全符合中医药特点的中医医师规范化培训制度", .require⟩
theorem cases_83c1cf6cfbdb_46 : Cases norm_83c1cf6cfbdb_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　中医药主管部门应当发展中医药师承教育，支持有丰富临床经验和技术专长的中医医师和中药专业技术人员在执业、业务活动中带徒授业，传授中医药理论和技术方法，培养中医药专业技术人员。 -/
def norm_83c1cf6cfbdb_47 : Norm := ⟨"中医药主管部门", "发展中医药师承教育，支持有丰富临床经验和技术专长的中医医师和中药专业技术人员在执业、业务活动中带徒授业，传授中医药理论和技术方法，培养中医药专业技术人员", .require⟩
theorem cases_83c1cf6cfbdb_47 : Cases norm_83c1cf6cfbdb_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　省中医药主管部门应当会同市场监督管理、药品监督管理等部门加强中医药标准化建设，建立健全中医药标准体系，完善中医药标准化工作推进和落实机制。 -/
def norm_83c1cf6cfbdb_50 : Norm := ⟨"省中医药主管部门", "会同市场监督管理、药品监督管理等部门加强中医药标准化建设，建立健全中医药标准体系，完善中医药标准化工作推进和落实机制", .require⟩
theorem cases_83c1cf6cfbdb_50 : Cases norm_83c1cf6cfbdb_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　中医药主管部门应当加强中医药监管能力建设，合理配备人员力量，开展中医药服务监督检查。 -/
def norm_83c1cf6cfbdb_55 : Norm := ⟨"中医药主管部门", "加强中医药监管能力建设，合理配备人员力量，开展中医药服务监督检查", .require⟩
theorem cases_83c1cf6cfbdb_55 : Cases norm_83c1cf6cfbdb_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　中医药主管部门应当会同有关部门加强中医药领域信用监管，按照国家和本省有关规定将相关信息共享到信用信息共享平台，依法实施守信激励、失信惩戒。 -/
def norm_83c1cf6cfbdb_56 : Norm := ⟨"中医药主管部门", "会同有关部门加强中医药领域信用监管，按照国家和本省有关规定将相关信息共享到信用信息共享平台，依法实施守信激励、失信惩戒", .require⟩
theorem cases_83c1cf6cfbdb_56 : Cases norm_83c1cf6cfbdb_56 .aligned .opposed := obligation _ _

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
-/
/- 原文节选　第九条　学校应当按照国家有关规定投保学生意外伤害校方责任保险，所需经费由学校公用经费支出。 -/
def norm_97cce4475a5f_9 : Norm := ⟨"学校", "按照国家有关规定投保学生意外伤害校方责任保险，所需经费由学校公用经费支出", .require⟩
theorem cases_97cce4475a5f_9 : Cases norm_97cce4475a5f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　学校必须按国家规定的标准每年组织学生进行一次身体健康检查，所需经费由学校公用经费支出。 -/
def norm_97cce4475a5f_10 : Norm := ⟨"学校", "按国家规定的标准每年组织学生进行一次身体健康检查，所需经费由学校公用经费支出", .require⟩
theorem cases_97cce4475a5f_10 : Cases norm_97cce4475a5f_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当按照国家规定的办学标准制定学校建设的具体标准并组织实施。 -/
def norm_97cce4475a5f_11 : Norm := ⟨"省人民政府", "按照国家规定的办学标准制定学校建设的具体标准并组织实施", .require⟩
theorem cases_97cce4475a5f_11 : Cases norm_97cce4475a5f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省教育行政部门应当统筹规划特殊教育学校的布局和发展。 -/
def norm_97cce4475a5f_15 : Norm := ⟨"省教育行政部门", "统筹规划特殊教育学校的布局和发展", .require⟩
theorem cases_97cce4475a5f_15 : Cases norm_97cce4475a5f_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校不得擅自向学生收费。 -/
def norm_97cce4475a5f_19 : Norm := ⟨"学校", "擅自向学生收费", .forbid⟩
theorem cases_97cce4475a5f_19 : Cases norm_97cce4475a5f_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　学校应当按照国家有关规定，结合师生比例，均衡编班和配备教师，并向学生家长公布。 -/
def norm_97cce4475a5f_20 : Norm := ⟨"学校", "按照国家有关规定，结合师生比例，均衡编班和配备教师，并向学生家长公布", .require⟩
theorem cases_97cce4475a5f_20 : Cases norm_97cce4475a5f_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省教育行政部门应当会同有关部门加强中小学师资培养，采取措施吸引优良生源接受师范教育，从事义务教育工作。 -/
def norm_97cce4475a5f_21 : Norm := ⟨"省教育行政部门", "会同有关部门加强中小学师资培养，采取措施吸引优良生源接受师范教育，从事义务教育工作", .require⟩
theorem cases_97cce4475a5f_21 : Cases norm_97cce4475a5f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省教育行政部门应当加强统筹协调，拓宽教师交流渠道，优化教师资源配置，重点做好农村、贫困地区、少数民族地区和薄弱学校的教师资源配备，加大对口支援力度，鼓励并组织城市中小学教师到农村任教。 -/
def norm_97cce4475a5f_22 : Norm := ⟨"省教育行政部门", "加强统筹协调，拓宽教师交流渠道，优化教师资源配置，重点做好农村、贫困地区、少数民族地区和薄弱学校的教师资源配备，加大对口支援力度，鼓励并组织城市中小学教师到农村任教", .require⟩
theorem cases_97cce4475a5f_22 : Cases norm_97cce4475a5f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　教育行政部门应当建立与素质教育相适应的义务教育教学质量监测评价体系，深化考试评价制度改革。 -/
def norm_97cce4475a5f_25 : Norm := ⟨"教育行政部门", "建立与素质教育相适应的义务教育教学质量监测评价体系，深化考试评价制度改革", .require⟩
theorem cases_97cce4475a5f_25 : Cases norm_97cce4475a5f_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　教育行政部门和学校应当以学生日常行为养成教育为基础，改善德育工作方式和评价方法，逐步形成不同教育阶段相衔接、教育内容分层次递进、学校教育和家庭教育及社会教育相互贯通的德育工作体系，培养学生自觉接受和遵守社会公共道德规范。 -/
def norm_97cce4475a5f_27 : Norm := ⟨"教育行政部门和学校", "以学生日常行为养成教育为基础，改善德育工作方式和评价方法，逐步形成不同教育阶段相衔接、教育内容分层次递进、学校教育和家庭教育及社会教育相互贯通的德育工作体系，培养学生自觉接受和遵守社会公共道德规范", .require⟩
theorem cases_97cce4475a5f_27 : Cases norm_97cce4475a5f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校应当加强体育工作，保证学生每天在校期间至少锻炼1小时，保证体育课的教学效果，开展丰富的课外体育健身运动，使学生达到国家学生体质健康标准。 -/
def norm_97cce4475a5f_28 : Norm := ⟨"学校", "加强体育工作，保证学生每天在校期间至少锻炼1小时，保证体育课的教学效果，开展丰富的课外体育健身运动，使学生达到国家学生体质健康标准", .require⟩
theorem cases_97cce4475a5f_28 : Cases norm_97cce4475a5f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当进行人身安全、自救和公共卫生等教育，根据学生成长的不同阶段开展多种专题教育，使学生具备交通、治安、火灾、地震、食物中毒等方面的安全防范意识和自我保护常识，并组织进行逃生自救、互救和紧急疏散避险等应急演练。 -/
def norm_97cce4475a5f_30 : Norm := ⟨"学校", "进行人身安全、自救和公共卫生等教育，根据学生成长的不同阶段开展多种专题教育，使学生具备交通、治安、火灾、地震、食物中毒等方面的安全防范意识和自我保护常识，并组织进行逃生自救、互救和紧急疏散避险等应急演练", .require⟩
theorem cases_97cce4475a5f_30 : Cases norm_97cce4475a5f_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县以上人民政府应当将义务教育经费全面纳入财政保障范围，确保用于国家实施义务教育财政拨款的增长比例高于财政经常性收入的增长比例，保证按照在校生人数平均的义务教育费用逐步增长，保证义务教育阶段教职工工资和学生人均公用经费逐步增长。 -/
def norm_97cce4475a5f_32 : Norm := ⟨"县以上人民政府", "将义务教育经费全面纳入财政保障范围，确保用于国家实施义务教育财政拨款的增长比例高于财政经常性收入的增长比例，保证按照在校生人数平均的义务教育费用逐步增长，保证义务教育阶段教职工工资和学生人均公用经费逐步增长", .require⟩
theorem cases_97cce4475a5f_32 : Cases norm_97cce4475a5f_32 .aligned .opposed := obligation _ _

/- 《辽宁省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a75c8673b0f97
-/
/- 原文节选　第四条　各级人民政府应当统筹发展和安全，实施国家粮食安全战略，坚持藏粮于地、藏粮于技，严格耕地种植用途管控，加强粮食生产、储备、流通、加工以及应急保障能力建设，健全种粮农民收益保障机制，提高粮食综合生产能力，维护国家粮食安全。 -/
def norm_eb0bbe4c8b6d_4 : Norm := ⟨"各级人民政府", "统筹发展和安全，实施国家粮食安全战略，坚持藏粮于地、藏粮于技，严格耕地种植用途管控，加强粮食生产、储备、流通、加工以及应急保障能力建设，健全种粮农民收益保障机制，提高粮食综合生产能力，维护国家粮食安全", .require⟩
theorem cases_eb0bbe4c8b6d_4 : Cases norm_eb0bbe4c8b6d_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当全面落实耕地保护责任制，严格执行耕地和永久基本农田保护制度，严格控制农用地转为建设用地，严格控制耕地转为林地、园地等其他类型农用地，推进高标准农田建设，加强黑土地保护利用，逐步把永久基本农田全部建成高标准农田，确保耕地总量不减少、质量有提高。 -/
def norm_eb0bbe4c8b6d_9 : Norm := ⟨"各级人民政府", "全面落实耕地保护责任制，严格执行耕地和永久基本农田保护制度，严格控制农用地转为建设用地，严格控制耕地转为林地、园地等其他类型农用地，推进高标准农田建设，加强黑土地保护利用，逐步把永久基本农田全部建成高标准农田，确保耕地总量不减少、质量有提高", .require⟩
theorem cases_eb0bbe4c8b6d_9 : Cases norm_eb0bbe4c8b6d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当立足资源禀赋发展农业特色产业，加快推进标准化生产基地建设，巩固优势产业地位，推进乡村产业提质升级。 -/
def norm_eb0bbe4c8b6d_12 : Norm := ⟨"各级人民政府", "立足资源禀赋发展农业特色产业，加快推进标准化生产基地建设，巩固优势产业地位，推进乡村产业提质升级", .require⟩
theorem cases_eb0bbe4c8b6d_12 : Cases norm_eb0bbe4c8b6d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当支持现代化设施农业发展，推动建设标准规范、装备先进、产出高效的现代种养设施，鼓励建设塑料大棚、日光温室、贮藏保鲜窖等设施，提升蔬菜、水果、水产品等生产供应能力。 -/
def norm_eb0bbe4c8b6d_13 : Norm := ⟨"各级人民政府", "支持现代化设施农业发展，推动建设标准规范、装备先进、产出高效的现代种养设施，鼓励建设塑料大棚、日光温室、贮藏保鲜窖等设施，提升蔬菜、水果、水产品等生产供应能力", .require⟩
theorem cases_eb0bbe4c8b6d_13 : Cases norm_eb0bbe4c8b6d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当加快培育农业产业化龙头企业，推动农产品加工集聚区建设，打造农产品加工产业集群，推进粮食、畜禽产品、水产品等产地初加工和精深加工以及副产物综合利用。 -/
def norm_eb0bbe4c8b6d_14 : Norm := ⟨"各级人民政府", "加快培育农业产业化龙头企业，推动农产品加工集聚区建设，打造农产品加工产业集群，推进粮食、畜禽产品、水产品等产地初加工和精深加工以及副产物综合利用", .require⟩
theorem cases_eb0bbe4c8b6d_14 : Cases norm_eb0bbe4c8b6d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当鼓励和支持农产品批发市场、综合加工配送中心、产地集中配送中心和农村地名标志导向等建设，支持发展农村电子商务，健全农产品销售公共服务平台，推动建设适应农产品网络销售的供应链体系、运营服务体系和支撑保障体系。 -/
def norm_eb0bbe4c8b6d_15 : Norm := ⟨"各级人民政府", "鼓励和支持农产品批发市场、综合加工配送中心、产地集中配送中心和农村地名标志导向等建设，支持发展农村电子商务，健全农产品销售公共服务平台，推动建设适应农产品网络销售的供应链体系、运营服务体系和支撑保障体系", .require⟩
theorem cases_eb0bbe4c8b6d_15 : Cases norm_eb0bbe4c8b6d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府应当大力培育农业品牌，夯实农产品品质基础，加强农产品区域公用品牌培育、认证、推广、保护和监督，推动区域公用品牌与企业品牌、产品品牌协同发展，开展跨界融合创新品牌营销，推动农业对外开放，提高农产品国际竞争力。 -/
def norm_eb0bbe4c8b6d_16 : Norm := ⟨"各级人民政府", "大力培育农业品牌，夯实农产品品质基础，加强农产品区域公用品牌培育、认证、推广、保护和监督，推动区域公用品牌与企业品牌、产品品牌协同发展，开展跨界融合创新品牌营销，推动农业对外开放，提高农产品国际竞争力", .require⟩
theorem cases_eb0bbe4c8b6d_16 : Cases norm_eb0bbe4c8b6d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当加快推动乡村养老服务产业发展，依托乡村自然资源优势，合理规划养老服务产业布局，加快培育乡村养老服务经营主体，发展乡村特色养老服务产业，建立健全预防、治疗、康复相结合的服务体系，提供适合不同需求的养老服务。 -/
def norm_eb0bbe4c8b6d_20 : Norm := ⟨"各级人民政府", "加快推动乡村养老服务产业发展，依托乡村自然资源优势，合理规划养老服务产业布局，加快培育乡村养老服务经营主体，发展乡村特色养老服务产业，建立健全预防、治疗、康复相结合的服务体系，提供适合不同需求的养老服务", .require⟩
theorem cases_eb0bbe4c8b6d_20 : Cases norm_eb0bbe4c8b6d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当建立健全有利于农民收入稳定增长的机制，鼓励和支持农民拓宽增收渠道。 -/
def norm_eb0bbe4c8b6d_21 : Norm := ⟨"各级人民政府", "建立健全有利于农民收入稳定增长的机制，鼓励和支持农民拓宽增收渠道", .require⟩
theorem cases_eb0bbe4c8b6d_21 : Cases norm_eb0bbe4c8b6d_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当加强乡村教师、乡村医生队伍建设，鼓励和支持城市教师、医生和高等学校相关专业毕业生到农村服务。 -/
def norm_eb0bbe4c8b6d_25 : Norm := ⟨"各级人民政府", "加强乡村教师、乡村医生队伍建设，鼓励和支持城市教师、医生和高等学校相关专业毕业生到农村服务", .require⟩
theorem cases_eb0bbe4c8b6d_25 : Cases norm_eb0bbe4c8b6d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当加强农村精神文明建设，组织开展文明村镇和文明家庭创建等新时代文明实践活动，支持农业农村农民题材文艺创作，倡导科学健康生活方式，培育文明乡风、良好家风、淳朴民风，促进乡村社会文明。 -/
def norm_eb0bbe4c8b6d_26 : Norm := ⟨"各级人民政府", "加强农村精神文明建设，组织开展文明村镇和文明家庭创建等新时代文明实践活动，支持农业农村农民题材文艺创作，倡导科学健康生活方式，培育文明乡风、良好家风、淳朴民风，促进乡村社会文明", .require⟩
theorem cases_eb0bbe4c8b6d_26 : Cases norm_eb0bbe4c8b6d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当完善乡村公共文化基础设施，统筹新时代文明实践中心（所、站）、乡镇综合文化站、村级综合性文化服务中心、乡村文化广场和公共体育设施等建设，完善应急广播体系，鼓励乡村自办群众性文化体育、节日民俗等活动，丰富乡村文化生活。 -/
def norm_eb0bbe4c8b6d_27 : Norm := ⟨"各级人民政府", "完善乡村公共文化基础设施，统筹新时代文明实践中心（所、站）、乡镇综合文化站、村级综合性文化服务中心、乡村文化广场和公共体育设施等建设，完善应急广播体系，鼓励乡村自办群众性文化体育、节日民俗等活动，丰富乡村文化生活", .require⟩
theorem cases_eb0bbe4c8b6d_27 : Cases norm_eb0bbe4c8b6d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当保护农业文化遗产和非物质文化遗产，推动乡村非遗工坊建设，传承传统技艺和传统节庆等民俗。 -/
def norm_eb0bbe4c8b6d_28 : Norm := ⟨"各级人民政府", "保护农业文化遗产和非物质文化遗产，推动乡村非遗工坊建设，传承传统技艺和传统节庆等民俗", .require⟩
theorem cases_eb0bbe4c8b6d_28 : Cases norm_eb0bbe4c8b6d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当统筹山水林田湖草沙系统治理，推进生态优先、节约集约、绿色低碳发展，改善乡村生态环境。 -/
def norm_eb0bbe4c8b6d_30 : Norm := ⟨"各级人民政府", "统筹山水林田湖草沙系统治理，推进生态优先、节约集约、绿色低碳发展，改善乡村生态环境", .require⟩
theorem cases_eb0bbe4c8b6d_30 : Cases norm_eb0bbe4c8b6d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当加强农业面源污染防治，引导农药、肥料、农用薄膜等农业投入品科学合理使用，农作物秸秆、畜禽粪污等废弃物资源化，以及产业模式生态化。 -/
def norm_eb0bbe4c8b6d_31 : Norm := ⟨"各级人民政府", "加强农业面源污染防治，引导农药、肥料、农用薄膜等农业投入品科学合理使用，农作物秸秆、畜禽粪污等废弃物资源化，以及产业模式生态化", .require⟩
theorem cases_eb0bbe4c8b6d_31 : Cases norm_eb0bbe4c8b6d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当推进农村人居环境整治，开展爱国卫生运动，健全农村人居环境长效管护机制，保持村庄公共空间整洁、有序、美观，建设宜居宜业和美乡村。 -/
def norm_eb0bbe4c8b6d_32 : Norm := ⟨"各级人民政府", "推进农村人居环境整治，开展爱国卫生运动，健全农村人居环境长效管护机制，保持村庄公共空间整洁、有序、美观，建设宜居宜业和美乡村", .require⟩
theorem cases_eb0bbe4c8b6d_32 : Cases norm_eb0bbe4c8b6d_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当加强基层执法队伍建设，推行乡镇综合行政执法改革，整合执法力量和资源，提高执法能力。 -/
def norm_eb0bbe4c8b6d_37 : Norm := ⟨"各级人民政府", "加强基层执法队伍建设，推行乡镇综合行政执法改革，整合执法力量和资源，提高执法能力", .require⟩
theorem cases_eb0bbe4c8b6d_37 : Cases norm_eb0bbe4c8b6d_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　各级人民政府应当协同推进乡村振兴战略和新型城镇化战略的实施，逐步健全全民覆盖、普惠共享、城乡一体的基本公共服务体系，促进公共教育、医疗卫生、社会保障等资源向农村倾斜，加快县域城乡融合发展，推进城乡基本公共服务均等化。 -/
def norm_eb0bbe4c8b6d_39 : Norm := ⟨"各级人民政府", "协同推进乡村振兴战略和新型城镇化战略的实施，逐步健全全民覆盖、普惠共享、城乡一体的基本公共服务体系，促进公共教育、医疗卫生、社会保障等资源向农村倾斜，加快县域城乡融合发展，推进城乡基本公共服务均等化", .require⟩
theorem cases_eb0bbe4c8b6d_39 : Cases norm_eb0bbe4c8b6d_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各级人民政府应当建立健全基本公共教育服务体系，优化县域教育布局，持续改善农村学校办学条件，支持开展网络远程教育，推动学前教育普及普惠安全优质发展，推进义务教育城乡学校共同体建设，加强县域普通高中帮扶工作。 -/
def norm_eb0bbe4c8b6d_41 : Norm := ⟨"各级人民政府", "建立健全基本公共教育服务体系，优化县域教育布局，持续改善农村学校办学条件，支持开展网络远程教育，推动学前教育普及普惠安全优质发展，推进义务教育城乡学校共同体建设，加强县域普通高中帮扶工作", .require⟩
theorem cases_eb0bbe4c8b6d_41 : Cases norm_eb0bbe4c8b6d_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当完善覆盖农村人口的常态化防止返贫致贫机制，建立健全易返贫致贫人口动态监测预警和帮扶机制，加大社会保障、就业帮扶、产业帮扶等政策支持力度，构建成长性好、带动能力强的帮扶产业体系，推进脱贫地区帮扶产业高质量发展，增强其内生发展能力。 -/
def norm_eb0bbe4c8b6d_45 : Norm := ⟨"各级人民政府", "完善覆盖农村人口的常态化防止返贫致贫机制，建立健全易返贫致贫人口动态监测预警和帮扶机制，加大社会保障、就业帮扶、产业帮扶等政策支持力度，构建成长性好、带动能力强的帮扶产业体系，推进脱贫地区帮扶产业高质量发展，增强其内生发展能力", .require⟩
theorem cases_eb0bbe4c8b6d_45 : Cases norm_eb0bbe4c8b6d_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　省人民政府有关部门应当建立客观反映乡村振兴进展的指标和统计体系。 -/
def norm_eb0bbe4c8b6d_49 : Norm := ⟨"省人民政府有关部门", "建立客观反映乡村振兴进展的指标和统计体系", .require⟩
theorem cases_eb0bbe4c8b6d_49 : Cases norm_eb0bbe4c8b6d_49 .aligned .opposed := obligation _ _

/- 《辽宁省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193ec6834103779
-/
/- 原文节选　第六条　省人民政府人力资源社会保障行政部门应当组织开展人力资源服务标准化建设，加强人力资源服务标准的推广与应用，建立人力资源服务机构分类和评估指标体系，发挥人力资源服务标准在行业引导、服务规范、市场监管等方面的作用。 -/
def norm_7dddee3249dd_6 : Norm := ⟨"省人民政府人力资源社会保障行政部门", "组织开展人力资源服务标准化建设，加强人力资源服务标准的推广与应用，建立人力资源服务机构分类和评估指标体系，发挥人力资源服务标准在行业引导、服务规范、市场监管等方面的作用", .require⟩
theorem cases_7dddee3249dd_6 : Cases norm_7dddee3249dd_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　人力资源社会保障行政部门应当按照市场主导、需求引领原则，培育龙头企业、引进知名企业、鼓励兴办小微企业，落实相关扶持政策，推动经营性人力资源服务机构发展。 -/
def norm_7dddee3249dd_16 : Norm := ⟨"人力资源社会保障行政部门", "按照市场主导、需求引领原则，培育龙头企业、引进知名企业、鼓励兴办小微企业，落实相关扶持政策，推动经营性人力资源服务机构发展", .require⟩
theorem cases_7dddee3249dd_16 : Cases norm_7dddee3249dd_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　人力资源社会保障行政部门应当加强人力资源服务业人才培养，依托高等学校、科研院所、中等职业学校、技工学校、培训机构、企业等建立人力资源服务培训基地和实训基地，开展从业人员以及高层次人才研修培训、学术交流。 -/
def norm_7dddee3249dd_17 : Norm := ⟨"人力资源社会保障行政部门", "加强人力资源服务业人才培养，依托高等学校、科研院所、中等职业学校、技工学校、培训机构、企业等建立人力资源服务培训基地和实训基地，开展从业人员以及高层次人才研修培训、学术交流", .require⟩
theorem cases_7dddee3249dd_17 : Cases norm_7dddee3249dd_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公共人力资源服务机构应当加强流动人员人事档案的管理，建立健全档案管理和公共服务制度。 -/
def norm_7dddee3249dd_23 : Norm := ⟨"公共人力资源服务机构", "加强流动人员人事档案的管理，建立健全档案管理和公共服务制度", .require⟩
theorem cases_7dddee3249dd_23 : Cases norm_7dddee3249dd_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　人力资源社会保障行政部门应当公开申请行政许可和办理备案的材料目录、办事指南和咨询监督电话等信息，优化办理流程，推行“一网通办”，提升经营性人力资源服务机构申请行政许可、办理备案便利化程度。 -/
def norm_7dddee3249dd_27 : Norm := ⟨"人力资源社会保障行政部门", "公开申请行政许可和办理备案的材料目录、办事指南和咨询监督电话等信息，优化办理流程，推行“一网通办”，提升经营性人力资源服务机构申请行政许可、办理备案便利化程度", .require⟩
theorem cases_7dddee3249dd_27 : Cases norm_7dddee3249dd_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公共人力资源服务机构应当加强内部管理，完善服务功能，统一服务流程，推进公共人力资源服务均等化、信息化、标准化和便民化，不断提高服务质量和效率。 -/
def norm_7dddee3249dd_28 : Norm := ⟨"公共人力资源服务机构", "加强内部管理，完善服务功能，统一服务流程，推进公共人力资源服务均等化、信息化、标准化和便民化，不断提高服务质量和效率", .require⟩
theorem cases_7dddee3249dd_28 : Cases norm_7dddee3249dd_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　人力资源服务机构应当加强内部制度建设，健全财务管理制度，建立服务台账，如实记录服务对象、服务过程、服务结果等信息。 -/
def norm_7dddee3249dd_37 : Norm := ⟨"人力资源服务机构", "加强内部制度建设，健全财务管理制度，建立服务台账，如实记录服务对象、服务过程、服务结果等信息", .require⟩
theorem cases_7dddee3249dd_37 : Cases norm_7dddee3249dd_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　人力资源社会保障行政部门应当完善监督管理机制，加强对人力资源服务机构和人力资源市场活动的监督检查。 -/
def norm_7dddee3249dd_38 : Norm := ⟨"人力资源社会保障行政部门", "完善监督管理机制，加强对人力资源服务机构和人力资源市场活动的监督检查", .require⟩
theorem cases_7dddee3249dd_38 : Cases norm_7dddee3249dd_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　人力资源社会保障行政部门应当对服务不规范、违法风险较高、举报投诉比较集中、发生失信行为的人力资源服务机构相关负责人，进行警示约谈，督促其及时整改。 -/
def norm_7dddee3249dd_40 : Norm := ⟨"人力资源社会保障行政部门", "对服务不规范、违法风险较高、举报投诉比较集中、发生失信行为的人力资源服务机构相关负责人，进行警示约谈，督促其及时整改", .require⟩
theorem cases_7dddee3249dd_40 : Cases norm_7dddee3249dd_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　人力资源社会保障行政部门应当推进人力资源市场诚信体系建设，完善人力资源服务机构信用评价制度，将用人单位、个人和人力资源服务机构的信用情况纳入信用信息共享平台，依法实施守信激励和失信惩戒。 -/
def norm_7dddee3249dd_41 : Norm := ⟨"人力资源社会保障行政部门", "推进人力资源市场诚信体系建设，完善人力资源服务机构信用评价制度，将用人单位、个人和人力资源服务机构的信用情况纳入信用信息共享平台，依法实施守信激励和失信惩戒", .require⟩
theorem cases_7dddee3249dd_41 : Cases norm_7dddee3249dd_41 .aligned .opposed := obligation _ _

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
-/
/- 原文节选　第二十四条　承办单位应当及时征求代表对办理工作和答复的意见。 -/
def norm_e9a340d2d2fb_24 : Norm := ⟨"承办单位", "及时征求代表对办理工作和答复的意见", .require⟩
theorem cases_e9a340d2d2fb_24 : Cases norm_e9a340d2d2fb_24 .aligned .opposed := obligation _ _

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
-/
/- 原文节选　第八十条　有关部门和单位应当根据年度立法计划的安排，按照保证立法质量的要求，组织法规草案的起草工作，按时提出地方性法规草案。 -/
def norm_98337048664b_80 : Norm := ⟨"有关部门和单位", "根据年度立法计划的安排，按照保证立法质量的要求，组织法规草案的起草工作，按时提出地方性法规草案", .require⟩
theorem cases_98337048664b_80 : Cases norm_98337048664b_80 .aligned .opposed := obligation _ _

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
-/
/- 原文节选　第十一条　省人民代表大会人事选举委员会应当对省人民政府、省监察委员会、省高级人民法院、省人民检察院提出的任免案进行初步审查，并向主任会议报告。 -/
def norm_8b1f4985a375_11 : Norm := ⟨"省人民代表大会人事选举委员会", "对省人民政府、省监察委员会、省高级人民法院、省人民检察院提出的任免案进行初步审查，并向主任会议报告", .require⟩
theorem cases_8b1f4985a375_11 : Cases norm_8b1f4985a375_11 .aligned .opposed := obligation _ _

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
-/
/- 原文节选　第十条　价格主管部门应当及时发布价格政策，建立和完善价格违法行为举报制度，公布举报电话、电子信箱。 -/
def norm_74eb9f6ab263_10 : Norm := ⟨"价格主管部门", "及时发布价格政策，建立和完善价格违法行为举报制度，公布举报电话、电子信箱", .require⟩
theorem cases_74eb9f6ab263_10 : Cases norm_74eb9f6ab263_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　价格主管部门应当利用新闻媒体及时公布群众关心的价格信息和价格违法行为。 -/
def norm_74eb9f6ab263_11 : Norm := ⟨"价格主管部门", "利用新闻媒体及时公布群众关心的价格信息和价格违法行为", .require⟩
theorem cases_74eb9f6ab263_11 : Cases norm_74eb9f6ab263_11 .aligned .opposed := obligation _ _

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
-/
/- 原文节选　第四条　企业应当建立工资集体协商制度，依法与职工开展工资集体协商。 -/
def norm_872e9c994410_4 : Norm := ⟨"企业", "建立工资集体协商制度，依法与职工开展工资集体协商", .require⟩
theorem cases_872e9c994410_4 : Cases norm_872e9c994410_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　职工方协商代表应当由企业工会组织职工竞选或者工会推选产生候选人，由职工代表大会选举产生协商代表。 -/
def norm_872e9c994410_11 : Norm := ⟨"职工方协商代表", "由企业工会组织职工竞选或者工会推选产生候选人，由职工代表大会选举产生协商代表", .require⟩
theorem cases_872e9c994410_11 : Cases norm_872e9c994410_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　企业应当为双方协商代表履行职责提供必要的工作时间和工作条件。 -/
def norm_872e9c994410_17 : Norm := ⟨"企业", "为双方协商代表履行职责提供必要的工作时间和工作条件", .require⟩
theorem cases_872e9c994410_17 : Cases norm_872e9c994410_17 .aligned .opposed := obligation _ _

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
-/
/- 原文节选　第五条　企业应当依法保障职工的知情权、参与权、表达权、监督权等民主权利。 -/
def norm_4b53a8c74d37_5 : Norm := ⟨"企业", "依法保障职工的知情权、参与权、表达权、监督权等民主权利", .require⟩
theorem cases_4b53a8c74d37_5 : Cases norm_4b53a8c74d37_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　企业应当依法建立职工代表大会制度。 -/
def norm_4b53a8c74d37_8 : Norm := ⟨"企业", "依法建立职工代表大会制度", .require⟩
theorem cases_4b53a8c74d37_8 : Cases norm_4b53a8c74d37_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　企业应当就集体合同的订立、变更和续订，以及直接涉及职工切身利益的其他事项，依照法律、法规的规定与职工进行集体协商。 -/
def norm_4b53a8c74d37_18 : Norm := ⟨"企业", "就集体合同的订立、变更和续订，以及直接涉及职工切身利益的其他事项，依照法律、法规的规定与职工进行集体协商", .require⟩
theorem cases_4b53a8c74d37_18 : Cases norm_4b53a8c74d37_18 .aligned .opposed := obligation _ _

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
-/
/- 原文节选　第十一条　税务机关应当严格执行法律、行政法规和税收服务规范，保障市场主体依法享受各项税收优惠政策。 -/
def norm_40647c718fb4_11 : Norm := ⟨"税务机关", "严格执行法律、行政法规和税收服务规范，保障市场主体依法享受各项税收优惠政策", .require⟩
theorem cases_40647c718fb4_11 : Cases norm_40647c718fb4_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　税务机关应当按照国家规定，深化办税缴费便利化改革，优化办税流程、拓宽办税渠道、简化涉税资料、压缩办税时间、提高办税效率，推进涉税服务事项网上办理。 -/
def norm_40647c718fb4_12 : Norm := ⟨"税务机关", "按照国家规定，深化办税缴费便利化改革，优化办税流程、拓宽办税渠道、简化涉税资料、压缩办税时间、提高办税效率，推进涉税服务事项网上办理", .require⟩
theorem cases_40647c718fb4_12 : Cases norm_40647c718fb4_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省营商环境建设主管部门应当组织编制全省统一标准的办事指南，明确服务事项名称、设定依据、申请条件、申请材料、办理程序和办结时限等信息，做到不同层级同一服务事项同一办理标准，实现政务服务和公共服务标准化。 -/
def norm_40647c718fb4_21 : Norm := ⟨"省营商环境建设主管部门", "组织编制全省统一标准的办事指南，明确服务事项名称、设定依据、申请条件、申请材料、办理程序和办结时限等信息，做到不同层级同一服务事项同一办理标准，实现政务服务和公共服务标准化", .require⟩
theorem cases_40647c718fb4_21 : Cases norm_40647c718fb4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　政府有关部门应当完善内部工作制度，建立健全岗位责任制、限时办结制、首问负责制、一次性告知制、否定备案制等工作制度。 -/
def norm_40647c718fb4_23 : Norm := ⟨"政府有关部门", "完善内部工作制度，建立健全岗位责任制、限时办结制、首问负责制、一次性告知制、否定备案制等工作制度", .require⟩
theorem cases_40647c718fb4_23 : Cases norm_40647c718fb4_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　行政许可的设定机关和实施机关应当建立健全行政许可评估和清理制度，定期对其设定或者实施的行政许可进行评估和清理。 -/
def norm_40647c718fb4_32 : Norm := ⟨"行政许可的设定机关和实施机关", "建立健全行政许可评估和清理制度，定期对其设定或者实施的行政许可进行评估和清理", .require⟩
theorem cases_40647c718fb4_32 : Cases norm_40647c718fb4_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　营商环境建设主管部门应当完善处理损害营商环境投诉举报制度，制定损害营商环境投诉举报办法，对投诉举报实行统一受理、按责转办、跟踪督办，并按照相关规定的时限将办理情况反馈投诉举报人。 -/
def norm_40647c718fb4_45 : Norm := ⟨"营商环境建设主管部门", "完善处理损害营商环境投诉举报制度，制定损害营商环境投诉举报办法，对投诉举报实行统一受理、按责转办、跟踪督办，并按照相关规定的时限将办理情况反馈投诉举报人", .require⟩
theorem cases_40647c718fb4_45 : Cases norm_40647c718fb4_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　营商环境建设主管部门应当建立营商环境监督员制度，邀请人大代表、政协委员和民主党派、工商联代表及律师、专家学者、企业经营者、城乡居民代表等担任营商环境监督员，协助开展营商环境监督工作。 -/
def norm_40647c718fb4_47 : Norm := ⟨"营商环境建设主管部门", "建立营商环境监督员制度，邀请人大代表、政协委员和民主党派、工商联代表及律师、专家学者、企业经营者、城乡居民代表等担任营商环境监督员，协助开展营商环境监督工作", .require⟩
theorem cases_40647c718fb4_47 : Cases norm_40647c718fb4_47 .aligned .opposed := obligation _ _

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
-/
/- 原文节选　第四条　会计人员应当依法履行职责，忠于职守，坚持原则。 -/
def norm_b2252afcbf85_4 : Norm := ⟨"会计人员", "依法履行职责，忠于职守，坚持原则", .require⟩
theorem cases_b2252afcbf85_4 : Cases norm_b2252afcbf85_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　单位应当支持会计人员通过多种方式参加会计继续教育。 -/
def norm_b2252afcbf85_13 : Norm := ⟨"单位", "支持会计人员通过多种方式参加会计继续教育", .require⟩
theorem cases_b2252afcbf85_13 : Cases norm_b2252afcbf85_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　单位应当根据国家统一的会计制度进行会计核算，提供真实、完整、准确的会计信息。 -/
def norm_b2252afcbf85_14 : Norm := ⟨"单位", "根据国家统一的会计制度进行会计核算，提供真实、完整、准确的会计信息", .require⟩
theorem cases_b2252afcbf85_14 : Cases norm_b2252afcbf85_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　代理记账机构应当经市财政部门依法批准，并领取财政部统一印制的代理记账许可证书后，方可从事代理记账业务。 -/
def norm_b2252afcbf85_19 : Norm := ⟨"代理记账机构", "经市财政部门依法批准，并领取财政部统一印制的代理记账许可证书后，方可从事代理记账业务", .require⟩
theorem cases_b2252afcbf85_19 : Cases norm_b2252afcbf85_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　代理记账机构应当按照国家有关规定，定期将代理记账机构及其从业人员基本信息等情况向市财政部门备案，接受监督检查。 -/
def norm_b2252afcbf85_23 : Norm := ⟨"代理记账机构", "按照国家有关规定，定期将代理记账机构及其从业人员基本信息等情况向市财政部门备案，接受监督检查", .require⟩
theorem cases_b2252afcbf85_23 : Cases norm_b2252afcbf85_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　单位应当根据业务特点和管理要求，建立和完善不相容职务分离控制、授权审批控制、会计系统控制、预算控制等内部控制制度，加强会计监督。 -/
def norm_b2252afcbf85_24 : Norm := ⟨"单位", "根据业务特点和管理要求，建立和完善不相容职务分离控制、授权审批控制、会计系统控制、预算控制等内部控制制度，加强会计监督", .require⟩
theorem cases_b2252afcbf85_24 : Cases norm_b2252afcbf85_24 .aligned .opposed := obligation _ _

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
-/
/- 原文节选　第十七条　任何单位和个人不得收受或者通过他人收受贿赂，为经营者谋取交易机会或者竞争优势。 -/
def norm_88c94f584724_17 : Norm := ⟨"任何单位和个人", "收受或者通过他人收受贿赂，为经营者谋取交易机会或者竞争优势", .forbid⟩
theorem cases_88c94f584724_17 : Cases norm_88c94f584724_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　监督检查部门应当推动运用互联网、大数据、人工智能等现代技术进行市场竞争监管，认定竞争违法行为，预警、识别影响公平竞争的市场运行风险，提升市场监管能力。 -/
def norm_88c94f584724_22 : Norm := ⟨"监督检查部门", "推动运用互联网、大数据、人工智能等现代技术进行市场竞争监管，认定竞争违法行为，预警、识别影响公平竞争的市场运行风险，提升市场监管能力", .require⟩
theorem cases_88c94f584724_22 : Cases norm_88c94f584724_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　社会信用主管部门以及其他有关部门应当建立健全信用监管机制，依法将市场主体竞争行为纳入信用监管体系，根据信用状况实行分级分类监管，强化守信激励和失信惩戒。 -/
def norm_88c94f584724_23 : Norm := ⟨"社会信用主管部门以及其他有关部门", "建立健全信用监管机制，依法将市场主体竞争行为纳入信用监管体系，根据信用状况实行分级分类监管，强化守信激励和失信惩戒", .require⟩
theorem cases_88c94f584724_23 : Cases norm_88c94f584724_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　监督检查部门应当建立健全影响市场公平竞争行为的投诉举报制度，畅通投诉举报渠道。 -/
def norm_88c94f584724_24 : Norm := ⟨"监督检查部门", "建立健全影响市场公平竞争行为的投诉举报制度，畅通投诉举报渠道", .require⟩
theorem cases_88c94f584724_24 : Cases norm_88c94f584724_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　监督检查部门应当与有关单位和部门建立信息共享和协同配合工作机制，加强情况通报和案件线索移送，开展调查取证协查协助。 -/
def norm_88c94f584724_27 : Norm := ⟨"监督检查部门", "与有关单位和部门建立信息共享和协同配合工作机制，加强情况通报和案件线索移送，开展调查取证协查协助", .require⟩
theorem cases_88c94f584724_27 : Cases norm_88c94f584724_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　行业组织应当依照法律、法规和章程，加强行业自律，强化自我教育、自我管理、自我监督，依法调处会员之间的竞争纠纷，引导、规范会员依法竞争。 -/
def norm_88c94f584724_29 : Norm := ⟨"行业组织", "依照法律、法规和章程，加强行业自律，强化自我教育、自我管理、自我监督，依法调处会员之间的竞争纠纷，引导、规范会员依法竞争", .require⟩
theorem cases_88c94f584724_29 : Cases norm_88c94f584724_29 .aligned .opposed := obligation _ _

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
-/
/- 原文节选　第十二条　居民委员会应当结合社区特点，组织和引导居民开展小型多样的全民健身活动。 -/
def norm_8524f5f043c9_12 : Norm := ⟨"居民委员会", "结合社区特点，组织和引导居民开展小型多样的全民健身活动", .require⟩
theorem cases_8524f5f043c9_12 : Cases norm_8524f5f043c9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　体育类社团组织应当根据章程，组织成员参与推广体育项目和开展全民健身活动，并对全民健身活动给予指导和支持。 -/
def norm_8524f5f043c9_14 : Norm := ⟨"体育类社团组织", "根据章程，组织成员参与推广体育项目和开展全民健身活动，并对全民健身活动给予指导和支持", .require⟩
theorem cases_8524f5f043c9_14 : Cases norm_8524f5f043c9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学校应当按照有关法律、法规和相关规定配备合格的体育教师，配置体育场地、设施和器材，并根据不同年龄阶段安排体育课教学时间，指导学生开展体育活动。 -/
def norm_8524f5f043c9_15 : Norm := ⟨"学校", "按照有关法律、法规和相关规定配备合格的体育教师，配置体育场地、设施和器材，并根据不同年龄阶段安排体育课教学时间，指导学生开展体育活动", .require⟩
theorem cases_8524f5f043c9_15 : Cases norm_8524f5f043c9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当实施国家学生体质健康标准，建立学生体质健康档案，每年对学生进行一次体质抽样监测，并根据学生体质监测结果，指导学生科学开展体育活动。 -/
def norm_8524f5f043c9_16 : Norm := ⟨"学校", "实施国家学生体质健康标准，建立学生体质健康档案，每年对学生进行一次体质抽样监测，并根据学生体质监测结果，指导学生科学开展体育活动", .require⟩
theorem cases_8524f5f043c9_16 : Cases norm_8524f5f043c9_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得侵占、破坏全民健身设施。 -/
def norm_8524f5f043c9_23 : Norm := ⟨"任何单位和个人", "侵占、破坏全民健身设施", .forbid⟩
theorem cases_8524f5f043c9_23 : Cases norm_8524f5f043c9_23 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　体育行政部门应当根据国家有关标准，建立健全全民健身器材的设计、采购、审核、发放、维护、监督等机制，根据场地规模、使用频次、参与人数的情况，逐步保证城乡社区免费配置满足基本需求的健身器材。 -/
def norm_8524f5f043c9_27 : Norm := ⟨"体育行政部门", "根据国家有关标准，建立健全全民健身器材的设计、采购、审核、发放、维护、监督等机制，根据场地规模、使用频次、参与人数的情况，逐步保证城乡社区免费配置满足基本需求的健身器材", .require⟩
theorem cases_8524f5f043c9_27 : Cases norm_8524f5f043c9_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府体育行政部门应当负责组织社会力量，开展全民健身志愿服务活动，建立以社会体育指导员为主体，优秀运动员、教练员、体育科技工作者、体育教师、体育专业学生、医务工作者和其他社会热心人士参与的全民健身志愿服务队伍。 -/
def norm_8524f5f043c9_33 : Norm := ⟨"县级以上人民政府体育行政部门", "负责组织社会力量，开展全民健身志愿服务活动，建立以社会体育指导员为主体，优秀运动员、教练员、体育科技工作者、体育教师、体育专业学生、医务工作者和其他社会热心人士参与的全民健身志愿服务队伍", .require⟩
theorem cases_8524f5f043c9_33 : Cases norm_8524f5f043c9_33 .aligned .opposed := obligation _ _

/- 《辽宁省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805f7a647a5
-/
/- 原文节选　第二十六条　公安机关应当开展安全技术防范工作监督检查，及时发现并督促整改安全技术防范隐患，进行安全技术防范宣传教育。 -/
def norm_e126017d3aba_26 : Norm := ⟨"公安机关", "开展安全技术防范工作监督检查，及时发现并督促整改安全技术防范隐患，进行安全技术防范宣传教育", .require⟩
theorem cases_e126017d3aba_26 : Cases norm_e126017d3aba_26 .aligned .opposed := obligation _ _

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
-/
/- 原文节选　第二十二条　省公安机关应当会同有关部门，按照国家和本省规定，参照本地区上年度在岗职工平均工资、城镇居民人均可支配收入等标准，结合辅警履行岗位职责的专业性、危险性、劳动强度以及辅警的层级等级等，制定辅警薪酬管理办法，报省人民政府批准。 -/
def norm_5a79a9060513_22 : Norm := ⟨"省公安机关", "会同有关部门，按照国家和本省规定，参照本地区上年度在岗职工平均工资、城镇居民人均可支配收入等标准，结合辅警履行岗位职责的专业性、危险性、劳动强度以及辅警的层级等级等，制定辅警薪酬管理办法，报省人民政府批准", .require⟩
theorem cases_5a79a9060513_22 : Cases norm_5a79a9060513_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当定期组织辅警参加健康检查，开展辅警心理健康教育和辅导，并建立心理健康档案。 -/
def norm_5a79a9060513_26 : Norm := ⟨"公安机关", "定期组织辅警参加健康检查，开展辅警心理健康教育和辅导，并建立心理健康档案", .require⟩
theorem cases_5a79a9060513_26 : Cases norm_5a79a9060513_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公安机关应当切实加强辅警队伍建设，实行辅警管理实名制，优化工作岗位和流程，加强信息化、智能化建设，提高辅助执法能力和效率。 -/
def norm_5a79a9060513_31 : Norm := ⟨"公安机关", "切实加强辅警队伍建设，实行辅警管理实名制，优化工作岗位和流程，加强信息化、智能化建设，提高辅助执法能力和效率", .require⟩
theorem cases_5a79a9060513_31 : Cases norm_5a79a9060513_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关应当建立人民警察带领辅警履行职责管理机制，明确管理使用辅警的第一责任、领导责任，带辅人民警察监督管理辅警的直接责任。 -/
def norm_5a79a9060513_32 : Norm := ⟨"公安机关", "建立人民警察带领辅警履行职责管理机制，明确管理使用辅警的第一责任、领导责任，带辅人民警察监督管理辅警的直接责任", .require⟩
theorem cases_5a79a9060513_32 : Cases norm_5a79a9060513_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公安机关应当对辅警实行层级化管理，按照国家规定的标准和程序，评定、晋升或者降低辅警层级。 -/
def norm_5a79a9060513_33 : Norm := ⟨"公安机关", "对辅警实行层级化管理，按照国家规定的标准和程序，评定、晋升或者降低辅警层级", .require⟩
theorem cases_5a79a9060513_33 : Cases norm_5a79a9060513_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公安机关应当建立健全辅警教育培训工作体系，加强对辅警思想政治、法律法规、业务知识、纪律作风、保密管理、体能技能等的教育培训，提升辅警的职业素质和专业能力。 -/
def norm_5a79a9060513_34 : Norm := ⟨"公安机关", "建立健全辅警教育培训工作体系，加强对辅警思想政治、法律法规、业务知识、纪律作风、保密管理、体能技能等的教育培训，提升辅警的职业素质和专业能力", .require⟩
theorem cases_5a79a9060513_34 : Cases norm_5a79a9060513_34 .aligned .opposed := obligation _ _

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
-/
/- 原文节选　第二十一条　公路管理机构应当定期对养护的公路桥梁进行检查。 -/
def norm_fd7c93069473_21 : Norm := ⟨"公路管理机构", "定期对养护的公路桥梁进行检查", .require⟩
theorem cases_fd7c93069473_21 : Cases norm_fd7c93069473_21 .aligned .opposed := obligation _ _

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
-/
/- 原文节选　第二十二条　民政部门应当建立特殊困难老年人探访关爱制度，及时了解其居家生活情况，并根据实际需要提供相应的服务和帮助，防范和化解安全风险。 -/
def norm_a83ad8cdf931_22 : Norm := ⟨"民政部门", "建立特殊困难老年人探访关爱制度，及时了解其居家生活情况，并根据实际需要提供相应的服务和帮助，防范和化解安全风险", .require⟩
theorem cases_a83ad8cdf931_22 : Cases norm_a83ad8cdf931_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县人民政府应当综合考虑辖区内老年人口分布、助餐服务需求等因素，依托提供居家和社区养老服务的机构、社区综合服务设施、养老机构内部食堂、餐饮企业等建设老年助餐点，为老年人提供助餐服务。 -/
def norm_a83ad8cdf931_27 : Norm := ⟨"县人民政府", "综合考虑辖区内老年人口分布、助餐服务需求等因素，依托提供居家和社区养老服务的机构、社区综合服务设施、养老机构内部食堂、餐饮企业等建设老年助餐点，为老年人提供助餐服务", .require⟩
theorem cases_a83ad8cdf931_27 : Cases norm_a83ad8cdf931_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　设立养老机构应当符合国家有关规定，依法办理登记、备案等相关手续。 -/
def norm_a83ad8cdf931_32 : Norm := ⟨"设立养老机构", "符合国家有关规定，依法办理登记、备案等相关手续", .require⟩
theorem cases_a83ad8cdf931_32 : Cases norm_a83ad8cdf931_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　养老机构应当有固定的服务场所，配备与运营服务相适应的管理人员、专业技术人员，按照护理等级配备规定数量的护理人员。 -/
def norm_a83ad8cdf931_33 : Norm := ⟨"养老机构", "有固定的服务场所，配备与运营服务相适应的管理人员、专业技术人员，按照护理等级配备规定数量的护理人员", .require⟩
theorem cases_a83ad8cdf931_33 : Cases norm_a83ad8cdf931_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老机构应当与入住的老年人或者其代理人依法签订养老服务协议，明确双方权利和义务，并按照约定内容为老年人提供服务。 -/
def norm_a83ad8cdf931_34 : Norm := ⟨"养老机构", "与入住的老年人或者其代理人依法签订养老服务协议，明确双方权利和义务，并按照约定内容为老年人提供服务", .require⟩
theorem cases_a83ad8cdf931_34 : Cases norm_a83ad8cdf931_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　养老机构应当依法履行安全生产主体责任，建立健全建筑、消防、医疗卫生、食品药品、设施设备、安全值守等安全管理制度，按照有关法律、法规和强制性标准开展服务活动，开展经常性安全检查，及时消除安全隐患。 -/
def norm_a83ad8cdf931_35 : Norm := ⟨"养老机构", "依法履行安全生产主体责任，建立健全建筑、消防、医疗卫生、食品药品、设施设备、安全值守等安全管理制度，按照有关法律、法规和强制性标准开展服务活动，开展经常性安全检查，及时消除安全隐患", .require⟩
theorem cases_a83ad8cdf931_35 : Cases norm_a83ad8cdf931_35 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　养老服务机构应当与养老服务工作人员签订合同，加强劳动保护和职业防护，依法缴纳社会保险费，定期开展健康检查，适时提供心理咨询疏导服务。 -/
def norm_a83ad8cdf931_50 : Norm := ⟨"养老服务机构", "与养老服务工作人员签订合同，加强劳动保护和职业防护，依法缴纳社会保险费，定期开展健康检查，适时提供心理咨询疏导服务", .require⟩
theorem cases_a83ad8cdf931_50 : Cases norm_a83ad8cdf931_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　养老服务机构应当加强对养老服务从业人员的职业道德教育、职业技能和安全知识培训，提高其职业道德素养、业务能力和应急处置能力。 -/
def norm_a83ad8cdf931_51 : Norm := ⟨"养老服务机构", "加强对养老服务从业人员的职业道德教育、职业技能和安全知识培训，提高其职业道德素养、业务能力和应急处置能力", .require⟩
theorem cases_a83ad8cdf931_51 : Cases norm_a83ad8cdf931_51 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　省人民政府应当对照国家基本养老服务清单，根据经济社会发展水平和养老服务需求等情况，制定并公布全省基本养老服务清单，明确具体服务对象、内容、标准等。 -/
def norm_a83ad8cdf931_60 : Norm := ⟨"省人民政府", "对照国家基本养老服务清单，根据经济社会发展水平和养老服务需求等情况，制定并公布全省基本养老服务清单，明确具体服务对象、内容、标准等", .require⟩
theorem cases_a83ad8cdf931_60 : Cases norm_a83ad8cdf931_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　民政部门应当会同医疗保障等部门按照国家和本省有关规定开展老年人能力综合评估，科学确定老年人养老服务需求类型和照料护理等级。 -/
def norm_a83ad8cdf931_64 : Norm := ⟨"民政部门", "会同医疗保障等部门按照国家和本省有关规定开展老年人能力综合评估，科学确定老年人养老服务需求类型和照料护理等级", .require⟩
theorem cases_a83ad8cdf931_64 : Cases norm_a83ad8cdf931_64 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　民政部门应当建立健全养老机构等级评定制度，定期对养老机构的设施设备、人员配备、管理水平、服务质量、社会信誉等进行综合评定。 -/
def norm_a83ad8cdf931_71 : Norm := ⟨"民政部门", "建立健全养老机构等级评定制度，定期对养老机构的设施设备、人员配备、管理水平、服务质量、社会信誉等进行综合评定", .require⟩
theorem cases_a83ad8cdf931_71 : Cases norm_a83ad8cdf931_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　民政部门应当建立兜底保障型养老机构运营评估考核制度，将床位利用、闲置整改落实情况纳入年度绩效指标体系，提升资源使用效能、运营效率。 -/
def norm_a83ad8cdf931_72 : Norm := ⟨"民政部门", "建立兜底保障型养老机构运营评估考核制度，将床位利用、闲置整改落实情况纳入年度绩效指标体系，提升资源使用效能、运营效率", .require⟩
theorem cases_a83ad8cdf931_72 : Cases norm_a83ad8cdf931_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　省民政部门应当会同市场监督管理部门制定养老服务地方标准，建立健全养老服务标准体系。 -/
def norm_a83ad8cdf931_74 : Norm := ⟨"省民政部门", "会同市场监督管理部门制定养老服务地方标准，建立健全养老服务标准体系", .require⟩
theorem cases_a83ad8cdf931_74 : Cases norm_a83ad8cdf931_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　有关部门应当加强对养老机构预收服务费的监督管理，对养老服务领域非法集资、诈骗等行为的有关情况进行监测和分析，加强风险提示。 -/
def norm_a83ad8cdf931_75 : Norm := ⟨"有关部门", "加强对养老机构预收服务费的监督管理，对养老服务领域非法集资、诈骗等行为的有关情况进行监测和分析，加强风险提示", .require⟩
theorem cases_a83ad8cdf931_75 : Cases norm_a83ad8cdf931_75 .aligned .opposed := obligation _ _

end LocalLaw.Duty
