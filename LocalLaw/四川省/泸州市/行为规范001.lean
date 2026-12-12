import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
-/
/- 原文节选　第十二条　市人民政府自然资源和规划行政主管部门应当会同住房和城乡建设、林业竹业、生态环境、水务等部门编制中心城区山体保护专项规划（以下简称“山体保护专项规划”）。 -/
def norm_351d3dfb8959_12 : Norm := ⟨"市人民政府自然资源和规划行政主管部门", "会同住房和城乡建设、林业竹业、生态环境、水务等部门编制中心城区山体保护专项规划（以下简称“山体保护专项规划”）", .require⟩
theorem cases_351d3dfb8959_12 : Cases norm_351d3dfb8959_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府自然资源和规划行政主管部门应当会同住房和城乡建设、林业竹业、生态环境、水务等部门制定山体修复治理的技术管理规定。 -/
def norm_351d3dfb8959_37 : Norm := ⟨"市人民政府自然资源和规划行政主管部门", "会同住房和城乡建设、林业竹业、生态环境、水务等部门制定山体修复治理的技术管理规定", .require⟩
theorem cases_351d3dfb8959_37 : Cases norm_351d3dfb8959_37 .aligned .opposed := obligation _ _

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
-/
/- 原文节选　第八条　市人民代表大会及其常务委员会应当发挥在地方立法工作中的主导作用，加强对立法工作的组织协调。 -/
def norm_27c17fb32b75_8 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法工作中的主导作用，加强对立法工作的组织协调", .require⟩
theorem cases_27c17fb32b75_8 : Cases norm_27c17fb32b75_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　起草单位应当根据年度立法计划的安排，及时组织地方性法规草案起草小组，落实起草工作人员，并作出起草进度安排。 -/
def norm_27c17fb32b75_24 : Norm := ⟨"起草单位", "根据年度立法计划的安排，及时组织地方性法规草案起草小组，落实起草工作人员，并作出起草进度安排", .require⟩
theorem cases_27c17fb32b75_24 : Cases norm_27c17fb32b75_24 .aligned .opposed := obligation _ _

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
-/
/- 原文节选　第七条　村（居）民委员会应当引导村（居）民参与基层社会治理网格化服务管理。 -/
def norm_d6dd2227706e_7 : Norm := ⟨"村（居）民委员会", "引导村（居）民参与基层社会治理网格化服务管理", .require⟩
theorem cases_d6dd2227706e_7 : Cases norm_d6dd2227706e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　乡镇（街道）网格化工作机构和专属网格所在单位应当通过设立公示牌、发放联系卡、建立网络工作平台等方式公布网格的基本信息，包括网格名称、区域范围、网格员姓名以及联系方式、监督电话等。 -/
def norm_d6dd2227706e_10 : Norm := ⟨"乡镇（街道）网格化工作机构和专属网格所在单位", "通过设立公示牌、发放联系卡、建立网络工作平台等方式公布网格的基本信息，包括网格名称、区域范围、网格员姓名以及联系方式、监督电话等", .require⟩
theorem cases_d6dd2227706e_10 : Cases norm_d6dd2227706e_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　网格化联动部门应当根据实际，安排人员进驻网格，指导基层社会治理网格化服务管理工作。 -/
def norm_d6dd2227706e_20 : Norm := ⟨"网格化联动部门", "根据实际，安排人员进驻网格，指导基层社会治理网格化服务管理工作", .require⟩
theorem cases_d6dd2227706e_20 : Cases norm_d6dd2227706e_20 .aligned .opposed := obligation _ _

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
-/
/- 原文节选　第十一条　市人民政府应当定期组织开展历史风貌建筑和历史风貌建筑区的普查认定工作。 -/
def norm_05671ee0ffd9_11 : Norm := ⟨"市人民政府", "定期组织开展历史风貌建筑和历史风貌建筑区的普查认定工作", .require⟩
theorem cases_05671ee0ffd9_11 : Cases norm_05671ee0ffd9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立历史风貌建筑保护名录。 -/
def norm_05671ee0ffd9_18 : Norm := ⟨"市人民政府", "建立历史风貌建筑保护名录", .require⟩
theorem cases_05671ee0ffd9_18 : Cases norm_05671ee0ffd9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府住房城乡建设主管部门应当在历史风貌建筑显著位置和历史风貌建筑区主要出入口，以市人民政府名义统一设置保护标志。 -/
def norm_05671ee0ffd9_22 : Norm := ⟨"市人民政府住房城乡建设主管部门", "在历史风貌建筑显著位置和历史风貌建筑区主要出入口，以市人民政府名义统一设置保护标志", .require⟩
theorem cases_05671ee0ffd9_22 : Cases norm_05671ee0ffd9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县（区）人民政府住房城乡建设主管部门应当依据该区域的控制性详细规划，组织编制本行政区域内历史建筑、传统风貌建筑的保护图则，经县（区）人民政府同意后，报市人民政府住房城乡建设主管部门审查。 -/
def norm_05671ee0ffd9_25 : Norm := ⟨"县（区）人民政府住房城乡建设主管部门", "依据该区域的控制性详细规划，组织编制本行政区域内历史建筑、传统风貌建筑的保护图则，经县（区）人民政府同意后，报市人民政府住房城乡建设主管部门审查", .require⟩
theorem cases_05671ee0ffd9_25 : Cases norm_05671ee0ffd9_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县（区）人民政府应当建立历史风貌建筑安全检查、隐患排查制度，制定年度修缮计划，并督促相关部门或者个人按照年度修缮计划开展修缮工作。 -/
def norm_05671ee0ffd9_37 : Norm := ⟨"县（区）人民政府", "建立历史风貌建筑安全检查、隐患排查制度，制定年度修缮计划，并督促相关部门或者个人按照年度修缮计划开展修缮工作", .require⟩
theorem cases_05671ee0ffd9_37 : Cases norm_05671ee0ffd9_37 .aligned .opposed := obligation _ _

/- 《泸州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a24c488437bbf
-/
/- 原文节选　第九条　市人民政府商务部门应当会同同级市场监督管理、住房城乡建设、农业农村、城市管理、消防救援等部门，制定农贸市场建设规范，报市人民政府批准后实施。 -/
def norm_1ad7fd2212c1_9 : Norm := ⟨"市人民政府商务部门", "会同同级市场监督管理、住房城乡建设、农业农村、城市管理、消防救援等部门，制定农贸市场建设规范，报市人民政府批准后实施", .require⟩
theorem cases_1ad7fd2212c1_9 : Cases norm_1ad7fd2212c1_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市场监督管理等有关部门应当公布投诉举报电话，及时受理自然人、法人和其他组织的投诉、举报，并按照规定时限告知处理结果。 -/
def norm_1ad7fd2212c1_19 : Norm := ⟨"市场监督管理等有关部门", "公布投诉举报电话，及时受理自然人、法人和其他组织的投诉、举报，并按照规定时限告知处理结果", .require⟩
theorem cases_1ad7fd2212c1_19 : Cases norm_1ad7fd2212c1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市场监督管理部门应当与农业农村等部门建立食用农产品市场销售质量安全监督管理衔接机制，加强信息共享，推动产地准出与市场准入管理有效衔接，保证农贸市场销售的食用农产品可追溯。 -/
def norm_1ad7fd2212c1_21 : Norm := ⟨"市场监督管理部门", "与农业农村等部门建立食用农产品市场销售质量安全监督管理衔接机制，加强信息共享，推动产地准出与市场准入管理有效衔接，保证农贸市场销售的食用农产品可追溯", .require⟩
theorem cases_1ad7fd2212c1_21 : Cases norm_1ad7fd2212c1_21 .aligned .opposed := obligation _ _

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
-/
/- 原文节选　第六条　居（村）民委员会应当组织居（村）民制定维护市容和环境卫生的公约，动员居（村）民参与市容和环境卫生的治理和维护工作。 -/
def norm_e4c724de63d9_6 : Norm := ⟨"居（村）民委员会", "组织居（村）民制定维护市容和环境卫生的公约，动员居（村）民参与市容和环境卫生的治理和维护工作", .require⟩
theorem cases_e4c724de63d9_6 : Cases norm_e4c724de63d9_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府市容环境卫生行政主管部门应当会同有关部门，制定市容标准和环境卫生标准，报市人民政府批准后公布实施。 -/
def norm_e4c724de63d9_7 : Norm := ⟨"市人民政府市容环境卫生行政主管部门", "会同有关部门，制定市容标准和环境卫生标准，报市人民政府批准后公布实施", .require⟩
theorem cases_e4c724de63d9_7 : Cases norm_e4c724de63d9_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市绿化管理养护单位应当保持园林绿地安全、整洁、美观。 -/
def norm_e4c724de63d9_21 : Norm := ⟨"城市绿化管理养护单位", "保持园林绿地安全、整洁、美观", .require⟩
theorem cases_e4c724de63d9_21 : Cases norm_e4c724de63d9_21 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　市容和环境卫生管理等行政执法机关和人员应当依法履行职责，严格规范公正文明执法。 -/
def norm_e4c724de63d9_75 : Norm := ⟨"市容和环境卫生管理等行政执法机关和人员", "依法履行职责，严格规范公正文明执法", .require⟩
theorem cases_e4c724de63d9_75 : Cases norm_e4c724de63d9_75 .aligned .opposed := obligation _ _

/- 《泸州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3249c830a47
-/
/- 原文节选　第二十五条　文化旅游经营者应当按照规定配备安全设备设施，定期进行安全检验、监测和评估，对从业人员开展安全防范培训和应急演练，提供符合法定安全标准的产品和服务。 -/
def norm_7794bf47bbd3_25 : Norm := ⟨"文化旅游经营者", "按照规定配备安全设备设施，定期进行安全检验、监测和评估，对从业人员开展安全防范培训和应急演练，提供符合法定安全标准的产品和服务", .require⟩
theorem cases_7794bf47bbd3_25 : Cases norm_7794bf47bbd3_25 .aligned .opposed := obligation _ _

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
-/
/- 原文节选　第十四条　市人民政府应当加强控制吸烟工作，制定控烟的具体实施办法，对控烟场所的划定、控烟的措施以及监督管理等作出规定。 -/
def norm_7271edafc76c_14 : Norm := ⟨"市人民政府", "加强控制吸烟工作，制定控烟的具体实施办法，对控烟场所的划定、控烟的措施以及监督管理等作出规定", .require⟩
theorem cases_7271edafc76c_14 : Cases norm_7271edafc76c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当加强对养犬管理工作的领导，建立统筹协调机制，制定养犬管理办法，完善养犬登记、免疫检疫、犬只户外管理和收容处置等配套制度。 -/
def norm_7271edafc76c_15 : Norm := ⟨"市人民政府", "加强对养犬管理工作的领导，建立统筹协调机制，制定养犬管理办法，完善养犬登记、免疫检疫、犬只户外管理和收容处置等配套制度", .require⟩
theorem cases_7271edafc76c_15 : Cases norm_7271edafc76c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当加强社会和个人信用体系建设，建立与文明行为促进相关的守信联合激励和失信联合惩戒机制。 -/
def norm_7271edafc76c_18 : Norm := ⟨"市人民政府", "加强社会和个人信用体系建设，建立与文明行为促进相关的守信联合激励和失信联合惩戒机制", .require⟩
theorem cases_7271edafc76c_18 : Cases norm_7271edafc76c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公共场所经营管理单位应当按照规定配备爱心座椅、轮椅、母婴室等便民设施，设置“一米线”等文明引导标识，保持场所环境整洁卫生，维护良好公共秩序。 -/
def norm_7271edafc76c_24 : Norm := ⟨"公共场所经营管理单位", "按照规定配备爱心座椅、轮椅、母婴室等便民设施，设置“一米线”等文明引导标识，保持场所环境整洁卫生，维护良好公共秩序", .require⟩
theorem cases_7271edafc76c_24 : Cases norm_7271edafc76c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　村（居）民委员会应当在村规民约、居民公约中纳入喜事新办、丧事简办、文明祭祀、尊师重教、弘扬孝道、破除迷信和反对邪教等与文明行为相关的内容，引导村（居）民共同遵守。 -/
def norm_7271edafc76c_27 : Norm := ⟨"村（居）民委员会", "在村规民约、居民公约中纳入喜事新办、丧事简办、文明祭祀、尊师重教、弘扬孝道、破除迷信和反对邪教等与文明行为相关的内容，引导村（居）民共同遵守", .require⟩
theorem cases_7271edafc76c_27 : Cases norm_7271edafc76c_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公民应当践行社会主义核心价值观，树立中国特色社会主义道路自信、理论自信、制度自信和文化自信，崇尚宪法，遵守法律法规，遵循公序良俗，自觉抵制不文明行为。 -/
def norm_7271edafc76c_33 : Norm := ⟨"公民", "践行社会主义核心价值观，树立中国特色社会主义道路自信、理论自信、制度自信和文化自信，崇尚宪法，遵守法律法规，遵循公序良俗，自觉抵制不文明行为", .require⟩
theorem cases_7271edafc76c_33 : Cases norm_7271edafc76c_33 .aligned .opposed := obligation _ _

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
-/
/- 原文节选　第六条　市和区县人民政府应当统筹安排海绵城市建设管理资金，所需资金纳入同级预算。 -/
def norm_23566d75acb0_6 : Norm := ⟨"市和区县人民政府", "统筹安排海绵城市建设管理资金，所需资金纳入同级预算", .require⟩
theorem cases_23566d75acb0_6 : Cases norm_23566d75acb0_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市和区县人民政府应当制定雨水、再生水等非常规水资源利用政策，引导支持社会资本参与非常规水资源利用设施建设、运营和维护等相关工作。 -/
def norm_23566d75acb0_7 : Norm := ⟨"市和区县人民政府", "制定雨水、再生水等非常规水资源利用政策，引导支持社会资本参与非常规水资源利用设施建设、运营和维护等相关工作", .require⟩
theorem cases_23566d75acb0_7 : Cases norm_23566d75acb0_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当设立海绵城市建设管理专家委员会，对海绵城市建设管理中的重大事项实施论证，提供技术支撑和咨询意见。 -/
def norm_23566d75acb0_8 : Norm := ⟨"市人民政府", "设立海绵城市建设管理专家委员会，对海绵城市建设管理中的重大事项实施论证，提供技术支撑和咨询意见", .require⟩
theorem cases_23566d75acb0_8 : Cases norm_23566d75acb0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市和区县人民政府发展改革主管部门应当将政府投资的海绵城市建设项目纳入年度投资计划，在建设工程立项、可行性研究等环节，将海绵城市设施建设的必要性及目标、海绵城市建设相关措施及投资估算作为重点审查内容，支持雨水渗透、调蓄、净化、利用等海绵城市设施建设。 -/
def norm_23566d75acb0_12 : Norm := ⟨"市和区县人民政府发展改革主管部门", "将政府投资的海绵城市建设项目纳入年度投资计划，在建设工程立项、可行性研究等环节，将海绵城市设施建设的必要性及目标、海绵城市建设相关措施及投资估算作为重点审查内容，支持雨水渗透、调蓄、净化、利用等海绵城市设施建设", .require⟩
theorem cases_23566d75acb0_12 : Cases norm_23566d75acb0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当按照海绵城市规划和设计要求以及施工技术规范，科学合理统筹建设。 -/
def norm_23566d75acb0_16 : Norm := ⟨"建设单位", "按照海绵城市规划和设计要求以及施工技术规范，科学合理统筹建设", .require⟩
theorem cases_23566d75acb0_16 : Cases norm_23566d75acb0_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损坏海绵城市设施。 -/
def norm_23566d75acb0_22 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损坏海绵城市设施", .forbid⟩
theorem cases_23566d75acb0_22 : Cases norm_23566d75acb0_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　市和区县人民政府应当组织对现行建设项目行政审批事项、流程、条件、内容进行整合，优化服务，将海绵城市建设管理内容纳入建设项目管理全过程。 -/
def norm_23566d75acb0_24 : Norm := ⟨"市和区县人民政府", "组织对现行建设项目行政审批事项、流程、条件、内容进行整合，优化服务，将海绵城市建设管理内容纳入建设项目管理全过程", .require⟩
theorem cases_23566d75acb0_24 : Cases norm_23566d75acb0_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和区县人民政府住房城乡建设主管部门应当建立健全海绵城市设施运营维护的监督和考核机制，监督运营维护责任人履行日常维护义务，定期开展评估和考核，并将结果向社会公布。 -/
def norm_23566d75acb0_27 : Norm := ⟨"市和区县人民政府住房城乡建设主管部门", "建立健全海绵城市设施运营维护的监督和考核机制，监督运营维护责任人履行日常维护义务，定期开展评估和考核，并将结果向社会公布", .require⟩
theorem cases_23566d75acb0_27 : Cases norm_23566d75acb0_27 .aligned .opposed := obligation _ _

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
-/
/- 原文节选　第十三条　业主委员会成员应当依法履行职责，并接受业主监督。 -/
def norm_a28ed77b1bf1_13 : Norm := ⟨"业主委员会成员", "依法履行职责，并接受业主监督", .require⟩
theorem cases_a28ed77b1bf1_13 : Cases norm_a28ed77b1bf1_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市人民政府住房城乡建设主管部门应当依法建立业主委员会、物业服务人等信用信息档案，并依法向社会公开。 -/
def norm_a28ed77b1bf1_32 : Norm := ⟨"市人民政府住房城乡建设主管部门", "依法建立业主委员会、物业服务人等信用信息档案，并依法向社会公开", .require⟩
theorem cases_a28ed77b1bf1_32 : Cases norm_a28ed77b1bf1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府住房城乡建设主管部门应当会同公安、民政、市场监管等有关部门，建立业主委员会及其成员履职评价制度和联合激励与惩戒机制。 -/
def norm_a28ed77b1bf1_33 : Norm := ⟨"市人民政府住房城乡建设主管部门", "会同公安、民政、市场监管等有关部门，建立业主委员会及其成员履职评价制度和联合激励与惩戒机制", .require⟩
theorem cases_a28ed77b1bf1_33 : Cases norm_a28ed77b1bf1_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府住房城乡建设主管部门应当会同有关部门建立对物业服务人及其负责人、业主委员会及其负责人约谈制度。 -/
def norm_a28ed77b1bf1_34 : Norm := ⟨"市人民政府住房城乡建设主管部门", "会同有关部门建立对物业服务人及其负责人、业主委员会及其负责人约谈制度", .require⟩
theorem cases_a28ed77b1bf1_34 : Cases norm_a28ed77b1bf1_34 .aligned .opposed := obligation _ _

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
-/
/- 原文节选　第十一条　市人民政府环境卫生主管部门应当会同有关部门制定生活垃圾分类指导目录和设施设备配置规范，向社会公布。 -/
def norm_9ddc0d9a03f8_11 : Norm := ⟨"市人民政府环境卫生主管部门", "会同有关部门制定生活垃圾分类指导目录和设施设备配置规范，向社会公布", .require⟩
theorem cases_9ddc0d9a03f8_11 : Cases norm_9ddc0d9a03f8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（区）人民政府应当根据本地实际情况，推行生活垃圾定点分类投放。 -/
def norm_9ddc0d9a03f8_15 : Norm := ⟨"县（区）人民政府", "根据本地实际情况，推行生活垃圾定点分类投放", .require⟩
theorem cases_9ddc0d9a03f8_15 : Cases norm_9ddc0d9a03f8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县（区）人民政府环境卫生主管部门应当建立生活垃圾分类投放督导员制度，促进生活垃圾正确分类投放。 -/
def norm_9ddc0d9a03f8_16 : Norm := ⟨"县（区）人民政府环境卫生主管部门", "建立生活垃圾分类投放督导员制度，促进生活垃圾正确分类投放", .require⟩
theorem cases_9ddc0d9a03f8_16 : Cases norm_9ddc0d9a03f8_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当按照有关标准、规范和规划要求，统筹安排，与县（区）人民政府共同建设符合分类管理要求的生活垃圾收集、转运和处理设施。 -/
def norm_9ddc0d9a03f8_24 : Norm := ⟨"市人民政府", "按照有关标准、规范和规划要求，统筹安排，与县（区）人民政府共同建设符合分类管理要求的生活垃圾收集、转运和处理设施", .require⟩
theorem cases_9ddc0d9a03f8_24 : Cases norm_9ddc0d9a03f8_24 .aligned .opposed := obligation _ _

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
-/
/- 原文节选　第七条　市人民政府应当建立白酒历史文化遗产专家委员会，并制定评审规则。 -/
def norm_98c468a8704c_7 : Norm := ⟨"市人民政府", "建立白酒历史文化遗产专家委员会，并制定评审规则", .require⟩
theorem cases_98c468a8704c_7 : Cases norm_98c468a8704c_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当向进入名录的技艺代表人颁发证书。 -/
def norm_98c468a8704c_24 : Norm := ⟨"市人民政府", "向进入名录的技艺代表人颁发证书", .require⟩
theorem cases_98c468a8704c_24 : Cases norm_98c468a8704c_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当将白酒文化生态保护区建设纳入公共文化服务体系建设，在政策优惠、资金投入和基础设施建设等方面对白酒文化生态保护区予以扶持，推动白酒文化生态保护区建设。 -/
def norm_98c468a8704c_33 : Norm := ⟨"市人民政府", "将白酒文化生态保护区建设纳入公共文化服务体系建设，在政策优惠、资金投入和基础设施建设等方面对白酒文化生态保护区予以扶持，推动白酒文化生态保护区建设", .require⟩
theorem cases_98c468a8704c_33 : Cases norm_98c468a8704c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当加强对与白酒历史文化相关的集体商标、地理标志等知识产权的保护，积极推进建立集体商标和地理标志产品保护机制。 -/
def norm_98c468a8704c_35 : Norm := ⟨"市人民政府", "加强对与白酒历史文化相关的集体商标、地理标志等知识产权的保护，积极推进建立集体商标和地理标志产品保护机制", .require⟩
theorem cases_98c468a8704c_35 : Cases norm_98c468a8704c_35 .aligned .opposed := obligation _ _

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
-/
/- 原文节选　第十六条　市人民政府应当建立统一的红色资源数据库。 -/
def norm_4236045c0ac9_16 : Norm := ⟨"市人民政府", "建立统一的红色资源数据库", .require⟩
theorem cases_4236045c0ac9_16 : Cases norm_4236045c0ac9_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　教育部门应当指导学校将红色文化纳入教育内容，通过现场教学、主题教育、社会实践等方式，开展革命传统教育、爱国主义教育。 -/
def norm_4236045c0ac9_33 : Norm := ⟨"教育部门", "指导学校将红色文化纳入教育内容，通过现场教学、主题教育、社会实践等方式，开展革命传统教育、爱国主义教育", .require⟩
theorem cases_4236045c0ac9_33 : Cases norm_4236045c0ac9_33 .aligned .opposed := obligation _ _

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
-/
/- 原文节选　第十一条　县（区）人民政府应当建立健全违法建设地域责任制和巡查制度，形成以乡（镇）、街道、社区、村组、物业小区为单位的巡查网络，分片区落实责任，实行网格化监管。 -/
def norm_c33ddbb2cd12_11 : Norm := ⟨"县（区）人民政府", "建立健全违法建设地域责任制和巡查制度，形成以乡（镇）、街道、社区、村组、物业小区为单位的巡查网络，分片区落实责任，实行网格化监管", .require⟩
theorem cases_c33ddbb2cd12_11 : Cases norm_c33ddbb2cd12_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　查处机关应当将受到行政处罚的违法建设单位和个人有关信息函告征信机构，纳入社会信用体系。 -/
def norm_c33ddbb2cd12_16 : Norm := ⟨"查处机关", "将受到行政处罚的违法建设单位和个人有关信息函告征信机构，纳入社会信用体系", .require⟩
theorem cases_c33ddbb2cd12_16 : Cases norm_c33ddbb2cd12_16 .aligned .opposed := obligation _ _

end LocalLaw.Duty
