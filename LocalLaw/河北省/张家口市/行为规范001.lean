import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《张家口堡保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d45e040bbf
-/
/- 原文节选　第五条　市人民政府应当加强对张家口堡保护工作的组织领导，统筹解决保护工作中的重大问题。 -/
def norm_31bb5a12b321_5 : Norm := ⟨"市人民政府", "加强对张家口堡保护工作的组织领导，统筹解决保护工作中的重大问题", .require⟩
theorem cases_31bb5a12b321_5 : Cases norm_31bb5a12b321_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　桥西区人民政府应当对张家口堡传统文化、艺术、历史故事、历史人物、民俗、地方风情和传统产品加强保护和宣传，制定非物质文化遗产保护传承扶持政策，鼓励民间组织、社会团体和个人对传统文化、艺术、历史故事、历史人物、民俗、地方风情和传统产品的发掘、收集、整理和研究。 -/
def norm_31bb5a12b321_18 : Norm := ⟨"桥西区人民政府", "对张家口堡传统文化、艺术、历史故事、历史人物、民俗、地方风情和传统产品加强保护和宣传，制定非物质文化遗产保护传承扶持政策，鼓励民间组织、社会团体和个人对传统文化、艺术、历史故事、历史人物、民俗、地方风情和传统产品的发掘、收集、整理和研究", .require⟩
theorem cases_31bb5a12b321_18 : Cases norm_31bb5a12b321_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当对张家口堡及周边环境道路交通进行统筹规划，逐步改善周边道路交通环境。 -/
def norm_31bb5a12b321_26 : Norm := ⟨"市人民政府", "对张家口堡及周边环境道路交通进行统筹规划，逐步改善周边道路交通环境", .require⟩
theorem cases_31bb5a12b321_26 : Cases norm_31bb5a12b321_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当逐步完善张家口堡内基础设施，建设宜居、宜业、生态古堡。 -/
def norm_31bb5a12b321_27 : Norm := ⟨"市人民政府", "逐步完善张家口堡内基础设施，建设宜居、宜业、生态古堡", .require⟩
theorem cases_31bb5a12b321_27 : Cases norm_31bb5a12b321_27 .aligned .opposed := obligation _ _

/- 《张家口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ceefa0ad7ad0
-/
/- 原文节选　第七条　市人民政府市容环境卫生主管部门应当编制本市的城市容貌标准和城市环境卫生质量标准，经本级人民政府批准后公布实施。 -/
def norm_7241e41a0088_7 : Norm := ⟨"市人民政府市容环境卫生主管部门", "编制本市的城市容貌标准和城市环境卫生质量标准，经本级人民政府批准后公布实施", .require⟩
theorem cases_7241e41a0088_7 : Cases norm_7241e41a0088_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市容环境卫生主管部门应当建立和完善网络管理信息平台，将城市市容和环境卫生管理工作纳入城市网格化管理体系，促进管理的科学化、精细化和智能化。 -/
def norm_7241e41a0088_9 : Norm := ⟨"市容环境卫生主管部门", "建立和完善网络管理信息平台，将城市市容和环境卫生管理工作纳入城市网格化管理体系，促进管理的科学化、精细化和智能化", .require⟩
theorem cases_7241e41a0088_9 : Cases norm_7241e41a0088_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当加强城市市容和环境卫生法律、法规以及城市市容和环境卫生知识的宣传教育，提高公民的城市市容和环境卫生意识。 -/
def norm_7241e41a0088_10 : Norm := ⟨"各级人民政府", "加强城市市容和环境卫生法律、法规以及城市市容和环境卫生知识的宣传教育，提高公民的城市市容和环境卫生意识", .require⟩
theorem cases_7241e41a0088_10 : Cases norm_7241e41a0088_10 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得擅自破墙开店和利用建筑物、构筑物非法搭建附属物及设施。 -/
def norm_7241e41a0088_14 : Norm := ⟨"任何单位和个人", "擅自破墙开店和利用建筑物、构筑物非法搭建附属物及设施", .forbid⟩
theorem cases_7241e41a0088_14 : Cases norm_7241e41a0088_14 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　县级人民政府市容环境卫生主管部门应当合理布局、规范设置临时经营场所、摊点，经本级人民政府批准后公告。 -/
def norm_7241e41a0088_23 : Norm := ⟨"县级人民政府市容环境卫生主管部门", "合理布局、规范设置临时经营场所、摊点，经本级人民政府批准后公告", .require⟩
theorem cases_7241e41a0088_23 : Cases norm_7241e41a0088_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　临街经营者不得在规定的临时占用范围之外经营、作业、展示商品或者堆放物品。 -/
def norm_7241e41a0088_24 : Norm := ⟨"临街经营者", "在规定的临时占用范围之外经营、作业、展示商品或者堆放物品", .forbid⟩
theorem cases_7241e41a0088_24 : Cases norm_7241e41a0088_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　市容环境卫生主管部门应当按照城市环境卫生专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所，并设置明显标识。 -/
def norm_7241e41a0088_36 : Norm := ⟨"市容环境卫生主管部门", "按照城市环境卫生专业规划，组织新建、改建或者督促有关单位新建、改建公共厕所，并设置明显标识", .require⟩
theorem cases_7241e41a0088_36 : Cases norm_7241e41a0088_36 .aligned .opposed := obligation _ _

/- 《张家口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168974d6f8b013e
-/
/- 原文节选　第二十三条　城市管理综合行政执法部门应当加强城市绿化执法队伍建设，依法查处破坏、损毁树木花草和绿化设施等行为。 -/
def norm_61063d1d4b35_23 : Norm := ⟨"城市管理综合行政执法部门", "加强城市绿化执法队伍建设，依法查处破坏、损毁树木花草和绿化设施等行为", .require⟩
theorem cases_61063d1d4b35_23 : Cases norm_61063d1d4b35_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自修剪城市树木。 -/
def norm_61063d1d4b35_26 : Norm := ⟨"任何单位和个人", "擅自修剪城市树木", .forbid⟩
theorem cases_61063d1d4b35_26 : Cases norm_61063d1d4b35_26 .opposed .aligned := prohibition _ _

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
-/
/- 原文节选　第十四条　生产经营单位的从业人员应当在每次上岗前进行岗位安全检查，确认安全后方可进行操作。 -/
def norm_6bddf5aebdfd_14 : Norm := ⟨"生产经营单位的从业人员", "在每次上岗前进行岗位安全检查，确认安全后方可进行操作", .require⟩
theorem cases_6bddf5aebdfd_14 : Cases norm_6bddf5aebdfd_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　生产经营单位应当依法建立安全生产风险辨识管控与隐患排查治理双重预防机制。 -/
def norm_6bddf5aebdfd_16 : Norm := ⟨"生产经营单位", "依法建立安全生产风险辨识管控与隐患排查治理双重预防机制", .require⟩
theorem cases_6bddf5aebdfd_16 : Cases norm_6bddf5aebdfd_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产经营单位应当建立健全并落实与本单位有限空间作业实际相适应的风险辨识管控、承发包管理、现场作业管理、教育培训、应急处置等安全管理制度和操作规程。 -/
def norm_6bddf5aebdfd_20 : Norm := ⟨"生产经营单位", "建立健全并落实与本单位有限空间作业实际相适应的风险辨识管控、承发包管理、现场作业管理、教育培训、应急处置等安全管理制度和操作规程", .require⟩
theorem cases_6bddf5aebdfd_20 : Cases norm_6bddf5aebdfd_20 .aligned .opposed := obligation _ _

/- 《张家口市官厅水库湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017249ab5b08635e
-/
/- 原文节选　第六条　市人民政府和怀来县人民政府应当加强官厅水库湿地范围内的水资源保护、上下游水土保持工作，建立官厅水库湿地生态补水机制。 -/
def norm_9c9a72f5d49e_6 : Norm := ⟨"市人民政府和怀来县人民政府", "加强官厅水库湿地范围内的水资源保护、上下游水土保持工作，建立官厅水库湿地生态补水机制", .require⟩
theorem cases_9c9a72f5d49e_6 : Cases norm_9c9a72f5d49e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　怀来县人民政府应当建立健全官厅水库湿地内野生动物、植物资源保护机制，提高湿地生物资源的多样性，维护湿地生态平衡。 -/
def norm_9c9a72f5d49e_7 : Norm := ⟨"怀来县人民政府", "建立健全官厅水库湿地内野生动物、植物资源保护机制，提高湿地生物资源的多样性，维护湿地生态平衡", .require⟩
theorem cases_9c9a72f5d49e_7 : Cases norm_9c9a72f5d49e_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　怀来县人民政府应当设立保护标识，标明湿地的名称、类型、保护级别、保护范围、管理部门及其联系方式等内容。 -/
def norm_9c9a72f5d49e_8 : Norm := ⟨"怀来县人民政府", "设立保护标识，标明湿地的名称、类型、保护级别、保护范围、管理部门及其联系方式等内容", .require⟩
theorem cases_9c9a72f5d49e_8 : Cases norm_9c9a72f5d49e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　怀来县人民政府应当建立联合执法工作机制，负责查处破坏、侵占湿地等违法行为。 -/
def norm_9c9a72f5d49e_13 : Norm := ⟨"怀来县人民政府", "建立联合执法工作机制，负责查处破坏、侵占湿地等违法行为", .require⟩
theorem cases_9c9a72f5d49e_13 : Cases norm_9c9a72f5d49e_13 .aligned .opposed := obligation _ _

/- 《张家口市快递业条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049f1eed6128
-/
/- 原文节选　第十一条　市邮政管理机构和公安交通管理部门应当依法规范快递服务车辆的使用，对行驶时速、装载质量等作出规定，并统一进行编号和标识管理。 -/
def norm_8b7e3df0e11c_11 : Norm := ⟨"市邮政管理机构和公安交通管理部门", "依法规范快递服务车辆的使用，对行驶时速、装载质量等作出规定，并统一进行编号和标识管理", .require⟩
theorem cases_8b7e3df0e11c_11 : Cases norm_8b7e3df0e11c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　快递企业应当将快件投递到约定的收件地址、收件人或者收件人指定的代收人，并告知收件人或者代收人当面验收。 -/
def norm_8b7e3df0e11c_18 : Norm := ⟨"快递企业", "将快件投递到约定的收件地址、收件人或者收件人指定的代收人，并告知收件人或者代收人当面验收", .require⟩
theorem cases_8b7e3df0e11c_18 : Cases norm_8b7e3df0e11c_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　快递企业应当加强对无法投递又无法退回的快件的管理，并依照规定处置。 -/
def norm_8b7e3df0e11c_19 : Norm := ⟨"快递企业", "加强对无法投递又无法退回的快件的管理，并依照规定处置", .require⟩
theorem cases_8b7e3df0e11c_19 : Cases norm_8b7e3df0e11c_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　快递企业应当依法建立健全安全生产主体责任机制，配备专职或者兼职安全管理人员，及时排查安全生产隐患，积极开展突发事件应急演练，配备应急物资，有效预防与处置突发事件，确保企业安全生产。 -/
def norm_8b7e3df0e11c_22 : Norm := ⟨"快递企业", "依法建立健全安全生产主体责任机制，配备专职或者兼职安全管理人员，及时排查安全生产隐患，积极开展突发事件应急演练，配备应急物资，有效预防与处置突发事件，确保企业安全生产", .require⟩
theorem cases_8b7e3df0e11c_22 : Cases norm_8b7e3df0e11c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　智能快件箱运营企业应当根据国家邮政快递行业监管部门规定，加强日常维护，保障设备正常使用，向所在地邮政管理机构备案登记，并主动接受日常监督检查。 -/
def norm_8b7e3df0e11c_23 : Norm := ⟨"智能快件箱运营企业", "根据国家邮政快递行业监管部门规定，加强日常维护，保障设备正常使用，向所在地邮政管理机构备案登记，并主动接受日常监督检查", .require⟩
theorem cases_8b7e3df0e11c_23 : Cases norm_8b7e3df0e11c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　快递企业应当对快件进行按名址投递，至少提供两次免费投递。 -/
def norm_8b7e3df0e11c_25 : Norm := ⟨"快递企业", "对快件进行按名址投递，至少提供两次免费投递", .require⟩
theorem cases_8b7e3df0e11c_25 : Cases norm_8b7e3df0e11c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　快递企业应当建立运单及电子数据管理制度，妥善保管用户信息等电子数据，定期销毁纸质或电子运单，采取数据加密、去标识化、访问权限控制等技术措施保证用户信息安全。 -/
def norm_8b7e3df0e11c_26 : Norm := ⟨"快递企业", "建立运单及电子数据管理制度，妥善保管用户信息等电子数据，定期销毁纸质或电子运单，采取数据加密、去标识化、访问权限控制等技术措施保证用户信息安全", .require⟩
theorem cases_8b7e3df0e11c_26 : Cases norm_8b7e3df0e11c_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　邮政管理机构应当与公安、国家安全、市场监督管理、海关等有关部门建立快递安全监督信息共享机制，开展联合执法和检查，维护快递业稳定、安全、有序发展。 -/
def norm_8b7e3df0e11c_29 : Norm := ⟨"邮政管理机构", "与公安、国家安全、市场监督管理、海关等有关部门建立快递安全监督信息共享机制，开展联合执法和检查，维护快递业稳定、安全、有序发展", .require⟩
theorem cases_8b7e3df0e11c_29 : Cases norm_8b7e3df0e11c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　快递企业应当依法向所在地邮政管理机构报送统计资料，由市邮政管理机构按照国家规定履行行业统计和经济运行分析的职责。 -/
def norm_8b7e3df0e11c_30 : Norm := ⟨"快递企业", "依法向所在地邮政管理机构报送统计资料，由市邮政管理机构按照国家规定履行行业统计和经济运行分析的职责", .require⟩
theorem cases_8b7e3df0e11c_30 : Cases norm_8b7e3df0e11c_30 .aligned .opposed := obligation _ _

/- 《张家口市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185764156465d6a
-/
/- 原文节选　第七条　公民应当树立国家观念，弘扬爱国主义精神，维护国家统一、安全、荣誉和利益，尊重和爱护国旗，依法使用国徽，依法奏唱、播放和使用国歌。 -/
def norm_29ecb65061d1_7 : Norm := ⟨"公民", "树立国家观念，弘扬爱国主义精神，维护国家统一、安全、荣誉和利益，尊重和爱护国旗，依法使用国徽，依法奏唱、播放和使用国歌", .require⟩
theorem cases_29ecb65061d1_7 : Cases norm_29ecb65061d1_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　共享交通工具运营企业应当科学合理投放运营车辆，依法安装号牌、配备头盔，采取有效措施规范用户停车行为，及时清理违规停放、损坏和废弃的车辆。 -/
def norm_29ecb65061d1_21 : Norm := ⟨"共享交通工具运营企业", "科学合理投放运营车辆，依法安装号牌、配备头盔，采取有效措施规范用户停车行为，及时清理违规停放、损坏和废弃的车辆", .require⟩
theorem cases_29ecb65061d1_21 : Cases norm_29ecb65061d1_21 .aligned .opposed := obligation _ _

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
-/
/- 原文节选　第七条　各级人民政府及其有关部门应当开展无障碍设施建设宣传，普及无障碍知识。 -/
def norm_6d97ed1f1c34_7 : Norm := ⟨"各级人民政府及其有关部门", "开展无障碍设施建设宣传，普及无障碍知识", .require⟩
theorem cases_6d97ed1f1c34_7 : Cases norm_6d97ed1f1c34_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　施工单位应当按批准的规划设计文件、审查通过的施工图设计文件、施工规程进行无障碍设施的施工，并对施工质量负责。 -/
def norm_6d97ed1f1c34_14 : Norm := ⟨"施工单位", "按批准的规划设计文件、审查通过的施工图设计文件、施工规程进行无障碍设施的施工，并对施工质量负责", .require⟩
theorem cases_6d97ed1f1c34_14 : Cases norm_6d97ed1f1c34_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公共交通运营企业应当在运营车辆上逐步配置无障碍设施，方便行动不便者使用。 -/
def norm_6d97ed1f1c34_16 : Norm := ⟨"公共交通运营企业", "在运营车辆上逐步配置无障碍设施，方便行动不便者使用", .require⟩
theorem cases_6d97ed1f1c34_16 : Cases norm_6d97ed1f1c34_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　有关部门和产权单位应当加强对无障碍设施的维护和管理。 -/
def norm_6d97ed1f1c34_17 : Norm := ⟨"有关部门和产权单位", "加强对无障碍设施的维护和管理", .require⟩
theorem cases_6d97ed1f1c34_17 : Cases norm_6d97ed1f1c34_17 .aligned .opposed := obligation _ _

/- 《张家口市气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc78a1c2a5a
-/
/- 原文节选　第九条　任何组织和个人不得向未经批准的外国组织或者个人提供气象探测场所和气象资料。 -/
def norm_cdee6ecf3ff7_9 : Norm := ⟨"任何组织和个人", "向未经批准的外国组织或者个人提供气象探测场所和气象资料", .forbid⟩
theorem cases_cdee6ecf3ff7_9 : Cases norm_cdee6ecf3ff7_9 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　本市各类组织和个人应当依法、科学开发利用太阳能资源。 -/
def norm_cdee6ecf3ff7_16 : Norm := ⟨"本市各类组织和个人", "依法、科学开发利用太阳能资源", .require⟩
theorem cases_cdee6ecf3ff7_16 : Cases norm_cdee6ecf3ff7_16 .aligned .opposed := obligation _ _

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
-/
/- 原文节选　第十八条　各级人民政府应当建立健全河道和水库的保洁责任制，鼓励通过政府购买服务等方式开展保洁活动，及时清除建筑垃圾、生活垃圾、矿渣等废弃物。 -/
def norm_2d43a677dec4_18 : Norm := ⟨"各级人民政府", "建立健全河道和水库的保洁责任制，鼓励通过政府购买服务等方式开展保洁活动，及时清除建筑垃圾、生活垃圾、矿渣等废弃物", .require⟩
theorem cases_2d43a677dec4_18 : Cases norm_2d43a677dec4_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　河道采砂经营者应当按照河道采砂许可的开采地点、期限、范围、深度等进行采砂作业，如实记录开采地点、运输工具名称、装运时间、砂石数量、卸砂点等信息。 -/
def norm_2d43a677dec4_31 : Norm := ⟨"河道采砂经营者", "按照河道采砂许可的开采地点、期限、范围、深度等进行采砂作业，如实记录开采地点、运输工具名称、装运时间、砂石数量、卸砂点等信息", .require⟩
theorem cases_2d43a677dec4_31 : Cases norm_2d43a677dec4_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当根据工作需要与相邻地区建立联席会议制度，健全决策协商、信息共享、联合行政执法、预警应急等工作机制，加强联防联控和流域共治，协调解决跨界河道的有关事项。 -/
def norm_2d43a677dec4_35 : Norm := ⟨"市人民政府", "根据工作需要与相邻地区建立联席会议制度，健全决策协商、信息共享、联合行政执法、预警应急等工作机制，加强联防联控和流域共治，协调解决跨界河道的有关事项", .require⟩
theorem cases_2d43a677dec4_35 : Cases norm_2d43a677dec4_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级人民政府应当加强对街道和乡镇执法人员的业务培训，规范行政执法程序和执法行为，指导乡镇和街道依法履行河道和水库的监督管理职责。 -/
def norm_2d43a677dec4_39 : Norm := ⟨"县级人民政府", "加强对街道和乡镇执法人员的业务培训，规范行政执法程序和执法行为，指导乡镇和街道依法履行河道和水库的监督管理职责", .require⟩
theorem cases_2d43a677dec4_39 : Cases norm_2d43a677dec4_39 .aligned .opposed := obligation _ _

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
-/
/- 原文节选　第十四条　建设单位应当按照规划建设物业管理用房。 -/
def norm_499e39475d2a_14 : Norm := ⟨"建设单位", "按照规划建设物业管理用房", .require⟩
theorem cases_499e39475d2a_14 : Cases norm_499e39475d2a_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　业主委员会应当代表业主与物业服务人签订书面合同，就物业服务内容和标准、费用、物业服务用房、合同期限、违约责任等内容进行约定。 -/
def norm_499e39475d2a_45 : Norm := ⟨"业主委员会", "代表业主与物业服务人签订书面合同，就物业服务内容和标准、费用、物业服务用房、合同期限、违约责任等内容进行约定", .require⟩
theorem cases_499e39475d2a_45 : Cases norm_499e39475d2a_45 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　业主应当根据物业服务合同约定的付费方式和标准，按时足额交纳物业服务费。 -/
def norm_499e39475d2a_51 : Norm := ⟨"业主", "根据物业服务合同约定的付费方式和标准，按时足额交纳物业服务费", .require⟩
theorem cases_499e39475d2a_51 : Cases norm_499e39475d2a_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　业主应当依法足额交纳住宅维修资金。 -/
def norm_499e39475d2a_59 : Norm := ⟨"业主", "依法足额交纳住宅维修资金", .require⟩
theorem cases_499e39475d2a_59 : Cases norm_499e39475d2a_59 .aligned .opposed := obligation _ _

/- 《张家口市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afc9abe459fd
-/
/- 原文节选　第十七条　市城市管理部门应当根据国家、省和本条例有关规定，制定、调整、公布生活垃圾分类指南、分类收集容器的设置和使用指南。 -/
def norm_1f51a4a674b7_17 : Norm := ⟨"市城市管理部门", "根据国家、省和本条例有关规定，制定、调整、公布生活垃圾分类指南、分类收集容器的设置和使用指南", .require⟩
theorem cases_1f51a4a674b7_17 : Cases norm_1f51a4a674b7_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　生活垃圾分类主管部门应当会同有关部门建立生活垃圾分类激励机制，鼓励单位和个人正确分类投放生活垃圾。 -/
def norm_1f51a4a674b7_32 : Norm := ⟨"生活垃圾分类主管部门", "会同有关部门建立生活垃圾分类激励机制，鼓励单位和个人正确分类投放生活垃圾", .require⟩
theorem cases_1f51a4a674b7_32 : Cases norm_1f51a4a674b7_32 .aligned .opposed := obligation _ _

/- 《张家口市禁牧条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01624b23587634c6
-/
/- 原文节选　第九条　各级人民政府应当加强禁牧工作的宣传教育，对禁牧工作中做出显著成绩的单位和个人给予奖励。 -/
def norm_c0ec61b188f2_9 : Norm := ⟨"各级人民政府", "加强禁牧工作的宣传教育，对禁牧工作中做出显著成绩的单位和个人给予奖励", .require⟩
theorem cases_c0ec61b188f2_9 : Cases norm_c0ec61b188f2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当加强禁牧工作队伍的建设和管理，提高禁牧工作人员的政治、业务素质。 -/
def norm_c0ec61b188f2_13 : Norm := ⟨"各级人民政府", "加强禁牧工作队伍的建设和管理，提高禁牧工作人员的政治、业务素质", .require⟩
theorem cases_c0ec61b188f2_13 : Cases norm_c0ec61b188f2_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当加强禁牧区域内农村产业结构调整，拓宽农民增收渠道。 -/
def norm_c0ec61b188f2_15 : Norm := ⟨"各级人民政府", "加强禁牧区域内农村产业结构调整，拓宽农民增收渠道", .require⟩
theorem cases_c0ec61b188f2_15 : Cases norm_c0ec61b188f2_15 .aligned .opposed := obligation _ _

/- 《张家口市蔚县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019761d79be679e0
-/
/- 原文节选　第四条　市人民政府应当加强对蔚县历史文化名城保护管理工作的组织领导，统筹解决工作中的重大问题，依法对保护规划和保护名录的编制、调整等事项进行审核和监督指导。 -/
def norm_87f7cfd59687_4 : Norm := ⟨"市人民政府", "加强对蔚县历史文化名城保护管理工作的组织领导，统筹解决工作中的重大问题，依法对保护规划和保护名录的编制、调整等事项进行审核和监督指导", .require⟩
theorem cases_87f7cfd59687_4 : Cases norm_87f7cfd59687_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　蔚县人民政府应当依法组织编制蔚县历史文化名城保护规划，经市人民政府审核同意，报送省人民政府审批。 -/
def norm_87f7cfd59687_10 : Norm := ⟨"蔚县人民政府", "依法组织编制蔚县历史文化名城保护规划，经市人民政府审核同意，报送省人民政府审批", .require⟩
theorem cases_87f7cfd59687_10 : Cases norm_87f7cfd59687_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　蔚县城乡规划主管部门应当会同县住房城乡建设、文物主管部门、公安机关交通管理部门对历史城区、历史文化街区和传统风貌街区现有路网结构的通行条件进行科学合理设计，提高通行和分流效率。 -/
def norm_87f7cfd59687_26 : Norm := ⟨"蔚县城乡规划主管部门", "会同县住房城乡建设、文物主管部门、公安机关交通管理部门对历史城区、历史文化街区和传统风貌街区现有路网结构的通行条件进行科学合理设计，提高通行和分流效率", .require⟩
theorem cases_87f7cfd59687_26 : Cases norm_87f7cfd59687_26 .aligned .opposed := obligation _ _

end LocalLaw.Duty
