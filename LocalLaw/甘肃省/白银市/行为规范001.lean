import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
-/
/- 原文节选　第八条　祖厉河流域各级人民政府及有关部门应当开展祖厉河流域水环境保护的宣传教育，加强祖厉河流域各历史时期文物、古生物化石的保护和各类文化的传承利用。 -/
def norm_0dfddc58cb18_8 : Norm := ⟨"祖厉河流域各级人民政府及有关部门", "开展祖厉河流域水环境保护的宣传教育，加强祖厉河流域各历史时期文物、古生物化石的保护和各类文化的传承利用", .require⟩
theorem cases_0dfddc58cb18_8 : Cases norm_0dfddc58cb18_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　祖厉河流域各级人民政府应当划定水土流失重点预防区、重点治理区和水土流失严重、生态脆弱区域的范围，推进小流域综合治理、坡耕地综合整治、适地植被建设等水土保持重点工程，采取沟头、沟坡、沟道防护等措施，加强多沙粗沙区治理，开展生态清洁流域建设，从源头上有效控制水土流失，减少流入黄河泥沙量。 -/
def norm_0dfddc58cb18_11 : Norm := ⟨"祖厉河流域各级人民政府", "划定水土流失重点预防区、重点治理区和水土流失严重、生态脆弱区域的范围，推进小流域综合治理、坡耕地综合整治、适地植被建设等水土保持重点工程，采取沟头、沟坡、沟道防护等措施，加强多沙粗沙区治理，开展生态清洁流域建设，从源头上有效控制水土流失，减少流入黄河泥沙量", .require⟩
theorem cases_0dfddc58cb18_11 : Cases norm_0dfddc58cb18_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府水行政主管部门应当根据祖厉河断流时间长短和缺水严重程度，制定生态补水方案，报上级有关部门批准后实施。 -/
def norm_0dfddc58cb18_13 : Norm := ⟨"市人民政府水行政主管部门", "根据祖厉河断流时间长短和缺水严重程度，制定生态补水方案，报上级有关部门批准后实施", .require⟩
theorem cases_0dfddc58cb18_13 : Cases norm_0dfddc58cb18_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　祖厉河流域各级人民政府应当加强流域岸线保护与修复，按照防洪要求，组织开展河床、护坡整治作业。 -/
def norm_0dfddc58cb18_14 : Norm := ⟨"祖厉河流域各级人民政府", "加强流域岸线保护与修复，按照防洪要求，组织开展河床、护坡整治作业", .require⟩
theorem cases_0dfddc58cb18_14 : Cases norm_0dfddc58cb18_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　祖厉河流域各级人民政府应当在划定的水土流失重点治理区、河谷湿地生态修复区、水源涵养保护区，因地制宜建设人工湿地、水源涵养林等生态安全缓冲区。 -/
def norm_0dfddc58cb18_15 : Norm := ⟨"祖厉河流域各级人民政府", "在划定的水土流失重点治理区、河谷湿地生态修复区、水源涵养保护区，因地制宜建设人工湿地、水源涵养林等生态安全缓冲区", .require⟩
theorem cases_0dfddc58cb18_15 : Cases norm_0dfddc58cb18_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　祖厉河流域县级人民政府水行政主管部门应当对河道淤积情况进行定期监测，并根据监测情况制定清淤疏浚方案，报本级人民政府批准后实施。 -/
def norm_0dfddc58cb18_20 : Norm := ⟨"祖厉河流域县级人民政府水行政主管部门", "对河道淤积情况进行定期监测，并根据监测情况制定清淤疏浚方案，报本级人民政府批准后实施", .require⟩
theorem cases_0dfddc58cb18_20 : Cases norm_0dfddc58cb18_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　祖厉河流域各级人民政府应当加强祖厉河流域城乡生活污染、农业面源污染、工业污染等的综合治理、系统治理、源头治理，推进祖厉河重点河段综合整治。 -/
def norm_0dfddc58cb18_24 : Norm := ⟨"祖厉河流域各级人民政府", "加强祖厉河流域城乡生活污染、农业面源污染、工业污染等的综合治理、系统治理、源头治理，推进祖厉河重点河段综合整治", .require⟩
theorem cases_0dfddc58cb18_24 : Cases norm_0dfddc58cb18_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　排放工业废水的企业应当采取有效措施，收集和处理产生的全部废水，防止污染环境。 -/
def norm_0dfddc58cb18_30 : Norm := ⟨"排放工业废水的企业", "采取有效措施，收集和处理产生的全部废水，防止污染环境", .require⟩
theorem cases_0dfddc58cb18_30 : Cases norm_0dfddc58cb18_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　生态环境主管部门应当会同水行政、农业农村等有关部门定期评估祖厉河流域水环境状况，并将评估报告向社会公开。 -/
def norm_0dfddc58cb18_35 : Norm := ⟨"生态环境主管部门", "会同水行政、农业农村等有关部门定期评估祖厉河流域水环境状况，并将评估报告向社会公开", .require⟩
theorem cases_0dfddc58cb18_35 : Cases norm_0dfddc58cb18_35 .aligned .opposed := obligation _ _

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_e4ca6d605263_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_e4ca6d605263_6 : Cases norm_e4ca6d605263_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民代表大会常务委员会应当根据本市经济社会发展和民主法治建设的需要确定立法项目，编制五年立法规划和年度立法计划。 -/
def norm_e4ca6d605263_8 : Norm := ⟨"市人民代表大会常务委员会", "根据本市经济社会发展和民主法治建设的需要确定立法项目，编制五年立法规划和年度立法计划", .require⟩
theorem cases_e4ca6d605263_8 : Cases norm_e4ca6d605263_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会法制工作机构应当根据本届常务委员会五年立法规划、本年度立法计划实施情况，征求并汇总有关部门和组织的意见，于每年第四季度编制完成下一年年度立法计划，提请主任会议决定。 -/
def norm_e4ca6d605263_11 : Norm := ⟨"常务委员会法制工作机构", "根据本届常务委员会五年立法规划、本年度立法计划实施情况，征求并汇总有关部门和组织的意见，于每年第四季度编制完成下一年年度立法计划，提请主任会议决定", .require⟩
theorem cases_e4ca6d605263_11 : Cases norm_e4ca6d605263_11 .aligned .opposed := obligation _ _

/- 《白银市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799dcd62980c9b
-/
/- 原文节选　第三十一条　县（区）人民政府应当在远离城市和村庄的区域，按照合理布局、规范管理的原则规划犬只收容留检场所。 -/
def norm_c6cc90aee13c_31 : Norm := ⟨"县（区）人民政府", "在远离城市和村庄的区域，按照合理布局、规范管理的原则规划犬只收容留检场所", .require⟩
theorem cases_c6cc90aee13c_31 : Cases norm_c6cc90aee13c_31 .aligned .opposed := obligation _ _

/- 《白银市农作物秸秆露天禁烧和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0426428225f9f
-/
/- 原文节选　第十五条　农业农村主管部门应当建立农作物秸秆资源台账，健全农作物秸秆利用监测评价体系。 -/
def norm_16ae6e7e3757_15 : Norm := ⟨"农业农村主管部门", "建立农作物秸秆资源台账，健全农作物秸秆利用监测评价体系", .require⟩
theorem cases_16ae6e7e3757_15 : Cases norm_16ae6e7e3757_15 .aligned .opposed := obligation _ _

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
-/
/- 原文节选　第九条　城乡规划主管部门应当在地下工程管线普查的基础上，根据集约利用与优化城市空间的需要，会同相关行政管理部门组织编制管廊专项规划。 -/
def norm_f63c41f8068a_9 : Norm := ⟨"城乡规划主管部门", "在地下工程管线普查的基础上，根据集约利用与优化城市空间的需要，会同相关行政管理部门组织编制管廊专项规划", .require⟩
theorem cases_f63c41f8068a_9 : Cases norm_f63c41f8068a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　管廊建设单位应当自管廊工程竣工验收后六个月内，向城乡规划主管部门报送有关竣工验收资料。 -/
def norm_f63c41f8068a_14 : Norm := ⟨"管廊建设单位", "自管廊工程竣工验收后六个月内，向城乡规划主管部门报送有关竣工验收资料", .require⟩
theorem cases_f63c41f8068a_14 : Cases norm_f63c41f8068a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　入廊的各管线单位应当办理管线入廊建设手续。 -/
def norm_f63c41f8068a_17 : Norm := ⟨"入廊的各管线单位", "办理管线入廊建设手续", .require⟩
theorem cases_f63c41f8068a_17 : Cases norm_f63c41f8068a_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　管廊运营管理单位应当建立健全信息管理系统和信息资源共享机制，实现地下管网运行状况的可视化管理。 -/
def norm_f63c41f8068a_21 : Norm := ⟨"管廊运营管理单位", "建立健全信息管理系统和信息资源共享机制，实现地下管网运行状况的可视化管理", .require⟩
theorem cases_f63c41f8068a_21 : Cases norm_f63c41f8068a_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设行政管理部门应当会同相关部门，按照管廊建设单位提供的管廊信息，依据相关技术标准和规范，确定安全保护区，向社会公布，并设置安全警示标识。 -/
def norm_f63c41f8068a_25 : Norm := ⟨"建设行政管理部门", "会同相关部门，按照管廊建设单位提供的管廊信息，依据相关技术标准和规范，确定安全保护区，向社会公布，并设置安全警示标识", .require⟩
theorem cases_f63c41f8068a_25 : Cases norm_f63c41f8068a_25 .aligned .opposed := obligation _ _

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
-/
/- 原文节选　第七条　城市管理综合执法人员应当依法取得行政执法资格，方可从事执法活动。 -/
def norm_8915c30b0427_7 : Norm := ⟨"城市管理综合执法人员", "依法取得行政执法资格，方可从事执法活动", .require⟩
theorem cases_8915c30b0427_7 : Cases norm_8915c30b0427_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市管理综合执法部门应当依照本条例的规定和相关程序实施行政检查、行政处罚、行政强制等执法行为。 -/
def norm_8915c30b0427_14 : Norm := ⟨"城市管理综合执法部门", "依照本条例的规定和相关程序实施行政检查、行政处罚、行政强制等执法行为", .require⟩
theorem cases_8915c30b0427_14 : Cases norm_8915c30b0427_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市管理综合执法人员应当运用执法记录仪、视频监控等方式，对现场执法活动实行全过程记录。 -/
def norm_8915c30b0427_18 : Norm := ⟨"城市管理综合执法人员", "运用执法记录仪、视频监控等方式，对现场执法活动实行全过程记录", .require⟩
theorem cases_8915c30b0427_18 : Cases norm_8915c30b0427_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理综合执法部门应当将综合执法事项纳入城市网格化管理，建立执法日常巡查制度，加强重点区域、重点路段、重点时段的执法巡查，对发现的违法行为及时制止和查处。 -/
def norm_8915c30b0427_19 : Norm := ⟨"城市管理综合执法部门", "将综合执法事项纳入城市网格化管理，建立执法日常巡查制度，加强重点区域、重点路段、重点时段的执法巡查，对发现的违法行为及时制止和查处", .require⟩
theorem cases_8915c30b0427_19 : Cases norm_8915c30b0427_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市管理综合执法部门应当建立权力、责任清单，并向社会公开职能职责、执法依据、处罚标准、执法流程、监督途径，自觉接受社会监督。 -/
def norm_8915c30b0427_35 : Norm := ⟨"城市管理综合执法部门", "建立权力、责任清单，并向社会公开职能职责、执法依据、处罚标准、执法流程、监督途径，自觉接受社会监督", .require⟩
theorem cases_8915c30b0427_35 : Cases norm_8915c30b0427_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市管理综合执法部门应当建立健全重大行政处罚法制审核制度，实行执法监督检查、评议考核、督办督察、责任追究等监督制度，规范城市管理综合执法人员依法履行职责。 -/
def norm_8915c30b0427_36 : Norm := ⟨"城市管理综合执法部门", "建立健全重大行政处罚法制审核制度，实行执法监督检查、评议考核、督办督察、责任追究等监督制度，规范城市管理综合执法人员依法履行职责", .require⟩
theorem cases_8915c30b0427_36 : Cases norm_8915c30b0427_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城市管理综合执法部门应当建立健全投诉、举报制度，向社会公布投诉、举报电话、信箱、电子邮箱、微信公众号。 -/
def norm_8915c30b0427_37 : Norm := ⟨"城市管理综合执法部门", "建立健全投诉、举报制度，向社会公布投诉、举报电话、信箱、电子邮箱、微信公众号", .require⟩
theorem cases_8915c30b0427_37 : Cases norm_8915c30b0427_37 .aligned .opposed := obligation _ _

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
-/
/- 原文节选　第十八条　城市绿地行政主管部门应当会同自然资源、公安、城市管理综合执法等部门，建立绿地管理日常巡查、信息共享、案情通报、案件移送等制度和机制，依法查处破坏城市绿地的违法行为。 -/
def norm_096385870b5a_18 : Norm := ⟨"城市绿地行政主管部门", "会同自然资源、公安、城市管理综合执法等部门，建立绿地管理日常巡查、信息共享、案情通报、案件移送等制度和机制，依法查处破坏城市绿地的违法行为", .require⟩
theorem cases_096385870b5a_18 : Cases norm_096385870b5a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市绿地行政主管部门应当根据城市绿地建设标准规范，结合本辖区实际，制定城市绿地养护管理技术规范。 -/
def norm_096385870b5a_20 : Norm := ⟨"城市绿地行政主管部门", "根据城市绿地建设标准规范，结合本辖区实际，制定城市绿地养护管理技术规范", .require⟩
theorem cases_096385870b5a_20 : Cases norm_096385870b5a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市绿地行政主管部门应当加强城市绿地内古树名木的保护管理。 -/
def norm_096385870b5a_27 : Norm := ⟨"城市绿地行政主管部门", "加强城市绿地内古树名木的保护管理", .require⟩
theorem cases_096385870b5a_27 : Cases norm_096385870b5a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市园林绿化部门应当组织开展城市绿地植物病虫害和疫情监测，指导养护管理责任人做好植物病虫害防治和疫情处置工作。 -/
def norm_096385870b5a_28 : Norm := ⟨"城市园林绿化部门", "组织开展城市绿地植物病虫害和疫情监测，指导养护管理责任人做好植物病虫害防治和疫情处置工作", .require⟩
theorem cases_096385870b5a_28 : Cases norm_096385870b5a_28 .aligned .opposed := obligation _ _

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
-/
/- 原文节选　第二十一条　城镇再生水运营单位不得擅自减少或者停止再生水的供应。 -/
def norm_fb37517ae2c8_21 : Norm := ⟨"城镇再生水运营单位", "擅自减少或者停止再生水的供应", .forbid⟩
theorem cases_fb37517ae2c8_21 : Cases norm_fb37517ae2c8_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　城镇再生水运营单位应当编制城镇再生水利用突发事件应急预案，报住房城乡建设主管部门备案。 -/
def norm_fb37517ae2c8_30 : Norm := ⟨"城镇再生水运营单位", "编制城镇再生水利用突发事件应急预案，报住房城乡建设主管部门备案", .require⟩
theorem cases_fb37517ae2c8_30 : Cases norm_fb37517ae2c8_30 .aligned .opposed := obligation _ _

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
-/
/- 原文节选　第二十七条　市人民政府应当向市人民代表大会常务委员会报告平台诉求办理情况。 -/
def norm_6a8630801f77_27 : Norm := ⟨"市人民政府", "向市人民代表大会常务委员会报告平台诉求办理情况", .require⟩
theorem cases_6a8630801f77_27 : Cases norm_6a8630801f77_27 .aligned .opposed := obligation _ _

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
-/
/- 原文节选　第十三条　景泰县人民政府应当根据城址保护需要，组织实施城址生态环境修复、河道清理、防洪治理、村庄建设、道路建设，恢复城址自然风貌和历史风貌。 -/
def norm_375f46d7720c_13 : Norm := ⟨"景泰县人民政府", "根据城址保护需要，组织实施城址生态环境修复、河道清理、防洪治理、村庄建设、道路建设，恢复城址自然风貌和历史风貌", .require⟩
theorem cases_375f46d7720c_13 : Cases norm_375f46d7720c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　景泰县人民政府文物行政部门应当协助相关考古发掘机构做好永泰城址及周边相关遗存的考古调查、勘探和发掘。 -/
def norm_375f46d7720c_14 : Norm := ⟨"景泰县人民政府文物行政部门", "协助相关考古发掘机构做好永泰城址及周边相关遗存的考古调查、勘探和发掘", .require⟩
theorem cases_375f46d7720c_14 : Cases norm_375f46d7720c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　景泰县人民政府文物行政部门应当会同有关部门，对永泰城址本体及周边遗存进行地质环境调查和分析，按照永泰城址文物保护规划开展地质灾害防治，消除隐患，确保城址安全。 -/
def norm_375f46d7720c_15 : Norm := ⟨"景泰县人民政府文物行政部门", "会同有关部门，对永泰城址本体及周边遗存进行地质环境调查和分析，按照永泰城址文物保护规划开展地质灾害防治，消除隐患，确保城址安全", .require⟩
theorem cases_375f46d7720c_15 : Cases norm_375f46d7720c_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　景泰县人民政府应当建立联席会议制度，定期研究永泰城址保护工作，落实保护责任。 -/
def norm_375f46d7720c_20 : Norm := ⟨"景泰县人民政府", "建立联席会议制度，定期研究永泰城址保护工作，落实保护责任", .require⟩
theorem cases_375f46d7720c_20 : Cases norm_375f46d7720c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　景泰县人民政府应当制定永泰城址保护应急预案，配备安防、消防、急救等设施和设备，定期组织应急演练。 -/
def norm_375f46d7720c_21 : Norm := ⟨"景泰县人民政府", "制定永泰城址保护应急预案，配备安防、消防、急救等设施和设备，定期组织应急演练", .require⟩
theorem cases_375f46d7720c_21 : Cases norm_375f46d7720c_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　景泰县人民政府文物行政部门应当会同相关部门制定城址民宿、餐饮饭店、商业店铺的管理办法，建立健全相应工作机制，规范经营行为。 -/
def norm_375f46d7720c_24 : Norm := ⟨"景泰县人民政府文物行政部门", "会同相关部门制定城址民宿、餐饮饭店、商业店铺的管理办法，建立健全相应工作机制，规范经营行为", .require⟩
theorem cases_375f46d7720c_24 : Cases norm_375f46d7720c_24 .aligned .opposed := obligation _ _

/- 《白银市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04267581e5fc0
-/
/- 原文节选　第七条　单位和个人应当自觉参加爱国卫生活动。 -/
def norm_e01d2490cd33_7 : Norm := ⟨"单位和个人", "自觉参加爱国卫生活动", .require⟩
theorem cases_e01d2490cd33_7 : Cases norm_e01d2490cd33_7 .aligned .opposed := obligation _ _

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
-/
/- 原文节选　第八条　市人民政府应当与黄河干流沿线的兰州市、甘南藏族自治州、临夏回族自治州（以下简称“三市（州）”）人民政府建立区域协同机制，共同推进黄河文化保护传承弘扬工作。 -/
def norm_4f6fbe856662_8 : Norm := ⟨"市人民政府", "与黄河干流沿线的兰州市、甘南藏族自治州、临夏回族自治州（以下简称“三市（州）”）人民政府建立区域协同机制，共同推进黄河文化保护传承弘扬工作", .require⟩
theorem cases_4f6fbe856662_8 : Cases norm_4f6fbe856662_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当根据保护需要设置黄河文化保护标识、标志牌。 -/
def norm_4f6fbe856662_12 : Norm := ⟨"市人民政府", "根据保护需要设置黄河文化保护标识、标志牌", .require⟩
theorem cases_4f6fbe856662_12 : Cases norm_4f6fbe856662_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府有关部门应当加强与三市（州）人民政府有关部门的执法协作，建立跨区域执法协调机制，健全信息共享、线索互移、联合调查等协作方式，实现跨区域联合执法。 -/
def norm_4f6fbe856662_43 : Norm := ⟨"市人民政府有关部门", "加强与三市（州）人民政府有关部门的执法协作，建立跨区域执法协调机制，健全信息共享、线索互移、联合调查等协作方式，实现跨区域联合执法", .require⟩
theorem cases_4f6fbe856662_43 : Cases norm_4f6fbe856662_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民代表大会常务委员会应当加强与三市（州）人民代表大会常务委员会的区域合作，充分发挥协商合作机制作用，联动开展立法、执法检查、视察、专题调研等活动，加强对黄河文化保护传承弘扬情况以及相关法律法规实施情况的监督。 -/
def norm_4f6fbe856662_44 : Norm := ⟨"市人民代表大会常务委员会", "加强与三市（州）人民代表大会常务委员会的区域合作，充分发挥协商合作机制作用，联动开展立法、执法检查、视察、专题调研等活动，加强对黄河文化保护传承弘扬情况以及相关法律法规实施情况的监督", .require⟩
theorem cases_4f6fbe856662_44 : Cases norm_4f6fbe856662_44 .aligned .opposed := obligation _ _

end LocalLaw.Duty
