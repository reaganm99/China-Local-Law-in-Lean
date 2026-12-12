import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
-/
/- 原文节选　第十二条　任何单位和个人不得擅自改变养老服务设施用途或者拆除、侵占、破坏养老服务设施。 -/
def norm_9f28d338bd12_12 : Norm := ⟨"任何单位和个人", "擅自改变养老服务设施用途或者拆除、侵占、破坏养老服务设施", .forbid⟩
theorem cases_9f28d338bd12_12 : Cases norm_9f28d338bd12_12 .opposed .aligned := prohibition _ _

/- 原文节选　第十七条　居家社区养老服务组织应当配备与服务项目相适应的设施设备、场所和工作人员。 -/
def norm_9f28d338bd12_17 : Norm := ⟨"居家社区养老服务组织", "配备与服务项目相适应的设施设备、场所和工作人员", .require⟩
theorem cases_9f28d338bd12_17 : Cases norm_9f28d338bd12_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　旗区人民政府应当推进以区域性养老机构为中心，以互助养老服务设施为网点的农村牧区养老服务体系建设，满足老年人养老服务需求。 -/
def norm_9f28d338bd12_21 : Norm := ⟨"旗区人民政府", "推进以区域性养老机构为中心，以互助养老服务设施为网点的农村牧区养老服务体系建设，满足老年人养老服务需求", .require⟩
theorem cases_9f28d338bd12_21 : Cases norm_9f28d338bd12_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　设立养老机构应当符合国家有关规定和养老机构相关规范，依法办理登记手续，并向所在地民政部门备案。 -/
def norm_9f28d338bd12_25 : Norm := ⟨"设立养老机构", "符合国家有关规定和养老机构相关规范，依法办理登记手续，并向所在地民政部门备案", .require⟩
theorem cases_9f28d338bd12_25 : Cases norm_9f28d338bd12_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　养老机构应当建立老年人入住评估制度，根据老年人的生活自理能力实施分级分类服务。 -/
def norm_9f28d338bd12_27 : Norm := ⟨"养老机构", "建立老年人入住评估制度，根据老年人的生活自理能力实施分级分类服务", .require⟩
theorem cases_9f28d338bd12_27 : Cases norm_9f28d338bd12_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　养老机构应当参照国家统一的养老机构服务合同示范文本，与收住老年人或者其代理人签订服务合同，明确权利、义务，保障双方的合法权益。 -/
def norm_9f28d338bd12_28 : Norm := ⟨"养老机构", "参照国家统一的养老机构服务合同示范文本，与收住老年人或者其代理人签订服务合同，明确权利、义务，保障双方的合法权益", .require⟩
theorem cases_9f28d338bd12_28 : Cases norm_9f28d338bd12_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　养老机构应当根据机构性质、结合本地区经济社会发展和服务质量水平，合理确定收费标准。 -/
def norm_9f28d338bd12_29 : Norm := ⟨"养老机构", "根据机构性质、结合本地区经济社会发展和服务质量水平，合理确定收费标准", .require⟩
theorem cases_9f28d338bd12_29 : Cases norm_9f28d338bd12_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老机构应当配备与服务、运营相适应的从业人员。 -/
def norm_9f28d338bd12_30 : Norm := ⟨"养老机构", "配备与服务、运营相适应的从业人员", .require⟩
theorem cases_9f28d338bd12_30 : Cases norm_9f28d338bd12_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　养老机构应当建立健全安全、消防、卫生、食品药品、设施设备等安全管理制度，承担安全生产主体责任，配备安全管理人员，定期开展安全检查，及时消除安全隐患。 -/
def norm_9f28d338bd12_31 : Norm := ⟨"养老机构", "建立健全安全、消防、卫生、食品药品、设施设备等安全管理制度，承担安全生产主体责任，配备安全管理人员，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_9f28d338bd12_31 : Cases norm_9f28d338bd12_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　医疗保障部门应当完善医养结合机构、老年人就医的基本医疗保险政策，优化报销程序和结算方式。 -/
def norm_9f28d338bd12_38 : Norm := ⟨"医疗保障部门", "完善医养结合机构、老年人就医的基本医疗保险政策，优化报销程序和结算方式", .require⟩
theorem cases_9f28d338bd12_38 : Cases norm_9f28d338bd12_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当逐步建立长期护理保险制度，开展长期护理保障工作，为需要长期护理的失智、失能和部分失能老年人提供基本护理保障。 -/
def norm_9f28d338bd12_47 : Norm := ⟨"市人民政府", "逐步建立长期护理保险制度，开展长期护理保障工作，为需要长期护理的失智、失能和部分失能老年人提供基本护理保障", .require⟩
theorem cases_9f28d338bd12_47 : Cases norm_9f28d338bd12_47 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
-/
/- 原文节选　第八条　政务服务部门应当遵循减环节、减材料、减时限、减费用的原则编制政务服务事项标准化工作流程和办事指南。 -/
def norm_6e673c210492_8 : Norm := ⟨"政务服务部门", "遵循减环节、减材料、减时限、减费用的原则编制政务服务事项标准化工作流程和办事指南", .require⟩
theorem cases_6e673c210492_8 : Cases norm_6e673c210492_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　政务服务部门应当选派熟悉业务、经验丰富的人员担任首席代表，负责督办本部门政务服务事项，组织、协调涉及本部门政务服务事项的联合办理，代表本部门管理派驻人员等工作。 -/
def norm_6e673c210492_13 : Norm := ⟨"政务服务部门", "选派熟悉业务、经验丰富的人员担任首席代表，负责督办本部门政务服务事项，组织、协调涉及本部门政务服务事项的联合办理，代表本部门管理派驻人员等工作", .require⟩
theorem cases_6e673c210492_13 : Cases norm_6e673c210492_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　政务服务部门应当依托自治区统一移动政务服务平台，推进公安、人力资源和社会保障、教育、卫生健康、民政、住房和城乡建设以及水、电、气、暖等覆盖范围广、应用频率高的政务服务事项向移动端延伸，实现更多政务服务事项“掌上办”。 -/
def norm_6e673c210492_15 : Norm := ⟨"政务服务部门", "依托自治区统一移动政务服务平台，推进公安、人力资源和社会保障、教育、卫生健康、民政、住房和城乡建设以及水、电、气、暖等覆盖范围广、应用频率高的政务服务事项向移动端延伸，实现更多政务服务事项“掌上办”", .require⟩
theorem cases_6e673c210492_15 : Cases norm_6e673c210492_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　政务服务部门应当优化办理流程、精简办事材料、缩短办理时限、降低办事成本，推进政务服务便利化。 -/
def norm_6e673c210492_18 : Norm := ⟨"政务服务部门", "优化办理流程、精简办事材料、缩短办理时限、降低办事成本，推进政务服务便利化", .require⟩
theorem cases_6e673c210492_18 : Cases norm_6e673c210492_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　政务服务管理部门应当将政务服务部门分设的办事窗口整合为综合窗口，完善前台综合受理、后台分类审批、综合窗口出件工作模式，实行一窗受理、集成服务，实现“一窗通办”。 -/
def norm_6e673c210492_20 : Norm := ⟨"政务服务管理部门", "将政务服务部门分设的办事窗口整合为综合窗口，完善前台综合受理、后台分类审批、综合窗口出件工作模式，实行一窗受理、集成服务，实现“一窗通办”", .require⟩
theorem cases_6e673c210492_20 : Cases norm_6e673c210492_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　政务服务管理部门应当在政务服务大厅设置政务服务事项“一件事”办理窗口，实行一次告知、一表申请、一窗受理和当场办结、一次办结、限时办结。 -/
def norm_6e673c210492_22 : Norm := ⟨"政务服务管理部门", "在政务服务大厅设置政务服务事项“一件事”办理窗口，实行一次告知、一表申请、一窗受理和当场办结、一次办结、限时办结", .require⟩
theorem cases_6e673c210492_22 : Cases norm_6e673c210492_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　政务服务部门应当将劳动就业、社会救助、宅基地审批、社会福利、城乡居民医疗、涉农补贴等与群众生产生活密切相关的政务服务事项就近集中到苏木乡镇、街道党群服务中心办理，具备条件的可由嘎查村、社区便民服务点办理。 -/
def norm_6e673c210492_26 : Norm := ⟨"政务服务部门", "将劳动就业、社会救助、宅基地审批、社会福利、城乡居民医疗、涉农补贴等与群众生产生活密切相关的政务服务事项就近集中到苏木乡镇、街道党群服务中心办理，具备条件的可由嘎查村、社区便民服务点办理", .require⟩
theorem cases_6e673c210492_26 : Cases norm_6e673c210492_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市人民政府应当按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，推行并联审批、多图联审、联合竣工验收等方式，改进审批环节，简化审批手续，提高审批效能。 -/
def norm_6e673c210492_34 : Norm := ⟨"市人民政府", "按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，推行并联审批、多图联审、联合竣工验收等方式，改进审批环节，简化审批手续，提高审批效能", .require⟩
theorem cases_6e673c210492_34 : Cases norm_6e673c210492_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　政务服务管理部门应当聘请人大代表、政协委员、企业和群众代表等担任社会监督员，定期听取对政务服务工作的意见建议。 -/
def norm_6e673c210492_42 : Norm := ⟨"政务服务管理部门", "聘请人大代表、政协委员、企业和群众代表等担任社会监督员，定期听取对政务服务工作的意见建议", .require⟩
theorem cases_6e673c210492_42 : Cases norm_6e673c210492_42 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性。 -/
def norm_9a8ce6c14dde_6 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强立法的系统性、整体性、协同性、时效性", .require⟩
theorem cases_9a8ce6c14dde_6 : Cases norm_9a8ce6c14dde_6 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　常务委员会应当健全地方性法规清理工作长效机制。 -/
def norm_9a8ce6c14dde_64 : Norm := ⟨"常务委员会", "健全地方性法规清理工作长效机制", .require⟩
theorem cases_9a8ce6c14dde_64 : Cases norm_9a8ce6c14dde_64 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009522040333
-/
/- 原文节选　第二十二条　旗区人民政府城市管理综合执法部门应当会同住房和城乡建设、自然资源、市场监督管理、公安机关交通管理等部门制定停车管理服务规范，建立协同管理和执法联动机制，组织开展停车场联合检查和规范治理活动，及时依法查处违法行为。 -/
def norm_445459cded0a_22 : Norm := ⟨"旗区人民政府城市管理综合执法部门", "会同住房和城乡建设、自然资源、市场监督管理、公安机关交通管理等部门制定停车管理服务规范，建立协同管理和执法联动机制，组织开展停车场联合检查和规范治理活动，及时依法查处违法行为", .require⟩
theorem cases_445459cded0a_22 : Cases norm_445459cded0a_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　任何单位和个人不得将废弃的机动车或者长期无人维护、使用的机动车停放在公共停车场或者道路临时停车泊位。 -/
def norm_445459cded0a_30 : Norm := ⟨"任何单位和个人", "将废弃的机动车或者长期无人维护、使用的机动车停放在公共停车场或者道路临时停车泊位", .forbid⟩
theorem cases_445459cded0a_30 : Cases norm_445459cded0a_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　旗区人民政府城市管理综合执法部门应当加强对个人电动自行车、互联网租赁自行车等非机动车的停放管理，会同有关部门建立与城市空间承载力、停放设施资源、公众出行需求等相适应的互联网租赁自行车投放机制和经营监督管理机制，有效管理互联网租赁自行车经营活动。 -/
def norm_445459cded0a_32 : Norm := ⟨"旗区人民政府城市管理综合执法部门", "加强对个人电动自行车、互联网租赁自行车等非机动车的停放管理，会同有关部门建立与城市空间承载力、停放设施资源、公众出行需求等相适应的互联网租赁自行车投放机制和经营监督管理机制，有效管理互联网租赁自行车经营活动", .require⟩
theorem cases_445459cded0a_32 : Cases norm_445459cded0a_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　沿街单位应当加强自我管理，规范、有序停放本单位的非机动车。 -/
def norm_445459cded0a_33 : Norm := ⟨"沿街单位", "加强自我管理，规范、有序停放本单位的非机动车", .require⟩
theorem cases_445459cded0a_33 : Cases norm_445459cded0a_33 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018923c6d9c927df
-/
/- 原文节选　第二十九条　旗区人民政府应当按照养犬管理实际需要，通过建设、购买服务或者其他方式设立犬只收容场所，用于流浪犬只、强制收容犬只和养犬人自愿送交犬只的收容。 -/
def norm_aa6199ec458d_29 : Norm := ⟨"旗区人民政府", "按照养犬管理实际需要，通过建设、购买服务或者其他方式设立犬只收容场所，用于流浪犬只、强制收容犬只和养犬人自愿送交犬只的收容", .require⟩
theorem cases_aa6199ec458d_29 : Cases norm_aa6199ec458d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　苏木乡镇人民政府应当配备必要捕捉工具，采取有效措施，组织综合行政执法机构、公安派出所、嘎查村民委员会，及时捕捉发现的流浪犬只并送交收容场所，保障农牧民人身财产安全。 -/
def norm_aa6199ec458d_32 : Norm := ⟨"苏木乡镇人民政府", "配备必要捕捉工具，采取有效措施，组织综合行政执法机构、公安派出所、嘎查村民委员会，及时捕捉发现的流浪犬只并送交收容场所，保障农牧民人身财产安全", .require⟩
theorem cases_aa6199ec458d_32 : Cases norm_aa6199ec458d_32 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
-/
/- 原文节选　第五条　市人民政府应当加大对农村牧区人居环境治理的财政投入，将奖励补助资金列入财政预算。 -/
def norm_1a31f5ffe9b1_5 : Norm := ⟨"市人民政府", "加大对农村牧区人居环境治理的财政投入，将奖励补助资金列入财政预算", .require⟩
theorem cases_1a31f5ffe9b1_5 : Cases norm_1a31f5ffe9b1_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当对在农村牧区人居环境治理工作中做出显著成绩的组织和个人给予表彰和奖励。 -/
def norm_1a31f5ffe9b1_8 : Norm := ⟨"各级人民政府", "对在农村牧区人居环境治理工作中做出显著成绩的组织和个人给予表彰和奖励", .require⟩
theorem cases_1a31f5ffe9b1_8 : Cases norm_1a31f5ffe9b1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　旗区人民政府应当鼓励、支持农村牧区使用天然气、太阳能等清洁能源，提高农村牧区清洁能源普及率。 -/
def norm_1a31f5ffe9b1_13 : Norm := ⟨"旗区人民政府", "鼓励、支持农村牧区使用天然气、太阳能等清洁能源，提高农村牧区清洁能源普及率", .require⟩
theorem cases_1a31f5ffe9b1_13 : Cases norm_1a31f5ffe9b1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　旗区以上人民政府相关部门应当按照职责分工，对农村牧区人居环境治理基础设施运行、管护进行技术指导和监督检查。 -/
def norm_1a31f5ffe9b1_15 : Norm := ⟨"旗区以上人民政府相关部门", "按照职责分工，对农村牧区人居环境治理基础设施运行、管护进行技术指导和监督检查", .require⟩
theorem cases_1a31f5ffe9b1_15 : Cases norm_1a31f5ffe9b1_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当制定和公布农村牧区生活垃圾的分类处理指导意见。 -/
def norm_1a31f5ffe9b1_20 : Norm := ⟨"市人民政府", "制定和公布农村牧区生活垃圾的分类处理指导意见", .require⟩
theorem cases_1a31f5ffe9b1_20 : Cases norm_1a31f5ffe9b1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旗区人民政府应当指定废旧物资或者再生资源集中回收点，实行集中封闭管理。 -/
def norm_1a31f5ffe9b1_23 : Norm := ⟨"旗区人民政府", "指定废旧物资或者再生资源集中回收点，实行集中封闭管理", .require⟩
theorem cases_1a31f5ffe9b1_23 : Cases norm_1a31f5ffe9b1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　苏木乡镇人民政府应当排查、整治农村牧区非正规垃圾堆放点。 -/
def norm_1a31f5ffe9b1_24 : Norm := ⟨"苏木乡镇人民政府", "排查、整治农村牧区非正规垃圾堆放点", .require⟩
theorem cases_1a31f5ffe9b1_24 : Cases norm_1a31f5ffe9b1_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　旗区以上人民政府有关部门应当根据农村牧区的人口密度、自然环境和经济条件，科学确定农村牧区生活污水处理模式，鼓励支持应用新技术、新工艺处理生活污水，推进农村牧区生活污水治理。 -/
def norm_1a31f5ffe9b1_26 : Norm := ⟨"旗区以上人民政府有关部门", "根据农村牧区的人口密度、自然环境和经济条件，科学确定农村牧区生活污水处理模式，鼓励支持应用新技术、新工艺处理生活污水，推进农村牧区生活污水治理", .require⟩
theorem cases_1a31f5ffe9b1_26 : Cases norm_1a31f5ffe9b1_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　旗区人民政府应当科学确定农村牧区厕所建设改造标准，合理选择改厕模式。 -/
def norm_1a31f5ffe9b1_27 : Norm := ⟨"旗区人民政府", "科学确定农村牧区厕所建设改造标准，合理选择改厕模式", .require⟩
theorem cases_1a31f5ffe9b1_27 : Cases norm_1a31f5ffe9b1_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　旗区人民政府应当因地制宜建设农村牧区集中式供水工程，促进城市供水系统向农村牧区延伸，在有条件的农村牧区逐步推进城乡供水一体化。 -/
def norm_1a31f5ffe9b1_30 : Norm := ⟨"旗区人民政府", "因地制宜建设农村牧区集中式供水工程，促进城市供水系统向农村牧区延伸，在有条件的农村牧区逐步推进城乡供水一体化", .require⟩
theorem cases_1a31f5ffe9b1_30 : Cases norm_1a31f5ffe9b1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　旗区以上人民政府农村牧区人居环境治理业务主管部门应当加强农村牧区面源污染防治的监督管理，推广高效生态循环农业模式，推进科学施肥技术、农作物病虫害统防统治方式，推动可降解农膜和标准农膜使用以及废旧地膜回收利用，实现农牧业绿色发展。 -/
def norm_1a31f5ffe9b1_32 : Norm := ⟨"旗区以上人民政府农村牧区人居环境治理业务主管部门", "加强农村牧区面源污染防治的监督管理，推广高效生态循环农业模式，推进科学施肥技术、农作物病虫害统防统治方式，推动可降解农膜和标准农膜使用以及废旧地膜回收利用，实现农牧业绿色发展", .require⟩
theorem cases_1a31f5ffe9b1_32 : Cases norm_1a31f5ffe9b1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　旗区人民政府应当按照统筹规划、合理布局的原则，组织建设病死动物无害化处理公共设施，按照国家、自治区有关规定进行无害化处理。 -/
def norm_1a31f5ffe9b1_35 : Norm := ⟨"旗区人民政府", "按照统筹规划、合理布局的原则，组织建设病死动物无害化处理公共设施，按照国家、自治区有关规定进行无害化处理", .require⟩
theorem cases_1a31f5ffe9b1_35 : Cases norm_1a31f5ffe9b1_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　旗区人民政府有关部门应当统一划定公路两侧汽车修理、餐饮住宿等场所的车辆停放区域，保障道路畅通、环境整洁。 -/
def norm_1a31f5ffe9b1_41 : Norm := ⟨"旗区人民政府有关部门", "统一划定公路两侧汽车修理、餐饮住宿等场所的车辆停放区域，保障道路畅通、环境整洁", .require⟩
theorem cases_1a31f5ffe9b1_41 : Cases norm_1a31f5ffe9b1_41 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009224c70d81
-/
/- 原文节选　第十七条　危险化学品单位应当依照有关国家标准、行业标准开展化工过程安全管理，将化工过程安全管理纳入绩效考核，定期评估化工过程安全管理，持续提高安全管理水平。 -/
def norm_7a0f5ab5fc11_17 : Norm := ⟨"危险化学品单位", "依照有关国家标准、行业标准开展化工过程安全管理，将化工过程安全管理纳入绩效考核，定期评估化工过程安全管理，持续提高安全管理水平", .require⟩
theorem cases_7a0f5ab5fc11_17 : Cases norm_7a0f5ab5fc11_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　危险化学品单位应当建立安全教育培训制度，制定岗位安全能力标准，从业人员经教育培训并考核合格后上岗。 -/
def norm_7a0f5ab5fc11_19 : Norm := ⟨"危险化学品单位", "建立安全教育培训制度，制定岗位安全能力标准，从业人员经教育培训并考核合格后上岗", .require⟩
theorem cases_7a0f5ab5fc11_19 : Cases norm_7a0f5ab5fc11_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　危险化学品单位应当制定操作规程管理制度，明确操作规程编制、审查、批准、发布、培训、使用、控制、修订以及废止的程序和职责。 -/
def norm_7a0f5ab5fc11_21 : Norm := ⟨"危险化学品单位", "制定操作规程管理制度，明确操作规程编制、审查、批准、发布、培训、使用、控制、修订以及废止的程序和职责", .require⟩
theorem cases_7a0f5ab5fc11_21 : Cases norm_7a0f5ab5fc11_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　危险化学品单位应当严格执行操作规程、工艺卡片和应急处置卡要求、交接班管理制度。 -/
def norm_7a0f5ab5fc11_22 : Norm := ⟨"危险化学品单位", "严格执行操作规程、工艺卡片和应急处置卡要求、交接班管理制度", .require⟩
theorem cases_7a0f5ab5fc11_22 : Cases norm_7a0f5ab5fc11_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　使用管道输送危险化学品的单位应当设置管道安全标志和警示标识，落实管道定期检测、维护、检修、更新以及日常巡查等措施，及时排查治理安全隐患，并做好相关记录。 -/
def norm_7a0f5ab5fc11_34 : Norm := ⟨"使用管道输送危险化学品的单位", "设置管道安全标志和警示标识，落实管道定期检测、维护、检修、更新以及日常巡查等措施，及时排查治理安全隐患，并做好相关记录", .require⟩
theorem cases_7a0f5ab5fc11_34 : Cases norm_7a0f5ab5fc11_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　危险化学品单位应当建立生产安全事故事件管理档案，如实记录事故事件性质、起因物、伤害部位、伤害方式、环境不安全状态、不安全行为等要素。 -/
def norm_7a0f5ab5fc11_37 : Norm := ⟨"危险化学品单位", "建立生产安全事故事件管理档案，如实记录事故事件性质、起因物、伤害部位、伤害方式、环境不安全状态、不安全行为等要素", .require⟩
theorem cases_7a0f5ab5fc11_37 : Cases norm_7a0f5ab5fc11_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　危险化学品单位应当建立应急管理组织机构、应急管理责任体系和应急管理制度，明确应急指挥职责和运行机制。 -/
def norm_7a0f5ab5fc11_38 : Norm := ⟨"危险化学品单位", "建立应急管理组织机构、应急管理责任体系和应急管理制度，明确应急指挥职责和运行机制", .require⟩
theorem cases_7a0f5ab5fc11_38 : Cases norm_7a0f5ab5fc11_38 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　危险化学品单位应当按照国家规定提取和使用安全生产费用，专门用于改善安全生产条件。 -/
def norm_7a0f5ab5fc11_52 : Norm := ⟨"危险化学品单位", "按照国家规定提取和使用安全生产费用，专门用于改善安全生产条件", .require⟩
theorem cases_7a0f5ab5fc11_52 : Cases norm_7a0f5ab5fc11_52 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
-/
/- 原文节选　第十二条　任何组织和个人不得擅自改变城市绿地系统规划、绿线和绿地性质、用途。 -/
def norm_0e45be31b32d_12 : Norm := ⟨"任何组织和个人", "擅自改变城市绿地系统规划、绿线和绿地性质、用途", .forbid⟩
theorem cases_0e45be31b32d_12 : Cases norm_0e45be31b32d_12 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　城镇绿化主管部门应当对城镇绿化工程施工过程进行监督管理，将其纳入工程质量安全监督体系。 -/
def norm_0e45be31b32d_20 : Norm := ⟨"城镇绿化主管部门", "对城镇绿化工程施工过程进行监督管理，将其纳入工程质量安全监督体系", .require⟩
theorem cases_0e45be31b32d_20 : Cases norm_0e45be31b32d_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　建设单位应当在公园绿地、居住区绿地和单位附属绿地醒目的位置设置绿地平面图。 -/
def norm_0e45be31b32d_22 : Norm := ⟨"建设单位", "在公园绿地、居住区绿地和单位附属绿地醒目的位置设置绿地平面图", .require⟩
theorem cases_0e45be31b32d_22 : Cases norm_0e45be31b32d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何组织和个人不得擅自迁移树木。 -/
def norm_0e45be31b32d_29 : Norm := ⟨"任何组织和个人", "擅自迁移树木", .forbid⟩
theorem cases_0e45be31b32d_29 : Cases norm_0e45be31b32d_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　任何组织和个人不得擅自砍伐树木。 -/
def norm_0e45be31b32d_30 : Norm := ⟨"任何组织和个人", "擅自砍伐树木", .forbid⟩
theorem cases_0e45be31b32d_30 : Cases norm_0e45be31b32d_30 .opposed .aligned := prohibition _ _

/- 《鄂尔多斯市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05722a4b93a4f
-/
/- 原文节选　第七条　市人民政府生态环境主管部门应当建立、完善环境信用管理数据库和环境守信激励、失信惩戒机制，并纳入统一的社会信用体系。 -/
def norm_b092dfed780c_7 : Norm := ⟨"市人民政府生态环境主管部门", "建立、完善环境信用管理数据库和环境守信激励、失信惩戒机制，并纳入统一的社会信用体系", .require⟩
theorem cases_b092dfed780c_7 : Cases norm_b092dfed780c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　旗区人民政府应当建立突发大气污染事件应急机制，定期组织应急演练，保障应急物资储备，将重污染天气应对纳入突发事件应急管理体系，制定和完善重污染天气、突发大气污染事件应急预案，向市人民政府生态环境主管部门备案，并向社会公布。 -/
def norm_b092dfed780c_15 : Norm := ⟨"旗区人民政府", "建立突发大气污染事件应急机制，定期组织应急演练，保障应急物资储备，将重污染天气应对纳入突发事件应急管理体系，制定和完善重污染天气、突发大气污染事件应急预案，向市人民政府生态环境主管部门备案，并向社会公布", .require⟩
theorem cases_b092dfed780c_15 : Cases norm_b092dfed780c_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　工业企业应当采用清洁生产技术、工艺和设备，减少大气污染物的产生和排放。 -/
def norm_b092dfed780c_30 : Norm := ⟨"工业企业", "采用清洁生产技术、工艺和设备，减少大气污染物的产生和排放", .require⟩
theorem cases_b092dfed780c_30 : Cases norm_b092dfed780c_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　生态环境主管部门应当会同交通运输、住房城乡建设、农牧、水利、林业草原等有关部门加强对非道路移动机械大气污染物排放状况的监督检查。 -/
def norm_b092dfed780c_40 : Norm := ⟨"生态环境主管部门", "会同交通运输、住房城乡建设、农牧、水利、林业草原等有关部门加强对非道路移动机械大气污染物排放状况的监督检查", .require⟩
theorem cases_b092dfed780c_40 : Cases norm_b092dfed780c_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　建设单位应当将扬尘污染防治费用列入工程预算，并在建设工程施工合同中明确施工单位的扬尘污染防治责任。 -/
def norm_b092dfed780c_41 : Norm := ⟨"建设单位", "将扬尘污染防治费用列入工程预算，并在建设工程施工合同中明确施工单位的扬尘污染防治责任", .require⟩
theorem cases_b092dfed780c_41 : Cases norm_b092dfed780c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　旗区人民政府应当在城镇规划区优先发展集中供热，完善配套管网建设，提高城镇集中供热普及率。 -/
def norm_b092dfed780c_45 : Norm := ⟨"旗区人民政府", "在城镇规划区优先发展集中供热，完善配套管网建设，提高城镇集中供热普及率", .require⟩
theorem cases_b092dfed780c_45 : Cases norm_b092dfed780c_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用。 -/
def norm_b092dfed780c_48 : Norm := ⟨"排放油烟污染物的餐饮服务业经营者", "按照规定安装油烟净化等污染防治设施并保持正常使用", .require⟩
theorem cases_b092dfed780c_48 : Cases norm_b092dfed780c_48 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
-/
/- 原文节选　第四条　市人民政府应当将本行政区域内天然气开发的污染防治和生态保护工作纳入生态环境保护规划，制定有利于保护生态、治理污染和提高资源利用率的政策和措施。 -/
def norm_f22cbfba19cb_4 : Norm := ⟨"市人民政府", "将本行政区域内天然气开发的污染防治和生态保护工作纳入生态环境保护规划，制定有利于保护生态、治理污染和提高资源利用率的政策和措施", .require⟩
theorem cases_f22cbfba19cb_4 : Cases norm_f22cbfba19cb_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　生态环境和其他有关部门应当将天然气开发单位的生态环境信用评价结果和生态环境违法信息纳入信用信息共享平台，建立健全环境守信激励和失信惩戒机制。 -/
def norm_f22cbfba19cb_6 : Norm := ⟨"生态环境和其他有关部门", "将天然气开发单位的生态环境信用评价结果和生态环境违法信息纳入信用信息共享平台，建立健全环境守信激励和失信惩戒机制", .require⟩
theorem cases_f22cbfba19cb_6 : Cases norm_f22cbfba19cb_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　天然气开发单位应当建设清洁井场，做到场地平整、清洁卫生，无遗留物、无污染、无易燃易爆物品，并根据需要设置符合规定的雨排水以及事故应急设施。 -/
def norm_f22cbfba19cb_12 : Norm := ⟨"天然气开发单位", "建设清洁井场，做到场地平整、清洁卫生，无遗留物、无污染、无易燃易爆物品，并根据需要设置符合规定的雨排水以及事故应急设施", .require⟩
theorem cases_f22cbfba19cb_12 : Cases norm_f22cbfba19cb_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　天然气开发单位应当建立健全工业固体废物产生、收集、贮存、运输、利用、处置全过程的污染环境防治责任制度，对工业固体废物进行严格管理。 -/
def norm_f22cbfba19cb_16 : Norm := ⟨"天然气开发单位", "建立健全工业固体废物产生、收集、贮存、运输、利用、处置全过程的污染环境防治责任制度，对工业固体废物进行严格管理", .require⟩
theorem cases_f22cbfba19cb_16 : Cases norm_f22cbfba19cb_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　天然气开发单位应当按照国家标准在存在土壤和地下水污染隐患的重点场所和重点设施设备周边布设土壤监测点，建设地下水监测井，定期开展周边土壤和地下水环境质量监测，监测结果向社会公开。 -/
def norm_f22cbfba19cb_20 : Norm := ⟨"天然气开发单位", "按照国家标准在存在土壤和地下水污染隐患的重点场所和重点设施设备周边布设土壤监测点，建设地下水监测井，定期开展周边土壤和地下水环境质量监测，监测结果向社会公开", .require⟩
theorem cases_f22cbfba19cb_20 : Cases norm_f22cbfba19cb_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　天然气开发单位应当对输气管线和储气设施实行专人负责，定期进行巡查、检测、防护，防止发生泄漏事故，造成环境污染。 -/
def norm_f22cbfba19cb_21 : Norm := ⟨"天然气开发单位", "对输气管线和储气设施实行专人负责，定期进行巡查、检测、防护，防止发生泄漏事故，造成环境污染", .require⟩
theorem cases_f22cbfba19cb_21 : Cases norm_f22cbfba19cb_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　天然气开发单位应当加强对天然气报废井、退役井、集气站的管理。 -/
def norm_f22cbfba19cb_25 : Norm := ⟨"天然气开发单位", "加强对天然气报废井、退役井、集气站的管理", .require⟩
theorem cases_f22cbfba19cb_25 : Cases norm_f22cbfba19cb_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　天然气开发单位应当按照国家、自治区规定，提取矿区生态修复费用。 -/
def norm_f22cbfba19cb_28 : Norm := ⟨"天然气开发单位", "按照国家、自治区规定，提取矿区生态修复费用", .require⟩
theorem cases_f22cbfba19cb_28 : Cases norm_f22cbfba19cb_28 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
-/
/- 原文节选　第十四条　供水单位应当定期维护市政消火栓等公共消防供水设施，保证居民住宅区消防用水。 -/
def norm_15495d608bd7_14 : Norm := ⟨"供水单位", "定期维护市政消火栓等公共消防供水设施，保证居民住宅区消防用水", .require⟩
theorem cases_15495d608bd7_14 : Cases norm_15495d608bd7_14 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
-/
/- 原文节选　第十一条　平安建设组织协调机构以及成员单位应当开展平安文化建设，推进社会主义核心价值观教育、铸牢中华民族共同体意识教育、法治教育、安全教育和公民道德建设，提高公民的平安文化素养。 -/
def norm_3d709e33ad1e_11 : Norm := ⟨"平安建设组织协调机构以及成员单位", "开展平安文化建设，推进社会主义核心价值观教育、铸牢中华民族共同体意识教育、法治教育、安全教育和公民道德建设，提高公民的平安文化素养", .require⟩
theorem cases_3d709e33ad1e_11 : Cases norm_3d709e33ad1e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　旗区人民政府应当建立健全基层网格化服务管理机制，科学划分网格，合理配置网格员，健全网格员安全管理权责清单与薪酬保障机制。 -/
def norm_3d709e33ad1e_14 : Norm := ⟨"旗区人民政府", "建立健全基层网格化服务管理机制，科学划分网格，合理配置网格员，健全网格员安全管理权责清单与薪酬保障机制", .require⟩
theorem cases_3d709e33ad1e_14 : Cases norm_3d709e33ad1e_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　平安建设组织协调机构和有关部门应当建立健全平安建设信息共享和管理机制，加强信息化运行体系建设，提升平安建设智能化信息化水平。 -/
def norm_3d709e33ad1e_15 : Norm := ⟨"平安建设组织协调机构和有关部门", "建立健全平安建设信息共享和管理机制，加强信息化运行体系建设，提升平安建设智能化信息化水平", .require⟩
theorem cases_3d709e33ad1e_15 : Cases norm_3d709e33ad1e_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　国家机关应当落实普法责任制，引导公民依法维护自身合法权益，不断增强全社会的法治意识。 -/
def norm_3d709e33ad1e_39 : Norm := ⟨"国家机关", "落实普法责任制，引导公民依法维护自身合法权益，不断增强全社会的法治意识", .require⟩
theorem cases_3d709e33ad1e_39 : Cases norm_3d709e33ad1e_39 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
-/
/- 原文节选　第八条　公民应当爱国、敬业、诚信、友善，积极参与社会公德、职业道德、家庭美德、个人品德建设，遵守市民公约、村规民约等文明行为规范。 -/
def norm_23258f84f155_8 : Norm := ⟨"公民", "爱国、敬业、诚信、友善，积极参与社会公德、职业道德、家庭美德、个人品德建设，遵守市民公约、村规民约等文明行为规范", .require⟩
theorem cases_23258f84f155_8 : Cases norm_23258f84f155_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　公民应当牢固树立中华民族共同体意识，维护平等、团结、互助、和谐的社会主义民族关系，践行守望相助理念，树立正确的国家观、历史观、民族观、文化观、宗教观，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进各民族共同团结奋斗、共同繁荣发展。 -/
def norm_23258f84f155_9 : Norm := ⟨"公民", "牢固树立中华民族共同体意识，维护平等、团结、互助、和谐的社会主义民族关系，践行守望相助理念，树立正确的国家观、历史观、民族观、文化观、宗教观，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，促进各民族共同团结奋斗、共同繁荣发展", .require⟩
theorem cases_23258f84f155_9 : Cases norm_23258f84f155_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当建立文明行为促进工作考评机制，完善公共秩序、环境卫生、交通出行、文化体育、无障碍环境等公共服务设施，保障属于公共财政支出范围的文明行为促进工作所需经费。 -/
def norm_23258f84f155_27 : Norm := ⟨"各级人民政府", "建立文明行为促进工作考评机制，完善公共秩序、环境卫生、交通出行、文化体育、无障碍环境等公共服务设施，保障属于公共财政支出范围的文明行为促进工作所需经费", .require⟩
theorem cases_23258f84f155_27 : Cases norm_23258f84f155_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　互联网信息管理部门应当完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测预警和分析研判，协助公安机关查处网络信息传播违法行为。 -/
def norm_23258f84f155_31 : Norm := ⟨"互联网信息管理部门", "完善互联网信息内容管理和监督机制，加强对网络不文明行为的监测预警和分析研判，协助公安机关查处网络信息传播违法行为", .require⟩
theorem cases_23258f84f155_31 : Cases norm_23258f84f155_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　教育主管部门和教育机构应当将文明行为纳入教育、教学内容，推进文明校园建设，建立文明行为规范，加强师德师风和未成年人思想道德建设，组织开展学校与家庭、社会的文明共建活动。 -/
def norm_23258f84f155_32 : Norm := ⟨"教育主管部门和教育机构", "将文明行为纳入教育、教学内容，推进文明校园建设，建立文明行为规范，加强师德师风和未成年人思想道德建设，组织开展学校与家庭、社会的文明共建活动", .require⟩
theorem cases_23258f84f155_32 : Cases norm_23258f84f155_32 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
-/
/- 原文节选　第四条　市人民政府应当加强对智能网联汽车发展促进工作的领导，将智能网联汽车发展纳入国民经济和社会发展规划，建立健全综合协调机制，研究决定智能网联汽车发展中的重大事项。 -/
def norm_f34818534d4b_4 : Norm := ⟨"市人民政府", "加强对智能网联汽车发展促进工作的领导，将智能网联汽车发展纳入国民经济和社会发展规划，建立健全综合协调机制，研究决定智能网联汽车发展中的重大事项", .require⟩
theorem cases_f34818534d4b_4 : Cases norm_f34818534d4b_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当制定支持智能网联汽车产业发展的政策措施，推动智能网联汽车产业与本市主导产业融合发展，拓展干线物流、智慧矿山、城市综合服务等智能网联汽车特色应用场景带动产业发展，促进智能网联汽车整车、关键零部件、研发服务、推广应用等全产业链发展，高质量打造智能网联汽车产业集群。 -/
def norm_f34818534d4b_8 : Norm := ⟨"市人民政府", "制定支持智能网联汽车产业发展的政策措施，推动智能网联汽车产业与本市主导产业融合发展，拓展干线物流、智慧矿山、城市综合服务等智能网联汽车特色应用场景带动产业发展，促进智能网联汽车整车、关键零部件、研发服务、推广应用等全产业链发展，高质量打造智能网联汽车产业集群", .require⟩
theorem cases_f34818534d4b_8 : Cases norm_f34818534d4b_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府自然资源主管部门应当建立智能网联汽车地图生产、众源更新、快速审核和联合监管机制。 -/
def norm_f34818534d4b_21 : Norm := ⟨"市人民政府自然资源主管部门", "建立智能网联汽车地图生产、众源更新、快速审核和联合监管机制", .require⟩
theorem cases_f34818534d4b_21 : Cases norm_f34818534d4b_21 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
-/
/- 原文节选　第八条　民营经济组织应当贯彻新发展理念，推进现代企业制度建设，遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，依法履行生态保护、安全生产、职工权益保障等责任，维护社会公共利益。 -/
def norm_031a5ec38e46_8 : Norm := ⟨"民营经济组织", "贯彻新发展理念，推进现代企业制度建设，遵守法律法规，恪守社会公德和商业道德，诚实守信、公平竞争，依法履行生态保护、安全生产、职工权益保障等责任，维护社会公共利益", .require⟩
theorem cases_031a5ec38e46_8 : Cases norm_031a5ec38e46_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当建立健全融资信用服务平台，依法向有关部门、公共企事业单位和商业机构采集信息，促进金融机构为信用状况良好的民营经济组织提供信用融资支持。 -/
def norm_031a5ec38e46_15 : Norm := ⟨"市人民政府", "建立健全融资信用服务平台，依法向有关部门、公共企事业单位和商业机构采集信息，促进金融机构为信用状况良好的民营经济组织提供信用融资支持", .require⟩
theorem cases_031a5ec38e46_15 : Cases norm_031a5ec38e46_15 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
-/
/- 原文节选　第十条　市人民政府水行政主管部门应当根据上一级水量分配方案，会同有关旗区人民政府制定跨旗区的河流、湖泊、水库水量分配方案，报市人民政府批准。 -/
def norm_50b22565abb8_10 : Norm := ⟨"市人民政府水行政主管部门", "根据上一级水量分配方案，会同有关旗区人民政府制定跨旗区的河流、湖泊、水库水量分配方案，报市人民政府批准", .require⟩
theorem cases_50b22565abb8_10 : Cases norm_50b22565abb8_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　非常规水运营单位应当健全水质检测制度，按照国家规定的水质检测标准，做好非常规水水质检测工作，保证供水水质符合国家以及行业标准。 -/
def norm_50b22565abb8_37 : Norm := ⟨"非常规水运营单位", "健全水质检测制度，按照国家规定的水质检测标准，做好非常规水水质检测工作，保证供水水质符合国家以及行业标准", .require⟩
theorem cases_50b22565abb8_37 : Cases norm_50b22565abb8_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　工业企业应当采用先进技术、设备和工艺，采取循环用水等措施，降低用水消耗，提高水的重复利用率。 -/
def norm_50b22565abb8_42 : Norm := ⟨"工业企业", "采用先进技术、设备和工艺，采取循环用水等措施，降低用水消耗，提高水的重复利用率", .require⟩
theorem cases_50b22565abb8_42 : Cases norm_50b22565abb8_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　供水单位应当加强供水设施运行管理与技术改造，做好取水、制水、输配水等环节节水工作。 -/
def norm_50b22565abb8_44 : Norm := ⟨"供水单位", "加强供水设施运行管理与技术改造，做好取水、制水、输配水等环节节水工作", .require⟩
theorem cases_50b22565abb8_44 : Cases norm_50b22565abb8_44 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
-/
/- 原文节选　第八条　市人民政府应当组织住房和城乡建设等相关部门，制定海绵城市规划建设方案，合理确定海绵城市建设范围和重点实施区域。 -/
def norm_3c3d3079b2da_8 : Norm := ⟨"市人民政府", "组织住房和城乡建设等相关部门，制定海绵城市规划建设方案，合理确定海绵城市建设范围和重点实施区域", .require⟩
theorem cases_3c3d3079b2da_8 : Cases norm_3c3d3079b2da_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当建立海绵城市建设管理信息共享制度，制定信息共享管理办法，实现信息共享。 -/
def norm_3c3d3079b2da_24 : Norm := ⟨"市人民政府", "建立海绵城市建设管理信息共享制度，制定信息共享管理办法，实现信息共享", .require⟩
theorem cases_3c3d3079b2da_24 : Cases norm_3c3d3079b2da_24 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
-/
/- 原文节选　第五条　生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当建立联席会议、联动协作、联合执法、信息共享、案件会商等机制。 -/
def norm_acf0f3999ed2_5 : Norm := ⟨"生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "建立联席会议、联动协作、联合执法、信息共享、案件会商等机制", .require⟩
theorem cases_acf0f3999ed2_5 : Cases norm_acf0f3999ed2_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及其有关部门应当加强生态环境保护宣传教育，普及生态环境保护知识和法律法规，倡导简约适度、绿色低碳的生活方式，营造保护生态环境人人有责的社会氛围。 -/
def norm_acf0f3999ed2_8 : Norm := ⟨"各级人民政府及其有关部门", "加强生态环境保护宣传教育，普及生态环境保护知识和法律法规，倡导简约适度、绿色低碳的生活方式，营造保护生态环境人人有责的社会氛围", .require⟩
theorem cases_acf0f3999ed2_8 : Cases norm_acf0f3999ed2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当根据国家和自治区的主体功能区规划，编制本市主体功能区规划，健全与功能区相适应和配套的政策体系，科学合理地确定生产空间、生活空间和生态空间的规模、结构和布局，促进各类资源合理配置、优势互补，提高土地空间利用效率。 -/
def norm_acf0f3999ed2_11 : Norm := ⟨"市人民政府", "根据国家和自治区的主体功能区规划，编制本市主体功能区规划，健全与功能区相适应和配套的政策体系，科学合理地确定生产空间、生活空间和生态空间的规模、结构和布局，促进各类资源合理配置、优势互补，提高土地空间利用效率", .require⟩
theorem cases_acf0f3999ed2_11 : Cases norm_acf0f3999ed2_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当按照国家和自治区的有关规定，建设涵盖大气、水、土壤、噪声、辐射等要素的生态环境质量监测网络。 -/
def norm_acf0f3999ed2_13 : Norm := ⟨"市人民政府", "按照国家和自治区的有关规定，建设涵盖大气、水、土壤、噪声、辐射等要素的生态环境质量监测网络", .require⟩
theorem cases_acf0f3999ed2_13 : Cases norm_acf0f3999ed2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当建立健全生态环境损害调查、鉴定评估、损害修复、资金管理和信息共享等工作机制。 -/
def norm_acf0f3999ed2_16 : Norm := ⟨"市人民政府", "建立健全生态环境损害调查、鉴定评估、损害修复、资金管理和信息共享等工作机制", .require⟩
theorem cases_acf0f3999ed2_16 : Cases norm_acf0f3999ed2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当建立健全生态环境保护信用制度，对企业事业单位和其他生产经营者实施信用管理，将相关信用记录纳入信用信息共享平台，依法实施守信激励和失信惩戒。 -/
def norm_acf0f3999ed2_17 : Norm := ⟨"市人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "建立健全生态环境保护信用制度，对企业事业单位和其他生产经营者实施信用管理，将相关信用记录纳入信用信息共享平台，依法实施守信激励和失信惩戒", .require⟩
theorem cases_acf0f3999ed2_17 : Cases norm_acf0f3999ed2_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门应当建立健全生态环境信息公开制度，依法及时公开生态环境信息，为公民、法人和其他组织参与和监督生态环境保护提供便利。 -/
def norm_acf0f3999ed2_18 : Norm := ⟨"市人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门", "建立健全生态环境信息公开制度，依法及时公开生态环境信息，为公民、法人和其他组织参与和监督生态环境保护提供便利", .require⟩
theorem cases_acf0f3999ed2_18 : Cases norm_acf0f3999ed2_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　煤炭开发单位应当设置符合环保要求的全封闭的输煤、洗选煤、上煤系统。 -/
def norm_acf0f3999ed2_24 : Norm := ⟨"煤炭开发单位", "设置符合环保要求的全封闭的输煤、洗选煤、上煤系统", .require⟩
theorem cases_acf0f3999ed2_24 : Cases norm_acf0f3999ed2_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当采取有效措施，因地制宜植树种草，节约用水，涵养水源，防治水土流失。 -/
def norm_acf0f3999ed2_33 : Norm := ⟨"各级人民政府", "采取有效措施，因地制宜植树种草，节约用水，涵养水源，防治水土流失", .require⟩
theorem cases_acf0f3999ed2_33 : Cases norm_acf0f3999ed2_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当加强农村牧区生态环境综合整治，全面改善农村牧区人居生态环境，建设美丽乡村。 -/
def norm_acf0f3999ed2_35 : Norm := ⟨"各级人民政府", "加强农村牧区生态环境综合整治，全面改善农村牧区人居生态环境，建设美丽乡村", .require⟩
theorem cases_acf0f3999ed2_35 : Cases norm_acf0f3999ed2_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　旗区人民政府应当依法编制和完善村庄规划。 -/
def norm_acf0f3999ed2_36 : Norm := ⟨"旗区人民政府", "依法编制和完善村庄规划", .require⟩
theorem cases_acf0f3999ed2_36 : Cases norm_acf0f3999ed2_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　旗区人民政府应当制定农村牧区垃圾和污水治理专项规划，科学确定农村牧区垃圾和污水的收集、转运和处理模式，提高农村牧区垃圾和污水减量化、资源化和无害化水平。 -/
def norm_acf0f3999ed2_37 : Norm := ⟨"旗区人民政府", "制定农村牧区垃圾和污水治理专项规划，科学确定农村牧区垃圾和污水的收集、转运和处理模式，提高农村牧区垃圾和污水减量化、资源化和无害化水平", .require⟩
theorem cases_acf0f3999ed2_37 : Cases norm_acf0f3999ed2_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当加强天然林保护、退耕还林、京津风沙源治理等国家林业重点工程建设，深入开展全民义务植树活动，推进重点区域绿化等地方林业生态工程建设。 -/
def norm_acf0f3999ed2_44 : Norm := ⟨"各级人民政府", "加强天然林保护、退耕还林、京津风沙源治理等国家林业重点工程建设，深入开展全民义务植树活动，推进重点区域绿化等地方林业生态工程建设", .require⟩
theorem cases_acf0f3999ed2_44 : Cases norm_acf0f3999ed2_44 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
-/
/- 原文节选　第五条　电梯行业协会应当加强行业自律，推进行业诚信体系建设，提高行业服务管理水平。 -/
def norm_7071c553e9c2_5 : Norm := ⟨"电梯行业协会", "加强行业自律，推进行业诚信体系建设，提高行业服务管理水平", .require⟩
theorem cases_7071c553e9c2_5 : Cases norm_7071c553e9c2_5 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　电梯改造单位应当在电梯改造完成后，更换其改造电梯的产品铭牌，并在产品铭牌、质量证明书上标明本单位名称、改造日期和本单位电梯生产、改造行政许可证件编号等信息。 -/
def norm_7071c553e9c2_13 : Norm := ⟨"电梯改造单位", "在电梯改造完成后，更换其改造电梯的产品铭牌，并在产品铭牌、质量证明书上标明本单位名称、改造日期和本单位电梯生产、改造行政许可证件编号等信息", .require⟩
theorem cases_7071c553e9c2_13 : Cases norm_7071c553e9c2_13 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
-/
/- 原文节选　第十三条　煤炭开采企业应当对煤系地层高岭土等共伴生矿产资源进行综合评价，制定煤与共伴生矿产资源综合利用方案，保证共伴生资源综合利用率不低于矿产资源开发利用方案设计的指标。 -/
def norm_4a2dd4f781f3_13 : Norm := ⟨"煤炭开采企业", "对煤系地层高岭土等共伴生矿产资源进行综合评价，制定煤与共伴生矿产资源综合利用方案，保证共伴生资源综合利用率不低于矿产资源开发利用方案设计的指标", .require⟩
theorem cases_4a2dd4f781f3_13 : Cases norm_4a2dd4f781f3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　煤炭开采企业应当制定煤矸石综合利用方案，并报当地生态环境、工业和信息化主管部门备案。 -/
def norm_4a2dd4f781f3_14 : Norm := ⟨"煤炭开采企业", "制定煤矸石综合利用方案，并报当地生态环境、工业和信息化主管部门备案", .require⟩
theorem cases_4a2dd4f781f3_14 : Cases norm_4a2dd4f781f3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　采矿权人应当履行矿区生态修复的主体责任，按照谁破坏谁修复、边开采边修复的原则，履行矿区生态修复义务。 -/
def norm_4a2dd4f781f3_17 : Norm := ⟨"采矿权人", "履行矿区生态修复的主体责任，按照谁破坏谁修复、边开采边修复的原则，履行矿区生态修复义务", .require⟩
theorem cases_4a2dd4f781f3_17 : Cases norm_4a2dd4f781f3_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　采矿权人应当按照生态环境影响评价报告、水土保持方案、矿区生态修复方案、涉河防洪评价报告等要求开展矿区环境治理。 -/
def norm_4a2dd4f781f3_18 : Norm := ⟨"采矿权人", "按照生态环境影响评价报告、水土保持方案、矿区生态修复方案、涉河防洪评价报告等要求开展矿区环境治理", .require⟩
theorem cases_4a2dd4f781f3_18 : Cases norm_4a2dd4f781f3_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　采矿权人应当加强矿产开采、储存、装卸和运输过程中的污染防治。 -/
def norm_4a2dd4f781f3_19 : Norm := ⟨"采矿权人", "加强矿产开采、储存、装卸和运输过程中的污染防治", .require⟩
theorem cases_4a2dd4f781f3_19 : Cases norm_4a2dd4f781f3_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　采矿权人应当按照经批准的矿区生态修复方案进行矿区生态修复，并编制矿区生态修复年度计划。 -/
def norm_4a2dd4f781f3_24 : Norm := ⟨"采矿权人", "按照经批准的矿区生态修复方案进行矿区生态修复，并编制矿区生态修复年度计划", .require⟩
theorem cases_4a2dd4f781f3_24 : Cases norm_4a2dd4f781f3_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　旗区人民政府应当对相邻矿山进行集中连片治理。 -/
def norm_4a2dd4f781f3_26 : Norm := ⟨"旗区人民政府", "对相邻矿山进行集中连片治理", .require⟩
theorem cases_4a2dd4f781f3_26 : Cases norm_4a2dd4f781f3_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　采矿权人应当选择国家鼓励、支持和推广的自动化、信息化和智能化开采技术和工艺，提高生产装备和现代化管理水平。 -/
def norm_4a2dd4f781f3_28 : Norm := ⟨"采矿权人", "选择国家鼓励、支持和推广的自动化、信息化和智能化开采技术和工艺，提高生产装备和现代化管理水平", .require⟩
theorem cases_4a2dd4f781f3_28 : Cases norm_4a2dd4f781f3_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　采矿权人应当组建科技研发队伍，建立产学研用相结合的科技创新体系，推广转化科技成果，加大技术改造力度，推动产业绿色升级。 -/
def norm_4a2dd4f781f3_29 : Norm := ⟨"采矿权人", "组建科技研发队伍，建立产学研用相结合的科技创新体系，推广转化科技成果，加大技术改造力度，推动产业绿色升级", .require⟩
theorem cases_4a2dd4f781f3_29 : Cases norm_4a2dd4f781f3_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　采矿权人应当统筹建设矿山生产、安全、环保、取用水、地下水等监测监控系统，实现集中管控和信息联动。 -/
def norm_4a2dd4f781f3_30 : Norm := ⟨"采矿权人", "统筹建设矿山生产、安全、环保、取用水、地下水等监测监控系统，实现集中管控和信息联动", .require⟩
theorem cases_4a2dd4f781f3_30 : Cases norm_4a2dd4f781f3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　煤炭采矿权人应当加快矿井智能化建设，逐步建立多产业链、多系统集成的煤矿智能化系统和智能感知、智能决策、自动执行的煤矿智能化体系。 -/
def norm_4a2dd4f781f3_31 : Norm := ⟨"煤炭采矿权人", "加快矿井智能化建设，逐步建立多产业链、多系统集成的煤矿智能化系统和智能感知、智能决策、自动执行的煤矿智能化体系", .require⟩
theorem cases_4a2dd4f781f3_31 : Cases norm_4a2dd4f781f3_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　采矿权人应当建立健全产权、责任、管理、文化等方面的企业管理制度和绿色矿山管理体系。 -/
def norm_4a2dd4f781f3_32 : Norm := ⟨"采矿权人", "建立健全产权、责任、管理、文化等方面的企业管理制度和绿色矿山管理体系", .require⟩
theorem cases_4a2dd4f781f3_32 : Cases norm_4a2dd4f781f3_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　采矿权人应当按照规定提取矿区生态修复费用，专门用于矿区生态修复。 -/
def norm_4a2dd4f781f3_38 : Norm := ⟨"采矿权人", "按照规定提取矿区生态修复费用，专门用于矿区生态修复", .require⟩
theorem cases_4a2dd4f781f3_38 : Cases norm_4a2dd4f781f3_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　纳入绿色矿山名录的采矿权人应当持续开展绿色矿山维护。 -/
def norm_4a2dd4f781f3_40 : Norm := ⟨"纳入绿色矿山名录的采矿权人", "持续开展绿色矿山维护", .require⟩
theorem cases_4a2dd4f781f3_40 : Cases norm_4a2dd4f781f3_40 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
-/
/- 原文节选　第十二条　单一水源供水城镇的旗区人民政府应当建设应急水源或者备用水源。 -/
def norm_97982fe04933_12 : Norm := ⟨"单一水源供水城镇的旗区人民政府", "建设应急水源或者备用水源", .require⟩
theorem cases_97982fe04933_12 : Cases norm_97982fe04933_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　旗区人民政府应当加强农村牧区饮用水工程建设和维护管理工作，因地制宜采取城镇供水管网延伸或者跨苏木乡镇、嘎查村联片集中供水的方式，减少小型、分散供水点，改善农村牧区饮用水条件。 -/
def norm_97982fe04933_26 : Norm := ⟨"旗区人民政府", "加强农村牧区饮用水工程建设和维护管理工作，因地制宜采取城镇供水管网延伸或者跨苏木乡镇、嘎查村联片集中供水的方式，减少小型、分散供水点，改善农村牧区饮用水条件", .require⟩
theorem cases_97982fe04933_26 : Cases norm_97982fe04933_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　饮用水供水单位应当对供水水质负责，确保供水设施安全可靠运行，保证供水水质符合国家有关标准。 -/
def norm_97982fe04933_31 : Norm := ⟨"饮用水供水单位", "对供水水质负责，确保供水设施安全可靠运行，保证供水水质符合国家有关标准", .require⟩
theorem cases_97982fe04933_31 : Cases norm_97982fe04933_31 .aligned .opposed := obligation _ _

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
-/
/- 原文节选　第十六条　黄河滩区所在地旗区人民政府应当对滩区居民有计划地组织外迁。 -/
def norm_149fc2916d13_16 : Norm := ⟨"黄河滩区所在地旗区人民政府", "对滩区居民有计划地组织外迁", .require⟩
theorem cases_149fc2916d13_16 : Cases norm_149fc2916d13_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　旗区人民政府应当加强本行政区域内黄河河道采砂管理，建立河道采砂管理协调机制，研究解决河道采砂管理中的重大问题，组织开展河道采砂联合执法，将河道采砂管理纳入河长制考核体系。 -/
def norm_149fc2916d13_22 : Norm := ⟨"旗区人民政府", "加强本行政区域内黄河河道采砂管理，建立河道采砂管理协调机制，研究解决河道采砂管理中的重大问题，组织开展河道采砂联合执法，将河道采砂管理纳入河长制考核体系", .require⟩
theorem cases_149fc2916d13_22 : Cases norm_149fc2916d13_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旗区人民政府应当依法划定河道采砂禁采区，规定河道采砂禁采期，并向社会公布。 -/
def norm_149fc2916d13_23 : Norm := ⟨"旗区人民政府", "依法划定河道采砂禁采区，规定河道采砂禁采期，并向社会公布", .require⟩
theorem cases_149fc2916d13_23 : Cases norm_149fc2916d13_23 .aligned .opposed := obligation _ _

end LocalLaw.Duty
