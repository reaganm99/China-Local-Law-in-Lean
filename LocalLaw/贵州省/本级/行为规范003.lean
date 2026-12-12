import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
-/
/- 原文节选　第四条　县级以上人民政府应当将信息化发展纳入国民经济和社会发展规划，健全信息化工作领导协调机制，统筹协调解决本行政区域内信息化发展工作中的重要问题，安排信息化建设专项资金，并鼓励社会各界加大对信息化建设的投入。 -/
def norm_ad01ba2e01b0_4 : Norm := ⟨"县级以上人民政府", "将信息化发展纳入国民经济和社会发展规划，健全信息化工作领导协调机制，统筹协调解决本行政区域内信息化发展工作中的重要问题，安排信息化建设专项资金，并鼓励社会各界加大对信息化建设的投入", .require⟩
theorem cases_ad01ba2e01b0_4 : Cases norm_ad01ba2e01b0_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当制定优惠政策和措施推动现代信息技术创新和信息产业发展，并通过政府采购、宣传教育、培训考核等活动促进信息技术应用。 -/
def norm_ad01ba2e01b0_6 : Norm := ⟨"县级以上人民政府", "制定优惠政策和措施推动现代信息技术创新和信息产业发展，并通过政府采购、宣传教育、培训考核等活动促进信息技术应用", .require⟩
theorem cases_ad01ba2e01b0_6 : Cases norm_ad01ba2e01b0_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当按照国家和省信息化发展战略的要求，科学预测，统筹协调，结合实际，组织编制信息化发展规划。 -/
def norm_ad01ba2e01b0_8 : Norm := ⟨"县级以上人民政府", "按照国家和省信息化发展战略的要求，科学预测，统筹协调，结合实际，组织编制信息化发展规划", .require⟩
theorem cases_ad01ba2e01b0_8 : Cases norm_ad01ba2e01b0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当加强人口、法人单位、自然资源和空间地理、宏观经济等基础数据库的建设。 -/
def norm_ad01ba2e01b0_12 : Norm := ⟨"各级人民政府", "加强人口、法人单位、自然资源和空间地理、宏观经济等基础数据库的建设", .require⟩
theorem cases_ad01ba2e01b0_12 : Cases norm_ad01ba2e01b0_12 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当引导和规范政务信息资源的增值开发利用，鼓励单位和个人对信息资源进行公益性开发利用。 -/
def norm_ad01ba2e01b0_17 : Norm := ⟨"各级人民政府", "引导和规范政务信息资源的增值开发利用，鼓励单位和个人对信息资源进行公益性开发利用", .require⟩
theorem cases_ad01ba2e01b0_17 : Cases norm_ad01ba2e01b0_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　承揽信息化工程的单位应当对信息化工程承担工程质量保修维护责任。 -/
def norm_ad01ba2e01b0_22 : Norm := ⟨"承揽信息化工程的单位", "对信息化工程承担工程质量保修维护责任", .require⟩
theorem cases_ad01ba2e01b0_22 : Cases norm_ad01ba2e01b0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省人民政府信息化行政主管部门应当指导、组织、推动全省统一的电子政务网络建设和应用，促进各业务系统的互联互通，提高工作效率和为民服务的水平。 -/
def norm_ad01ba2e01b0_26 : Norm := ⟨"省人民政府信息化行政主管部门", "指导、组织、推动全省统一的电子政务网络建设和应用，促进各业务系统的互联互通，提高工作效率和为民服务的水平", .require⟩
theorem cases_ad01ba2e01b0_26 : Cases norm_ad01ba2e01b0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当采取措施加快信息化与工业化的融合，鼓励应用信息技术改造和提升传统产业，淘汰落后生产能力。 -/
def norm_ad01ba2e01b0_27 : Norm := ⟨"县级以上人民政府", "采取措施加快信息化与工业化的融合，鼓励应用信息技术改造和提升传统产业，淘汰落后生产能力", .require⟩
theorem cases_ad01ba2e01b0_27 : Cases norm_ad01ba2e01b0_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当采取措施，推进电子商务的发展，运用信息技术建立和完善信用服务、安全认证、标准规范、在线支付和现代物流等体系，提升电子商务应用和服务水平。 -/
def norm_ad01ba2e01b0_29 : Norm := ⟨"县级以上人民政府", "采取措施，推进电子商务的发展，运用信息技术建立和完善信用服务、安全认证、标准规范、在线支付和现代物流等体系，提升电子商务应用和服务水平", .require⟩
theorem cases_ad01ba2e01b0_29 : Cases norm_ad01ba2e01b0_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强对信息安全保障工作的领导，建立信息安全应急处理协调机制，提高信息系统的安全防御能力和处理信息安全突发事件的能力。 -/
def norm_ad01ba2e01b0_33 : Norm := ⟨"县级以上人民政府", "加强对信息安全保障工作的领导，建立信息安全应急处理协调机制，提高信息系统的安全防御能力和处理信息安全突发事件的能力", .require⟩
theorem cases_ad01ba2e01b0_33 : Cases norm_ad01ba2e01b0_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府信息化行政主管部门应当会同有关部门采取措施，加强对信息发布的管理，遏制不良信息的传播。 -/
def norm_ad01ba2e01b0_35 : Norm := ⟨"县级以上人民政府信息化行政主管部门", "会同有关部门采取措施，加强对信息发布的管理，遏制不良信息的传播", .require⟩
theorem cases_ad01ba2e01b0_35 : Cases norm_ad01ba2e01b0_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　信息网络与信息系统的建设单位和运行维护单位应当制定信息网络与信息系统安全事件应急预案，并定期进行演练。 -/
def norm_ad01ba2e01b0_38 : Norm := ⟨"信息网络与信息系统的建设单位和运行维护单位", "制定信息网络与信息系统安全事件应急预案，并定期进行演练", .require⟩
theorem cases_ad01ba2e01b0_38 : Cases norm_ad01ba2e01b0_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民政府信息化行政主管部门应当组织信息安全有关管理部门对重点信息网络和信息系统进行安全检查，及时查找隐患，保障网络和系统正常运行。 -/
def norm_ad01ba2e01b0_39 : Norm := ⟨"省人民政府信息化行政主管部门", "组织信息安全有关管理部门对重点信息网络和信息系统进行安全检查，及时查找隐患，保障网络和系统正常运行", .require⟩
theorem cases_ad01ba2e01b0_39 : Cases norm_ad01ba2e01b0_39 .aligned .opposed := obligation _ _

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
-/
/- 原文节选　第五条　县级以上人民政府应当加强对信息基础设施建设和保护工作的领导，将信息基础设施建设和保护工作纳入本行政区域国民经济和社会发展规划，统筹协调解决信息基础设施建设和保护工作中的重大问题。 -/
def norm_ab2b47c563df_5 : Norm := ⟨"县级以上人民政府", "加强对信息基础设施建设和保护工作的领导，将信息基础设施建设和保护工作纳入本行政区域国民经济和社会发展规划，统筹协调解决信息基础设施建设和保护工作中的重大问题", .require⟩
theorem cases_ab2b47c563df_5 : Cases norm_ab2b47c563df_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府有关部门应当加强信息基础设施有关法律法规和政策的宣传，普及信息基础设施安全相关知识。 -/
def norm_ab2b47c563df_7 : Norm := ⟨"县级以上人民政府有关部门", "加强信息基础设施有关法律法规和政策的宣传，普及信息基础设施安全相关知识", .require⟩
theorem cases_ab2b47c563df_7 : Cases norm_ab2b47c563df_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府大数据主管部门应当会同有关部门编制全省信息基础设施建设规划，报省人民政府批准后组织实施。 -/
def norm_ab2b47c563df_8 : Norm := ⟨"省人民政府大数据主管部门", "会同有关部门编制全省信息基础设施建设规划，报省人民政府批准后组织实施", .require⟩
theorem cases_ab2b47c563df_8 : Cases norm_ab2b47c563df_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　通信主管部门应当推动互联网骨干网、城域网、接入网扩容升级，支持新一代移动通信网络、光纤宽带网络优化布局和卫星互联网络、量子通信网络等建设，指导信息基础设施运营者加快物联网网络设施的规模化部署。 -/
def norm_ab2b47c563df_10 : Norm := ⟨"通信主管部门", "推动互联网骨干网、城域网、接入网扩容升级，支持新一代移动通信网络、光纤宽带网络优化布局和卫星互联网络、量子通信网络等建设，指导信息基础设施运营者加快物联网网络设施的规模化部署", .require⟩
theorem cases_ab2b47c563df_10 : Cases norm_ab2b47c563df_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府广播电视主管部门应当推动广播电视网络整合发展和互联互通，加快广播电视网络与新一代移动通信网络融合发展。 -/
def norm_ab2b47c563df_11 : Norm := ⟨"县级以上人民政府广播电视主管部门", "推动广播电视网络整合发展和互联互通，加快广播电视网络与新一代移动通信网络融合发展", .require⟩
theorem cases_ab2b47c563df_11 : Cases norm_ab2b47c563df_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当制定农村信息基础设施建设优惠政策，加大农村信息基础设施建设支持力度，推动农村信息服务供给和基础设施数字化转型，完善农村电商基础设施，建立健全农产品网络销售的物流设施、供应链设施和支撑保障设施，促进乡村振兴。 -/
def norm_ab2b47c563df_13 : Norm := ⟨"县级以上人民政府", "制定农村信息基础设施建设优惠政策，加大农村信息基础设施建设支持力度，推动农村信息服务供给和基础设施数字化转型，完善农村电商基础设施，建立健全农产品网络销售的物流设施、供应链设施和支撑保障设施，促进乡村振兴", .require⟩
theorem cases_ab2b47c563df_13 : Cases norm_ab2b47c563df_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当推动本行政区域内信息基础设施共建共享，实行集约化建设和管理，提高利用率，防止重复建设。 -/
def norm_ab2b47c563df_14 : Norm := ⟨"县级以上人民政府", "推动本行政区域内信息基础设施共建共享，实行集约化建设和管理，提高利用率，防止重复建设", .require⟩
theorem cases_ab2b47c563df_14 : Cases norm_ab2b47c563df_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当在政务服务、财政、金融、人才、知识产权，以及土地供应、电力接引、能耗指标、政府采购等方面完善政策措施，促进信息基础设施建设，推动传统基础设施的数字化改造升级。 -/
def norm_ab2b47c563df_24 : Norm := ⟨"县级以上人民政府", "在政务服务、财政、金融、人才、知识产权，以及土地供应、电力接引、能耗指标、政府采购等方面完善政策措施，促进信息基础设施建设，推动传统基础设施的数字化改造升级", .require⟩
theorem cases_ab2b47c563df_24 : Cases norm_ab2b47c563df_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府及其有关部门应当运用相关财政专项资金、政府投资基金，重点支持符合条件的信息基础设施领域关键共性技术攻关、重大创新平台和产业载体建设、典型示范应用和重大项目建设等。 -/
def norm_ab2b47c563df_25 : Norm := ⟨"省人民政府及其有关部门", "运用相关财政专项资金、政府投资基金，重点支持符合条件的信息基础设施领域关键共性技术攻关、重大创新平台和产业载体建设、典型示范应用和重大项目建设等", .require⟩
theorem cases_ab2b47c563df_25 : Cases norm_ab2b47c563df_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当建立健全信息技术领域人才多元化引进机制，积极吸引行业领军、高层次、高技能以及紧缺人才，为其在研究资金、职称评定、薪酬待遇、住房、落户、医疗保健，以及配偶就业、子女教育等方面提供支持。 -/
def norm_ab2b47c563df_26 : Norm := ⟨"县级以上人民政府", "建立健全信息技术领域人才多元化引进机制，积极吸引行业领军、高层次、高技能以及紧缺人才，为其在研究资金、职称评定、薪酬待遇、住房、落户、医疗保健，以及配偶就业、子女教育等方面提供支持", .require⟩
theorem cases_ab2b47c563df_26 : Cases norm_ab2b47c563df_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府及其有关部门应当加强产业链协同创新的统筹协调，引导和支持科研机构、高等院校、企业加强协同攻关、共同开展信息基础设施领域前沿研究和关键共性技术研究。 -/
def norm_ab2b47c563df_27 : Norm := ⟨"省人民政府及其有关部门", "加强产业链协同创新的统筹协调，引导和支持科研机构、高等院校、企业加强协同攻关、共同开展信息基础设施领域前沿研究和关键共性技术研究", .require⟩
theorem cases_ab2b47c563df_27 : Cases norm_ab2b47c563df_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府工业和信息化主管部门应当推动工业领域信息基础设施转型升级和应用创新，完善工业互联网标识解析体系，加快标识规模应用推广，支持多层次工业互联网平台建设与应用，提升生产和管理效能。 -/
def norm_ab2b47c563df_32 : Norm := ⟨"县级以上人民政府工业和信息化主管部门", "推动工业领域信息基础设施转型升级和应用创新，完善工业互联网标识解析体系，加快标识规模应用推广，支持多层次工业互联网平台建设与应用，提升生产和管理效能", .require⟩
theorem cases_ab2b47c563df_32 : Cases norm_ab2b47c563df_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　信息基础设施主管部门应当按照各自职责会同有关部门，布局新一代移动通信网络、数据中心、物联网、云计算、区块链等信息基础设施，推动交通、能源、电力、水利、旅游、教育、医疗、金融、城市管理和应急等领域传统基础设施数字化、智能化改造升级。 -/
def norm_ab2b47c563df_34 : Norm := ⟨"信息基础设施主管部门", "按照各自职责会同有关部门，布局新一代移动通信网络、数据中心、物联网、云计算、区块链等信息基础设施，推动交通、能源、电力、水利、旅游、教育、医疗、金融、城市管理和应急等领域传统基础设施数字化、智能化改造升级", .require⟩
theorem cases_ab2b47c563df_34 : Cases norm_ab2b47c563df_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　信息基础设施主管部门应当按照各自职责根据本行政区域信息基础设施相应的专项规划，将信息基础设施安全保护范围报同级人民政府批准后组织实施，设置警示标识，加强保护和管理。 -/
def norm_ab2b47c563df_35 : Norm := ⟨"信息基础设施主管部门", "按照各自职责根据本行政区域信息基础设施相应的专项规划，将信息基础设施安全保护范围报同级人民政府批准后组织实施，设置警示标识，加强保护和管理", .require⟩
theorem cases_ab2b47c563df_35 : Cases norm_ab2b47c563df_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　信息基础设施主管部门应当按照各自职责督促信息基础设施运营者在数据中心、卫星导航定位基准站网、广播电视和通信网络枢纽等信息基础设施的安全保护范围，安装技防、物防设施设备，加强信息基础设施安全防护，增强防火、防雷、防洪、抗震等防护能力。 -/
def norm_ab2b47c563df_36 : Norm := ⟨"信息基础设施主管部门", "按照各自职责督促信息基础设施运营者在数据中心、卫星导航定位基准站网、广播电视和通信网络枢纽等信息基础设施的安全保护范围，安装技防、物防设施设备，加强信息基础设施安全防护，增强防火、防雷、防洪、抗震等防护能力", .require⟩
theorem cases_ab2b47c563df_36 : Cases norm_ab2b47c563df_36 .aligned .opposed := obligation _ _

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
-/
/- 原文节选　第五条　县级以上人民政府应当将全民阅读促进工作纳入国民经济和社会发展规划，将开展全民阅读促进工作所需经费纳入同级财政预算。 -/
def norm_7fc973665ef2_5 : Norm := ⟨"县级以上人民政府", "将全民阅读促进工作纳入国民经济和社会发展规划，将开展全民阅读促进工作所需经费纳入同级财政预算", .require⟩
theorem cases_7fc973665ef2_5 : Cases norm_7fc973665ef2_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上新闻出版主管部门应当制定年度全民阅读促进工作计划，明确全民阅读的目标、任务和保障措施，推进全民阅读工作。 -/
def norm_7fc973665ef2_9 : Norm := ⟨"县级以上新闻出版主管部门", "制定年度全民阅读促进工作计划，明确全民阅读的目标、任务和保障措施，推进全民阅读工作", .require⟩
theorem cases_7fc973665ef2_9 : Cases norm_7fc973665ef2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及有关部门应当利用世界读书日、图书博览会等活动，动员、示范、引导公民参加全民阅读。 -/
def norm_7fc973665ef2_11 : Norm := ⟨"县级以上人民政府及有关部门", "利用世界读书日、图书博览会等活动，动员、示范、引导公民参加全民阅读", .require⟩
theorem cases_7fc973665ef2_11 : Cases norm_7fc973665ef2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当加大对全民阅读设施建设和服务的投入，支持和保障全民阅读设施的开放、运营、使用和维护，促进全民阅读均衡协调发展。 -/
def norm_7fc973665ef2_12 : Norm := ⟨"县级以上人民政府", "加大对全民阅读设施建设和服务的投入，支持和保障全民阅读设施的开放、运营、使用和维护，促进全民阅读均衡协调发展", .require⟩
theorem cases_7fc973665ef2_12 : Cases norm_7fc973665ef2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上新闻出版主管部门应当指导和组织农家书屋开展全民阅读活动，为农家书屋管理人员提供相关培训。 -/
def norm_7fc973665ef2_13 : Norm := ⟨"县级以上新闻出版主管部门", "指导和组织农家书屋开展全民阅读活动，为农家书屋管理人员提供相关培训", .require⟩
theorem cases_7fc973665ef2_13 : Cases norm_7fc973665ef2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府教育主管部门应当指导各类学校开展阅读活动，加强对教师的阅读指导能力培训。 -/
def norm_7fc973665ef2_14 : Norm := ⟨"县级以上人民政府教育主管部门", "指导各类学校开展阅读活动，加强对教师的阅读指导能力培训", .require⟩
theorem cases_7fc973665ef2_14 : Cases norm_7fc973665ef2_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当加大对农村学校、民办学校开展阅读活动的扶持，建立城市学校与农村学校的阅读帮扶机制，改善农村学校、民办学校的阅读条件。 -/
def norm_7fc973665ef2_15 : Norm := ⟨"县级以上人民政府", "加大对农村学校、民办学校开展阅读活动的扶持，建立城市学校与农村学校的阅读帮扶机制，改善农村学校、民办学校的阅读条件", .require⟩
theorem cases_7fc973665ef2_15 : Cases norm_7fc973665ef2_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当帮助少数民族地区开展全民阅读活动，扶持少数民族优秀出版物的创作和出版，向少数民族地区群众提供双语出版物。 -/
def norm_7fc973665ef2_24 : Norm := ⟨"县级以上人民政府", "帮助少数民族地区开展全民阅读活动，扶持少数民族优秀出版物的创作和出版，向少数民族地区群众提供双语出版物", .require⟩
theorem cases_7fc973665ef2_24 : Cases norm_7fc973665ef2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当将全民阅读设施建设纳入城乡规划。 -/
def norm_7fc973665ef2_26 : Norm := ⟨"县级以上人民政府", "将全民阅读设施建设纳入城乡规划", .require⟩
theorem cases_7fc973665ef2_26 : Cases norm_7fc973665ef2_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　全民阅读设施管理单位应当建立健全全民阅读设施管理制度和服务规范，按服务规范开放全民阅读场所及其设施，明确全民阅读设施的管理人。 -/
def norm_7fc973665ef2_27 : Norm := ⟨"全民阅读设施管理单位", "建立健全全民阅读设施管理制度和服务规范，按服务规范开放全民阅读场所及其设施，明确全民阅读设施的管理人", .require⟩
theorem cases_7fc973665ef2_27 : Cases norm_7fc973665ef2_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当加强全民阅读设施的数字化建设，推广运用贵州数字图书馆、书香贵州数字电视网络图书馆、数字农家书屋、智慧广电等数字阅读平台。 -/
def norm_7fc973665ef2_30 : Norm := ⟨"县级以上人民政府", "加强全民阅读设施的数字化建设，推广运用贵州数字图书馆、书香贵州数字电视网络图书馆、数字农家书屋、智慧广电等数字阅读平台", .require⟩
theorem cases_7fc973665ef2_30 : Cases norm_7fc973665ef2_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当采取措施，保障视障阅读者获取盲文出版物、大号字体出版物、有声出版物等。 -/
def norm_7fc973665ef2_32 : Norm := ⟨"县级以上人民政府", "采取措施，保障视障阅读者获取盲文出版物、大号字体出版物、有声出版物等", .require⟩
theorem cases_7fc973665ef2_32 : Cases norm_7fc973665ef2_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　全民阅读设施管理单位应当建立全民阅读志愿服务机制，组织开展全民阅读志愿服务活动。 -/
def norm_7fc973665ef2_34 : Norm := ⟨"全民阅读设施管理单位", "建立全民阅读志愿服务机制，组织开展全民阅读志愿服务活动", .require⟩
theorem cases_7fc973665ef2_34 : Cases norm_7fc973665ef2_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当将全民阅读促进工作作为精神文明建设的内容，建立全民阅读促进工作考核评价制度。 -/
def norm_7fc973665ef2_38 : Norm := ⟨"县级以上人民政府", "将全民阅读促进工作作为精神文明建设的内容，建立全民阅读促进工作考核评价制度", .require⟩
theorem cases_7fc973665ef2_38 : Cases norm_7fc973665ef2_38 .aligned .opposed := obligation _ _

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
-/
/- 原文节选　第三条　省人民政府应当加强对全省公共图书馆事业的领导，促进公共图书馆服务的均等化、标准化、便捷化。 -/
def norm_3b1abaed1961_3 : Norm := ⟨"省人民政府", "加强对全省公共图书馆事业的领导，促进公共图书馆服务的均等化、标准化、便捷化", .require⟩
theorem cases_3b1abaed1961_3 : Cases norm_3b1abaed1961_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当将公共图书馆事业纳入本级国民经济和社会发展规划，制定本行政区域的公共图书馆事业发展规划，加大对政府设立的公共图书馆投入，将所需经费列入同级财政预算，并及时足额拨付。 -/
def norm_3b1abaed1961_4 : Norm := ⟨"县级以上人民政府", "将公共图书馆事业纳入本级国民经济和社会发展规划，制定本行政区域的公共图书馆事业发展规划，加大对政府设立的公共图书馆投入，将所需经费列入同级财政预算，并及时足额拨付", .require⟩
theorem cases_3b1abaed1961_4 : Cases norm_3b1abaed1961_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强公共图书馆智能化、智慧化建设，支持公共图书馆在建设、管理和服务中运用大数据、互联网、人工智能等相关信息技术，提高公共图书馆的服务效能。 -/
def norm_3b1abaed1961_6 : Norm := ⟨"县级以上人民政府", "加强公共图书馆智能化、智慧化建设，支持公共图书馆在建设、管理和服务中运用大数据、互联网、人工智能等相关信息技术，提高公共图书馆的服务效能", .require⟩
theorem cases_3b1abaed1961_6 : Cases norm_3b1abaed1961_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当支持建立和发展公共图书馆行业组织。 -/
def norm_3b1abaed1961_7 : Norm := ⟨"县级以上人民政府", "支持建立和发展公共图书馆行业组织", .require⟩
theorem cases_3b1abaed1961_7 : Cases norm_3b1abaed1961_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当根据经济、社会、文化发展和人口分布状况、地理特征、交通条件等因素，统筹规划，合理布局，建立覆盖城乡、便捷高效的公共图书馆服务网络。 -/
def norm_3b1abaed1961_9 : Norm := ⟨"县级以上人民政府", "根据经济、社会、文化发展和人口分布状况、地理特征、交通条件等因素，统筹规划，合理布局，建立覆盖城乡、便捷高效的公共图书馆服务网络", .require⟩
theorem cases_3b1abaed1961_9 : Cases norm_3b1abaed1961_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当设立公共图书馆。 -/
def norm_3b1abaed1961_10 : Norm := ⟨"县级以上人民政府", "设立公共图书馆", .require⟩
theorem cases_3b1abaed1961_10 : Cases norm_3b1abaed1961_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府文化主管部门应当在门户网站及时公布本行政区域内已备案的公共图书馆名称、地址、联系方式、馆藏文献信息概况、主要服务内容和方式等信息。 -/
def norm_3b1abaed1961_20 : Norm := ⟨"县级以上人民政府文化主管部门", "在门户网站及时公布本行政区域内已备案的公共图书馆名称、地址、联系方式、馆藏文献信息概况、主要服务内容和方式等信息", .require⟩
theorem cases_3b1abaed1961_20 : Cases norm_3b1abaed1961_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　任何单位和个人不得擅自拆除公共图书馆或者改变其功能。 -/
def norm_3b1abaed1961_21 : Norm := ⟨"任何单位和个人", "擅自拆除公共图书馆或者改变其功能", .forbid⟩
theorem cases_3b1abaed1961_21 : Cases norm_3b1abaed1961_21 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　县级以上人民政府应当通过多种方式，结合服务时间、馆舍规模、馆藏数量、读者服务量等因素，整合人力资源，按照国家标准合理配备相应数量的公共图书馆专职工作人员。 -/
def norm_3b1abaed1961_23 : Norm := ⟨"县级以上人民政府", "通过多种方式，结合服务时间、馆舍规模、馆藏数量、读者服务量等因素，整合人力资源，按照国家标准合理配备相应数量的公共图书馆专职工作人员", .require⟩
theorem cases_3b1abaed1961_23 : Cases norm_3b1abaed1961_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当推动公共图书馆建立健全法人治理结构，吸收有关方面代表、专业人士和社会公众参与管理。 -/
def norm_3b1abaed1961_24 : Norm := ⟨"县级以上人民政府", "推动公共图书馆建立健全法人治理结构，吸收有关方面代表、专业人士和社会公众参与管理", .require⟩
theorem cases_3b1abaed1961_24 : Cases norm_3b1abaed1961_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当推进公共图书馆数字化和数字服务平台建设，提供线上线下相结合的服务。 -/
def norm_3b1abaed1961_29 : Norm := ⟨"县级以上人民政府", "推进公共图书馆数字化和数字服务平台建设，提供线上线下相结合的服务", .require⟩
theorem cases_3b1abaed1961_29 : Cases norm_3b1abaed1961_29 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当加强公共图书馆的宣传，提高公共图书馆的知晓度，引导公众利用公共图书馆资源。 -/
def norm_3b1abaed1961_46 : Norm := ⟨"各级人民政府", "加强公共图书馆的宣传，提高公共图书馆的知晓度，引导公众利用公共图书馆资源", .require⟩
theorem cases_3b1abaed1961_46 : Cases norm_3b1abaed1961_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　省人民政府文化主管部门应当制定公共图书馆服务规范，建立公共图书馆的考核评价机制。 -/
def norm_3b1abaed1961_47 : Norm := ⟨"省人民政府文化主管部门", "制定公共图书馆服务规范，建立公共图书馆的考核评价机制", .require⟩
theorem cases_3b1abaed1961_47 : Cases norm_3b1abaed1961_47 .aligned .opposed := obligation _ _

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
-/
/- 原文节选　第八条　县级以上人民政府应当建立公共文化服务综合协调机制，统筹、协调、指导、推动公共文化服务工作。 -/
def norm_9e8339ab0789_8 : Norm := ⟨"县级以上人民政府", "建立公共文化服务综合协调机制，统筹、协调、指导、推动公共文化服务工作", .require⟩
theorem cases_9e8339ab0789_8 : Cases norm_9e8339ab0789_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强基层公共文化服务体系建设，在经费安排、设施建设、服务提供、人员配备等方面提供保障，加大对革命老区、民族地区、农村地区公共文化服务的扶持力度，促进基本公共文化服务标准化、均等化。 -/
def norm_9e8339ab0789_9 : Norm := ⟨"各级人民政府", "加强基层公共文化服务体系建设，在经费安排、设施建设、服务提供、人员配备等方面提供保障，加大对革命老区、民族地区、农村地区公共文化服务的扶持力度，促进基本公共文化服务标准化、均等化", .require⟩
theorem cases_9e8339ab0789_9 : Cases norm_9e8339ab0789_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当大力弘扬优秀传统文化和社会主义先进文化，传承以长征文化为代表的红色文化，结合民族文化、生态文化和历史文化等开展公共文化服务活动。 -/
def norm_9e8339ab0789_10 : Norm := ⟨"各级人民政府", "大力弘扬优秀传统文化和社会主义先进文化，传承以长征文化为代表的红色文化，结合民族文化、生态文化和历史文化等开展公共文化服务活动", .require⟩
theorem cases_9e8339ab0789_10 : Cases norm_9e8339ab0789_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当加强文化和旅游设施规划建设和产品开发的统筹，促进公共文化服务与文化、旅游等产业的融合发展。 -/
def norm_9e8339ab0789_11 : Norm := ⟨"县级以上人民政府", "加强文化和旅游设施规划建设和产品开发的统筹，促进公共文化服务与文化、旅游等产业的融合发展", .require⟩
theorem cases_9e8339ab0789_11 : Cases norm_9e8339ab0789_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当将本行政区域内的公共文化设施建设纳入国土空间规划，统筹、确定公共文化设施的种类、数量、规模以及布局，公布公共文化设施目录以及有关信息。 -/
def norm_9e8339ab0789_14 : Norm := ⟨"县级以上人民政府", "将本行政区域内的公共文化设施建设纳入国土空间规划，统筹、确定公共文化设施的种类、数量、规模以及布局，公布公共文化设施目录以及有关信息", .require⟩
theorem cases_9e8339ab0789_14 : Cases norm_9e8339ab0789_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公共文化设施管理单位应当按照国家和省有关规定建立健全管理制度和服务规范，配置和更新必需的服务内容和设备，加强公共文化设施经常性维护管理，保障公共文化设施的正常使用和安全运转。 -/
def norm_9e8339ab0789_21 : Norm := ⟨"公共文化设施管理单位", "按照国家和省有关规定建立健全管理制度和服务规范，配置和更新必需的服务内容和设备，加强公共文化设施经常性维护管理，保障公共文化设施的正常使用和安全运转", .require⟩
theorem cases_9e8339ab0789_21 : Cases norm_9e8339ab0789_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当推动公共图书馆、博物馆、文化馆、美术馆等公共文化设施管理单位，按照有关法律、法规的规定建立和完善法人治理结构。 -/
def norm_9e8339ab0789_22 : Norm := ⟨"县级以上人民政府", "推动公共图书馆、博物馆、文化馆、美术馆等公共文化设施管理单位，按照有关法律、法规的规定建立和完善法人治理结构", .require⟩
theorem cases_9e8339ab0789_22 : Cases norm_9e8339ab0789_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当鼓励和支持优秀公共文化产品的创作生产，支持具有民族和地域特色的文化产品生产和文化活动开展，创建具有本地特色的文化产品和活动品牌。 -/
def norm_9e8339ab0789_23 : Norm := ⟨"各级人民政府", "鼓励和支持优秀公共文化产品的创作生产，支持具有民族和地域特色的文化产品生产和文化活动开展，创建具有本地特色的文化产品和活动品牌", .require⟩
theorem cases_9e8339ab0789_23 : Cases norm_9e8339ab0789_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公共文化设施管理单位应当根据公共文化设施的功能、特点，按照国家有关规定向公众免费或者优惠开放，推行错时、延时开放。 -/
def norm_9e8339ab0789_25 : Norm := ⟨"公共文化设施管理单位", "根据公共文化设施的功能、特点，按照国家有关规定向公众免费或者优惠开放，推行错时、延时开放", .require⟩
theorem cases_9e8339ab0789_25 : Cases norm_9e8339ab0789_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府文化和旅游主管部门应当整合现有的公共数字文化服务资源，建立全省统一的公共数字文化服务平台，推动跨部门、跨行业、跨地区公共文化服务互联互通，促进公共文化服务大数据资源的开放利用。 -/
def norm_9e8339ab0789_27 : Norm := ⟨"省人民政府文化和旅游主管部门", "整合现有的公共数字文化服务资源，建立全省统一的公共数字文化服务平台，推动跨部门、跨行业、跨地区公共文化服务互联互通，促进公共文化服务大数据资源的开放利用", .require⟩
theorem cases_9e8339ab0789_27 : Cases norm_9e8339ab0789_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当根据老年人、未成年人、残疾人和流动人口等群体的特点与需求，提供针对性的设施和服务。 -/
def norm_9e8339ab0789_29 : Norm := ⟨"各级人民政府", "根据老年人、未成年人、残疾人和流动人口等群体的特点与需求，提供针对性的设施和服务", .require⟩
theorem cases_9e8339ab0789_29 : Cases norm_9e8339ab0789_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当采取多种方式，因地制宜提供流动文化服务，促进优质文化资源向基层延伸。 -/
def norm_9e8339ab0789_30 : Norm := ⟨"各级人民政府", "采取多种方式，因地制宜提供流动文化服务，促进优质文化资源向基层延伸", .require⟩
theorem cases_9e8339ab0789_30 : Cases norm_9e8339ab0789_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当引导、扶持民间文艺团队发展，结合当地实际为民间文艺团队提供业务指导、艺术培训、信息咨询等服务。 -/
def norm_9e8339ab0789_31 : Norm := ⟨"各级人民政府", "引导、扶持民间文艺团队发展，结合当地实际为民间文艺团队提供业务指导、艺术培训、信息咨询等服务", .require⟩
theorem cases_9e8339ab0789_31 : Cases norm_9e8339ab0789_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当根据公共文化服务的事权和支出责任，将公共文化服务经费纳入本级预算，建立与公共文化服务发展需求相适应的财政投入增长机制，保障公共文化服务所需资金。 -/
def norm_9e8339ab0789_34 : Norm := ⟨"县级以上人民政府", "根据公共文化服务的事权和支出责任，将公共文化服务经费纳入本级预算，建立与公共文化服务发展需求相适应的财政投入增长机制，保障公共文化服务所需资金", .require⟩
theorem cases_9e8339ab0789_34 : Cases norm_9e8339ab0789_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府应当制定全省基本公共文化服务实施标准，市州、县级人民政府根据国家基本公共文化服务指导标准和省基本公共文化服务实施标准，结合当地实际制定公布本行政区域内公共文化服务目录并组织实施。 -/
def norm_9e8339ab0789_35 : Norm := ⟨"省人民政府", "制定全省基本公共文化服务实施标准，市州、县级人民政府根据国家基本公共文化服务指导标准和省基本公共文化服务实施标准，结合当地实际制定公布本行政区域内公共文化服务目录并组织实施", .require⟩
theorem cases_9e8339ab0789_35 : Cases norm_9e8339ab0789_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省人民政府应当制定并适时调整政府购买公共文化服务的指导性意见和目录。 -/
def norm_9e8339ab0789_36 : Norm := ⟨"省人民政府", "制定并适时调整政府购买公共文化服务的指导性意见和目录", .require⟩
theorem cases_9e8339ab0789_36 : Cases norm_9e8339ab0789_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当按照公共图书馆、博物馆、文化馆、美术馆、科技馆、体育场馆等单位所承担的职能、任务及所服务的人口规模，合理配备公共文化服务从业人员，做到专职专用。 -/
def norm_9e8339ab0789_38 : Norm := ⟨"县级以上人民政府", "按照公共图书馆、博物馆、文化馆、美术馆、科技馆、体育场馆等单位所承担的职能、任务及所服务的人口规模，合理配备公共文化服务从业人员，做到专职专用", .require⟩
theorem cases_9e8339ab0789_38 : Cases norm_9e8339ab0789_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级人民政府应当加强农村公共文化队伍建设，保障农村公共文化服务正常开展。 -/
def norm_9e8339ab0789_40 : Norm := ⟨"县级人民政府", "加强农村公共文化队伍建设，保障农村公共文化服务正常开展", .require⟩
theorem cases_9e8339ab0789_40 : Cases norm_9e8339ab0789_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当支持文化企业、民族民间文化团体的人才队伍建设，在职称评定、项目申报、表彰奖励等方面按照国家和省有关规定执行。 -/
def norm_9e8339ab0789_42 : Norm := ⟨"县级以上人民政府", "支持文化企业、民族民间文化团体的人才队伍建设，在职称评定、项目申报、表彰奖励等方面按照国家和省有关规定执行", .require⟩
theorem cases_9e8339ab0789_42 : Cases norm_9e8339ab0789_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当定期进行公共文化服务资金的监督和统计公告。 -/
def norm_9e8339ab0789_44 : Norm := ⟨"县级以上人民政府", "定期进行公共文化服务资金的监督和统计公告", .require⟩
theorem cases_9e8339ab0789_44 : Cases norm_9e8339ab0789_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当建立公共文化服务绩效评估、监督检查、公众满意度测评机制，将公共文化服务工作纳入政府目标责任考核内容，作为评价地区发展水平、发展质量的重要内容。 -/
def norm_9e8339ab0789_45 : Norm := ⟨"县级以上人民政府", "建立公共文化服务绩效评估、监督检查、公众满意度测评机制，将公共文化服务工作纳入政府目标责任考核内容，作为评价地区发展水平、发展质量的重要内容", .require⟩
theorem cases_9e8339ab0789_45 : Cases norm_9e8339ab0789_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当建立和完善公共文化服务志愿者管理评价和激励保障机制，实现志愿服务与政府服务、市场服务相衔接。 -/
def norm_9e8339ab0789_46 : Norm := ⟨"县级以上人民政府", "建立和完善公共文化服务志愿者管理评价和激励保障机制，实现志愿服务与政府服务、市场服务相衔接", .require⟩
theorem cases_9e8339ab0789_46 : Cases norm_9e8339ab0789_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　各级人民政府应当加强对公共文化服务设施和内容的宣传，提高公共文化服务设施的知晓度，引导公众利用公共文化服务资源。 -/
def norm_9e8339ab0789_47 : Norm := ⟨"各级人民政府", "加强对公共文化服务设施和内容的宣传，提高公共文化服务设施的知晓度，引导公众利用公共文化服务资源", .require⟩
theorem cases_9e8339ab0789_47 : Cases norm_9e8339ab0789_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民代表大会常务委员会应当加强公共文化服务保障的监督，定期听取和审议同级人民政府有关公共文化服务保障的报告，检查督促公共文化服务保障情况。 -/
def norm_9e8339ab0789_52 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强公共文化服务保障的监督，定期听取和审议同级人民政府有关公共文化服务保障的报告，检查督促公共文化服务保障情况", .require⟩
theorem cases_9e8339ab0789_52 : Cases norm_9e8339ab0789_52 .aligned .opposed := obligation _ _

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
-/
/- 原文节选　第六条　县级以上人民政府应当加强辅警管理工作的领导，研究解决辅警队伍建设的重大问题，督促有关部门依法履行职责，将辅警的薪酬、奖励、社保、抚恤、装备、服装、教育、训练和日常管理等经费列入本级财政预算。 -/
def norm_0eed7c43ff5b_6 : Norm := ⟨"县级以上人民政府", "加强辅警管理工作的领导，研究解决辅警队伍建设的重大问题，督促有关部门依法履行职责，将辅警的薪酬、奖励、社保、抚恤、装备、服装、教育、训练和日常管理等经费列入本级财政预算", .require⟩
theorem cases_0eed7c43ff5b_6 : Cases norm_0eed7c43ff5b_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府公安机关应当根据辅警的工作职责范围，因事设岗，明确具体职责，并报上一级公安机关备案。 -/
def norm_0eed7c43ff5b_8 : Norm := ⟨"县级以上人民政府公安机关", "根据辅警的工作职责范围，因事设岗，明确具体职责，并报上一级公安机关备案", .require⟩
theorem cases_0eed7c43ff5b_8 : Cases norm_0eed7c43ff5b_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关应当按照对党忠诚、服务人民、执法公正、纪律严明总要求，建立健全辅警管理工作制度，加强对辅警的政治教育、忠诚教育、纪律教育、廉洁教育和作风教育。 -/
def norm_0eed7c43ff5b_24 : Norm := ⟨"公安机关", "按照对党忠诚、服务人民、执法公正、纪律严明总要求，建立健全辅警管理工作制度，加强对辅警的政治教育、忠诚教育、纪律教育、廉洁教育和作风教育", .require⟩
theorem cases_0eed7c43ff5b_24 : Cases norm_0eed7c43ff5b_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当根据辅警履行职责、改善知识结构和提高职业能力需要分级分类进行岗前、年度和专项培训。 -/
def norm_0eed7c43ff5b_25 : Norm := ⟨"公安机关", "根据辅警履行职责、改善知识结构和提高职业能力需要分级分类进行岗前、年度和专项培训", .require⟩
theorem cases_0eed7c43ff5b_25 : Cases norm_0eed7c43ff5b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当加强对辅警的保密教育和管理，强化保密意识、落实保密责任。 -/
def norm_0eed7c43ff5b_26 : Norm := ⟨"公安机关", "加强对辅警的保密教育和管理，强化保密意识、落实保密责任", .require⟩
theorem cases_0eed7c43ff5b_26 : Cases norm_0eed7c43ff5b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公安机关应当根据工作年限和考核结果，对辅警实行层级化管理，辅警层级由高至低依次设置为一级至七级，层级之间不具有领导、指挥或者隶属关系。 -/
def norm_0eed7c43ff5b_27 : Norm := ⟨"公安机关", "根据工作年限和考核结果，对辅警实行层级化管理，辅警层级由高至低依次设置为一级至七级，层级之间不具有领导、指挥或者隶属关系", .require⟩
theorem cases_0eed7c43ff5b_27 : Cases norm_0eed7c43ff5b_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安机关应当对辅警的德、能、勤、绩、廉进行定期考核，定期考核包含平时考核和年度考核，考核结果分为优秀、合格、基本合格、不合格等次。 -/
def norm_0eed7c43ff5b_28 : Norm := ⟨"公安机关", "对辅警的德、能、勤、绩、廉进行定期考核，定期考核包含平时考核和年度考核，考核结果分为优秀、合格、基本合格、不合格等次", .require⟩
theorem cases_0eed7c43ff5b_28 : Cases norm_0eed7c43ff5b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府公安机关应当按照国家有关规定统一全省辅警服装式样、标志标识，统一制作配发工作证件和编号。 -/
def norm_0eed7c43ff5b_30 : Norm := ⟨"省人民政府公安机关", "按照国家有关规定统一全省辅警服装式样、标志标识，统一制作配发工作证件和编号", .require⟩
theorem cases_0eed7c43ff5b_30 : Cases norm_0eed7c43ff5b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府公安机关应当建立健全带辅民警管理责任机制。 -/
def norm_0eed7c43ff5b_32 : Norm := ⟨"县级以上人民政府公安机关", "建立健全带辅民警管理责任机制", .require⟩
theorem cases_0eed7c43ff5b_32 : Cases norm_0eed7c43ff5b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府公安机关应当建立辅警管理的责任追究和问责机制，其用人单位主要负责人为辅警管理使用第一责任人，负主要领导责任;分管负责人负重要领导责任;带辅民警负直接责任。 -/
def norm_0eed7c43ff5b_33 : Norm := ⟨"县级以上人民政府公安机关", "建立辅警管理的责任追究和问责机制，其用人单位主要负责人为辅警管理使用第一责任人，负主要领导责任;分管负责人负重要领导责任;带辅民警负直接责任", .require⟩
theorem cases_0eed7c43ff5b_33 : Cases norm_0eed7c43ff5b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公安机关应当定期组织辅警参加健康检查，必要时开展心理测试，并建立健康档案。 -/
def norm_0eed7c43ff5b_39 : Norm := ⟨"公安机关", "定期组织辅警参加健康检查，必要时开展心理测试，并建立健康档案", .require⟩
theorem cases_0eed7c43ff5b_39 : Cases norm_0eed7c43ff5b_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　公安机关应当为辅警依法办理企业职工基本养老、医疗、失业、生育、工伤等社会保险，缴存住房公积金。 -/
def norm_0eed7c43ff5b_40 : Norm := ⟨"公安机关", "为辅警依法办理企业职工基本养老、医疗、失业、生育、工伤等社会保险，缴存住房公积金", .require⟩
theorem cases_0eed7c43ff5b_40 : Cases norm_0eed7c43ff5b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　任何单位和个人不得因辅警依法履职的行为，对辅警及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为。 -/
def norm_0eed7c43ff5b_44 : Norm := ⟨"任何单位和个人", "因辅警依法履职的行为，对辅警及其近亲属实施滋扰、恐吓、威胁、侮辱、殴打、诬告、陷害、侵犯隐私等行为", .forbid⟩
theorem cases_0eed7c43ff5b_44 : Cases norm_0eed7c43ff5b_44 .opposed .aligned := prohibition _ _

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
-/
/- 原文节选　第二十一条　申请人应当向公证机构如实陈述与公证事项有关的事实，并按照公证机构的要求提供有关的证明材料。 -/
def norm_a9b8c7ab3dbf_21 : Norm := ⟨"申请人", "向公证机构如实陈述与公证事项有关的事实，并按照公证机构的要求提供有关的证明材料", .require⟩
theorem cases_a9b8c7ab3dbf_21 : Cases norm_a9b8c7ab3dbf_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公证人员应当依照法律、法规办理公证事务，遵守职业道德和执业纪律，保守国家秘密和当事人秘密，接受社会和当事人的监督。 -/
def norm_a9b8c7ab3dbf_33 : Norm := ⟨"公证人员", "依照法律、法规办理公证事务，遵守职业道德和执业纪律，保守国家秘密和当事人秘密，接受社会和当事人的监督", .require⟩
theorem cases_a9b8c7ab3dbf_33 : Cases norm_a9b8c7ab3dbf_33 .aligned .opposed := obligation _ _

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
-/
/- 原文节选　第十三条　省人民政府交通运输主管部门应当建立公路建设市场信用管理体系，对本省公路建设市场的从业单位和主要从业人员的信用情况进行记录并向社会公布。 -/
def norm_fe13ece2359a_13 : Norm := ⟨"省人民政府交通运输主管部门", "建立公路建设市场信用管理体系，对本省公路建设市场的从业单位和主要从业人员的信用情况进行记录并向社会公布", .require⟩
theorem cases_fe13ece2359a_13 : Cases norm_fe13ece2359a_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当组织交通运输、公安、发展改革、工商、质监、安全监管等部门对公路超限运输实施综合管理。 -/
def norm_fe13ece2359a_35 : Norm := ⟨"县级以上人民政府", "组织交通运输、公安、发展改革、工商、质监、安全监管等部门对公路超限运输实施综合管理", .require⟩
theorem cases_fe13ece2359a_35 : Cases norm_fe13ece2359a_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级人民政府应当完善农村公路养护和管理体制，充实农村公路养护和管理力量。 -/
def norm_fe13ece2359a_41 : Norm := ⟨"县级人民政府", "完善农村公路养护和管理体制，充实农村公路养护和管理力量", .require⟩
theorem cases_fe13ece2359a_41 : Cases norm_fe13ece2359a_41 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当加强公路监督检查的执法队伍建设。 -/
def norm_fe13ece2359a_53 : Norm := ⟨"县级以上人民政府", "加强公路监督检查的执法队伍建设", .require⟩
theorem cases_fe13ece2359a_53 : Cases norm_fe13ece2359a_53 .aligned .opposed := obligation _ _

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
-/
/- 原文节选　第五条　县级以上人民政府应当加强对养老服务工作的领导，将养老服务工作纳入国民经济和社会发展规划，制定养老服务体系规划。 -/
def norm_452161a4cf5b_5 : Norm := ⟨"县级以上人民政府", "加强对养老服务工作的领导，将养老服务工作纳入国民经济和社会发展规划，制定养老服务体系规划", .require⟩
theorem cases_452161a4cf5b_5 : Cases norm_452161a4cf5b_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　省人民政府民政部门应当建立本省老年人状况统计调查和信息发布制度，建立全省养老服务云平台，推进养老服务数据标准化和规范化，实现跨部门、跨区域协同合作和信息共享。 -/
def norm_452161a4cf5b_10 : Norm := ⟨"省人民政府民政部门", "建立本省老年人状况统计调查和信息发布制度，建立全省养老服务云平台，推进养老服务数据标准化和规范化，实现跨部门、跨区域协同合作和信息共享", .require⟩
theorem cases_452161a4cf5b_10 : Cases norm_452161a4cf5b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当统筹加强农村养老服务设施建设，支持农村集体经济组织、村民委员会或者村民小组建设养老服务设施。 -/
def norm_452161a4cf5b_17 : Norm := ⟨"县级以上人民政府", "统筹加强农村养老服务设施建设，支持农村集体经济组织、村民委员会或者村民小组建设养老服务设施", .require⟩
theorem cases_452161a4cf5b_17 : Cases norm_452161a4cf5b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府应当结合本省实际，综合老年人服务需求、老年人能力、财政承受能力等因素，制定全省基本养老服务清单。 -/
def norm_452161a4cf5b_21 : Norm := ⟨"省人民政府", "结合本省实际，综合老年人服务需求、老年人能力、财政承受能力等因素，制定全省基本养老服务清单", .require⟩
theorem cases_452161a4cf5b_21 : Cases norm_452161a4cf5b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省人民政府应当将向社会力量购买基本养老服务纳入政府向社会力量购买服务指导性目录。 -/
def norm_452161a4cf5b_23 : Norm := ⟨"省人民政府", "将向社会力量购买基本养老服务纳入政府向社会力量购买服务指导性目录", .require⟩
theorem cases_452161a4cf5b_23 : Cases norm_452161a4cf5b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府民政部门应当建立健全高龄津贴、经济困难的老年人养老服务补贴、生活不能自理的经济困难老年人护理补贴等制度，完善特困老年人救助供养制度、临时救助制度。 -/
def norm_452161a4cf5b_27 : Norm := ⟨"县级以上人民政府民政部门", "建立健全高龄津贴、经济困难的老年人养老服务补贴、生活不能自理的经济困难老年人护理补贴等制度，完善特困老年人救助供养制度、临时救助制度", .require⟩
theorem cases_452161a4cf5b_27 : Cases norm_452161a4cf5b_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　居家社区养老服务组织应当建立健全规章制度，配备与服务规模相应的服务设施设备和工作人员，保障安全和服务质量。 -/
def norm_452161a4cf5b_33 : Norm := ⟨"居家社区养老服务组织", "建立健全规章制度，配备与服务规模相应的服务设施设备和工作人员，保障安全和服务质量", .require⟩
theorem cases_452161a4cf5b_33 : Cases norm_452161a4cf5b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当重视老年教育的发展，支持创办社区老年学校或者老年大学分校，鼓励教育机构通过多种形式举办或者参与社区老年教育，方便老年人就近学习。 -/
def norm_452161a4cf5b_37 : Norm := ⟨"县级以上人民政府", "重视老年教育的发展，支持创办社区老年学校或者老年大学分校，鼓励教育机构通过多种形式举办或者参与社区老年教育，方便老年人就近学习", .require⟩
theorem cases_452161a4cf5b_37 : Cases norm_452161a4cf5b_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　养老机构应当与入住的老年人或者其代理人依法签订养老服务合同，明确各方权利义务。 -/
def norm_452161a4cf5b_44 : Norm := ⟨"养老机构", "与入住的老年人或者其代理人依法签订养老服务合同，明确各方权利义务", .require⟩
theorem cases_452161a4cf5b_44 : Cases norm_452161a4cf5b_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　养老机构应当依法履行安全生产和消防安全主体责任，建立健全消防、安全值守、设施设备、食品药品等安全管理制度。 -/
def norm_452161a4cf5b_45 : Norm := ⟨"养老机构", "依法履行安全生产和消防安全主体责任，建立健全消防、安全值守、设施设备、食品药品等安全管理制度", .require⟩
theorem cases_452161a4cf5b_45 : Cases norm_452161a4cf5b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府应当推进养老机构建设和功能完善，每个县至少有1所护理型养老机构和1所特困供养服务机构。 -/
def norm_452161a4cf5b_48 : Norm := ⟨"县级以上人民政府", "推进养老机构建设和功能完善，每个县至少有1所护理型养老机构和1所特困供养服务机构", .require⟩
theorem cases_452161a4cf5b_48 : Cases norm_452161a4cf5b_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当建立健全医养结合工作机制，根据老年人口数量和分布等情况，统筹医疗卫生和养老服务设施等资源，发挥互补优势，促进医疗卫生与养老服务融合发展。 -/
def norm_452161a4cf5b_49 : Norm := ⟨"县级以上人民政府", "建立健全医养结合工作机制，根据老年人口数量和分布等情况，统筹医疗卫生和养老服务设施等资源，发挥互补优势，促进医疗卫生与养老服务融合发展", .require⟩
theorem cases_452161a4cf5b_49 : Cases norm_452161a4cf5b_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当出台优惠政策，利用本地优势资源，引进国内外知名康养产业市场主体落户，支持本行政区域内康养市场主体发展。 -/
def norm_452161a4cf5b_58 : Norm := ⟨"县级以上人民政府", "出台优惠政策，利用本地优势资源，引进国内外知名康养产业市场主体落户，支持本行政区域内康养市场主体发展", .require⟩
theorem cases_452161a4cf5b_58 : Cases norm_452161a4cf5b_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府应当采取措施，探索建立与避暑、旅居老年人等主要客源地人民政府的沟通协调机制，为避暑、旅居老年人提供公共服务。 -/
def norm_452161a4cf5b_59 : Norm := ⟨"县级以上人民政府", "采取措施，探索建立与避暑、旅居老年人等主要客源地人民政府的沟通协调机制，为避暑、旅居老年人提供公共服务", .require⟩
theorem cases_452161a4cf5b_59 : Cases norm_452161a4cf5b_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　县级以上人民政府应当在非营利性养老服务组织和社区开发养老服务公益性岗位。 -/
def norm_452161a4cf5b_61 : Norm := ⟨"县级以上人民政府", "在非营利性养老服务组织和社区开发养老服务公益性岗位", .require⟩
theorem cases_452161a4cf5b_61 : Cases norm_452161a4cf5b_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上人民政府应当培育发展为老年人服务的志愿服务组织，建立健全志愿服务回馈激励机制。 -/
def norm_452161a4cf5b_64 : Norm := ⟨"县级以上人民政府", "培育发展为老年人服务的志愿服务组织，建立健全志愿服务回馈激励机制", .require⟩
theorem cases_452161a4cf5b_64 : Cases norm_452161a4cf5b_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　县级以上人民政府应当鼓励社会资本参与发展养老服务产业，扶持企业开发、生产、经营安全有效的老年产品，促进老年消费市场健康发展。 -/
def norm_452161a4cf5b_68 : Norm := ⟨"县级以上人民政府", "鼓励社会资本参与发展养老服务产业，扶持企业开发、生产、经营安全有效的老年产品，促进老年消费市场健康发展", .require⟩
theorem cases_452161a4cf5b_68 : Cases norm_452161a4cf5b_68 .aligned .opposed := obligation _ _

/- 原文节选　第六十九条　县级以上人民政府应当促进互联网与养老服务深度融合，依托互联网、物联网、云计算、大数据、智能养老设备等，打造多层次智慧养老服务体系。 -/
def norm_452161a4cf5b_69 : Norm := ⟨"县级以上人民政府", "促进互联网与养老服务深度融合，依托互联网、物联网、云计算、大数据、智能养老设备等，打造多层次智慧养老服务体系", .require⟩
theorem cases_452161a4cf5b_69 : Cases norm_452161a4cf5b_69 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　省人民政府民政部门应当会同市场监管部门制定养老服务相关地方标准，并对标准实施情况进行监督检查。 -/
def norm_452161a4cf5b_71 : Norm := ⟨"省人民政府民政部门", "会同市场监管部门制定养老服务相关地方标准，并对标准实施情况进行监督检查", .require⟩
theorem cases_452161a4cf5b_71 : Cases norm_452161a4cf5b_71 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　县级以上人民政府民政部门应当建立养老服务组织等级评定和养老服务质量监测评估制度，定期委托第三方专业机构，按照国家和省的标准对养老服务组织进行等级评定和质量评估。 -/
def norm_452161a4cf5b_72 : Norm := ⟨"县级以上人民政府民政部门", "建立养老服务组织等级评定和养老服务质量监测评估制度，定期委托第三方专业机构，按照国家和省的标准对养老服务组织进行等级评定和质量评估", .require⟩
theorem cases_452161a4cf5b_72 : Cases norm_452161a4cf5b_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　县级以上人民政府应当建立责任追究制度，对有关部门和下级人民政府履行养老服务工作职责的情况进行监督，对发现的问题及时予以纠正。 -/
def norm_452161a4cf5b_74 : Norm := ⟨"县级以上人民政府", "建立责任追究制度，对有关部门和下级人民政府履行养老服务工作职责的情况进行监督，对发现的问题及时予以纠正", .require⟩
theorem cases_452161a4cf5b_74 : Cases norm_452161a4cf5b_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　县级以上人民政府民政部门应当加强对本行政区域养老服务活动的监督管理，每年不少于1次组织开展监督检查，依法查处违法行为。 -/
def norm_452161a4cf5b_75 : Norm := ⟨"县级以上人民政府民政部门", "加强对本行政区域养老服务活动的监督管理，每年不少于1次组织开展监督检查，依法查处违法行为", .require⟩
theorem cases_452161a4cf5b_75 : Cases norm_452161a4cf5b_75 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　县级以上人民政府市场监管部门应当加强对养老服务广告、产品用品、食品药品等的监督管理和价格的监督检查。 -/
def norm_452161a4cf5b_76 : Norm := ⟨"县级以上人民政府市场监管部门", "加强对养老服务广告、产品用品、食品药品等的监督管理和价格的监督检查", .require⟩
theorem cases_452161a4cf5b_76 : Cases norm_452161a4cf5b_76 .aligned .opposed := obligation _ _

/- 原文节选　第八十条　县级以上人民代表大会及其常务委员会应当加强对养老服务工作的监督，适时听取和审议同级人民政府有关养老服务工作情况的报告，检查督促有关法律法规的实施。 -/
def norm_452161a4cf5b_80 : Norm := ⟨"县级以上人民代表大会及其常务委员会", "加强对养老服务工作的监督，适时听取和审议同级人民政府有关养老服务工作情况的报告，检查督促有关法律法规的实施", .require⟩
theorem cases_452161a4cf5b_80 : Cases norm_452161a4cf5b_80 .aligned .opposed := obligation _ _

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
-/
/- 原文节选　第四条　各级人民政府应当加强对农业机械化工作的领导，将其纳入国民经济发展规划，增加对农业机械化事业的投入，鼓励开展农业机械科学技术研究、技术推广和农业机械的技术改造。 -/
def norm_ab3ae86e2ad9_4 : Norm := ⟨"各级人民政府", "加强对农业机械化工作的领导，将其纳入国民经济发展规划，增加对农业机械化事业的投入，鼓励开展农业机械科学技术研究、技术推广和农业机械的技术改造", .require⟩
theorem cases_ab3ae86e2ad9_4 : Cases norm_ab3ae86e2ad9_4 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　农业机械化主管部门应当加强内部管理，完善监督机制。 -/
def norm_ab3ae86e2ad9_33 : Norm := ⟨"农业机械化主管部门", "加强内部管理，完善监督机制", .require⟩
theorem cases_ab3ae86e2ad9_33 : Cases norm_ab3ae86e2ad9_33 .aligned .opposed := obligation _ _

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
-/
/- 原文节选　第四条　县级以上人民政府应当将农产品质量安全管理工作纳入本级国民经济和社会发展规划，建立健全农产品质量安全工作协调机制，落实农产品质量安全责任和措施，将农产品质量安全经费纳入财政预算。 -/
def norm_3e277fbdb6ae_4 : Norm := ⟨"县级以上人民政府", "将农产品质量安全管理工作纳入本级国民经济和社会发展规划，建立健全农产品质量安全工作协调机制，落实农产品质量安全责任和措施，将农产品质量安全经费纳入财政预算", .require⟩
theorem cases_3e277fbdb6ae_4 : Cases norm_3e277fbdb6ae_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府农业行政主管部门应当会同有关部门制定农产品产地安全标准。 -/
def norm_3e277fbdb6ae_7 : Norm := ⟨"省人民政府农业行政主管部门", "会同有关部门制定农产品产地安全标准", .require⟩
theorem cases_3e277fbdb6ae_7 : Cases norm_3e277fbdb6ae_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府农业行政主管部门应当会同有关部门建立健全农产品产地安全监测管理制度，定期对农产品产地安全进行调查、监测和评价，编制农产品产地安全状况及发展趋势年度报告，并予以公告。 -/
def norm_3e277fbdb6ae_10 : Norm := ⟨"县级以上人民政府农业行政主管部门", "会同有关部门建立健全农产品产地安全监测管理制度，定期对农产品产地安全进行调查、监测和评价，编制农产品产地安全状况及发展趋势年度报告，并予以公告", .require⟩
theorem cases_3e277fbdb6ae_10 : Cases norm_3e277fbdb6ae_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府农业行政主管部门应当制定保障农产品质量安全的生产技术要求和操作规程。 -/
def norm_3e277fbdb6ae_14 : Norm := ⟨"省人民政府农业行政主管部门", "制定保障农产品质量安全的生产技术要求和操作规程", .require⟩
theorem cases_3e277fbdb6ae_14 : Cases norm_3e277fbdb6ae_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当组织推进农业标准化生产和综合示范区建设，完善农产品质量安全标准体系。 -/
def norm_3e277fbdb6ae_15 : Norm := ⟨"县级以上人民政府", "组织推进农业标准化生产和综合示范区建设，完善农产品质量安全标准体系", .require⟩
theorem cases_3e277fbdb6ae_15 : Cases norm_3e277fbdb6ae_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农业投入品经营者应当建立农业投入品经营档案，记载其经营农业投入品的名称、采购日期、生产日期、保质期限、采购来源、购入数量、生产企业、产品登记证号或者产品批准文号以及销售时间、销售对象、销售数量等事项。 -/
def norm_3e277fbdb6ae_18 : Norm := ⟨"农业投入品经营者", "建立农业投入品经营档案，记载其经营农业投入品的名称、采购日期、生产日期、保质期限、采购来源、购入数量、生产企业、产品登记证号或者产品批准文号以及销售时间、销售对象、销售数量等事项", .require⟩
theorem cases_3e277fbdb6ae_18 : Cases norm_3e277fbdb6ae_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府农业行政主管部门应当委托符合国家规定条件、经认证合格的农产品质量安全检测机构，对本行政区域内农产品质量安全进行监督抽查检测。 -/
def norm_3e277fbdb6ae_27 : Norm := ⟨"县级以上人民政府农业行政主管部门", "委托符合国家规定条件、经认证合格的农产品质量安全检测机构，对本行政区域内农产品质量安全进行监督抽查检测", .require⟩
theorem cases_3e277fbdb6ae_27 : Cases norm_3e277fbdb6ae_27 .aligned .opposed := obligation _ _

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
-/
/- 原文节选　第三条　县级以上人民政府应当加强农作物种子工作的组织领导，加强种子管理队伍建设。 -/
def norm_b2202d0dd9e2_3 : Norm := ⟨"县级以上人民政府", "加强农作物种子工作的组织领导，加强种子管理队伍建设", .require⟩
theorem cases_b2202d0dd9e2_3 : Cases norm_b2202d0dd9e2_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　省人民政府应当根据本省经济社会发展的需要，制定种业发展规划并组织实施。 -/
def norm_b2202d0dd9e2_4 : Norm := ⟨"省人民政府", "根据本省经济社会发展的需要，制定种业发展规划并组织实施", .require⟩
theorem cases_b2202d0dd9e2_4 : Cases norm_b2202d0dd9e2_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当持续安排资金专项用于农作物种质资源保护与利用、创新攻关、品种选育、良种繁育推广、种子生产与基地提升、种子质量监督管理等，并将种子储备、监督、管理和服务等工作所需经费纳入同级财政预算。 -/
def norm_b2202d0dd9e2_5 : Norm := ⟨"县级以上人民政府", "持续安排资金专项用于农作物种质资源保护与利用、创新攻关、品种选育、良种繁育推广、种子生产与基地提升、种子质量监督管理等，并将种子储备、监督、管理和服务等工作所需经费纳入同级财政预算", .require⟩
theorem cases_b2202d0dd9e2_5 : Cases norm_b2202d0dd9e2_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当建立种子储备制度，建设储备设施，完善储备条件，储备的农作物种子主要用于发生灾害时的生产需要及余缺调剂，保障农业生产安全。 -/
def norm_b2202d0dd9e2_6 : Norm := ⟨"省人民政府", "建立种子储备制度，建设储备设施，完善储备条件，储备的农作物种子主要用于发生灾害时的生产需要及余缺调剂，保障农业生产安全", .require⟩
theorem cases_b2202d0dd9e2_6 : Cases norm_b2202d0dd9e2_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当加强种质资源保护，扶持和服务地方特色优势农作物种子产业的发展，鼓励和支持地方特色优势农作物良种选育、生产、更新、推广工作。 -/
def norm_b2202d0dd9e2_7 : Norm := ⟨"县级以上人民政府", "加强种质资源保护，扶持和服务地方特色优势农作物种子产业的发展，鼓励和支持地方特色优势农作物良种选育、生产、更新、推广工作", .require⟩
theorem cases_b2202d0dd9e2_7 : Cases norm_b2202d0dd9e2_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府农业农村主管部门应当加强农作物种质资源的保护、创新、利用和管理，负责组织开展农作物种质资源普查、收集、整理、鉴定、登记、保存、交流和利用等工作，构建DNA分子指纹图谱库，定期向社会公布本省重点保护和可供利用的农作物种质资源目录。 -/
def norm_b2202d0dd9e2_9 : Norm := ⟨"省人民政府农业农村主管部门", "加强农作物种质资源的保护、创新、利用和管理，负责组织开展农作物种质资源普查、收集、整理、鉴定、登记、保存、交流和利用等工作，构建DNA分子指纹图谱库，定期向社会公布本省重点保护和可供利用的农作物种质资源目录", .require⟩
theorem cases_b2202d0dd9e2_9 : Cases norm_b2202d0dd9e2_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　种子生产经营者应当建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案，保证可追溯。 -/
def norm_b2202d0dd9e2_24 : Norm := ⟨"种子生产经营者", "建立和保存包括种子来源、产地、数量、质量、销售去向、销售日期和有关责任人员等内容的生产经营档案，保证可追溯", .require⟩
theorem cases_b2202d0dd9e2_24 : Cases norm_b2202d0dd9e2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当根据实际情况，加强种子科研和生产基地规划、布局、建设、管理和生产环境保护，确保科研和生产基地持续健康发展，提高良种保障供应能力。 -/
def norm_b2202d0dd9e2_27 : Norm := ⟨"县级以上人民政府", "根据实际情况，加强种子科研和生产基地规划、布局、建设、管理和生产环境保护，确保科研和生产基地持续健康发展，提高良种保障供应能力", .require⟩
theorem cases_b2202d0dd9e2_27 : Cases norm_b2202d0dd9e2_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府农业农村主管部门应当加强农作物种子质量监督检查。 -/
def norm_b2202d0dd9e2_35 : Norm := ⟨"县级以上人民政府农业农村主管部门", "加强农作物种子质量监督检查", .require⟩
theorem cases_b2202d0dd9e2_35 : Cases norm_b2202d0dd9e2_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府农业农村主管部门应当按照国家规定加强对转基因农作物种子的监督管理。 -/
def norm_b2202d0dd9e2_39 : Norm := ⟨"县级以上人民政府农业农村主管部门", "按照国家规定加强对转基因农作物种子的监督管理", .require⟩
theorem cases_b2202d0dd9e2_39 : Cases norm_b2202d0dd9e2_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　省人民政府农业农村主管部门应当推进种子行业信用体系建设，建立守信联合激励和失信联合惩戒机制，对种子生产经营者诚信和失信信息进行归集和动态管理。 -/
def norm_b2202d0dd9e2_40 : Norm := ⟨"省人民政府农业农村主管部门", "推进种子行业信用体系建设，建立守信联合激励和失信联合惩戒机制，对种子生产经营者诚信和失信信息进行归集和动态管理", .require⟩
theorem cases_b2202d0dd9e2_40 : Cases norm_b2202d0dd9e2_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　农作物种子行业协会应当加强行业自律管理，维护成员合法权益，为成员和行业发展提供信息交流、技术培训、市场营销和咨询等服务。 -/
def norm_b2202d0dd9e2_42 : Norm := ⟨"农作物种子行业协会", "加强行业自律管理，维护成员合法权益，为成员和行业发展提供信息交流、技术培训、市场营销和咨询等服务", .require⟩
theorem cases_b2202d0dd9e2_42 : Cases norm_b2202d0dd9e2_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　省人民政府应当制定并完善扶持现代种业发展的相关政策，对种质资源保护与创新、品种选育及植物新品种权保护、品种示范推广等给予支持。 -/
def norm_b2202d0dd9e2_43 : Norm := ⟨"省人民政府", "制定并完善扶持现代种业发展的相关政策，对种质资源保护与创新、品种选育及植物新品种权保护、品种示范推广等给予支持", .require⟩
theorem cases_b2202d0dd9e2_43 : Cases norm_b2202d0dd9e2_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　县级以上人民政府应当支持种子生产经营企业、农民专业合作社、家庭农场、农户之间开展种子生产经营合作，培育新型农业经营主体，建立利益联结机制，促进农户与现代农业融合发展。 -/
def norm_b2202d0dd9e2_45 : Norm := ⟨"县级以上人民政府", "支持种子生产经营企业、农民专业合作社、家庭农场、农户之间开展种子生产经营合作，培育新型农业经营主体，建立利益联结机制，促进农户与现代农业融合发展", .require⟩
theorem cases_b2202d0dd9e2_45 : Cases norm_b2202d0dd9e2_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　县级以上人民政府应当支持保险机构开展种子生产保险，保障种子生产企业、种子使用者的利益。 -/
def norm_b2202d0dd9e2_47 : Norm := ⟨"县级以上人民政府", "支持保险机构开展种子生产保险，保障种子生产企业、种子使用者的利益", .require⟩
theorem cases_b2202d0dd9e2_47 : Cases norm_b2202d0dd9e2_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民政府应当优化良种繁育体系布局，分区域、分作物建立优势种子、特色种子科研和生产基地，吸引社会资本投入，改善基地基础设施，推进基地规模化、标准化、机械化、集约化、信息化建设。 -/
def norm_b2202d0dd9e2_49 : Norm := ⟨"县级以上人民政府", "优化良种繁育体系布局，分区域、分作物建立优势种子、特色种子科研和生产基地，吸引社会资本投入，改善基地基础设施，推进基地规模化、标准化、机械化、集约化、信息化建设", .require⟩
theorem cases_b2202d0dd9e2_49 : Cases norm_b2202d0dd9e2_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　省人民政府农业农村主管部门所属种子管理机构应当根据作物生态类型，按照相关规划建立长期稳定的品种测试基地。 -/
def norm_b2202d0dd9e2_50 : Norm := ⟨"省人民政府农业农村主管部门所属种子管理机构", "根据作物生态类型，按照相关规划建立长期稳定的品种测试基地", .require⟩
theorem cases_b2202d0dd9e2_50 : Cases norm_b2202d0dd9e2_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当加强人才队伍建设，强化种业人才培养和引进。 -/
def norm_b2202d0dd9e2_53 : Norm := ⟨"县级以上人民政府", "加强人才队伍建设，强化种业人才培养和引进", .require⟩
theorem cases_b2202d0dd9e2_53 : Cases norm_b2202d0dd9e2_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　省人民政府农业农村主管部门应当加强种业大数据和种业服务信息平台建设，对全省农作物种质资源信息和品种信息进行收集、保存、整理，实现信息共享和利用。 -/
def norm_b2202d0dd9e2_54 : Norm := ⟨"省人民政府农业农村主管部门", "加强种业大数据和种业服务信息平台建设，对全省农作物种质资源信息和品种信息进行收集、保存、整理，实现信息共享和利用", .require⟩
theorem cases_b2202d0dd9e2_54 : Cases norm_b2202d0dd9e2_54 .aligned .opposed := obligation _ _

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
-/
/- 原文节选　第四条　县级以上人民政府应当加强对农村供水工作的领导，将农村供水纳入国民经济和社会发展规划，统筹安排资金，逐步推进城乡供水一体化，促进农村供水事业发展。 -/
def norm_3d1bfafba0a0_4 : Norm := ⟨"县级以上人民政府", "加强对农村供水工作的领导，将农村供水纳入国民经济和社会发展规划，统筹安排资金，逐步推进城乡供水一体化，促进农村供水事业发展", .require⟩
theorem cases_3d1bfafba0a0_4 : Cases norm_3d1bfafba0a0_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当组织开展农村供水宣传教育活动，增强农村居民保护水源、安全用水、节约用水、有偿用水意识。 -/
def norm_3d1bfafba0a0_7 : Norm := ⟨"各级人民政府", "组织开展农村供水宣传教育活动，增强农村居民保护水源、安全用水、节约用水、有偿用水意识", .require⟩
theorem cases_3d1bfafba0a0_7 : Cases norm_3d1bfafba0a0_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府水行政主管部门应当会同同级发展改革、财政、卫生健康、生态环境、农业农村、自然资源、教育、气象等有关部门编制农村供水规划，报同级人民政府批准后组织实施，并报上一级水行政主管部门备案。 -/
def norm_3d1bfafba0a0_8 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同同级发展改革、财政、卫生健康、生态环境、农业农村、自然资源、教育、气象等有关部门编制农村供水规划，报同级人民政府批准后组织实施，并报上一级水行政主管部门备案", .require⟩
theorem cases_3d1bfafba0a0_8 : Cases norm_3d1bfafba0a0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当多渠道筹集建设资金，合理安排财政资金投入，用于农村供水工程的建设、改造和管护。 -/
def norm_3d1bfafba0a0_11 : Norm := ⟨"县级以上人民政府", "多渠道筹集建设资金，合理安排财政资金投入，用于农村供水工程的建设、改造和管护", .require⟩
theorem cases_3d1bfafba0a0_11 : Cases norm_3d1bfafba0a0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府水行政主管部门应当加强农村供水信息化建设，对农村供水逐步实施智能化管理。 -/
def norm_3d1bfafba0a0_15 : Norm := ⟨"县级以上人民政府水行政主管部门", "加强农村供水信息化建设，对农村供水逐步实施智能化管理", .require⟩
theorem cases_3d1bfafba0a0_15 : Cases norm_3d1bfafba0a0_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府及其有关部门应当加强对饮用水水源的保护和供水水质的监督管理。 -/
def norm_3d1bfafba0a0_19 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对饮用水水源的保护和供水水质的监督管理", .require⟩
theorem cases_3d1bfafba0a0_19 : Cases norm_3d1bfafba0a0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级人民政府应当组织水行政主管部门、生态环境部门、乡镇人民政府或者街道办事处在饮用水水源保护区或者保护范围的边界设立明确的地理界标、护栏围网和明显的警示标志、宣传标语。 -/
def norm_3d1bfafba0a0_20 : Norm := ⟨"县级人民政府", "组织水行政主管部门、生态环境部门、乡镇人民政府或者街道办事处在饮用水水源保护区或者保护范围的边界设立明确的地理界标、护栏围网和明显的警示标志、宣传标语", .require⟩
theorem cases_3d1bfafba0a0_20 : Cases norm_3d1bfafba0a0_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级人民政府应当采取措施保障农村供水水质检测、监测工作正常进行，确保农村供水水质符合国家生活饮用水卫生标准。 -/
def norm_3d1bfafba0a0_21 : Norm := ⟨"县级人民政府", "采取措施保障农村供水水质检测、监测工作正常进行，确保农村供水水质符合国家生活饮用水卫生标准", .require⟩
theorem cases_3d1bfafba0a0_21 : Cases norm_3d1bfafba0a0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　供水单位应当按照国家生活饮用水卫生标准和本省有关规定开展水质自检工作，并向县级人民政府水行政主管部门报送检测结果。 -/
def norm_3d1bfafba0a0_22 : Norm := ⟨"供水单位", "按照国家生活饮用水卫生标准和本省有关规定开展水质自检工作，并向县级人民政府水行政主管部门报送检测结果", .require⟩
theorem cases_3d1bfafba0a0_22 : Cases norm_3d1bfafba0a0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级人民政府及其有关部门应当加强农村供水管水员队伍建设，健全完善农村供水管水员制度。 -/
def norm_3d1bfafba0a0_26 : Norm := ⟨"县级人民政府及其有关部门", "加强农村供水管水员队伍建设，健全完善农村供水管水员制度", .require⟩
theorem cases_3d1bfafba0a0_26 : Cases norm_3d1bfafba0a0_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当通过财政补贴等方式落实农村供水工程维修养护资金，专项用于农村供水工程维修养护。 -/
def norm_3d1bfafba0a0_29 : Norm := ⟨"县级以上人民政府", "通过财政补贴等方式落实农村供水工程维修养护资金，专项用于农村供水工程维修养护", .require⟩
theorem cases_3d1bfafba0a0_29 : Cases norm_3d1bfafba0a0_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　供水单位应当及时对因破损、陈旧等原因导致不能正常使用或者影响水质和水量的供水设施设备进行更新、改造或者维修。 -/
def norm_3d1bfafba0a0_30 : Norm := ⟨"供水单位", "及时对因破损、陈旧等原因导致不能正常使用或者影响水质和水量的供水设施设备进行更新、改造或者维修", .require⟩
theorem cases_3d1bfafba0a0_30 : Cases norm_3d1bfafba0a0_30 .aligned .opposed := obligation _ _

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
-/
/- 原文节选　第十条　各级人民政府应当把农村集体经济的发展纳入国民经济发展的总体规划，指导、引导集体经济组织依靠集体资产，找准经营项目，创办经济实体，发展和壮大集体经济。 -/
def norm_32375b969118_10 : Norm := ⟨"各级人民政府", "把农村集体经济的发展纳入国民经济发展的总体规划，指导、引导集体经济组织依靠集体资产，找准经营项目，创办经济实体，发展和壮大集体经济", .require⟩
theorem cases_32375b969118_10 : Cases norm_32375b969118_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　集体经济组织应当建立健全财务制度，实行民主理财，定期公布账目，接受成员监督。 -/
def norm_32375b969118_19 : Norm := ⟨"集体经济组织", "建立健全财务制度，实行民主理财，定期公布账目，接受成员监督", .require⟩
theorem cases_32375b969118_19 : Cases norm_32375b969118_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　集体经济组织必须按照国家财务会计制度的规定，在结清全年的收入和支出，清理债权、债务，兑现承包合同和租赁合同，按照规定提取生产发展和社会公益事业所需资金后，方可进行年终收益分配。 -/
def norm_32375b969118_22 : Norm := ⟨"集体经济组织", "按照国家财务会计制度的规定，在结清全年的收入和支出，清理债权、债务，兑现承包合同和租赁合同，按照规定提取生产发展和社会公益事业所需资金后，方可进行年终收益分配", .require⟩
theorem cases_32375b969118_22 : Cases norm_32375b969118_22 .aligned .opposed := obligation _ _

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
-/
/- 原文节选　第四条　县级以上人民政府应当将动物防疫工作纳入国民经济和社会发展规划，制定并组织实施动物疫病防治规划，将动物防疫经费纳入同级财政预算。 -/
def norm_77cfc6987009_4 : Norm := ⟨"县级以上人民政府", "将动物防疫工作纳入国民经济和社会发展规划，制定并组织实施动物疫病防治规划，将动物防疫经费纳入同级财政预算", .require⟩
theorem cases_77cfc6987009_4 : Cases norm_77cfc6987009_4 .aligned .opposed := obligation _ _

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
-/
/- 原文节选　第四条　县级以上人民政府应当重视和加强华侨权益保护工作，建立健全华侨权益保护工作协调机制，制定本行政区域的华侨权益保护政策措施，协调解决有关重大问题，将华侨权益保护工作所需经费列入本级财政预算。 -/
def norm_4e438a91b81e_4 : Norm := ⟨"县级以上人民政府", "重视和加强华侨权益保护工作，建立健全华侨权益保护工作协调机制，制定本行政区域的华侨权益保护政策措施，协调解决有关重大问题，将华侨权益保护工作所需经费列入本级财政预算", .require⟩
theorem cases_4e438a91b81e_4 : Cases norm_4e438a91b81e_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级侨联组织应当发挥桥梁和纽带作用，密切与华侨的联系，宣传侨务法律、法规和政策，反映华侨的意愿和要求，为华侨提供法律、法规和政策咨询等服务，依法维护华侨的合法权益。 -/
def norm_4e438a91b81e_5 : Norm := ⟨"各级侨联组织", "发挥桥梁和纽带作用，密切与华侨的联系，宣传侨务法律、法规和政策，反映华侨的意愿和要求，为华侨提供法律、法规和政策咨询等服务，依法维护华侨的合法权益", .require⟩
theorem cases_4e438a91b81e_5 : Cases norm_4e438a91b81e_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当建立健全华侨权益投诉处理制度，完善统一受理、分级承办、全程跟踪和协调服务的纠纷调处工作机制，为华侨权益投诉处理提供保障。 -/
def norm_4e438a91b81e_29 : Norm := ⟨"县级以上人民政府", "建立健全华侨权益投诉处理制度，完善统一受理、分级承办、全程跟踪和协调服务的纠纷调处工作机制，为华侨权益投诉处理提供保障", .require⟩
theorem cases_4e438a91b81e_29 : Cases norm_4e438a91b81e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　侨务主管部门应当协调、督促有关部门和组织及时办理华侨投诉。 -/
def norm_4e438a91b81e_30 : Norm := ⟨"侨务主管部门", "协调、督促有关部门和组织及时办理华侨投诉", .require⟩
theorem cases_4e438a91b81e_30 : Cases norm_4e438a91b81e_30 .aligned .opposed := obligation _ _

/- 《贵州省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ac334135c1b
-/
/- 原文节选　第七条　县级以上人民政府应当加强反不正当竞争法律、法规、规章、政策的宣传普及，营造公平竞争的社会氛围。 -/
def norm_023d3308a771_7 : Norm := ⟨"县级以上人民政府", "加强反不正当竞争法律、法规、规章、政策的宣传普及，营造公平竞争的社会氛围", .require⟩
theorem cases_023d3308a771_7 : Cases norm_023d3308a771_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　行业组织应当加强行业自律，引导、规范本行业的经营者依法竞争，维护市场竞争秩序。 -/
def norm_023d3308a771_8 : Norm := ⟨"行业组织", "加强行业自律，引导、规范本行业的经营者依法竞争，维护市场竞争秩序", .require⟩
theorem cases_023d3308a771_8 : Cases norm_023d3308a771_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　监督检查部门应当加强监管体系建设和监管执法队伍建设，利用大数据、云计算、人工智能等现代科学技术，提高发现和查处不正当竞争行为的能力。 -/
def norm_023d3308a771_20 : Norm := ⟨"监督检查部门", "加强监管体系建设和监管执法队伍建设，利用大数据、云计算、人工智能等现代科学技术，提高发现和查处不正当竞争行为的能力", .require⟩
theorem cases_023d3308a771_20 : Cases norm_023d3308a771_20 .aligned .opposed := obligation _ _

/- 《贵州省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116ce9be1644
-/
/- 原文节选　第四条　各级人民政府应当加强反窃电工作的统一领导，督促有关部门依法查处窃电行为。 -/
def norm_2774958a63df_4 : Norm := ⟨"各级人民政府", "加强反窃电工作的统一领导，督促有关部门依法查处窃电行为", .require⟩
theorem cases_2774958a63df_4 : Cases norm_2774958a63df_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　电力行政管理部门和供电企业应当加强反窃电工作，采取积极措施，定期或者不定期开展用电检查。 -/
def norm_2774958a63df_6 : Norm := ⟨"电力行政管理部门和供电企业", "加强反窃电工作，采取积极措施，定期或者不定期开展用电检查", .require⟩
theorem cases_2774958a63df_6 : Cases norm_2774958a63df_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　供电企业配备的用电检查人员应当报电力行政管理部门备案。 -/
def norm_2774958a63df_10 : Norm := ⟨"供电企业配备的用电检查人员", "报电力行政管理部门备案", .require⟩
theorem cases_2774958a63df_10 : Cases norm_2774958a63df_10 .aligned .opposed := obligation _ _

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
-/
/- 原文节选　第七条　县级以上人民政府应当采取措施开展古树名木大树保护的科学研究，推广应用科研成果。 -/
def norm_e79eae5b1b8a_7 : Norm := ⟨"县级以上人民政府", "采取措施开展古树名木大树保护的科学研究，推广应用科研成果", .require⟩
theorem cases_e79eae5b1b8a_7 : Cases norm_e79eae5b1b8a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级人民政府古树名木大树主管部门应当加强古树名木大树资源的日常监测，对单位或者个人发现的古树名木大树资源情况开展调查，并按照规定进行认定。 -/
def norm_e79eae5b1b8a_12 : Norm := ⟨"县级人民政府古树名木大树主管部门", "加强古树名木大树资源的日常监测，对单位或者个人发现的古树名木大树资源情况开展调查，并按照规定进行认定", .require⟩
theorem cases_e79eae5b1b8a_12 : Cases norm_e79eae5b1b8a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府古树名木大树主管部门应当设立古树名木大树专家库。 -/
def norm_e79eae5b1b8a_14 : Norm := ⟨"省人民政府古树名木大树主管部门", "设立古树名木大树专家库", .require⟩
theorem cases_e79eae5b1b8a_14 : Cases norm_e79eae5b1b8a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府古树名木大树主管部门应当建立古树名木大树图文档案和电子信息数据库，组织县级人民政府古树名木大树主管部门对公示后无异议的古树名木大树进行登记造册、编号、拍照、定位，相关数据录入数据库。 -/
def norm_e79eae5b1b8a_16 : Norm := ⟨"省人民政府古树名木大树主管部门", "建立古树名木大树图文档案和电子信息数据库，组织县级人民政府古树名木大树主管部门对公示后无异议的古树名木大树进行登记造册、编号、拍照、定位，相关数据录入数据库", .require⟩
theorem cases_e79eae5b1b8a_16 : Cases norm_e79eae5b1b8a_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府古树名木大树主管部门应当与养护责任主体签订养护协议，明确养护责任。 -/
def norm_e79eae5b1b8a_20 : Norm := ⟨"县级以上人民政府古树名木大树主管部门", "与养护责任主体签订养护协议，明确养护责任", .require⟩
theorem cases_e79eae5b1b8a_20 : Cases norm_e79eae5b1b8a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府古树名木大树主管部门应当对本辖区内的古树名木大树设置保护牌。 -/
def norm_e79eae5b1b8a_25 : Norm := ⟨"县级人民政府古树名木大树主管部门", "对本辖区内的古树名木大树设置保护牌", .require⟩
theorem cases_e79eae5b1b8a_25 : Cases norm_e79eae5b1b8a_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级人民政府古树名木大树主管部门应当对古树名木大树的生长环境、生长情况、保护情况进行日常监管，并将监管情况记录存档。 -/
def norm_e79eae5b1b8a_29 : Norm := ⟨"县级人民政府古树名木大树主管部门", "对古树名木大树的生长环境、生长情况、保护情况进行日常监管，并将监管情况记录存档", .require⟩
theorem cases_e79eae5b1b8a_29 : Cases norm_e79eae5b1b8a_29 .aligned .opposed := obligation _ _

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
-/
/- 原文节选　第五条　省和市州人民政府应当加强对司法鉴定管理工作的领导，将司法鉴定管理经费纳入预算并予以保障。 -/
def norm_7c4598d5db53_5 : Norm := ⟨"省和市州人民政府", "加强对司法鉴定管理工作的领导，将司法鉴定管理经费纳入预算并予以保障", .require⟩
theorem cases_7c4598d5db53_5 : Cases norm_7c4598d5db53_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　司法行政部门应当会同办案机关以及相关部门、司法鉴定行业协会建立健全司法鉴定工作衔接机制，加强司法鉴定管理与鉴定意见使用情况的沟通协调，规范和保障司法鉴定活动。 -/
def norm_7c4598d5db53_9 : Norm := ⟨"司法行政部门", "会同办案机关以及相关部门、司法鉴定行业协会建立健全司法鉴定工作衔接机制，加强司法鉴定管理与鉴定意见使用情况的沟通协调，规范和保障司法鉴定活动", .require⟩
theorem cases_7c4598d5db53_9 : Cases norm_7c4598d5db53_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　司法鉴定机构应当按照有关规定，对司法鉴定中所涉及的各类鉴定资料、形成的鉴定记录以及司法鉴定文书等，立卷归档。 -/
def norm_7c4598d5db53_38 : Norm := ⟨"司法鉴定机构", "按照有关规定，对司法鉴定中所涉及的各类鉴定资料、形成的鉴定记录以及司法鉴定文书等，立卷归档", .require⟩
theorem cases_7c4598d5db53_38 : Cases norm_7c4598d5db53_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　省人民政府司法行政部门应当建立司法鉴定机构资质评估、司法鉴定质量评估以及司法鉴定人、司法鉴定机构诚信评估制度并组织实施。 -/
def norm_7c4598d5db53_44 : Norm := ⟨"省人民政府司法行政部门", "建立司法鉴定机构资质评估、司法鉴定质量评估以及司法鉴定人、司法鉴定机构诚信评估制度并组织实施", .require⟩
theorem cases_7c4598d5db53_44 : Cases norm_7c4598d5db53_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　省人民政府司法行政部门应当完善司法鉴定信息化管理平台，对司法鉴定人、司法鉴定机构的登记事项和执业活动进行监督管理。 -/
def norm_7c4598d5db53_45 : Norm := ⟨"省人民政府司法行政部门", "完善司法鉴定信息化管理平台，对司法鉴定人、司法鉴定机构的登记事项和执业活动进行监督管理", .require⟩
theorem cases_7c4598d5db53_45 : Cases norm_7c4598d5db53_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　司法行政部门和办案机关应当完善情况通报制度。 -/
def norm_7c4598d5db53_46 : Norm := ⟨"司法行政部门和办案机关", "完善情况通报制度", .require⟩
theorem cases_7c4598d5db53_46 : Cases norm_7c4598d5db53_46 .aligned .opposed := obligation _ _

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
-/
/- 原文节选　第十八条　县级以上人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准。 -/
def norm_dd21c7ed0347_18 : Norm := ⟨"县级以上人民政府", "在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准", .require⟩
theorem cases_dd21c7ed0347_18 : Cases norm_dd21c7ed0347_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况。 -/
def norm_dd21c7ed0347_19 : Norm := ⟨"县级以上人民政府", "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况", .require⟩
theorem cases_dd21c7ed0347_19 : Cases norm_dd21c7ed0347_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　常务委员会应当对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度。 -/
def norm_dd21c7ed0347_23 : Norm := ⟨"常务委员会", "对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度", .require⟩
theorem cases_dd21c7ed0347_23 : Cases norm_dd21c7ed0347_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　常务委员会应当对政府债务进行监督，建立健全政府债务管理情况报告制度。 -/
def norm_dd21c7ed0347_24 : Norm := ⟨"常务委员会", "对政府债务进行监督，建立健全政府债务管理情况报告制度", .require⟩
theorem cases_dd21c7ed0347_24 : Cases norm_dd21c7ed0347_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　常务委员会应当对地方金融工作进行监督，建立健全地方金融工作情况报告制度。 -/
def norm_dd21c7ed0347_25 : Norm := ⟨"常务委员会", "对地方金融工作进行监督，建立健全地方金融工作情况报告制度", .require⟩
theorem cases_dd21c7ed0347_25 : Cases norm_dd21c7ed0347_25 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　调查委员会应当向产生它的常务委员会提出调查报告。 -/
def norm_dd21c7ed0347_50 : Norm := ⟨"调查委员会", "向产生它的常务委员会提出调查报告", .require⟩
theorem cases_dd21c7ed0347_50 : Cases norm_dd21c7ed0347_50 .aligned .opposed := obligation _ _

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
-/
/- 原文节选　第五条　县级以上人民代表大会常务委员会应当加强对规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，加强备案审查信息化建设，健全备案审查统筹协调、衔接联动等工作机制。 -/
def norm_934a29169caa_5 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强对规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，加强备案审查信息化建设，健全备案审查统筹协调、衔接联动等工作机制", .require⟩
theorem cases_934a29169caa_5 : Cases norm_934a29169caa_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　制定机关应当建立健全工作机制，依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作。 -/
def norm_934a29169caa_8 : Norm := ⟨"制定机关", "建立健全工作机制，依照法定权限和程序制定、发布规范性文件，明确负责规范性文件报送备案工作的机构和人员，加强规范性文件报送备案工作", .require⟩
theorem cases_934a29169caa_8 : Cases norm_934a29169caa_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　制定机关应当建立健全常态化清理工作机制，根据维护法制统一的原则和改革发展的需要，定期对制定的规范性文件开展清理，或者对有关规范性文件组织开展集中清理。 -/
def norm_934a29169caa_28 : Norm := ⟨"制定机关", "建立健全常态化清理工作机制，根据维护法制统一的原则和改革发展的需要，定期对制定的规范性文件开展清理，或者对有关规范性文件组织开展集中清理", .require⟩
theorem cases_934a29169caa_28 : Cases norm_934a29169caa_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　备案审查工作机构应当加强与专门委员会、常委会其他工作机构在备案审查工作中的沟通协调，适时向专门委员会、常委会其他工作机构了解开展备案审查工作的情况。 -/
def norm_934a29169caa_32 : Norm := ⟨"备案审查工作机构", "加强与专门委员会、常委会其他工作机构在备案审查工作中的沟通协调，适时向专门委员会、常委会其他工作机构了解开展备案审查工作的情况", .require⟩
theorem cases_934a29169caa_32 : Cases norm_934a29169caa_32 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民代表大会常务委员会应当加强备案审查队伍建设，探索完善备案审查制度机制和方式方法，不断提高备案审查能力和工作质量。 -/
def norm_934a29169caa_48 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强备案审查队伍建设，探索完善备案审查制度机制和方式方法，不断提高备案审查能力和工作质量", .require⟩
theorem cases_934a29169caa_48 : Cases norm_934a29169caa_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县级以上人民代表大会常务委员会应当加强备案审查工作信息化建设。 -/
def norm_934a29169caa_49 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强备案审查工作信息化建设", .require⟩
theorem cases_934a29169caa_49 : Cases norm_934a29169caa_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民代表大会常务委员会应当加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，推动有关方面提高规范性文件的制定水平和质量。 -/
def norm_934a29169caa_56 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强对本级人民政府、监察委员会、人民法院、人民检察院开展本系统规范性文件备案审查工作的监督，推动有关方面提高规范性文件的制定水平和质量", .require⟩
theorem cases_934a29169caa_56 : Cases norm_934a29169caa_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民代表大会常务委员会应当加强对规范性文件备案、审查纠错、数据库文件更新等工作的监督检查。 -/
def norm_934a29169caa_57 : Norm := ⟨"县级以上人民代表大会常务委员会", "加强对规范性文件备案、审查纠错、数据库文件更新等工作的监督检查", .require⟩
theorem cases_934a29169caa_57 : Cases norm_934a29169caa_57 .aligned .opposed := obligation _ _

/- 《贵州省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d613e1651
-/
/- 原文节选　第三条　县级以上人民政府应当加强和推进合同信用制度建设，督促合同当事人自觉遵守法律、法规和社会公德。 -/
def norm_a9fce0a19e17_3 : Norm := ⟨"县级以上人民政府", "加强和推进合同信用制度建设，督促合同当事人自觉遵守法律、法规和社会公德", .require⟩
theorem cases_a9fce0a19e17_3 : Cases norm_a9fce0a19e17_3 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市场监管部门应当积极推进经营者诚信建设，组织开展守合同重信用活动，建立健全企业信用信息归集披露制度。 -/
def norm_a9fce0a19e17_8 : Norm := ⟨"市场监管部门", "积极推进经营者诚信建设，组织开展守合同重信用活动，建立健全企业信用信息归集披露制度", .require⟩
theorem cases_a9fce0a19e17_8 : Cases norm_a9fce0a19e17_8 .aligned .opposed := obligation _ _

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
-/
/- 原文节选　第七条　县级以上人民政府应当加大对保护和改善声环境、防治噪声污染的财政投入，建立财政资金和社会资金相结合的多元化资金投入和保障机制。 -/
def norm_b581e6e7ef0b_7 : Norm := ⟨"县级以上人民政府", "加大对保护和改善声环境、防治噪声污染的财政投入，建立财政资金和社会资金相结合的多元化资金投入和保障机制", .require⟩
theorem cases_b581e6e7ef0b_7 : Cases norm_b581e6e7ef0b_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当建立噪声污染防治行政执法公示制度，通过全省统一的大数据平台和政务服务网，对噪声污染防治的行政执法权力清单、责任清单和执法主体、监督方式等实行公开，主动接受公众监督。 -/
def norm_b581e6e7ef0b_9 : Norm := ⟨"县级以上人民政府", "建立噪声污染防治行政执法公示制度，通过全省统一的大数据平台和政务服务网，对噪声污染防治的行政执法权力清单、责任清单和执法主体、监督方式等实行公开，主动接受公众监督", .require⟩
theorem cases_b581e6e7ef0b_9 : Cases norm_b581e6e7ef0b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府及有关部门应当加强噪声污染防治知识和相关法律、法规的宣传教育，增强公众声环境保护意识，拓展公众参与声环境保护途径，引导公众参与声环境保护工作。 -/
def norm_b581e6e7ef0b_10 : Norm := ⟨"各级人民政府及有关部门", "加强噪声污染防治知识和相关法律、法规的宣传教育，增强公众声环境保护意识，拓展公众参与声环境保护途径，引导公众参与声环境保护工作", .require⟩
theorem cases_b581e6e7ef0b_10 : Cases norm_b581e6e7ef0b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　村（居）民委员会应当协助所在地人民政府及有关主管部门做好声环境保护工作。 -/
def norm_b581e6e7ef0b_11 : Norm := ⟨"村（居）民委员会", "协助所在地人民政府及有关主管部门做好声环境保护工作", .require⟩
theorem cases_b581e6e7ef0b_11 : Cases norm_b581e6e7ef0b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生态环境主管部门应当会同有关部门合理设置噪声监测网络，在噪声敏感建筑物集中区域、交通要道、商业区、大型建筑工程设置噪声自动监测和显示设施，组织开展区域声环境质量监测，并定期向社会公布监测结果和声环境质量报告。 -/
def norm_b581e6e7ef0b_16 : Norm := ⟨"生态环境主管部门", "会同有关部门合理设置噪声监测网络，在噪声敏感建筑物集中区域、交通要道、商业区、大型建筑工程设置噪声自动监测和显示设施，组织开展区域声环境质量监测，并定期向社会公布监测结果和声环境质量报告", .require⟩
theorem cases_b581e6e7ef0b_16 : Cases norm_b581e6e7ef0b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　生态环境主管部门应当会同有关部门在噪声敏感建筑物集中区域及其附近的广场、公园等公共场所设置标志牌，标明区域噪声最高限值。 -/
def norm_b581e6e7ef0b_17 : Norm := ⟨"生态环境主管部门", "会同有关部门在噪声敏感建筑物集中区域及其附近的广场、公园等公共场所设置标志牌，标明区域噪声最高限值", .require⟩
theorem cases_b581e6e7ef0b_17 : Cases norm_b581e6e7ef0b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生态环境主管部门和负有监督管理职责的部门应当加强噪声污染的日常巡查，及时发现和制止噪声污染行为。 -/
def norm_b581e6e7ef0b_20 : Norm := ⟨"生态环境主管部门和负有监督管理职责的部门", "加强噪声污染的日常巡查，及时发现和制止噪声污染行为", .require⟩
theorem cases_b581e6e7ef0b_20 : Cases norm_b581e6e7ef0b_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　施工单位应当在施工现场的显著位置设置公告栏，向周围单位和居民公示可能产生噪声污染的相关信息及施工现场负责人及其联系方式、投诉渠道等。 -/
def norm_b581e6e7ef0b_37 : Norm := ⟨"施工单位", "在施工现场的显著位置设置公告栏，向周围单位和居民公示可能产生噪声污染的相关信息及施工现场负责人及其联系方式、投诉渠道等", .require⟩
theorem cases_b581e6e7ef0b_37 : Cases norm_b581e6e7ef0b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　施工单位应当使用低噪声的施工机械和其他辅助施工设备。 -/
def norm_b581e6e7ef0b_38 : Norm := ⟨"施工单位", "使用低噪声的施工机械和其他辅助施工设备", .require⟩
theorem cases_b581e6e7ef0b_38 : Cases norm_b581e6e7ef0b_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上人民政府应当按照环境保护规划的要求，引导产生噪声污染的工业企业实施转产或者搬迁。 -/
def norm_b581e6e7ef0b_42 : Norm := ⟨"县级以上人民政府", "按照环境保护规划的要求，引导产生噪声污染的工业企业实施转产或者搬迁", .require⟩
theorem cases_b581e6e7ef0b_42 : Cases norm_b581e6e7ef0b_42 .aligned .opposed := obligation _ _

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
-/
/- 原文节选　第五条　任何单位和个人应当提高环境保护意识，自觉履行环境保护义务，践行绿色低碳、节能俭约的生活方式，减少固体废物产生，对造成固体废物污染环境的行为进行举报。 -/
def norm_8be41f09ca4b_5 : Norm := ⟨"任何单位和个人", "提高环境保护意识，自觉履行环境保护义务，践行绿色低碳、节能俭约的生活方式，减少固体废物产生，对造成固体废物污染环境的行为进行举报", .require⟩
theorem cases_8be41f09ca4b_5 : Cases norm_8be41f09ca4b_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当将固体废物污染环境防治工作纳入生态环境保护目标责任考核。 -/
def norm_8be41f09ca4b_8 : Norm := ⟨"各级人民政府", "将固体废物污染环境防治工作纳入生态环境保护目标责任考核", .require⟩
theorem cases_8be41f09ca4b_8 : Cases norm_8be41f09ca4b_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及其有关部门应当制定政策，鼓励和支持固体废物资源化利用和无害化处置，提高固体废物利用率。 -/
def norm_8be41f09ca4b_14 : Norm := ⟨"县级以上人民政府及其有关部门", "制定政策，鼓励和支持固体废物资源化利用和无害化处置，提高固体废物利用率", .require⟩
theorem cases_8be41f09ca4b_14 : Cases norm_8be41f09ca4b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当鼓励、支持社会各类投资主体参与固体废物处理处置项目建设的投资和运营，促进固体废物的综合利用和无害化处置。 -/
def norm_8be41f09ca4b_16 : Norm := ⟨"县级以上人民政府", "鼓励、支持社会各类投资主体参与固体废物处理处置项目建设的投资和运营，促进固体废物的综合利用和无害化处置", .require⟩
theorem cases_8be41f09ca4b_16 : Cases norm_8be41f09ca4b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　工业企业应当加强固体废物资源化综合利用，并逐步消纳固体废物已有堆存量。 -/
def norm_8be41f09ca4b_19 : Norm := ⟨"工业企业", "加强固体废物资源化综合利用，并逐步消纳固体废物已有堆存量", .require⟩
theorem cases_8be41f09ca4b_19 : Cases norm_8be41f09ca4b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　实行排污许可重点管理的企业事业单位和其他生产经营者应当按照国家有关规定和监测规范安装使用监测设备，保证监测设备正常运行，保存原始监测记录。 -/
def norm_8be41f09ca4b_20 : Norm := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者", "按照国家有关规定和监测规范安装使用监测设备，保证监测设备正常运行，保存原始监测记录", .require⟩
theorem cases_8be41f09ca4b_20 : Cases norm_8be41f09ca4b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　矿山企业应当从源头加强废石、尾矿、煤矸石、矿渣等矿业固体废物的综合治理，减少产生量和贮存量，不断提高资源化利用比例。 -/
def norm_8be41f09ca4b_22 : Norm := ⟨"矿山企业", "从源头加强废石、尾矿、煤矸石、矿渣等矿业固体废物的综合治理，减少产生量和贮存量，不断提高资源化利用比例", .require⟩
theorem cases_8be41f09ca4b_22 : Cases norm_8be41f09ca4b_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当统筹建设生活垃圾分类、收集、贮存、运输、利用、处置等设施、场所。 -/
def norm_8be41f09ca4b_25 : Norm := ⟨"县级以上人民政府", "统筹建设生活垃圾分类、收集、贮存、运输、利用、处置等设施、场所", .require⟩
theorem cases_8be41f09ca4b_25 : Cases norm_8be41f09ca4b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　村（居）民委员会应当协助所在地乡镇人民政府（街道办事处）及有关主管部门，引导村（居）民做好生活垃圾分类投放和减量工作，并将其纳入村（居）民公约。 -/
def norm_8be41f09ca4b_26 : Norm := ⟨"村（居）民委员会", "协助所在地乡镇人民政府（街道办事处）及有关主管部门，引导村（居）民做好生活垃圾分类投放和减量工作，并将其纳入村（居）民公约", .require⟩
theorem cases_8be41f09ca4b_26 : Cases norm_8be41f09ca4b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　设区的市级以上人民政府环境卫生主管部门应当制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，发布生活垃圾分类指导目录，加强监督管理。 -/
def norm_8be41f09ca4b_28 : Norm := ⟨"设区的市级以上人民政府环境卫生主管部门", "制定生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，发布生活垃圾分类指导目录，加强监督管理", .require⟩
theorem cases_8be41f09ca4b_28 : Cases norm_8be41f09ca4b_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当规划建设建筑垃圾消纳场所，鼓励采取建筑垃圾利用技术措施，促进减量化、资源化利用和无害化处置。 -/
def norm_8be41f09ca4b_33 : Norm := ⟨"县级以上人民政府", "规划建设建筑垃圾消纳场所，鼓励采取建筑垃圾利用技术措施，促进减量化、资源化利用和无害化处置", .require⟩
theorem cases_8be41f09ca4b_33 : Cases norm_8be41f09ca4b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县级以上人民政府应当组织建设专用分类回收暂存场所，对农药、化肥等农业投入品包装物进行回收、无害化处置。 -/
def norm_8be41f09ca4b_38 : Norm := ⟨"县级以上人民政府", "组织建设专用分类回收暂存场所，对农药、化肥等农业投入品包装物进行回收、无害化处置", .require⟩
theorem cases_8be41f09ca4b_38 : Cases norm_8be41f09ca4b_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府及其有关部门应当采取措施支持农作物秸秆还田或者综合利用。 -/
def norm_8be41f09ca4b_40 : Norm := ⟨"县级以上人民政府及其有关部门", "采取措施支持农作物秸秆还田或者综合利用", .require⟩
theorem cases_8be41f09ca4b_40 : Cases norm_8be41f09ca4b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府应当对废旧机动车回收拆解企业进行统筹规划，合理布局，建立完善与经济发展水平和废旧机动车处置规模相适应的废旧机动车回收、拆解网点。 -/
def norm_8be41f09ca4b_46 : Norm := ⟨"县级以上人民政府", "对废旧机动车回收拆解企业进行统筹规划，合理布局，建立完善与经济发展水平和废旧机动车处置规模相适应的废旧机动车回收、拆解网点", .require⟩
theorem cases_8be41f09ca4b_46 : Cases norm_8be41f09ca4b_46 .aligned .opposed := obligation _ _

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
-/
/- 原文节选　第五条　县级以上人民政府应当加强对国有林场工作的领导，将国有林场的建设、保护和管理纳入国民经济和社会发展规划，所需经费纳入同级财政预算。 -/
def norm_d2f6205bd09d_5 : Norm := ⟨"县级以上人民政府", "加强对国有林场工作的领导，将国有林场的建设、保护和管理纳入国民经济和社会发展规划，所需经费纳入同级财政预算", .require⟩
theorem cases_d2f6205bd09d_5 : Cases norm_d2f6205bd09d_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　批准设立国有林场的人民政府应当设立标志标明国有林场场界，并予以公告。 -/
def norm_d2f6205bd09d_12 : Norm := ⟨"批准设立国有林场的人民政府", "设立标志标明国有林场场界，并予以公告", .require⟩
theorem cases_d2f6205bd09d_12 : Cases norm_d2f6205bd09d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　国有林场管理机构应当按照批准的国有林场发展规划，培育、保护森林资源以及管理其他国有资产。 -/
def norm_d2f6205bd09d_13 : Norm := ⟨"国有林场管理机构", "按照批准的国有林场发展规划，培育、保护森林资源以及管理其他国有资产", .require⟩
theorem cases_d2f6205bd09d_13 : Cases norm_d2f6205bd09d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　国有林场管理机构应当开展林业科学研究、先进实用新技术推广、种质资源收集和保存、林木良种选育、树种结构调整、珍贵树种和大径级林木培育、国家储备林基地建设、生态文化宣传教育等活动，通过科学造林、育林等措施，提升森林质量，增强森林生态服务功能。 -/
def norm_d2f6205bd09d_15 : Norm := ⟨"国有林场管理机构", "开展林业科学研究、先进实用新技术推广、种质资源收集和保存、林木良种选育、树种结构调整、珍贵树种和大径级林木培育、国家储备林基地建设、生态文化宣传教育等活动，通过科学造林、育林等措施，提升森林质量，增强森林生态服务功能", .require⟩
theorem cases_d2f6205bd09d_15 : Cases norm_d2f6205bd09d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府不动产登记机构应当对本行政区域内国有林场的森林、林木、林地权属进行确权登记，核发权属证书。 -/
def norm_d2f6205bd09d_16 : Norm := ⟨"县级以上人民政府不动产登记机构", "对本行政区域内国有林场的森林、林木、林地权属进行确权登记，核发权属证书", .require⟩
theorem cases_d2f6205bd09d_16 : Cases norm_d2f6205bd09d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　省人民政府应当建立国有林场林地面积、森林面积、森林蓄积三个保有量为基础指标，森林生态系统服务功能价值为核心指标的国有林场管理考核和问责制度。 -/
def norm_d2f6205bd09d_25 : Norm := ⟨"省人民政府", "建立国有林场林地面积、森林面积、森林蓄积三个保有量为基础指标，森林生态系统服务功能价值为核心指标的国有林场管理考核和问责制度", .require⟩
theorem cases_d2f6205bd09d_25 : Cases norm_d2f6205bd09d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府林业主管部门应当会同有关部门对国有林场发展规划执行情况、森林资源保护、国有资产经营管理等工作进行监督检查，并定期向本级人民政府报告。 -/
def norm_d2f6205bd09d_26 : Norm := ⟨"县级以上人民政府林业主管部门", "会同有关部门对国有林场发展规划执行情况、森林资源保护、国有资产经营管理等工作进行监督检查，并定期向本级人民政府报告", .require⟩
theorem cases_d2f6205bd09d_26 : Cases norm_d2f6205bd09d_26 .aligned .opposed := obligation _ _

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
-/
/- 原文节选　第五条　土地整治从业单位应当具备国家规定的相应资质，并向省人民政府国土资源行政主管部门申请备案登记，纳入管理。 -/
def norm_02ae5f3ccc9d_5 : Norm := ⟨"土地整治从业单位", "具备国家规定的相应资质，并向省人民政府国土资源行政主管部门申请备案登记，纳入管理", .require⟩
theorem cases_02ae5f3ccc9d_5 : Cases norm_02ae5f3ccc9d_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府国土资源行政主管部门应当依据国民经济和社会发展规划、土地利用总体规划、城乡规划，组织编制本行政区域的土地整治专项规划,经同级人民政府同意后,报上一级人民政府国土资源行政主管部门批准。 -/
def norm_02ae5f3ccc9d_8 : Norm := ⟨"县级以上人民政府国土资源行政主管部门", "依据国民经济和社会发展规划、土地利用总体规划、城乡规划，组织编制本行政区域的土地整治专项规划,经同级人民政府同意后,报上一级人民政府国土资源行政主管部门批准", .require⟩
theorem cases_02ae5f3ccc9d_8 : Cases norm_02ae5f3ccc9d_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府国土资源行政主管部门应当根据土地整治专项规划和上级下达的补充耕地年度计划，编制本行政区域的土地整治年度计划。 -/
def norm_02ae5f3ccc9d_9 : Norm := ⟨"县级以上人民政府国土资源行政主管部门", "根据土地整治专项规划和上级下达的补充耕地年度计划，编制本行政区域的土地整治年度计划", .require⟩
theorem cases_02ae5f3ccc9d_9 : Cases norm_02ae5f3ccc9d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级人民政府应当依法建立补充耕地储备制度，确保建设用地项目补充耕地与土地整治项目相挂钩，实现先补后占。 -/
def norm_02ae5f3ccc9d_25 : Norm := ⟨"县级人民政府", "依法建立补充耕地储备制度，确保建设用地项目补充耕地与土地整治项目相挂钩，实现先补后占", .require⟩
theorem cases_02ae5f3ccc9d_25 : Cases norm_02ae5f3ccc9d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府国土资源行政主管部门应当建立本级新增耕地指标库，新增耕地指标纳入县级以上新增耕地指标库管理。 -/
def norm_02ae5f3ccc9d_27 : Norm := ⟨"县级以上人民政府国土资源行政主管部门", "建立本级新增耕地指标库，新增耕地指标纳入县级以上新增耕地指标库管理", .require⟩
theorem cases_02ae5f3ccc9d_27 : Cases norm_02ae5f3ccc9d_27 .aligned .opposed := obligation _ _

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
-/
/- 原文节选　第三条　各级人民政府应当加强对土地管理工作的领导，严格按照十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持绿色发展理念，加强生态保护和修复，落实最严格的耕地保护制度、最严格的节约集约用地制度，严守耕地保护红线，制止非法占用土地和破坏土地资源的行为。 -/
def norm_8fb18be3bb51_3 : Norm := ⟨"各级人民政府", "加强对土地管理工作的领导，严格按照十分珍惜、合理利用土地和切实保护耕地的基本国策，坚持绿色发展理念，加强生态保护和修复，落实最严格的耕地保护制度、最严格的节约集约用地制度，严守耕地保护红线，制止非法占用土地和破坏土地资源的行为", .require⟩
theorem cases_8fb18be3bb51_3 : Cases norm_8fb18be3bb51_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府及其有关部门应当加强对土地管理有关法律、法规的宣传教育，通过广播、电视、报刊、互联网等媒体开展土地管理方面的公益宣传，增强全社会珍惜土地、节约用地、保护耕地、依法用地的意识。 -/
def norm_8fb18be3bb51_5 : Norm := ⟨"县级以上人民政府及其有关部门", "加强对土地管理有关法律、法规的宣传教育，通过广播、电视、报刊、互联网等媒体开展土地管理方面的公益宣传，增强全社会珍惜土地、节约用地、保护耕地、依法用地的意识", .require⟩
theorem cases_8fb18be3bb51_5 : Cases norm_8fb18be3bb51_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当整合土地管理数据资源，建立相关数据库，落实经费保障。 -/
def norm_8fb18be3bb51_6 : Norm := ⟨"县级以上人民政府", "整合土地管理数据资源，建立相关数据库，落实经费保障", .require⟩
theorem cases_8fb18be3bb51_6 : Cases norm_8fb18be3bb51_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当坚持总量控制、节约集约、分类保障、统筹调剂的原则，加强土地利用计划管理，优先使用存量建设用地，科学合理安排新增建设用地，重点保障国家和省重大能源、交通、水利等基础设施以及重大产业、民生项目用地，并对集体经营性建设用地和农村宅基地作出合理安排。 -/
def norm_8fb18be3bb51_13 : Norm := ⟨"各级人民政府", "坚持总量控制、节约集约、分类保障、统筹调剂的原则，加强土地利用计划管理，优先使用存量建设用地，科学合理安排新增建设用地，重点保障国家和省重大能源、交通、水利等基础设施以及重大产业、民生项目用地，并对集体经营性建设用地和农村宅基地作出合理安排", .require⟩
theorem cases_8fb18be3bb51_13 : Cases norm_8fb18be3bb51_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市州人民政府应当制定年度补充耕地计划，重点保障本行政区域内国家和省重大能源、交通、水利等基础设施以及重大产业、民生项目用地，落实耕地占补平衡。 -/
def norm_8fb18be3bb51_18 : Norm := ⟨"市州人民政府", "制定年度补充耕地计划，重点保障本行政区域内国家和省重大能源、交通、水利等基础设施以及重大产业、民生项目用地，落实耕地占补平衡", .require⟩
theorem cases_8fb18be3bb51_18 : Cases norm_8fb18be3bb51_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级人民政府应当采取措施引导农村集体经济组织及其成员、村民委员会，通过全程托管、联耕联种、代耕代种等模式，恢复对闲置、荒芜耕地的耕种。 -/
def norm_8fb18be3bb51_20 : Norm := ⟨"县级人民政府", "采取措施引导农村集体经济组织及其成员、村民委员会，通过全程托管、联耕联种、代耕代种等模式，恢复对闲置、荒芜耕地的耕种", .require⟩
theorem cases_8fb18be3bb51_20 : Cases norm_8fb18be3bb51_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府农业农村主管部门应当根据高标准农田建设、耕地质量保护提升专项规划和年度计划，确定高标准农田建设、耕地质量保护提升项目并组织实施。 -/
def norm_8fb18be3bb51_22 : Norm := ⟨"县级以上人民政府农业农村主管部门", "根据高标准农田建设、耕地质量保护提升专项规划和年度计划，确定高标准农田建设、耕地质量保护提升项目并组织实施", .require⟩
theorem cases_8fb18be3bb51_22 : Cases norm_8fb18be3bb51_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当依据社会稳定风险评估结果，结合土地现状调查情况，组织自然资源、财政、农业农村、人力资源和社会保障等有关部门拟定征地补偿安置方案。 -/
def norm_8fb18be3bb51_29 : Norm := ⟨"县级以上人民政府", "依据社会稳定风险评估结果，结合土地现状调查情况，组织自然资源、财政、农业农村、人力资源和社会保障等有关部门拟定征地补偿安置方案", .require⟩
theorem cases_8fb18be3bb51_29 : Cases norm_8fb18be3bb51_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当自征收土地公告之日起三个月内，足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用，并落实被征地农民社会保障费用。 -/
def norm_8fb18be3bb51_35 : Norm := ⟨"县级以上人民政府", "自征收土地公告之日起三个月内，足额支付土地补偿费、安置补助费以及农村村民住宅、其他地上附着物和青苗等的补偿费用，并落实被征地农民社会保障费用", .require⟩
theorem cases_8fb18be3bb51_35 : Cases norm_8fb18be3bb51_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级人民政府应当依法保障乡村产业发展、乡镇村公共设施、公益事业建设用地需求。 -/
def norm_8fb18be3bb51_42 : Norm := ⟨"县级人民政府", "依法保障乡村产业发展、乡镇村公共设施、公益事业建设用地需求", .require⟩
theorem cases_8fb18be3bb51_42 : Cases norm_8fb18be3bb51_42 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府应当组织自然资源、农业农村、住房城乡建设等部门和乡镇人民政府、街道办事处建立统一的宅基地管理数据库，及时归集和更新国土空间规划、宅基地审批、住宅确权登记等相关数据。 -/
def norm_8fb18be3bb51_50 : Norm := ⟨"县级以上人民政府", "组织自然资源、农业农村、住房城乡建设等部门和乡镇人民政府、街道办事处建立统一的宅基地管理数据库，及时归集和更新国土空间规划、宅基地审批、住宅确权登记等相关数据", .require⟩
theorem cases_8fb18be3bb51_50 : Cases norm_8fb18be3bb51_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府自然资源主管部门应当运用卫星遥感、无人机航摄等手段加强土地用途的监测，会同公安、民政、生态环境、住房城乡建设、交通运输、水利、农业农村、林业、城市管理等部门，建立土地监督检查、国土空间规划实施监管协作机制，通过信息共享、情况通报、联合执法等形式开展协作。 -/
def norm_8fb18be3bb51_57 : Norm := ⟨"县级以上人民政府自然资源主管部门", "运用卫星遥感、无人机航摄等手段加强土地用途的监测，会同公安、民政、生态环境、住房城乡建设、交通运输、水利、农业农村、林业、城市管理等部门，建立土地监督检查、国土空间规划实施监管协作机制，通过信息共享、情况通报、联合执法等形式开展协作", .require⟩
theorem cases_8fb18be3bb51_57 : Cases norm_8fb18be3bb51_57 .aligned .opposed := obligation _ _

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
-/
/- 原文节选　第四条　县级以上人民政府应当将地方志工作纳入本级国民经济和社会发展规划，配备工作人员，保障工作条件，将工作所需经费列入本级财政预算。 -/
def norm_351b49f9a7e9_4 : Norm := ⟨"县级以上人民政府", "将地方志工作纳入本级国民经济和社会发展规划，配备工作人员，保障工作条件，将工作所需经费列入本级财政预算", .require⟩
theorem cases_351b49f9a7e9_4 : Cases norm_351b49f9a7e9_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上负责地方志工作的机构应当建立资料征集机制，推动地方志资料年报责任落实。 -/
def norm_351b49f9a7e9_13 : Norm := ⟨"县级以上负责地方志工作的机构", "建立资料征集机制，推动地方志资料年报责任落实", .require⟩
theorem cases_351b49f9a7e9_13 : Cases norm_351b49f9a7e9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当将地方志的开发利用纳入现代公共文化服务体系，为公众提供丰富的精神文化产品。 -/
def norm_351b49f9a7e9_18 : Norm := ⟨"县级以上人民政府", "将地方志的开发利用纳入现代公共文化服务体系，为公众提供丰富的精神文化产品", .require⟩
theorem cases_351b49f9a7e9_18 : Cases norm_351b49f9a7e9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上负责地方志工作的机构应当支持方志馆丰富馆藏内容，完善服务功能，定期汇总、公开方志馆目录，并通过政府网站、电视广播、报刊以及新媒体等向社会推广。 -/
def norm_351b49f9a7e9_20 : Norm := ⟨"县级以上负责地方志工作的机构", "支持方志馆丰富馆藏内容，完善服务功能，定期汇总、公开方志馆目录，并通过政府网站、电视广播、报刊以及新媒体等向社会推广", .require⟩
theorem cases_351b49f9a7e9_20 : Cases norm_351b49f9a7e9_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当将地方志工作信息化建设纳入本级人民政府信息化建设规划，将地方志工作与大数据、云计算、人工智能等现代信息技术进行深度融合，丰富地方志数字文化产品供给，推动地方志资源开发利用。 -/
def norm_351b49f9a7e9_21 : Norm := ⟨"县级以上人民政府", "将地方志工作信息化建设纳入本级人民政府信息化建设规划，将地方志工作与大数据、云计算、人工智能等现代信息技术进行深度融合，丰富地方志数字文化产品供给，推动地方志资源开发利用", .require⟩
theorem cases_351b49f9a7e9_21 : Cases norm_351b49f9a7e9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上负责地方志工作的机构应当通过书籍、视频、音频、动漫、刊物、展览等形式，运用现代信息传播技术，进行地情宣传和地方志文化传播，在世界读书日、图书博览会、书香贵州阅读季等活动期间，组织读志活动，增强全社会读志用志意识。 -/
def norm_351b49f9a7e9_22 : Norm := ⟨"县级以上负责地方志工作的机构", "通过书籍、视频、音频、动漫、刊物、展览等形式，运用现代信息传播技术，进行地情宣传和地方志文化传播，在世界读书日、图书博览会、书香贵州阅读季等活动期间，组织读志活动，增强全社会读志用志意识", .require⟩
theorem cases_351b49f9a7e9_22 : Cases norm_351b49f9a7e9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府及负责地方志工作的机构应当强化人才引进、培养力度，建立地方志人才引进、兼职人员聘用、志愿服务、培训、激励等制度，建设专兼职相结合的地方志人才队伍。 -/
def norm_351b49f9a7e9_24 : Norm := ⟨"县级以上人民政府及负责地方志工作的机构", "强化人才引进、培养力度，建立地方志人才引进、兼职人员聘用、志愿服务、培训、激励等制度，建设专兼职相结合的地方志人才队伍", .require⟩
theorem cases_351b49f9a7e9_24 : Cases norm_351b49f9a7e9_24 .aligned .opposed := obligation _ _

end LocalLaw.Duty
