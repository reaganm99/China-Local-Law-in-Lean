import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《四平市乡村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e052671d50cf1
-/
/- 原文节选　第六条　村（居）民委员会应当通过村（居）民会议将乡村人居环境治理纳入村规民约（居民公约），组织开展乡村人居环境治理活动。 -/
def norm_89e75b2d1ba3_6 : Norm := ⟨"村（居）民委员会", "通过村（居）民会议将乡村人居环境治理纳入村规民约（居民公约），组织开展乡村人居环境治理活动", .require⟩
theorem cases_89e75b2d1ba3_6 : Cases norm_89e75b2d1ba3_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　单位和个人应当按照有关规定将生活垃圾投放到垃圾收集设施，或者将易腐烂、可降解的生活垃圾进行堆肥还田。 -/
def norm_89e75b2d1ba3_8 : Norm := ⟨"单位和个人", "按照有关规定将生活垃圾投放到垃圾收集设施，或者将易腐烂、可降解的生活垃圾进行堆肥还田", .require⟩
theorem cases_89e75b2d1ba3_8 : Cases norm_89e75b2d1ba3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　工程施工单位应当按照有关规定将乡村建设活动中产生的建筑垃圾进行有效利用或者负责清运到建筑垃圾处置场所。 -/
def norm_89e75b2d1ba3_9 : Norm := ⟨"工程施工单位", "按照有关规定将乡村建设活动中产生的建筑垃圾进行有效利用或者负责清运到建筑垃圾处置场所", .require⟩
theorem cases_89e75b2d1ba3_9 : Cases norm_89e75b2d1ba3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县（市）区人民政府应当统筹规划、逐步推进乡村厕所改造，定期组织清掏、收运或者指导村民自行清掏、收运厕所粪污。 -/
def norm_89e75b2d1ba3_12 : Norm := ⟨"县（市）区人民政府", "统筹规划、逐步推进乡村厕所改造，定期组织清掏、收运或者指导村民自行清掏、收运厕所粪污", .require⟩
theorem cases_89e75b2d1ba3_12 : Cases norm_89e75b2d1ba3_12 .aligned .opposed := obligation _ _

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
-/
/- 原文节选　第七条　常务委员会应当在每届第一年度制定立法规划，在每年第一季度拟订年度立法计划。 -/
def norm_3315e9bdf69c_7 : Norm := ⟨"常务委员会", "在每届第一年度制定立法规划，在每年第一季度拟订年度立法计划", .require⟩
theorem cases_3315e9bdf69c_7 : Cases norm_3315e9bdf69c_7 .aligned .opposed := obligation _ _

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
-/
/- 原文节选　第五条　社区居民委员会应当开展文明养犬宣传，依法调解养犬纠纷，协助有关部门做好养犬管理工作。 -/
def norm_039b165116c3_5 : Norm := ⟨"社区居民委员会", "开展文明养犬宣传，依法调解养犬纠纷，协助有关部门做好养犬管理工作", .require⟩
theorem cases_039b165116c3_5 : Cases norm_039b165116c3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城市管理行政执法部门应当与农业农村、公安机关等部门实行养犬管理信息共享，并逐步实现犬只免疫和登记集中统一办理。 -/
def norm_039b165116c3_13 : Norm := ⟨"城市管理行政执法部门", "与农业农村、公安机关等部门实行养犬管理信息共享，并逐步实现犬只免疫和登记集中统一办理", .require⟩
theorem cases_039b165116c3_13 : Cases norm_039b165116c3_13 .aligned .opposed := obligation _ _

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
-/
/- 原文节选　第五条　市人民政府应当加强领导，组织市城乡规划监察主管部门和区人民政府按照职责分工密切配合做好城乡规划监察工作。 -/
def norm_238cbec332b4_5 : Norm := ⟨"市人民政府", "加强领导，组织市城乡规划监察主管部门和区人民政府按照职责分工密切配合做好城乡规划监察工作", .require⟩
theorem cases_238cbec332b4_5 : Cases norm_238cbec332b4_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　不动产登记机构不得为违法建筑办理不动产登记。 -/
def norm_238cbec332b4_11 : Norm := ⟨"不动产登记机构", "为违法建筑办理不动产登记", .forbid⟩
theorem cases_238cbec332b4_11 : Cases norm_238cbec332b4_11 .opposed .aligned := prohibition _ _

/- 《四平市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
-/
/- 原文节选　第七条　自然资源主管部门应当依据城市供热专项规划，预留供热设施配套建设用地，将供热设施建设纳入规划条件核实范围。 -/
def norm_efd72403a056_7 : Norm := ⟨"自然资源主管部门", "依据城市供热专项规划，预留供热设施配套建设用地，将供热设施建设纳入规划条件核实范围", .require⟩
theorem cases_efd72403a056_7 : Cases norm_efd72403a056_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　供热主管部门应当建立健全供热服务规范与考核体系，对热经营企业履行责任和义务、供热服务质量、用户满意率、收费管理、综合能耗指标和节能改造等情况进行考核，并将考核结果向社会公布。 -/
def norm_efd72403a056_27 : Norm := ⟨"供热主管部门", "建立健全供热服务规范与考核体系，对热经营企业履行责任和义务、供热服务质量、用户满意率、收费管理、综合能耗指标和节能改造等情况进行考核，并将考核结果向社会公布", .require⟩
theorem cases_efd72403a056_27 : Cases norm_efd72403a056_27 .aligned .opposed := obligation _ _

/- 《四平市城市环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017739699ac95a92
-/
/- 原文节选　第五条　区环境卫生主管部门所属的环境卫生管理机构工作人员应当按照有关作业规范，对职责范围内的街巷、道路、公厕等进行卫生保洁。 -/
def norm_9322af48ef0a_5 : Norm := ⟨"区环境卫生主管部门所属的环境卫生管理机构工作人员", "按照有关作业规范，对职责范围内的街巷、道路、公厕等进行卫生保洁", .require⟩
theorem cases_9322af48ef0a_5 : Cases norm_9322af48ef0a_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　工程施工单位应当及时清运工程施工过程中产生的建筑垃圾等固体废物，并按照环境卫生主管部门的规定进行利用或者处置。 -/
def norm_9322af48ef0a_7 : Norm := ⟨"工程施工单位", "及时清运工程施工过程中产生的建筑垃圾等固体废物，并按照环境卫生主管部门的规定进行利用或者处置", .require⟩
theorem cases_9322af48ef0a_7 : Cases norm_9322af48ef0a_7 .aligned .opposed := obligation _ _

/- 《四平市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401684b439bf50a6f
-/
/- 原文节选　第六条　单位和有劳动能力的公民应当按照国家有关规定履行植树或者其他绿化义务。 -/
def norm_3161adc50523_6 : Norm := ⟨"单位和有劳动能力的公民", "按照国家有关规定履行植树或者其他绿化义务", .require⟩
theorem cases_3161adc50523_6 : Cases norm_3161adc50523_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　城市绿化行政主管部门应当对公共绿地和珍贵树木实行智能化档案管理。 -/
def norm_3161adc50523_17 : Norm := ⟨"城市绿化行政主管部门", "对公共绿地和珍贵树木实行智能化档案管理", .require⟩
theorem cases_3161adc50523_17 : Cases norm_3161adc50523_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_3161adc50523_20 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_3161adc50523_20 : Cases norm_3161adc50523_20 .opposed .aligned := prohibition _ _

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
-/
/- 原文节选　第七条　市住房和城乡建设主管部门应当围绕住宅小区的基础条件、房屋管理、设施设备维修养护、公共秩序维护、保洁服务、绿化养护管理、综合管理服务等，明确物业管理规范和标准。 -/
def norm_b7b2a3de0bfb_7 : Norm := ⟨"市住房和城乡建设主管部门", "围绕住宅小区的基础条件、房屋管理、设施设备维修养护、公共秩序维护、保洁服务、绿化养护管理、综合管理服务等，明确物业管理规范和标准", .require⟩
theorem cases_b7b2a3de0bfb_7 : Cases norm_b7b2a3de0bfb_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_b7b2a3de0bfb_9 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_b7b2a3de0bfb_9 : Cases norm_b7b2a3de0bfb_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　业主应当按照规定交存住宅专项维修资金。 -/
def norm_b7b2a3de0bfb_10 : Norm := ⟨"业主", "按照规定交存住宅专项维修资金", .require⟩
theorem cases_b7b2a3de0bfb_10 : Cases norm_b7b2a3de0bfb_10 .aligned .opposed := obligation _ _

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
-/
/- 原文节选　第四条　住房和城乡建设部门应当制定、公布并组织实施城市道路年度挖掘计划，统筹、协调城市道路挖掘活动，防止在同一路段反复挖掘和同一位置重复挖掘。 -/
def norm_8fee130c769f_4 : Norm := ⟨"住房和城乡建设部门", "制定、公布并组织实施城市道路年度挖掘计划，统筹、协调城市道路挖掘活动，防止在同一路段反复挖掘和同一位置重复挖掘", .require⟩
theorem cases_8fee130c769f_4 : Cases norm_8fee130c769f_4 .aligned .opposed := obligation _ _

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
-/
/- 原文节选　第三条　市人民政府应当将水源地环境保护规划和安全保障规划纳入国民经济和社会发展规划，加大公共财政投入，保障水源地保护工作。 -/
def norm_5058bfab234b_3 : Norm := ⟨"市人民政府", "将水源地环境保护规划和安全保障规划纳入国民经济和社会发展规划，加大公共财政投入，保障水源地保护工作", .require⟩
theorem cases_5058bfab234b_3 : Cases norm_5058bfab234b_3 .aligned .opposed := obligation _ _

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
-/
/- 原文节选　第十一条　城市管理行政执法部门应当建立停车管理服务平台和停车诱导系统，组织实施停车信息接入，与公安机关交通管理部门实现数据共享。 -/
def norm_c5f4d9d4e108_11 : Norm := ⟨"城市管理行政执法部门", "建立停车管理服务平台和停车诱导系统，组织实施停车信息接入，与公安机关交通管理部门实现数据共享", .require⟩
theorem cases_c5f4d9d4e108_11 : Cases norm_c5f4d9d4e108_11 .aligned .opposed := obligation _ _

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
-/
/- 原文节选　第七条　生态环境主管部门应当严格入河排污口设置审批，建立入河排污口档案，定期开展监督检查，依法拆除违法入河排污口。 -/
def norm_88d1553d1381_7 : Norm := ⟨"生态环境主管部门", "严格入河排污口设置审批，建立入河排污口档案，定期开展监督检查，依法拆除违法入河排污口", .require⟩
theorem cases_88d1553d1381_7 : Cases norm_88d1553d1381_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住房和城乡建设主管部门应当加强排污管网的建设和改造，建设污水集中处理设施，提高污水处理能力。 -/
def norm_88d1553d1381_8 : Norm := ⟨"住房和城乡建设主管部门", "加强排污管网的建设和改造，建设污水集中处理设施，提高污水处理能力", .require⟩
theorem cases_88d1553d1381_8 : Cases norm_88d1553d1381_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　农业农村主管部门应当指导农业生产经营者科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品，科学处置农用薄膜、农作物秸秆、农业投入品包装废弃物等农业废弃物，加强对农业生产经营活动排放污染物的控制，防止农业面源污染。 -/
def norm_88d1553d1381_9 : Norm := ⟨"农业农村主管部门", "指导农业生产经营者科学合理安全使用农药、兽药、饲料和饲料添加剂、肥料等农业投入品，科学处置农用薄膜、农作物秸秆、农业投入品包装废弃物等农业废弃物，加强对农业生产经营活动排放污染物的控制，防止农业面源污染", .require⟩
theorem cases_88d1553d1381_9 : Cases norm_88d1553d1381_9 .aligned .opposed := obligation _ _

/- 《四平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a36d492f36ba
-/
/- 原文节选　第五条　住房和城乡建设部门应当会同自然资源、水利等部门，依据国土空间总体规划编制海绵城市专项规划，报市、县（市）人民政府批准后予以实施。 -/
def norm_15444477d86f_5 : Norm := ⟨"住房和城乡建设部门", "会同自然资源、水利等部门，依据国土空间总体规划编制海绵城市专项规划，报市、县（市）人民政府批准后予以实施", .require⟩
theorem cases_15444477d86f_5 : Cases norm_15444477d86f_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住房和城乡建设部门应当将海绵城市建设纳入建设工程质量管理范围，海绵城市建设验收合格后，方可办理工程竣工验收备案。 -/
def norm_15444477d86f_8 : Norm := ⟨"住房和城乡建设部门", "将海绵城市建设纳入建设工程质量管理范围，海绵城市建设验收合格后，方可办理工程竣工验收备案", .require⟩
theorem cases_15444477d86f_8 : Cases norm_15444477d86f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　海绵城市设施运营维护单位应当建立海绵城市设施管理制度和操作规程，配备专人管理，定期对设施进行监测评估。 -/
def norm_15444477d86f_13 : Norm := ⟨"海绵城市设施运营维护单位", "建立海绵城市设施管理制度和操作规程，配备专人管理，定期对设施进行监测评估", .require⟩
theorem cases_15444477d86f_13 : Cases norm_15444477d86f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　海绵城市设施运营维护单位应当在城市雨水行泄通道、绿地湿塘、雨水湿地等区域设置必要的警示标识和监测预警装置，制定应急处理措施。 -/
def norm_15444477d86f_14 : Norm := ⟨"海绵城市设施运营维护单位", "在城市雨水行泄通道、绿地湿塘、雨水湿地等区域设置必要的警示标识和监测预警装置，制定应急处理措施", .require⟩
theorem cases_15444477d86f_14 : Cases norm_15444477d86f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自占用、改动、拆除或者损毁、危害海绵城市设施。 -/
def norm_15444477d86f_15 : Norm := ⟨"任何单位和个人", "擅自占用、改动、拆除或者损毁、危害海绵城市设施", .forbid⟩
theorem cases_15444477d86f_15 : Cases norm_15444477d86f_15 .opposed .aligned := prohibition _ _

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
-/
/- 原文节选　第十一条　卫生健康主管部门应当加强健康教育与健康促进的技术指导、培训、监测和评价。 -/
def norm_c2289e226f3f_11 : Norm := ⟨"卫生健康主管部门", "加强健康教育与健康促进的技术指导、培训、监测和评价", .require⟩
theorem cases_c2289e226f3f_11 : Cases norm_c2289e226f3f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　教育主管部门应当将健康教育纳入国民教育体系，把健康教育作为所有教育阶段素质教育的重要内容。 -/
def norm_c2289e226f3f_12 : Norm := ⟨"教育主管部门", "将健康教育纳入国民教育体系，把健康教育作为所有教育阶段素质教育的重要内容", .require⟩
theorem cases_c2289e226f3f_12 : Cases norm_c2289e226f3f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　体育主管部门应当健全公民健身公共服务体系，推广普及广播体操、工间操等群众性体育健身活动，推动开展公民健身活动,全面提高公民身体素质。 -/
def norm_c2289e226f3f_13 : Norm := ⟨"体育主管部门", "健全公民健身公共服务体系，推广普及广播体操、工间操等群众性体育健身活动，推动开展公民健身活动,全面提高公民身体素质", .require⟩
theorem cases_c2289e226f3f_13 : Cases norm_c2289e226f3f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　用人单位应当对职工开展职业健康教育，积极组织开展体育健身活动，保护职工健康。 -/
def norm_c2289e226f3f_14 : Norm := ⟨"用人单位", "对职工开展职业健康教育，积极组织开展体育健身活动，保护职工健康", .require⟩
theorem cases_c2289e226f3f_14 : Cases norm_c2289e226f3f_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　施工单位应当采取措施抑制扬尘、降低噪声，并及时清运建筑土方、工程渣土、建筑垃圾等固体废弃物。 -/
def norm_c2289e226f3f_24 : Norm := ⟨"施工单位", "采取措施抑制扬尘、降低噪声，并及时清运建筑土方、工程渣土、建筑垃圾等固体废弃物", .require⟩
theorem cases_c2289e226f3f_24 : Cases norm_c2289e226f3f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　疾病预防控制机构应当定期开展病媒生物密度和抗药性监测，对预防控制效果进行评价，及时将监测和评价结果报送同级爱卫办，并协助其开展病媒生物预防控制技术指导和专业培训。 -/
def norm_c2289e226f3f_27 : Norm := ⟨"疾病预防控制机构", "定期开展病媒生物密度和抗药性监测，对预防控制效果进行评价，及时将监测和评价结果报送同级爱卫办，并协助其开展病媒生物预防控制技术指导和专业培训", .require⟩
theorem cases_c2289e226f3f_27 : Cases norm_c2289e226f3f_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　病媒生物预防控制服务机构应当提供符合质量安全要求的病媒生物预防控制服务，控制措施符合相应技术标准和操作规程，保障人身安全，避免环境污染。 -/
def norm_c2289e226f3f_29 : Norm := ⟨"病媒生物预防控制服务机构", "提供符合质量安全要求的病媒生物预防控制服务，控制措施符合相应技术标准和操作规程，保障人身安全，避免环境污染", .require⟩
theorem cases_c2289e226f3f_29 : Cases norm_c2289e226f3f_29 .aligned .opposed := obligation _ _

/- 《四平市物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b712ead29a1
-/
/- 原文节选　第十二条　物质文化遗产保护主管部门和相关部门应当建立信息共享、联合执法等工作机制，依法查处物质文化遗产违法行为。 -/
def norm_acbcc32b65b7_12 : Norm := ⟨"物质文化遗产保护主管部门和相关部门", "建立信息共享、联合执法等工作机制，依法查处物质文化遗产违法行为", .require⟩
theorem cases_acbcc32b65b7_12 : Cases norm_acbcc32b65b7_12 .aligned .opposed := obligation _ _

/- 《四平市矛盾纠纷化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666f9c58e513d
-/
/- 原文节选　第十条　公安机关应当加强对治安、交通事故等案件的调解工作，推动侦查阶段轻微刑事案件的和解工作。 -/
def norm_61c55e089472_10 : Norm := ⟨"公安机关", "加强对治安、交通事故等案件的调解工作，推动侦查阶段轻微刑事案件的和解工作", .require⟩
theorem cases_61c55e089472_10 : Cases norm_61c55e089472_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　司法行政部门应当指导乡（镇）人民政府、街道办事处、村（居）民委员会、人民团体、企业事业单位和其他组织建立人民调解组织，指导和监督律师事务所、法律援助机构、公证机构和司法鉴定机构等参与矛盾纠纷化解。 -/
def norm_61c55e089472_11 : Norm := ⟨"司法行政部门", "指导乡（镇）人民政府、街道办事处、村（居）民委员会、人民团体、企业事业单位和其他组织建立人民调解组织，指导和监督律师事务所、法律援助机构、公证机构和司法鉴定机构等参与矛盾纠纷化解", .require⟩
theorem cases_61c55e089472_11 : Cases norm_61c55e089472_11 .aligned .opposed := obligation _ _

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
-/
/- 原文节选　第十一条　网信部门应当会同公安等部门，建立健全信息共享、会商通报、联合执法、案件督办、信息公开等工作机制，建立健全网上投诉、举报平台，协同开展网络信息发布监督管理，对存在问题的网络信息发布平台依法开展专项督查。 -/
def norm_2241d44201ff_11 : Norm := ⟨"网信部门", "会同公安等部门，建立健全信息共享、会商通报、联合执法、案件督办、信息公开等工作机制，建立健全网上投诉、举报平台，协同开展网络信息发布监督管理，对存在问题的网络信息发布平台依法开展专项督查", .require⟩
theorem cases_2241d44201ff_11 : Cases norm_2241d44201ff_11 .aligned .opposed := obligation _ _

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
-/
/- 原文节选　第十一条　县级以上地方人民政府农业农村主管部门应当合理布设县、乡、村农药包装废弃物回收站（点），明确管理责任。 -/
def norm_de4a95e35f95_11 : Norm := ⟨"县级以上地方人民政府农业农村主管部门", "合理布设县、乡、村农药包装废弃物回收站（点），明确管理责任", .require⟩
theorem cases_de4a95e35f95_11 : Cases norm_de4a95e35f95_11 .aligned .opposed := obligation _ _

/- 《四平玉米主食化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0468f1185b3e
-/
/- 原文节选　第四条　市人民政府应当建立健全四平玉米主食化产业促进协调机制，制定四平玉米主食化产业发展规划，明确产业发展方向、发展布局、发展目标、重点任务和保障措施，集中资源要素加大产业支持力度，促进全产业链高质量发展。 -/
def norm_6c291a16b780_4 : Norm := ⟨"市人民政府", "建立健全四平玉米主食化产业促进协调机制，制定四平玉米主食化产业发展规划，明确产业发展方向、发展布局、发展目标、重点任务和保障措施，集中资源要素加大产业支持力度，促进全产业链高质量发展", .require⟩
theorem cases_6c291a16b780_4 : Cases norm_6c291a16b780_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　农业农村主管部门应当加强四平玉米种植过程控制，依法开展种子质量监督管理、农业投入品使用监督管理和指导、农业技术指导服务等，保障四平玉米质量安全。 -/
def norm_6c291a16b780_8 : Norm := ⟨"农业农村主管部门", "加强四平玉米种植过程控制，依法开展种子质量监督管理、农业投入品使用监督管理和指导、农业技术指导服务等，保障四平玉米质量安全", .require⟩
theorem cases_6c291a16b780_8 : Cases norm_6c291a16b780_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　粮食和物资储备主管部门应当推广运用储存科技创新成果，提升绿色储存技术水平和保质保鲜能力，引导四平玉米种植者加强产销对接和农企对接，促进四平玉米流通。 -/
def norm_6c291a16b780_9 : Norm := ⟨"粮食和物资储备主管部门", "推广运用储存科技创新成果，提升绿色储存技术水平和保质保鲜能力，引导四平玉米种植者加强产销对接和农企对接，促进四平玉米流通", .require⟩
theorem cases_6c291a16b780_9 : Cases norm_6c291a16b780_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市场监督管理部门应当规范市场竞争秩序，强化四平玉米区域公用品牌和商标保护，对四平玉米进入批发、零售市场或者生产加工企业后的生产经营活动进行监督检查，保障四平玉米食品安全。 -/
def norm_6c291a16b780_14 : Norm := ⟨"市场监督管理部门", "规范市场竞争秩序，强化四平玉米区域公用品牌和商标保护，对四平玉米进入批发、零售市场或者生产加工企业后的生产经营活动进行监督检查，保障四平玉米食品安全", .require⟩
theorem cases_6c291a16b780_14 : Cases norm_6c291a16b780_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　宣传部门应当组织开展四平玉米主食化产业宣传推介活动。 -/
def norm_6c291a16b780_20 : Norm := ⟨"宣传部门", "组织开展四平玉米主食化产业宣传推介活动", .require⟩
theorem cases_6c291a16b780_20 : Cases norm_6c291a16b780_20 .aligned .opposed := obligation _ _

end LocalLaw.Duty
