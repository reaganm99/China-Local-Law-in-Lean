import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《克拉玛依市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
-/
/- 原文节选　第五十五条　调查委员会应当向市人民代表大会提出调查报告。 -/
def norm_7867c84ff0fc_55 : Norm := ⟨"调查委员会", "向市人民代表大会提出调查报告", .require⟩
theorem cases_7867c84ff0fc_55 : Cases norm_7867c84ff0fc_55 .aligned .opposed := obligation _ _

/- 《克拉玛依市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
-/
/- 原文节选　第十六条　区人民政府应当建立由区城市管理、公安、农业农村、市场监管等部门参加的联合执法队伍，采取集中或分散的方式，开展养犬执法日常巡查，及时发现和查处违法养犬行为。 -/
def norm_04aa9fbc68e8_16 : Norm := ⟨"区人民政府", "建立由区城市管理、公安、农业农村、市场监管等部门参加的联合执法队伍，采取集中或分散的方式，开展养犬执法日常巡查，及时发现和查处违法养犬行为", .require⟩
theorem cases_04aa9fbc68e8_16 : Cases norm_04aa9fbc68e8_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　区人民政府应当开展流浪犬只的专项治理，支持执法队伍配备必要的专业抓捕工具和防护装备。 -/
def norm_04aa9fbc68e8_17 : Norm := ⟨"区人民政府", "开展流浪犬只的专项治理，支持执法队伍配备必要的专业抓捕工具和防护装备", .require⟩
theorem cases_04aa9fbc68e8_17 : Cases norm_04aa9fbc68e8_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市住房和城乡建设部门应当建立全市统一的养犬管理服务信息系统，为犬只免疫、养犬登记等管理工作提供便利。 -/
def norm_04aa9fbc68e8_18 : Norm := ⟨"市住房和城乡建设部门", "建立全市统一的养犬管理服务信息系统，为犬只免疫、养犬登记等管理工作提供便利", .require⟩
theorem cases_04aa9fbc68e8_18 : Cases norm_04aa9fbc68e8_18 .aligned .opposed := obligation _ _

/- 《克拉玛依市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197822ca036036a
-/
/- 原文节选　第十三条　农贸市场管理单位应当合理规划市场内的摊位布局，设置明显的农产品分区标识，督促经营者保持市场内环境卫生整洁以及良好的购物环境。 -/
def norm_a2056ca709d1_13 : Norm := ⟨"农贸市场管理单位", "合理规划市场内的摊位布局，设置明显的农产品分区标识，督促经营者保持市场内环境卫生整洁以及良好的购物环境", .require⟩
theorem cases_a2056ca709d1_13 : Cases norm_a2056ca709d1_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　农贸市场管理单位应当加强市场范围内车辆的管理。 -/
def norm_a2056ca709d1_15 : Norm := ⟨"农贸市场管理单位", "加强市场范围内车辆的管理", .require⟩
theorem cases_a2056ca709d1_15 : Cases norm_a2056ca709d1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市场监督管理部门应当会同其他有关部门，制定农贸市场联合监督检查制度，确定年度联合监督检查计划，对农贸市场食品安全、环境卫生、公共安全、经营秩序等情况开展监督检查。 -/
def norm_a2056ca709d1_17 : Norm := ⟨"市场监督管理部门", "会同其他有关部门，制定农贸市场联合监督检查制度，确定年度联合监督检查计划，对农贸市场食品安全、环境卫生、公共安全、经营秩序等情况开展监督检查", .require⟩
theorem cases_a2056ca709d1_17 : Cases norm_a2056ca709d1_17 .aligned .opposed := obligation _ _

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
-/
/- 原文节选　第九条　市人民代表大会及其常务委员会应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法。 -/
def norm_cfaec50ad22c_9 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法", .require⟩
theorem cases_cfaec50ad22c_9 : Cases norm_cfaec50ad22c_9 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　常务委员会工作机构应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_cfaec50ad22c_50 : Norm := ⟨"常务委员会工作机构", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_cfaec50ad22c_50 : Cases norm_cfaec50ad22c_50 .aligned .opposed := obligation _ _

/- 《克拉玛依市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fe2a75f41e83
-/
/- 原文节选　第十五条　市人民政府应当依据城市总体规划以及国民经济和社会发展规划制定近期建设规划，并与土地利用总体规划相衔接，报总体规划审批机关备案。 -/
def norm_19c1c03c1a7a_15 : Norm := ⟨"市人民政府", "依据城市总体规划以及国民经济和社会发展规划制定近期建设规划，并与土地利用总体规划相衔接，报总体规划审批机关备案", .require⟩
theorem cases_19c1c03c1a7a_15 : Cases norm_19c1c03c1a7a_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府应当建立城乡规划督察制度，加强对城乡规划编制、实施、修改和违法建设查处等情况的监督检查，定期对督查的情况进行通报。 -/
def norm_19c1c03c1a7a_31 : Norm := ⟨"市人民政府", "建立城乡规划督察制度，加强对城乡规划编制、实施、修改和违法建设查处等情况的监督检查，定期对督查的情况进行通报", .require⟩
theorem cases_19c1c03c1a7a_31 : Cases norm_19c1c03c1a7a_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市自然资源主管部门应当完善城乡规划的社会参与机制，公开相关信息，接受公众监督。 -/
def norm_19c1c03c1a7a_32 : Norm := ⟨"市自然资源主管部门", "完善城乡规划的社会参与机制，公开相关信息，接受公众监督", .require⟩
theorem cases_19c1c03c1a7a_32 : Cases norm_19c1c03c1a7a_32 .aligned .opposed := obligation _ _

/- 《克拉玛依市城区蚊虫治理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8d1b4ce4b40
-/
/- 原文节选　第四条　区人民政府应当组织有关部门在蚊幼虫孳生地、户外人员密集场所，采取设置诱（灭）蚊灯、粘蚊纸，种植驱蚊植物等方式，实现物理防治蚊虫的效果。 -/
def norm_b112665c6913_4 : Norm := ⟨"区人民政府", "组织有关部门在蚊幼虫孳生地、户外人员密集场所，采取设置诱（灭）蚊灯、粘蚊纸，种植驱蚊植物等方式，实现物理防治蚊虫的效果", .require⟩
theorem cases_b112665c6913_4 : Cases norm_b112665c6913_4 .aligned .opposed := obligation _ _

/- 《克拉玛依市城区路面防滑规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e646cd337c
-/
/- 原文节选　第五条　城区路面防滑责任单位应当在冬季及其他极端天气情况下，及时清除责任区内路面积水、积雪、积冰，或者采取其他防滑措施，保障行人安全通行。 -/
def norm_e9449ab6540f_5 : Norm := ⟨"城区路面防滑责任单位", "在冬季及其他极端天气情况下，及时清除责任区内路面积水、积雪、积冰，或者采取其他防滑措施，保障行人安全通行", .require⟩
theorem cases_e9449ab6540f_5 : Cases norm_e9449ab6540f_5 .aligned .opposed := obligation _ _

/- 《克拉玛依市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192aebe00557a3e
-/
/- 原文节选　第十八条　公园广场主管部门应当定期对公园广场内的场馆、公共厕所、道路、绿地，以及照明、监控、游乐设施、体育健身器材、休憩座椅等配套设施设备，进行监督检查，督促公园广场管理机构及时维修、更换，确保满足正常使用需求。 -/
def norm_1ef173631a3d_18 : Norm := ⟨"公园广场主管部门", "定期对公园广场内的场馆、公共厕所、道路、绿地，以及照明、监控、游乐设施、体育健身器材、休憩座椅等配套设施设备，进行监督检查，督促公园广场管理机构及时维修、更换，确保满足正常使用需求", .require⟩
theorem cases_1ef173631a3d_18 : Cases norm_1ef173631a3d_18 .aligned .opposed := obligation _ _

/- 《克拉玛依市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ec963105880
-/
/- 原文节选　第八条　市人民政府应当组织市自然资源主管部门和城市绿化主管部门等共同编制城市绿地系统规划，纳入国土空间规划。 -/
def norm_bf6d1108ee5d_8 : Norm := ⟨"市人民政府", "组织市自然资源主管部门和城市绿化主管部门等共同编制城市绿地系统规划，纳入国土空间规划", .require⟩
theorem cases_bf6d1108ee5d_8 : Cases norm_bf6d1108ee5d_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市城市绿化主管部门应当根据国家和自治区的相关规定，制定本市城市绿地养护管理标准，加强技术指导，定期对养护管理情况进行检查。 -/
def norm_bf6d1108ee5d_18 : Norm := ⟨"市城市绿化主管部门", "根据国家和自治区的相关规定，制定本市城市绿地养护管理标准，加强技术指导，定期对养护管理情况进行检查", .require⟩
theorem cases_bf6d1108ee5d_18 : Cases norm_bf6d1108ee5d_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自占用城市绿化用地。 -/
def norm_bf6d1108ee5d_20 : Norm := ⟨"任何单位和个人", "擅自占用城市绿化用地", .forbid⟩
theorem cases_bf6d1108ee5d_20 : Cases norm_bf6d1108ee5d_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　区城市绿化主管部门应当加强对五十年以上树木后备资源或者具有历史价值、纪念意义树木的管理和保护，做好调查、登记、认定和建档工作，设立标志，落实养护管理责任。 -/
def norm_bf6d1108ee5d_27 : Norm := ⟨"区城市绿化主管部门", "加强对五十年以上树木后备资源或者具有历史价值、纪念意义树木的管理和保护，做好调查、登记、认定和建档工作，设立标志，落实养护管理责任", .require⟩
theorem cases_bf6d1108ee5d_27 : Cases norm_bf6d1108ee5d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　区城市绿化主管部门应当建立日常绿化巡查机制，及时处置城市绿化违法行为，加强对各类绿化工程质量和施工安全监督。 -/
def norm_bf6d1108ee5d_28 : Norm := ⟨"区城市绿化主管部门", "建立日常绿化巡查机制，及时处置城市绿化违法行为，加强对各类绿化工程质量和施工安全监督", .require⟩
theorem cases_bf6d1108ee5d_28 : Cases norm_bf6d1108ee5d_28 .aligned .opposed := obligation _ _

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
-/
/- 原文节选　第十六条　公安机关交通管理部门应当在学校、幼儿园上下学时段对周边城市道路机动车、非机动车、行人采取疏导、限制通行等措施，学校、幼儿园予以协助。 -/
def norm_d722b24661b9_16 : Norm := ⟨"公安机关交通管理部门", "在学校、幼儿园上下学时段对周边城市道路机动车、非机动车、行人采取疏导、限制通行等措施，学校、幼儿园予以协助", .require⟩
theorem cases_d722b24661b9_16 : Cases norm_d722b24661b9_16 .aligned .opposed := obligation _ _

/- 《克拉玛依市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017698bbf7cc2ab5
-/
/- 原文节选　第九条　市生态环境部门应当建设全市大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本市的大气环境质量、大气环境监测、突发大气环境事件等信息。 -/
def norm_d3d6930a6fa9_9 : Norm := ⟨"市生态环境部门", "建设全市大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本市的大气环境质量、大气环境监测、突发大气环境事件等信息", .require⟩
theorem cases_d3d6930a6fa9_9 : Cases norm_d3d6930a6fa9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市生态环境部门应当依法商有关部门确定本市的重点排污单位名录，每年向社会公布。 -/
def norm_d3d6930a6fa9_11 : Norm := ⟨"市生态环境部门", "依法商有关部门确定本市的重点排污单位名录，每年向社会公布", .require⟩
theorem cases_d3d6930a6fa9_11 : Cases norm_d3d6930a6fa9_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当积极推进气代煤、电代煤工作，推广清洁能源的使用，逐步减少大气污染物排放量。 -/
def norm_d3d6930a6fa9_15 : Norm := ⟨"市人民政府", "积极推进气代煤、电代煤工作，推广清洁能源的使用，逐步减少大气污染物排放量", .require⟩
theorem cases_d3d6930a6fa9_15 : Cases norm_d3d6930a6fa9_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当推广使用节能与新能源汽车，规划建设充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车等行业用车和公务用车，优先选用节能与新能源汽车。 -/
def norm_d3d6930a6fa9_21 : Norm := ⟨"市人民政府", "推广使用节能与新能源汽车，规划建设充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车等行业用车和公务用车，优先选用节能与新能源汽车", .require⟩
theorem cases_d3d6930a6fa9_21 : Cases norm_d3d6930a6fa9_21 .aligned .opposed := obligation _ _

/- 《克拉玛依市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dceccba134054
-/
/- 原文节选　第七条　市数字化发展部门应当根据数字新疆建设要求，按照突出特色、适度超前的原则，会同有关部门编制智慧城市发展规划，报市人民政府批准后实施，并建立动态调整机制。 -/
def norm_5c48229f8231_7 : Norm := ⟨"市数字化发展部门", "根据数字新疆建设要求，按照突出特色、适度超前的原则，会同有关部门编制智慧城市发展规划，报市人民政府批准后实施，并建立动态调整机制", .require⟩
theorem cases_5c48229f8231_7 : Cases norm_5c48229f8231_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当加快城市大数据平台建设，推进公共数据资源的统一、集约、安全、高效管理。 -/
def norm_5c48229f8231_10 : Norm := ⟨"市人民政府", "加快城市大数据平台建设，推进公共数据资源的统一、集约、安全、高效管理", .require⟩
theorem cases_5c48229f8231_10 : Cases norm_5c48229f8231_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　数字化发展部门应当会同有关部门提升“一网通办”效能，深化“一网统管”建设，提高“一网协同”应用，逐步实现数据信息“一次采集、多方共享”。 -/
def norm_5c48229f8231_22 : Norm := ⟨"数字化发展部门", "会同有关部门提升“一网通办”效能，深化“一网统管”建设，提高“一网协同”应用，逐步实现数据信息“一次采集、多方共享”", .require⟩
theorem cases_5c48229f8231_22 : Cases norm_5c48229f8231_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市数字化发展部门应当建立智慧城市安全评价机制，组织开展数据平台和应用场景建设的信息安全评估论证，督促指导相关单位履行数据安全保护义务。 -/
def norm_5c48229f8231_32 : Norm := ⟨"市数字化发展部门", "建立智慧城市安全评价机制，组织开展数据平台和应用场景建设的信息安全评估论证，督促指导相关单位履行数据安全保护义务", .require⟩
theorem cases_5c48229f8231_32 : Cases norm_5c48229f8231_32 .aligned .opposed := obligation _ _

/- 《克拉玛依市石油工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc612ca9d102d
-/
/- 原文节选　第十一条　市工业和信息化主管部门应当会同市文物部门组织开展石油工业遗产普查。 -/
def norm_14f25fe57614_11 : Norm := ⟨"市工业和信息化主管部门", "会同市文物部门组织开展石油工业遗产普查", .require⟩
theorem cases_14f25fe57614_11 : Cases norm_14f25fe57614_11 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市工业和信息化主管部门应当根据普查结果和报告、申报、推荐等情况，征求石油工业遗产所有权人意见后，组织石油工业遗产保护专家委员会成员进行评审，提出石油工业遗产建议名录，并征求社会公众意见，报市人民政府批准、公布。 -/
def norm_14f25fe57614_16 : Norm := ⟨"市工业和信息化主管部门", "根据普查结果和报告、申报、推荐等情况，征求石油工业遗产所有权人意见后，组织石油工业遗产保护专家委员会成员进行评审，提出石油工业遗产建议名录，并征求社会公众意见，报市人民政府批准、公布", .require⟩
theorem cases_14f25fe57614_16 : Cases norm_14f25fe57614_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市工业和信息化主管部门应当与石油工业遗产保护单位、保护区内的保护责任人签订保护协议，明确相关权利与义务。 -/
def norm_14f25fe57614_19 : Norm := ⟨"市工业和信息化主管部门", "与石油工业遗产保护单位、保护区内的保护责任人签订保护协议，明确相关权利与义务", .require⟩
theorem cases_14f25fe57614_19 : Cases norm_14f25fe57614_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　区工业和信息化主管部门应当对辖区内石油工业遗产保护情况进行巡查、检查、评估，及时查处和纠正违法行为。 -/
def norm_14f25fe57614_21 : Norm := ⟨"区工业和信息化主管部门", "对辖区内石油工业遗产保护情况进行巡查、检查、评估，及时查处和纠正违法行为", .require⟩
theorem cases_14f25fe57614_21 : Cases norm_14f25fe57614_21 .aligned .opposed := obligation _ _

end LocalLaw.Duty
