import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《秦皇岛市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191695cebe23a08
-/
/- 原文节选　第八条　城乡规划主管部门应当依据城市总体规划和综合交通体系规划以及交通需求情况，会同公安、发展改革、城乡建设、国土资源、城市管理、房产管理、交通运输等主管部门科学编制停车场专项规划，并报请本级人民政府批准后实施。 -/
def norm_3a606ca755fe_8 : Norm := ⟨"城乡规划主管部门", "依据城市总体规划和综合交通体系规划以及交通需求情况，会同公安、发展改革、城乡建设、国土资源、城市管理、房产管理、交通运输等主管部门科学编制停车场专项规划，并报请本级人民政府批准后实施", .require⟩
theorem cases_3a606ca755fe_8 : Cases norm_3a606ca755fe_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城乡规划主管部门应当会同有关部门，根据本市交通发展和停车需求变化，对建筑物配建车位标准及时作出调整。 -/
def norm_3a606ca755fe_9 : Norm := ⟨"市城乡规划主管部门", "会同有关部门，根据本市交通发展和停车需求变化，对建筑物配建车位标准及时作出调整", .require⟩
theorem cases_3a606ca755fe_9 : Cases norm_3a606ca755fe_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市城乡建设主管部门应当会同公安、发展改革、城乡规划、国土资源、城市管理、房产管理、交通运输、消防等主管部门，根据国家规范和标准，结合本市实际情况，细化公共停车场设置的技术规范，报请市人民政府批准后实施。 -/
def norm_3a606ca755fe_10 : Norm := ⟨"市城乡建设主管部门", "会同公安、发展改革、城乡规划、国土资源、城市管理、房产管理、交通运输、消防等主管部门，根据国家规范和标准，结合本市实际情况，细化公共停车场设置的技术规范，报请市人民政府批准后实施", .require⟩
theorem cases_3a606ca755fe_10 : Cases norm_3a606ca755fe_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　行政审批主管部门以及其他有关部门应当简化公共停车场建设项目的审批、核准等有关程序。 -/
def norm_3a606ca755fe_12 : Norm := ⟨"行政审批主管部门以及其他有关部门", "简化公共停车场建设项目的审批、核准等有关程序", .require⟩
theorem cases_3a606ca755fe_12 : Cases norm_3a606ca755fe_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　城乡建设主管部门应当会同有关部门，负责停车场建设项目以及附属设施的竣工验收工作。 -/
def norm_3a606ca755fe_13 : Norm := ⟨"城乡建设主管部门", "会同有关部门，负责停车场建设项目以及附属设施的竣工验收工作", .require⟩
theorem cases_3a606ca755fe_13 : Cases norm_3a606ca755fe_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公安机关应当会同有关部门，每年根据道路交通状况、周边车辆停放需求等情况，对设置的道路停车泊位进行评估，并按照评估结果对道路停车泊位进行调整。 -/
def norm_3a606ca755fe_16 : Norm := ⟨"公安机关", "会同有关部门，每年根据道路交通状况、周边车辆停放需求等情况，对设置的道路停车泊位进行评估，并按照评估结果对道路停车泊位进行调整", .require⟩
theorem cases_3a606ca755fe_16 : Cases norm_3a606ca755fe_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　停车场经营者应当依法办理工商、税务登记手续，并自停车场投入使用之日的五日前向所在县（区）公安机关备案。 -/
def norm_3a606ca755fe_22 : Norm := ⟨"停车场经营者", "依法办理工商、税务登记手续，并自停车场投入使用之日的五日前向所在县（区）公安机关备案", .require⟩
theorem cases_3a606ca755fe_22 : Cases norm_3a606ca755fe_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市公安机关应当会同城乡规划、城乡建设、城市管理等有关主管部门，对全市停车场设置情况定期组织普查，并将普查结果及时向社会公布。 -/
def norm_3a606ca755fe_24 : Norm := ⟨"市公安机关", "会同城乡规划、城乡建设、城市管理等有关主管部门，对全市停车场设置情况定期组织普查，并将普查结果及时向社会公布", .require⟩
theorem cases_3a606ca755fe_24 : Cases norm_3a606ca755fe_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　价格主管部门应当按照科学配置资源、合理调节供求、规范管理收益的原则，综合考虑区域位置、停车场设施等级、停放时段、服务条件、供求关系等因素，制定差别化停车服务收费标准，实行政府定价、政府指导价和市场调节价。 -/
def norm_3a606ca755fe_25 : Norm := ⟨"价格主管部门", "按照科学配置资源、合理调节供求、规范管理收益的原则，综合考虑区域位置、停车场设施等级、停放时段、服务条件、供求关系等因素，制定差别化停车服务收费标准，实行政府定价、政府指导价和市场调节价", .require⟩
theorem cases_3a606ca755fe_25 : Cases norm_3a606ca755fe_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自将按照规划要求建设的停车场改作他用或者减少停车泊位数量。 -/
def norm_3a606ca755fe_29 : Norm := ⟨"任何单位和个人", "擅自将按照规划要求建设的停车场改作他用或者减少停车泊位数量", .forbid⟩
theorem cases_3a606ca755fe_29 : Cases norm_3a606ca755fe_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十条　任何单位和个人不得擅自在道路上和其他公共区域以及未取得专属使用权的车位上设置地桩、地锁等障碍物。 -/
def norm_3a606ca755fe_30 : Norm := ⟨"任何单位和个人", "擅自在道路上和其他公共区域以及未取得专属使用权的车位上设置地桩、地锁等障碍物", .forbid⟩
theorem cases_3a606ca755fe_30 : Cases norm_3a606ca755fe_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　各县（区）房产管理主管部门应当依照物业管理法律、法规的相关规定对住宅小区专用停车场实施监督管理。 -/
def norm_3a606ca755fe_31 : Norm := ⟨"各县（区）房产管理主管部门", "依照物业管理法律、法规的相关规定对住宅小区专用停车场实施监督管理", .require⟩
theorem cases_3a606ca755fe_31 : Cases norm_3a606ca755fe_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　公安机关应当建立停车场信息管理和发布系统，推广应用智能停车诱导系统，实时公布停车场的位置分布、经营者、泊位数量、使用情况和收费标准等信息。 -/
def norm_3a606ca755fe_32 : Norm := ⟨"公安机关", "建立停车场信息管理和发布系统，推广应用智能停车诱导系统，实时公布停车场的位置分布、经营者、泊位数量、使用情况和收费标准等信息", .require⟩
theorem cases_3a606ca755fe_32 : Cases norm_3a606ca755fe_32 .aligned .opposed := obligation _ _

/- 《秦皇岛市入海河流污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9074a5584b40
-/
/- 原文节选　第九条　市人民政府应当建立健全入海河流生态保护补偿机制，推动受益地区与保护生态地区、流域下游与上游通过资金补偿、对口协作、产业转移、人才培训、共建园区等方式建立横向补偿关系。 -/
def norm_81b68c1c9d14_9 : Norm := ⟨"市人民政府", "建立健全入海河流生态保护补偿机制，推动受益地区与保护生态地区、流域下游与上游通过资金补偿、对口协作、产业转移、人才培训、共建园区等方式建立横向补偿关系", .require⟩
theorem cases_81b68c1c9d14_9 : Cases norm_81b68c1c9d14_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　生态环境主管部门应当依法依规将企业事业单位和其他生产经营者的污染入海河流环境违法信息记入社会诚信档案，纳入全国信用信息共享平台，实行失信联合惩戒。 -/
def norm_81b68c1c9d14_10 : Norm := ⟨"生态环境主管部门", "依法依规将企业事业单位和其他生产经营者的污染入海河流环境违法信息记入社会诚信档案，纳入全国信用信息共享平台，实行失信联合惩戒", .require⟩
theorem cases_81b68c1c9d14_10 : Cases norm_81b68c1c9d14_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　入海河流流域范围内的企业事业单位和其他生产经营者应当保持污染防治设施的正常运行，如实记录污染防治设施的运行、维护和污染物排放等情况。 -/
def norm_81b68c1c9d14_18 : Norm := ⟨"入海河流流域范围内的企业事业单位和其他生产经营者", "保持污染防治设施的正常运行，如实记录污染防治设施的运行、维护和污染物排放等情况", .require⟩
theorem cases_81b68c1c9d14_18 : Cases norm_81b68c1c9d14_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级人民政府应当根据污染防治要求，加强粉浆水、海产品加工废水、洗姜水等季节性污水处理能力建设，引导相关企业和其他生产经营者进行集中加工清洗和污水处理，并对行政区域内的季节性污水非法排放行为进行专项治理。 -/
def norm_81b68c1c9d14_19 : Norm := ⟨"县级人民政府", "根据污染防治要求，加强粉浆水、海产品加工废水、洗姜水等季节性污水处理能力建设，引导相关企业和其他生产经营者进行集中加工清洗和污水处理，并对行政区域内的季节性污水非法排放行为进行专项治理", .require⟩
theorem cases_81b68c1c9d14_19 : Cases norm_81b68c1c9d14_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当建立健全入海河流保洁责任制，建立入海河流常态化巡查制度，完善沿河区域生活垃圾收集、转运、处理设施，防止垃圾外溢、长时间堆放、违规填埋、违规倾倒。 -/
def norm_81b68c1c9d14_23 : Norm := ⟨"各级人民政府", "建立健全入海河流保洁责任制，建立入海河流常态化巡查制度，完善沿河区域生活垃圾收集、转运、处理设施，防止垃圾外溢、长时间堆放、违规填埋、违规倾倒", .require⟩
theorem cases_81b68c1c9d14_23 : Cases norm_81b68c1c9d14_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当推动与相邻地市建立联席会商、信息共享和联防共治机制，共同做好滦河、青龙河、石河水域污染防治工作。 -/
def norm_81b68c1c9d14_30 : Norm := ⟨"市人民政府", "推动与相邻地市建立联席会商、信息共享和联防共治机制，共同做好滦河、青龙河、石河水域污染防治工作", .require⟩
theorem cases_81b68c1c9d14_30 : Cases norm_81b68c1c9d14_30 .aligned .opposed := obligation _ _

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
-/
/- 原文节选　第十七条　地方性法规草案的起草单位应当成立起草工作领导小组，按照年度立法计划要求的时间完成起草任务。 -/
def norm_cc8a510eee99_17 : Norm := ⟨"地方性法规草案的起草单位", "成立起草工作领导小组，按照年度立法计划要求的时间完成起草任务", .require⟩
theorem cases_cc8a510eee99_17 : Cases norm_cc8a510eee99_17 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　市人民代表大会及其常务委员会应当根据需要适时修改或者废止有关地方性法规。 -/
def norm_cc8a510eee99_61 : Norm := ⟨"市人民代表大会及其常务委员会", "根据需要适时修改或者废止有关地方性法规", .require⟩
theorem cases_cc8a510eee99_61 : Cases norm_cc8a510eee99_61 .aligned .opposed := obligation _ _

/- 《秦皇岛市国际一流旅游城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecff9614c4676
-/
/- 原文节选　第四条　市人民政府应当组织编制国际一流旅游城市发展规划和相关配套文件，将国际一流旅游城市建设工作纳入国民经济和社会发展规划。 -/
def norm_c2c9a1e27bee_4 : Norm := ⟨"市人民政府", "组织编制国际一流旅游城市发展规划和相关配套文件，将国际一流旅游城市建设工作纳入国民经济和社会发展规划", .require⟩
theorem cases_c2c9a1e27bee_4 : Cases norm_c2c9a1e27bee_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　旅游行业协会等相关行业组织应当加强行业服务和自律管理，制定行规行约和业内争议处理规则，在权益保护、纠纷处理等方面积极发挥作用。 -/
def norm_c2c9a1e27bee_7 : Norm := ⟨"旅游行业协会等相关行业组织", "加强行业服务和自律管理，制定行规行约和业内争议处理规则，在权益保护、纠纷处理等方面积极发挥作用", .require⟩
theorem cases_c2c9a1e27bee_7 : Cases norm_c2c9a1e27bee_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当加强国际友好城市和国际友好合作关系城市网络建设，深化与主要客源国家、“一带一路”沿线国家的交流合作，拓宽交流渠道，鼓励民间交往，吸引国际游客入境旅游和消费。 -/
def norm_c2c9a1e27bee_45 : Norm := ⟨"市人民政府", "加强国际友好城市和国际友好合作关系城市网络建设，深化与主要客源国家、“一带一路”沿线国家的交流合作，拓宽交流渠道，鼓励民间交往，吸引国际游客入境旅游和消费", .require⟩
theorem cases_c2c9a1e27bee_45 : Cases norm_c2c9a1e27bee_45 .aligned .opposed := obligation _ _

/- 《秦皇岛市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536e4eae3931
-/
/- 原文节选　第十九条　城镇排水与污水处理主管部门应当按照排水行为对城镇排水与污水处理设施安全运行和生态环境的影响程度，对排水户进行分级分类管理。 -/
def norm_fad214dbd945_19 : Norm := ⟨"城镇排水与污水处理主管部门", "按照排水行为对城镇排水与污水处理设施安全运行和生态环境的影响程度，对排水户进行分级分类管理", .require⟩
theorem cases_fad214dbd945_19 : Cases norm_fad214dbd945_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城镇排水与污水处理主管部门应当建立对城镇公共排水设施和城镇污水处理设施维护运营单位的监督管理制度，对设施运行维护、污泥处理处置等进行全过程监管，并将监督管理情况定期向社会公布。 -/
def norm_fad214dbd945_24 : Norm := ⟨"城镇排水与污水处理主管部门", "建立对城镇公共排水设施和城镇污水处理设施维护运营单位的监督管理制度，对设施运行维护、污泥处理处置等进行全过程监管，并将监督管理情况定期向社会公布", .require⟩
theorem cases_fad214dbd945_24 : Cases norm_fad214dbd945_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城镇污水处理设施维护运营单位应当按照法律法规和有关规定以及维护运营合同对污水处理设施进行维护运行，保证出水水质符合国家和地方规定的排放标准，并接受城镇排水与污水处理主管部门、生态环境主管部门的监督检查。 -/
def norm_fad214dbd945_25 : Norm := ⟨"城镇污水处理设施维护运营单位", "按照法律法规和有关规定以及维护运营合同对污水处理设施进行维护运行，保证出水水质符合国家和地方规定的排放标准，并接受城镇排水与污水处理主管部门、生态环境主管部门的监督检查", .require⟩
theorem cases_fad214dbd945_25 : Cases norm_fad214dbd945_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城镇污水处理设施维护运营单位和污泥处理处置单位应当遵循稳定化、无害化和资源化的原则安全处理处置污泥，保证处理处置后的污泥符合国家有关标准，对产生的污泥以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并按照城镇排水与污水处理主管部门、生态环境主管部门的要求定期报告。 -/
def norm_fad214dbd945_27 : Norm := ⟨"城镇污水处理设施维护运营单位和污泥处理处置单位", "遵循稳定化、无害化和资源化的原则安全处理处置污泥，保证处理处置后的污泥符合国家有关标准，对产生的污泥以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并按照城镇排水与污水处理主管部门、生态环境主管部门的要求定期报告", .require⟩
theorem cases_fad214dbd945_27 : Cases norm_fad214dbd945_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥。 -/
def norm_fad214dbd945_29 : Norm := ⟨"任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥", .forbid⟩
theorem cases_fad214dbd945_29 : Cases norm_fad214dbd945_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　城镇排水与污水处理主管部门应当按照城镇排水与污水处理规划，建设、改造再生水利用设施，提高再生水利用率。 -/
def norm_fad214dbd945_31 : Norm := ⟨"城镇排水与污水处理主管部门", "按照城镇排水与污水处理规划，建设、改造再生水利用设施，提高再生水利用率", .require⟩
theorem cases_fad214dbd945_31 : Cases norm_fad214dbd945_31 .aligned .opposed := obligation _ _

/- 《秦皇岛市山海关古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01831601f0002b59
-/
/- 原文节选　第四条　市人民政府应当加强对山海关古城保护工作的组织领导，统筹解决古城保护中的重大问题，依法对保护规划和保护名录的编制、调整等事项进行审核和监督指导。 -/
def norm_0dc296fb761a_4 : Norm := ⟨"市人民政府", "加强对山海关古城保护工作的组织领导，统筹解决古城保护中的重大问题，依法对保护规划和保护名录的编制、调整等事项进行审核和监督指导", .require⟩
theorem cases_0dc296fb761a_4 : Cases norm_0dc296fb761a_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　区人民政府应当依法组织编制《山海关历史文化名城保护规划》，经市人民政府审核同意，报送省人民政府审批。 -/
def norm_0dc296fb761a_9 : Norm := ⟨"区人民政府", "依法组织编制《山海关历史文化名城保护规划》，经市人民政府审核同意，报送省人民政府审批", .require⟩
theorem cases_0dc296fb761a_9 : Cases norm_0dc296fb761a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　区人民政府应当编制山海关古城保护名录。 -/
def norm_0dc296fb761a_10 : Norm := ⟨"区人民政府", "编制山海关古城保护名录", .require⟩
theorem cases_0dc296fb761a_10 : Cases norm_0dc296fb761a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　区人民政府应当依法加强对山海关古城历史文化街区的保护。 -/
def norm_0dc296fb761a_13 : Norm := ⟨"区人民政府", "依法加强对山海关古城历史文化街区的保护", .require⟩
theorem cases_0dc296fb761a_13 : Cases norm_0dc296fb761a_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　区人民政府应当依法明确历史建筑的保护责任人。 -/
def norm_0dc296fb761a_16 : Norm := ⟨"区人民政府", "依法明确历史建筑的保护责任人", .require⟩
theorem cases_0dc296fb761a_16 : Cases norm_0dc296fb761a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　区人民政府应当加强山海关古城民居改善与管理，制定古城民居管理办法，编制古城传统民居风貌导则，强化居住吸引力，延续古城居住功能，保持古城生活真实性和整体活力。 -/
def norm_0dc296fb761a_19 : Norm := ⟨"区人民政府", "加强山海关古城民居改善与管理，制定古城民居管理办法，编制古城传统民居风貌导则，强化居住吸引力，延续古城居住功能，保持古城生活真实性和整体活力", .require⟩
theorem cases_0dc296fb761a_19 : Cases norm_0dc296fb761a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　区人民政府应当制定应急处置预案，综合运用物防、人防、技防等手段，提高山海关古城的防灾减灾救灾能力。 -/
def norm_0dc296fb761a_23 : Norm := ⟨"区人民政府", "制定应急处置预案，综合运用物防、人防、技防等手段，提高山海关古城的防灾减灾救灾能力", .require⟩
theorem cases_0dc296fb761a_23 : Cases norm_0dc296fb761a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　区人民政府应当确定山海关古城标志，按照知识产权法律法规加强山海关古城标志的保护和利用。 -/
def norm_0dc296fb761a_28 : Norm := ⟨"区人民政府", "确定山海关古城标志，按照知识产权法律法规加强山海关古城标志的保护和利用", .require⟩
theorem cases_0dc296fb761a_28 : Cases norm_0dc296fb761a_28 .aligned .opposed := obligation _ _

/- 《秦皇岛市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169ad55553900
-/
/- 原文节选　第二十七条　临街门店经营者不得超出门（窗）或者墙体外立面进行店外经营，包括摆放商品和加工、制作、修理以及揽客等行为。 -/
def norm_8187ee855d7d_27 : Norm := ⟨"临街门店经营者", "超出门（窗）或者墙体外立面进行店外经营，包括摆放商品和加工、制作、修理以及揽客等行为", .forbid⟩
theorem cases_8187ee855d7d_27 : Cases norm_8187ee855d7d_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　绿化管理单位应当因地制宜种植和养护树木花草，保持树木花草繁茂以及绿化设施完好。 -/
def norm_8187ee855d7d_33 : Norm := ⟨"绿化管理单位", "因地制宜种植和养护树木花草，保持树木花草繁茂以及绿化设施完好", .require⟩
theorem cases_8187ee855d7d_33 : Cases norm_8187ee855d7d_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市人民政府应当根据本条例和国家、省有关规定，编制城市色彩和建筑风格、户外广告设置和城市照明等专项规划，制定实施细则或者单行办法。 -/
def norm_8187ee855d7d_58 : Norm := ⟨"市人民政府", "根据本条例和国家、省有关规定，编制城市色彩和建筑风格、户外广告设置和城市照明等专项规划，制定实施细则或者单行办法", .require⟩
theorem cases_8187ee855d7d_58 : Cases norm_8187ee855d7d_58 .aligned .opposed := obligation _ _

/- 《秦皇岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
-/
/- 原文节选　第七条　公民应当弘扬社会公德、恪守职业道德、传承家庭美德、提升个人品德，支持和积极参与文明行为促进工作，自觉维护、展示文明秦皇岛形象。 -/
def norm_c340d8a07de7_7 : Norm := ⟨"公民", "弘扬社会公德、恪守职业道德、传承家庭美德、提升个人品德，支持和积极参与文明行为促进工作，自觉维护、展示文明秦皇岛形象", .require⟩
theorem cases_c340d8a07de7_7 : Cases norm_c340d8a07de7_7 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　公民应当文明就医，遵守诊疗秩序，尊重医学规律和医护人员，依法、有序、文明处理医疗纠纷，不以任何理由扰乱正常诊疗秩序。 -/
def norm_c340d8a07de7_18 : Norm := ⟨"公民", "文明就医，遵守诊疗秩序，尊重医学规律和医护人员，依法、有序、文明处理医疗纠纷，不以任何理由扰乱正常诊疗秩序", .require⟩
theorem cases_c340d8a07de7_18 : Cases norm_c340d8a07de7_18 .aligned .opposed := obligation _ _

/- 《秦皇岛市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169adfeaf4051
-/
/- 原文节选　第七条　市人民政府应当推进智慧旅游公共服务体系建设，建立数字化信息服务平台并及时更新，提升旅游行业公共服务能力，无偿提供景区、海水浴场、线路、交通、气象、食宿、安全、客流量预警、应急救援、消费警示以及投诉电话等必要信息和咨询服务。 -/
def norm_c815a808ddc9_7 : Norm := ⟨"市人民政府", "推进智慧旅游公共服务体系建设，建立数字化信息服务平台并及时更新，提升旅游行业公共服务能力，无偿提供景区、海水浴场、线路、交通、气象、食宿、安全、客流量预警、应急救援、消费警示以及投诉电话等必要信息和咨询服务", .require⟩
theorem cases_c815a808ddc9_7 : Cases norm_c815a808ddc9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　旅游行业组织应当加强行业自律，建立行业诚信自律规则和行业诚信档案，发挥提供服务、反映诉求、规范行为等作用，维护行业的合法权益和公平竞争秩序，并接受旅游主管部门的指导和监督。 -/
def norm_c815a808ddc9_8 : Norm := ⟨"旅游行业组织", "加强行业自律，建立行业诚信自律规则和行业诚信档案，发挥提供服务、反映诉求、规范行为等作用，维护行业的合法权益和公平竞争秩序，并接受旅游主管部门的指导和监督", .require⟩
theorem cases_c815a808ddc9_8 : Cases norm_c815a808ddc9_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　旅游经营者应当依法经营、诚实守信、公平竞争、文明服务，自觉履行法定和约定义务，保障旅游者安全，维护旅游市场秩序。 -/
def norm_c815a808ddc9_9 : Norm := ⟨"旅游经营者", "依法经营、诚实守信、公平竞争、文明服务，自觉履行法定和约定义务，保障旅游者安全，维护旅游市场秩序", .require⟩
theorem cases_c815a808ddc9_9 : Cases norm_c815a808ddc9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　导游人员应当参加旅游主管部门组织的业务知识和职业技能培训，熟悉、掌握本市自然地理、历史文化、文物保护和旅游管理法规政策。 -/
def norm_c815a808ddc9_19 : Norm := ⟨"导游人员", "参加旅游主管部门组织的业务知识和职业技能培训，熟悉、掌握本市自然地理、历史文化、文物保护和旅游管理法规政策", .require⟩
theorem cases_c815a808ddc9_19 : Cases norm_c815a808ddc9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　任何单位和个人不得利用渔业船舶私自载客从事海上观光游览项目。 -/
def norm_c815a808ddc9_28 : Norm := ⟨"任何单位和个人", "利用渔业船舶私自载客从事海上观光游览项目", .forbid⟩
theorem cases_c815a808ddc9_28 : Cases norm_c815a808ddc9_28 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　任何单位和个人不得以拦截车辆和纠缠、围堵、追逐等方式向旅游者提供信息咨询、交通、餐饮、住宿等服务，或者推销商品和旅游项目。 -/
def norm_c815a808ddc9_29 : Norm := ⟨"任何单位和个人", "以拦截车辆和纠缠、围堵、追逐等方式向旅游者提供信息咨询、交通、餐饮、住宿等服务，或者推销商品和旅游项目", .forbid⟩
theorem cases_c815a808ddc9_29 : Cases norm_c815a808ddc9_29 .opposed .aligned := prohibition _ _

/- 原文节选　第四十六条　县（区）人民政府应当根据本地实际和需要，规划建设房车营地、自行车骑行驿站等场所和设施，为自驾游旅游者提供道路指引、医疗救助、安全救援等服务，完善旅游交通标志、旅游景区指示标志等道路标识。 -/
def norm_c815a808ddc9_46 : Norm := ⟨"县（区）人民政府", "根据本地实际和需要，规划建设房车营地、自行车骑行驿站等场所和设施，为自驾游旅游者提供道路指引、医疗救助、安全救援等服务，完善旅游交通标志、旅游景区指示标志等道路标识", .require⟩
theorem cases_c815a808ddc9_46 : Cases norm_c815a808ddc9_46 .aligned .opposed := obligation _ _

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
-/
/- 原文节选　第十条　市林业行政主管部门应当会同资源规划行政主管部门编制市沿海防护林保护利用规划，报市人民政府批准后执行。 -/
def norm_ca4279ab4aa8_10 : Norm := ⟨"市林业行政主管部门", "会同资源规划行政主管部门编制市沿海防护林保护利用规划，报市人民政府批准后执行", .require⟩
theorem cases_ca4279ab4aa8_10 : Cases norm_ca4279ab4aa8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县（区）林业行政主管部门应当依据市沿海防护林保护利用规划制定本行政区域沿海防护林保护利用实施方案，经县（区）人民政府批准后执行并报市林业行政主管部门备案。 -/
def norm_ca4279ab4aa8_11 : Norm := ⟨"县（区）林业行政主管部门", "依据市沿海防护林保护利用规划制定本行政区域沿海防护林保护利用实施方案，经县（区）人民政府批准后执行并报市林业行政主管部门备案", .require⟩
theorem cases_ca4279ab4aa8_11 : Cases norm_ca4279ab4aa8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　任何单位和个人不得非法改变沿海防护林林地用途。 -/
def norm_ca4279ab4aa8_19 : Norm := ⟨"任何单位和个人", "非法改变沿海防护林林地用途", .forbid⟩
theorem cases_ca4279ab4aa8_19 : Cases norm_ca4279ab4aa8_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　各级人民政府应当组织有关部门做好沿海防护林火灾的预防、扑救工作，并落实防火责任。 -/
def norm_ca4279ab4aa8_28 : Norm := ⟨"各级人民政府", "组织有关部门做好沿海防护林火灾的预防、扑救工作，并落实防火责任", .require⟩
theorem cases_ca4279ab4aa8_28 : Cases norm_ca4279ab4aa8_28 .aligned .opposed := obligation _ _

/- 《秦皇岛市海水浴场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc1335d7b2dd6
-/
/- 原文节选　第六条　市人民政府海水浴场主管部门应当会同市、县、区人民政府规划等部门，编制本市海水浴场规划。 -/
def norm_89e5066661fc_6 : Norm := ⟨"市人民政府海水浴场主管部门", "会同市、县、区人民政府规划等部门，编制本市海水浴场规划", .require⟩
theorem cases_89e5066661fc_6 : Cases norm_89e5066661fc_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　海水浴场经营管理单位应当在每年十二月底前，向县、区人民政府海水浴场主管部门报送海水浴场经营管理年度综合报告。 -/
def norm_89e5066661fc_22 : Norm := ⟨"海水浴场经营管理单位", "在每年十二月底前，向县、区人民政府海水浴场主管部门报送海水浴场经营管理年度综合报告", .require⟩
theorem cases_89e5066661fc_22 : Cases norm_89e5066661fc_22 .aligned .opposed := obligation _ _

/- 《秦皇岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169eb1eb438bf
-/
/- 原文节选　第八条　市人民政府应当组织有关部门依法依规制定海绵城市建设技术标准和规范。 -/
def norm_0b9e448314bf_8 : Norm := ⟨"市人民政府", "组织有关部门依法依规制定海绵城市建设技术标准和规范", .require⟩
theorem cases_0b9e448314bf_8 : Cases norm_0b9e448314bf_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城管执法主管部门以及县区人民政府指定的主管部门应当会同本级相关部门，组织编制或者修订本辖区内海绵城市专项规划，报同级人民政府批准后实施。 -/
def norm_0b9e448314bf_9 : Norm := ⟨"市城管执法主管部门以及县区人民政府指定的主管部门", "会同本级相关部门，组织编制或者修订本辖区内海绵城市专项规划，报同级人民政府批准后实施", .require⟩
theorem cases_0b9e448314bf_9 : Cases norm_0b9e448314bf_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市城管执法主管部门应当会同有关部门，对受特殊地质、特殊类型等因素约束，不能落实海绵城市建设相关要求的建设项目，拟定海绵城市建设豁免清单，报市人民政府批准后公布实施。 -/
def norm_0b9e448314bf_18 : Norm := ⟨"市城管执法主管部门", "会同有关部门，对受特殊地质、特殊类型等因素约束，不能落实海绵城市建设相关要求的建设项目，拟定海绵城市建设豁免清单，报市人民政府批准后公布实施", .require⟩
theorem cases_0b9e448314bf_18 : Cases norm_0b9e448314bf_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　运营维护责任单位应当建立运营维护管理制度和操作规程，明确具体管理人员，设置设施标识，建立海绵城市设施管理台账，开展定期巡查、维修和养护，确保海绵城市设施正常安全运行。 -/
def norm_0b9e448314bf_21 : Norm := ⟨"运营维护责任单位", "建立运营维护管理制度和操作规程，明确具体管理人员，设置设施标识，建立海绵城市设施管理台账，开展定期巡查、维修和养护，确保海绵城市设施正常安全运行", .require⟩
theorem cases_0b9e448314bf_21 : Cases norm_0b9e448314bf_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　海绵城市设施运营维护责任单位应当按照各自职责在城市雨洪行泄通道、易发生内涝路段、地下通道、铁路涵洞、湿塘、人工湿地等存在安全隐患的海绵城市设施区域，设置必要的警示标识标牌，制定应急处理方案，避免对人身财产安全和公共安全造成危害。 -/
def norm_0b9e448314bf_22 : Norm := ⟨"海绵城市设施运营维护责任单位", "按照各自职责在城市雨洪行泄通道、易发生内涝路段、地下通道、铁路涵洞、湿塘、人工湿地等存在安全隐患的海绵城市设施区域，设置必要的警示标识标牌，制定应急处理方案，避免对人身财产安全和公共安全造成危害", .require⟩
theorem cases_0b9e448314bf_22 : Cases norm_0b9e448314bf_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市城管执法主管部门应当会同有关部门健全海绵城市设施运营维护监督考核机制，加强日常监督检查。 -/
def norm_0b9e448314bf_24 : Norm := ⟨"市城管执法主管部门", "会同有关部门健全海绵城市设施运营维护监督考核机制，加强日常监督检查", .require⟩
theorem cases_0b9e448314bf_24 : Cases norm_0b9e448314bf_24 .aligned .opposed := obligation _ _

/- 《秦皇岛市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911c1f3e09
-/
/- 原文节选　第二十八条　疾病预防控制机构应当每年定期开展病媒生物密度监测和抗药性监测，根据病媒生物侵害信息进行处置，科学指导病媒生物预防控制工作。 -/
def norm_56ab34e53f30_28 : Norm := ⟨"疾病预防控制机构", "每年定期开展病媒生物密度监测和抗药性监测，根据病媒生物侵害信息进行处置，科学指导病媒生物预防控制工作", .require⟩
theorem cases_56ab34e53f30_28 : Cases norm_56ab34e53f30_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　医疗卫生机构应当对传染病、慢性非传染性疾病、意外伤害等的防治知识进行宣传，开展健康教育技能培训。 -/
def norm_56ab34e53f30_31 : Norm := ⟨"医疗卫生机构", "对传染病、慢性非传染性疾病、意外伤害等的防治知识进行宣传，开展健康教育技能培训", .require⟩
theorem cases_56ab34e53f30_31 : Cases norm_56ab34e53f30_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市人民政府应当根据本条例和国家、省的有关规定，制定实施细则或者单行办法。 -/
def norm_56ab34e53f30_43 : Norm := ⟨"市人民政府", "根据本条例和国家、省的有关规定，制定实施细则或者单行办法", .require⟩
theorem cases_56ab34e53f30_43 : Cases norm_56ab34e53f30_43 .aligned .opposed := obligation _ _

/- 《秦皇岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169ae8b61372e
-/
/- 原文节选　第八条　居（村）民委员会应当协助街道办事处、乡（镇）人民政府开展物业管理相关工作，指导、监督业主大会、业主委员会依法开展业主自治。 -/
def norm_a896823fe225_8 : Norm := ⟨"居（村）民委员会", "协助街道办事处、乡（镇）人民政府开展物业管理相关工作，指导、监督业主大会、业主委员会依法开展业主自治", .require⟩
theorem cases_a896823fe225_8 : Cases norm_a896823fe225_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　物业管理行业协会应当加强行业自律管理，规范服务行为，依法制定和组织实施自律性规范，组织业务培训，调解物业服务企业之间的纠纷，协助住建主管部门开展有关监督管理工作，促进行业健康发展。 -/
def norm_a896823fe225_10 : Norm := ⟨"物业管理行业协会", "加强行业自律管理，规范服务行为，依法制定和组织实施自律性规范，组织业务培训，调解物业服务企业之间的纠纷，协助住建主管部门开展有关监督管理工作，促进行业健康发展", .require⟩
theorem cases_a896823fe225_10 : Cases norm_a896823fe225_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　物业服务企业应当制定物业服务区域内突发公共事件应急预案。 -/
def norm_a896823fe225_11 : Norm := ⟨"物业服务企业", "制定物业服务区域内突发公共事件应急预案", .require⟩
theorem cases_a896823fe225_11 : Cases norm_a896823fe225_11 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　物业服务企业应当对物业共用部位、共用设施设备进行现场检查和验收。 -/
def norm_a896823fe225_44 : Norm := ⟨"物业服务企业", "对物业共用部位、共用设施设备进行现场检查和验收", .require⟩
theorem cases_a896823fe225_44 : Cases norm_a896823fe225_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　业主应当依照法律、法规的规定和物业服务合同的约定履行交费义务。 -/
def norm_a896823fe225_49 : Norm := ⟨"业主", "依照法律、法规的规定和物业服务合同的约定履行交费义务", .require⟩
theorem cases_a896823fe225_49 : Cases norm_a896823fe225_49 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　市住建主管部门应当负责住宅专项维修资金的日常管理工作，并会同市财政、审计等有关部门按照各自职责对住宅专项维修资金的管理进行指导和监督。 -/
def norm_a896823fe225_63 : Norm := ⟨"市住建主管部门", "负责住宅专项维修资金的日常管理工作，并会同市财政、审计等有关部门按照各自职责对住宅专项维修资金的管理进行指导和监督", .require⟩
theorem cases_a896823fe225_63 : Cases norm_a896823fe225_63 .aligned .opposed := obligation _ _

/- 《秦皇岛市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169ae26dc405a
-/
/- 原文节选　第五条　电力企业应当保证供电质量符合国家标准。 -/
def norm_c52397c7c526_5 : Norm := ⟨"电力企业", "保证供电质量符合国家标准", .require⟩
theorem cases_c52397c7c526_5 : Cases norm_c52397c7c526_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得擅自移动、损坏依法设置的电力设施保护标志或者安全警示标志。 -/
def norm_c52397c7c526_8 : Norm := ⟨"任何单位和个人", "擅自移动、损坏依法设置的电力设施保护标志或者安全警示标志", .forbid⟩
theorem cases_c52397c7c526_8 : Cases norm_c52397c7c526_8 .opposed .aligned := prohibition _ _

/- 《秦皇岛市碣石山葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02c8a082439c
-/
/- 原文节选　第七条　市人民政府应当编制产区保护与发展规划。 -/
def norm_f0eaa9326ff2_7 : Norm := ⟨"市人民政府", "编制产区保护与发展规划", .require⟩
theorem cases_f0eaa9326ff2_7 : Cases norm_f0eaa9326ff2_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　产区所在的县（区）人民政府应当根据产区保护与发展规划和本地实际，就本行政区域内产区保护与发展、酿酒葡萄种植基地建设、品种保护、公共基础设施建设、知识产权保护、生态保护等事项作出具体规定。 -/
def norm_f0eaa9326ff2_8 : Norm := ⟨"产区所在的县（区）人民政府", "根据产区保护与发展规划和本地实际，就本行政区域内产区保护与发展、酿酒葡萄种植基地建设、品种保护、公共基础设施建设、知识产权保护、生态保护等事项作出具体规定", .require⟩
theorem cases_f0eaa9326ff2_8 : Cases norm_f0eaa9326ff2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　酿酒葡萄种植基地经营者应当建立酿酒葡萄生产记录，如实记载酿酒葡萄品种、产量、农业投入品使用、病虫害的发生和防治、采收日期等情况，并建立酿酒葡萄销售台账。 -/
def norm_f0eaa9326ff2_14 : Norm := ⟨"酿酒葡萄种植基地经营者", "建立酿酒葡萄生产记录，如实记载酿酒葡萄品种、产量、农业投入品使用、病虫害的发生和防治、采收日期等情况，并建立酿酒葡萄销售台账", .require⟩
theorem cases_f0eaa9326ff2_14 : Cases norm_f0eaa9326ff2_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　产区内的葡萄酒生产企业应当建立产品质量安全追溯体系，完善产品追溯与查询系统，标注产品识别编码。 -/
def norm_f0eaa9326ff2_16 : Norm := ⟨"产区内的葡萄酒生产企业", "建立产品质量安全追溯体系，完善产品追溯与查询系统，标注产品识别编码", .require⟩
theorem cases_f0eaa9326ff2_16 : Cases norm_f0eaa9326ff2_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　国家地理标志专用标志合法使用人应当依法使用专用标志。 -/
def norm_f0eaa9326ff2_18 : Norm := ⟨"国家地理标志专用标志合法使用人", "依法使用专用标志", .require⟩
theorem cases_f0eaa9326ff2_18 : Cases norm_f0eaa9326ff2_18 .aligned .opposed := obligation _ _

/- 《秦皇岛市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169911ba236a6
-/
/- 原文节选　第十五条　县（区）人民政府文物主管部门应当聘请长城保护员对辖区内的长城进行分段看护、巡查。 -/
def norm_c9e49466a76d_15 : Norm := ⟨"县（区）人民政府文物主管部门", "聘请长城保护员对辖区内的长城进行分段看护、巡查", .require⟩
theorem cases_c9e49466a76d_15 : Cases norm_c9e49466a76d_15 .aligned .opposed := obligation _ _

/- 《秦皇岛市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b023cd8711614
-/
/- 原文节选　第十一条　餐饮行业协会和市容环境卫生协会应当发挥行业指导作用，制定相关标准，规范行业行为，推广减少餐厨废弃物的方法，将餐厨废弃物的管理纳入餐饮企业等级评定范围。 -/
def norm_20ee58507ca0_11 : Norm := ⟨"餐饮行业协会和市容环境卫生协会", "发挥行业指导作用，制定相关标准，规范行业行为，推广减少餐厨废弃物的方法，将餐厨废弃物的管理纳入餐饮企业等级评定范围", .require⟩
theorem cases_20ee58507ca0_11 : Cases norm_20ee58507ca0_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市市容和环境卫生主管部门应当建立全市统一的餐厨废弃物管理信息平台，对全市餐厨废弃物产生、收集、运输、处置等情况进行监督管理。 -/
def norm_20ee58507ca0_20 : Norm := ⟨"市市容和环境卫生主管部门", "建立全市统一的餐厨废弃物管理信息平台，对全市餐厨废弃物产生、收集、运输、处置等情况进行监督管理", .require⟩
theorem cases_20ee58507ca0_20 : Cases norm_20ee58507ca0_20 .aligned .opposed := obligation _ _

/- 《秦皇岛市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcc50ab2a7e
-/
/- 原文节选　第十五条　县级人民政府应当在饮用水水源保护区边界设置地理界标、警示标志和宣传牌，并确定日常管护部门。 -/
def norm_52659eff2075_15 : Norm := ⟨"县级人民政府", "在饮用水水源保护区边界设置地理界标、警示标志和宣传牌，并确定日常管护部门", .require⟩
theorem cases_52659eff2075_15 : Cases norm_52659eff2075_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级人民政府应当在饮用水水源一级保护区及与饮用水水源保护区交通穿越的区域安装必要的视频监控设备，并确定相关部门或者乡镇人民政府、街道办事处进行监管。 -/
def norm_52659eff2075_17 : Norm := ⟨"县级人民政府", "在饮用水水源一级保护区及与饮用水水源保护区交通穿越的区域安装必要的视频监控设备，并确定相关部门或者乡镇人民政府、街道办事处进行监管", .require⟩
theorem cases_52659eff2075_17 : Cases norm_52659eff2075_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市生态环境主管部门的派出机构应当会同县级水行政主管部门建立饮用水水源地管理台账。 -/
def norm_52659eff2075_30 : Norm := ⟨"市生态环境主管部门的派出机构", "会同县级水行政主管部门建立饮用水水源地管理台账", .require⟩
theorem cases_52659eff2075_30 : Cases norm_52659eff2075_30 .aligned .opposed := obligation _ _

end LocalLaw.Duty
