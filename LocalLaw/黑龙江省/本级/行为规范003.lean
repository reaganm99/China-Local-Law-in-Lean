import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
-/
/- 原文节选　第五条　县级以上人民政府应当根据公安工作需要、本地经济社会发展情况和社会治安状况，合理配置辅警力量，严格控制队伍规模。 -/
def norm_1c05df9149d2_5 : Norm := ⟨"县级以上人民政府", "根据公安工作需要、本地经济社会发展情况和社会治安状况，合理配置辅警力量，严格控制队伍规模", .require⟩
theorem cases_1c05df9149d2_5 : Cases norm_1c05df9149d2_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当将辅警的薪酬福利、装备配置、教育培训、保险、奖励以及日常管理等所需经费列入本级财政预算。 -/
def norm_1c05df9149d2_7 : Norm := ⟨"县级以上人民政府", "将辅警的薪酬福利、装备配置、教育培训、保险、奖励以及日常管理等所需经费列入本级财政预算", .require⟩
theorem cases_1c05df9149d2_7 : Cases norm_1c05df9149d2_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公安机关应当依据《中华人民共和国劳动合同法》等相关法律规定，与拟招聘的辅警签订劳动合同。 -/
def norm_1c05df9149d2_14 : Norm := ⟨"公安机关", "依据《中华人民共和国劳动合同法》等相关法律规定，与拟招聘的辅警签订劳动合同", .require⟩
theorem cases_1c05df9149d2_14 : Cases norm_1c05df9149d2_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当在经费预算范围内，根据职业特点、岗位职责和层级等级，按照辅警间同工同酬原则，确定辅警工资水平，并建立动态调整机制。 -/
def norm_1c05df9149d2_24 : Norm := ⟨"县级以上人民政府", "在经费预算范围内，根据职业特点、岗位职责和层级等级，按照辅警间同工同酬原则，确定辅警工资水平，并建立动态调整机制", .require⟩
theorem cases_1c05df9149d2_24 : Cases norm_1c05df9149d2_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当依法为辅警办理基本养老、医疗、失业、工伤等社会保险，缴存住房公积金。 -/
def norm_1c05df9149d2_25 : Norm := ⟨"公安机关", "依法为辅警办理基本养老、医疗、失业、工伤等社会保险，缴存住房公积金", .require⟩
theorem cases_1c05df9149d2_25 : Cases norm_1c05df9149d2_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当为辅警依法履职提供必要的劳动保护。 -/
def norm_1c05df9149d2_26 : Norm := ⟨"公安机关", "为辅警依法履职提供必要的劳动保护", .require⟩
theorem cases_1c05df9149d2_26 : Cases norm_1c05df9149d2_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　医疗机构应当参照因公（工）负伤人民警察紧急救治的有关规定，对因公（工）负伤辅警畅通绿色通道，及时救治。 -/
def norm_1c05df9149d2_29 : Norm := ⟨"医疗机构", "参照因公（工）负伤人民警察紧急救治的有关规定，对因公（工）负伤辅警畅通绿色通道，及时救治", .require⟩
theorem cases_1c05df9149d2_29 : Cases norm_1c05df9149d2_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上公安机关应当明确专门机构，负责本地辅警的管理监督。 -/
def norm_1c05df9149d2_32 : Norm := ⟨"县级以上公安机关", "明确专门机构，负责本地辅警的管理监督", .require⟩
theorem cases_1c05df9149d2_32 : Cases norm_1c05df9149d2_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　公安机关应当对辅警实行层级化管理，按照规定的标准和程序，评定、晋升或者降低辅警层级。 -/
def norm_1c05df9149d2_33 : Norm := ⟨"公安机关", "对辅警实行层级化管理，按照规定的标准和程序，评定、晋升或者降低辅警层级", .require⟩
theorem cases_1c05df9149d2_33 : Cases norm_1c05df9149d2_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上公安机关应当对新招聘的辅警开展岗前培训，对在岗辅警开展层级晋升培训和专业培训。 -/
def norm_1c05df9149d2_34 : Norm := ⟨"县级以上公安机关", "对新招聘的辅警开展岗前培训，对在岗辅警开展层级晋升培训和专业培训", .require⟩
theorem cases_1c05df9149d2_34 : Cases norm_1c05df9149d2_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　公安机关应当对辅警的政治素养、履职能力、工作实绩、纪律作风、廉洁自律、教育培训等情况进行考核。 -/
def norm_1c05df9149d2_36 : Norm := ⟨"公安机关", "对辅警的政治素养、履职能力、工作实绩、纪律作风、廉洁自律、教育培训等情况进行考核", .require⟩
theorem cases_1c05df9149d2_36 : Cases norm_1c05df9149d2_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公安机关应当加强辅警保密教育和管理，严格落实保密责任。 -/
def norm_1c05df9149d2_39 : Norm := ⟨"公安机关", "加强辅警保密教育和管理，严格落实保密责任", .require⟩
theorem cases_1c05df9149d2_39 : Cases norm_1c05df9149d2_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　公安机关应当建立人民警察带领辅警履行职责管理机制，确定辅警的带辅责任人民警察。 -/
def norm_1c05df9149d2_41 : Norm := ⟨"公安机关", "建立人民警察带领辅警履行职责管理机制，确定辅警的带辅责任人民警察", .require⟩
theorem cases_1c05df9149d2_41 : Cases norm_1c05df9149d2_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　省公安机关应当会同机构编制、人力资源社会保障、财政、退役军人事务等部门制定辅警员额、招聘、薪酬、抚恤和层级化管理的具体办法。 -/
def norm_1c05df9149d2_48 : Norm := ⟨"省公安机关", "会同机构编制、人力资源社会保障、财政、退役军人事务等部门制定辅警员额、招聘、薪酬、抚恤和层级化管理的具体办法", .require⟩
theorem cases_1c05df9149d2_48 : Cases norm_1c05df9149d2_48 .aligned .opposed := obligation _ _

/- 《黑龙江省公路条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a5bed310b65
-/
/- 原文节选　第二十三条　任何单位和个人不得擅自在公路用地范围内设置标牌、广告牌、宣传标语、匾幌等非公路标志。 -/
def norm_847340ced319_23 : Norm := ⟨"任何单位和个人", "擅自在公路用地范围内设置标牌、广告牌、宣传标语、匾幌等非公路标志", .forbid⟩
theorem cases_847340ced319_23 : Cases norm_847340ced319_23 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　任何单位和个人不得擅自占用、挖掘公路、公路用地或使公路改线。 -/
def norm_847340ced319_32 : Norm := ⟨"任何单位和个人", "擅自占用、挖掘公路、公路用地或使公路改线", .forbid⟩
theorem cases_847340ced319_32 : Cases norm_847340ced319_32 .opposed .aligned := prohibition _ _

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
-/
/- 原文节选　第六条　单位应当建立健全内部审计制度，内部审计实行单位负责人负责制。 -/
def norm_b8a8b0246b34_6 : Norm := ⟨"单位", "建立健全内部审计制度，内部审计实行单位负责人负责制", .require⟩
theorem cases_b8a8b0246b34_6 : Cases norm_b8a8b0246b34_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　单位应当将内部审计经费列入预算，保证内部审计必需的经费。 -/
def norm_b8a8b0246b34_9 : Norm := ⟨"单位", "将内部审计经费列入预算，保证内部审计必需的经费", .require⟩
theorem cases_b8a8b0246b34_9 : Cases norm_b8a8b0246b34_9 .aligned .opposed := obligation _ _

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
-/
/- 原文节选　第四条　县级以上人民政府应当加强农产品气候品质评价促进工作的领导，将农产品气候品质评价工作纳入农业发展计划和规划。 -/
def norm_d1fd2b37119a_4 : Norm := ⟨"县级以上人民政府", "加强农产品气候品质评价促进工作的领导，将农产品气候品质评价工作纳入农业发展计划和规划", .require⟩
theorem cases_d1fd2b37119a_4 : Cases norm_d1fd2b37119a_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省气象主管机构应当会同省人民政府标准化主管部门推进农产品气候品质评价标准化建设，制定和完善农产品气候品质评价技术标准，鼓励和支持行业组织、科研机构、高等学校、学术团体参与农产品气候品质评价技术标准的制定。 -/
def norm_d1fd2b37119a_7 : Norm := ⟨"省气象主管机构", "会同省人民政府标准化主管部门推进农产品气候品质评价标准化建设，制定和完善农产品气候品质评价技术标准，鼓励和支持行业组织、科研机构、高等学校、学术团体参与农产品气候品质评价技术标准的制定", .require⟩
theorem cases_d1fd2b37119a_7 : Cases norm_d1fd2b37119a_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当根据国家科学技术进步有关法律、法规和政策，支持农业气象科研机构、高等学校、社会团体进行农产品气候品质评价新技术的研发、应用和推广。 -/
def norm_d1fd2b37119a_8 : Norm := ⟨"县级以上人民政府", "根据国家科学技术进步有关法律、法规和政策，支持农业气象科研机构、高等学校、社会团体进行农产品气候品质评价新技术的研发、应用和推广", .require⟩
theorem cases_d1fd2b37119a_8 : Cases norm_d1fd2b37119a_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当组织气象、农业农村等部门开展本行政区域的农业气候资源普查和农业气候区划工作，支持农产品气候品质评价的推广和应用，因地制宜促进优质特色农产品产业发展。 -/
def norm_d1fd2b37119a_9 : Norm := ⟨"县级以上人民政府", "组织气象、农业农村等部门开展本行政区域的农业气候资源普查和农业气候区划工作，支持农产品气候品质评价的推广和应用，因地制宜促进优质特色农产品产业发展", .require⟩
theorem cases_d1fd2b37119a_9 : Cases norm_d1fd2b37119a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当根据农产品气候品质评价工作的需要，结合现有气象观测站网，推动区域自动气象站和农田小气候站建设。 -/
def norm_d1fd2b37119a_10 : Norm := ⟨"县级以上人民政府", "根据农产品气候品质评价工作的需要，结合现有气象观测站网，推动区域自动气象站和农田小气候站建设", .require⟩
theorem cases_d1fd2b37119a_10 : Cases norm_d1fd2b37119a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当建立农业农村、生态环境、市场监管、统计、林业和草原、气象等部门协调机制，共享农产品气候品质评价所需的种植养殖规模、产量、产品质量检测、产地环境等数据。 -/
def norm_d1fd2b37119a_11 : Norm := ⟨"县级以上人民政府", "建立农业农村、生态环境、市场监管、统计、林业和草原、气象等部门协调机制，共享农产品气候品质评价所需的种植养殖规模、产量、产品质量检测、产地环境等数据", .require⟩
theorem cases_d1fd2b37119a_11 : Cases norm_d1fd2b37119a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级人民政府应当组织气象、农业农村、林业和草原等部门对开展农产品气候品质评价区域的自然灾害、病虫害、气象要素等情况进行实地监测。 -/
def norm_d1fd2b37119a_12 : Norm := ⟨"县级人民政府", "组织气象、农业农村、林业和草原等部门对开展农产品气候品质评价区域的自然灾害、病虫害、气象要素等情况进行实地监测", .require⟩
theorem cases_d1fd2b37119a_12 : Cases norm_d1fd2b37119a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　评价机构应当依据国家和省相关技术标准和规范，开展农产品气候品质评价工作，并对评价结论负责。 -/
def norm_d1fd2b37119a_19 : Norm := ⟨"评价机构", "依据国家和省相关技术标准和规范，开展农产品气候品质评价工作，并对评价结论负责", .require⟩
theorem cases_d1fd2b37119a_19 : Cases norm_d1fd2b37119a_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　评价机构应当记录评价全过程，保留相应的评价资料和档案。 -/
def norm_d1fd2b37119a_20 : Norm := ⟨"评价机构", "记录评价全过程，保留相应的评价资料和档案", .require⟩
theorem cases_d1fd2b37119a_20 : Cases norm_d1fd2b37119a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　持有农产品气候品质评价证书的县级人民政府应当按照农产品生产周期，根据农业生产经营主体基本情况和种植养殖规模、品种、产品包装规格等信息，确定农产品气候品质评价标识发放数量。 -/
def norm_d1fd2b37119a_22 : Norm := ⟨"持有农产品气候品质评价证书的县级人民政府", "按照农产品生产周期，根据农业生产经营主体基本情况和种植养殖规模、品种、产品包装规格等信息，确定农产品气候品质评价标识发放数量", .require⟩
theorem cases_d1fd2b37119a_22 : Cases norm_d1fd2b37119a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　评价机构应当建立农产品气候品质评价溯源系统（平台），为消费者提供农产品来源、农产品气候品质评价结论、农产品气候品质评价标识真伪、主要气象数据等信息查询服务。 -/
def norm_d1fd2b37119a_24 : Norm := ⟨"评价机构", "建立农产品气候品质评价溯源系统（平台），为消费者提供农产品来源、农产品气候品质评价结论、农产品气候品质评价标识真伪、主要气象数据等信息查询服务", .require⟩
theorem cases_d1fd2b37119a_24 : Cases norm_d1fd2b37119a_24 .aligned .opposed := obligation _ _

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
-/
/- 原文节选　第四条　县级以上人民政府应当将农村公路的发展纳入当地国民经济和社会发展规划，保证对农村公路的资金投入。 -/
def norm_9f51e910a6a9_4 : Norm := ⟨"县级以上人民政府", "将农村公路的发展纳入当地国民经济和社会发展规划，保证对农村公路的资金投入", .require⟩
theorem cases_9f51e910a6a9_4 : Cases norm_9f51e910a6a9_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　农村公路管理机构应当根据县道、乡道、村道规划提出年度建设和养护建议计划，并按规定程序报本级人民政府批准。 -/
def norm_9f51e910a6a9_9 : Norm := ⟨"农村公路管理机构", "根据县道、乡道、村道规划提出年度建设和养护建议计划，并按规定程序报本级人民政府批准", .require⟩
theorem cases_9f51e910a6a9_9 : Cases norm_9f51e910a6a9_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上交通运输主管部门应当加强对农村公路建设质量和施工安全的监督工作。 -/
def norm_9f51e910a6a9_15 : Norm := ⟨"县级以上交通运输主管部门", "加强对农村公路建设质量和施工安全的监督工作", .require⟩
theorem cases_9f51e910a6a9_15 : Cases norm_9f51e910a6a9_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当确定农村公路两侧边沟（截水沟）外缘起不少于1米的农村公路用地，无边沟（截水沟）的路肩外缘起不少于4.5米的农村公路用地。 -/
def norm_9f51e910a6a9_28 : Norm := ⟨"县级以上人民政府", "确定农村公路两侧边沟（截水沟）外缘起不少于1米的农村公路用地，无边沟（截水沟）的路肩外缘起不少于4.5米的农村公路用地", .require⟩
theorem cases_9f51e910a6a9_28 : Cases norm_9f51e910a6a9_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　农村公路管理机构和乡（镇）人民政府应当按照农村公路绿化规划，实行谁种植、谁管理、谁受益的原则，组织实施公路绿化，美化公路通行环境。 -/
def norm_9f51e910a6a9_30 : Norm := ⟨"农村公路管理机构和乡（镇）人民政府", "按照农村公路绿化规划，实行谁种植、谁管理、谁受益的原则，组织实施公路绿化，美化公路通行环境", .require⟩
theorem cases_9f51e910a6a9_30 : Cases norm_9f51e910a6a9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当加强对农村公路上超限运输行为的治理，保护农村公路、桥涵安全。 -/
def norm_9f51e910a6a9_34 : Norm := ⟨"县级以上人民政府", "加强对农村公路上超限运输行为的治理，保护农村公路、桥涵安全", .require⟩
theorem cases_9f51e910a6a9_34 : Cases norm_9f51e910a6a9_34 .aligned .opposed := obligation _ _

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
-/
/- 原文节选　第十四条　各级农业行政主管部门应当协同科技、建设、环保等有关部门，加强对农作物秸秆的综合开发利用，加快推广秸秆气化、固化和热电联供技术，逐年减少秸秆直接用于燃烧的比例。 -/
def norm_fbffbd5cd8bd_14 : Norm := ⟨"各级农业行政主管部门", "协同科技、建设、环保等有关部门，加强对农作物秸秆的综合开发利用，加快推广秸秆气化、固化和热电联供技术，逐年减少秸秆直接用于燃烧的比例", .require⟩
theorem cases_fbffbd5cd8bd_14 : Cases norm_fbffbd5cd8bd_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级农业行政主管部门应当按照农村可再生能源开发利用原则和相关技术标准，组织建设、培育并推广符合本地特点的农村可再生能源典型模式。 -/
def norm_fbffbd5cd8bd_16 : Norm := ⟨"各级农业行政主管部门", "按照农村可再生能源开发利用原则和相关技术标准，组织建设、培育并推广符合本地特点的农村可再生能源典型模式", .require⟩
theorem cases_fbffbd5cd8bd_16 : Cases norm_fbffbd5cd8bd_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当把农村可再生能源开发利用作为一项长远发展战略，纳入国民经济和社会中长期发展规划和年度计划。 -/
def norm_fbffbd5cd8bd_22 : Norm := ⟨"各级人民政府", "把农村可再生能源开发利用作为一项长远发展战略，纳入国民经济和社会中长期发展规划和年度计划", .require⟩
theorem cases_fbffbd5cd8bd_22 : Cases norm_fbffbd5cd8bd_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当把开发利用农村可再生能源所需资金列入本级财政预算，并根据当地财政状况和农村可再生能源发展情况逐步增加。 -/
def norm_fbffbd5cd8bd_23 : Norm := ⟨"各级人民政府", "把开发利用农村可再生能源所需资金列入本级财政预算，并根据当地财政状况和农村可再生能源发展情况逐步增加", .require⟩
theorem cases_fbffbd5cd8bd_23 : Cases norm_fbffbd5cd8bd_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当引导和支持农村可再生能源产业化经营。 -/
def norm_fbffbd5cd8bd_24 : Norm := ⟨"各级人民政府", "引导和支持农村可再生能源产业化经营", .require⟩
theorem cases_fbffbd5cd8bd_24 : Cases norm_fbffbd5cd8bd_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当加强农村可再生能源的人才培养，通过多种形式培养技术骨干和实用人才。 -/
def norm_fbffbd5cd8bd_26 : Norm := ⟨"各级人民政府", "加强农村可再生能源的人才培养，通过多种形式培养技术骨干和实用人才", .require⟩
theorem cases_fbffbd5cd8bd_26 : Cases norm_fbffbd5cd8bd_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当根据当地农村可再生能源开发利用的需要，建立健全农村可再生能源技术推广服务体系，加强农村可再生能源的技术指导、安全管理等公益性服务。 -/
def norm_fbffbd5cd8bd_27 : Norm := ⟨"各级人民政府", "根据当地农村可再生能源开发利用的需要，建立健全农村可再生能源技术推广服务体系，加强农村可再生能源的技术指导、安全管理等公益性服务", .require⟩
theorem cases_fbffbd5cd8bd_27 : Cases norm_fbffbd5cd8bd_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省农业行政主管部门应当制定农村可再生能源开发利用统计报表制度，调查统计全省农村可再生能源开发利用情况。 -/
def norm_fbffbd5cd8bd_34 : Norm := ⟨"省农业行政主管部门", "制定农村可再生能源开发利用统计报表制度，调查统计全省农村可再生能源开发利用情况", .require⟩
theorem cases_fbffbd5cd8bd_34 : Cases norm_fbffbd5cd8bd_34 .aligned .opposed := obligation _ _

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
-/
/- 原文节选　第六条　县级以上人民政府应当在每年10月17日扶贫日，组织相关部门和社会各界开展扶贫政策、法律、法规的宣传教育[和]{.mark}扶贫济困等活动。 -/
def norm_3fe91283670b_6 : Norm := ⟨"县级以上人民政府", "在每年10月17日扶贫日，组织相关部门和社会各界开展扶贫政策、法律、法规的宣传教育[和]{.mark}扶贫济困等活动", .require⟩
theorem cases_3fe91283670b_6 : Cases norm_3fe91283670b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府应当对在扶贫开发工作中做出突出贡献的单位和个人给予表彰。 -/
def norm_3fe91283670b_7 : Norm := ⟨"省人民政府", "对在扶贫开发工作中做出突出贡献的单位和个人给予表彰", .require⟩
theorem cases_3fe91283670b_7 : Cases norm_3fe91283670b_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省扶贫开发主管部门应当建立扶贫对象精准识别机制，对扶贫对象建档立卡，实行有进有出的动态管理。 -/
def norm_3fe91283670b_9 : Norm := ⟨"省扶贫开发主管部门", "建立扶贫对象精准识别机制，对扶贫对象建档立卡，实行有进有出的动态管理", .require⟩
theorem cases_3fe91283670b_9 : Cases norm_3fe91283670b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当将农村扶贫开发纳入国民经济和社会发展规划，并制定农村扶贫开发专项规划。 -/
def norm_3fe91283670b_10 : Norm := ⟨"县级以上人民政府", "将农村扶贫开发纳入国民经济和社会发展规划，并制定农村扶贫开发专项规划", .require⟩
theorem cases_3fe91283670b_10 : Cases norm_3fe91283670b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当组织实施整村推进、产业发展、就业培训等扶贫开发项目。 -/
def norm_3fe91283670b_11 : Norm := ⟨"县级以上人民政府", "组织实施整村推进、产业发展、就业培训等扶贫开发项目", .require⟩
theorem cases_3fe91283670b_11 : Cases norm_3fe91283670b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当组织实施定点扶贫，引导和鼓励民营企业、社会组织和个人开展扶贫活动。 -/
def norm_3fe91283670b_13 : Norm := ⟨"县级以上人民政府", "组织实施定点扶贫，引导和鼓励民营企业、社会组织和个人开展扶贫活动", .require⟩
theorem cases_3fe91283670b_13 : Cases norm_3fe91283670b_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级人民政府应当执行扶贫开发项目实施前公告公示制度。 -/
def norm_3fe91283670b_16 : Norm := ⟨"县级人民政府", "执行扶贫开发项目实施前公告公示制度", .require⟩
theorem cases_3fe91283670b_16 : Cases norm_3fe91283670b_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府以及有关部门应当建立扶贫开发考核机制，对有扶贫开发任务的市（地）、县（市）扶贫开发工作进行考核。 -/
def norm_3fe91283670b_20 : Norm := ⟨"省人民政府以及有关部门", "建立扶贫开发考核机制，对有扶贫开发任务的市（地）、县（市）扶贫开发工作进行考核", .require⟩
theorem cases_3fe91283670b_20 : Cases norm_3fe91283670b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　扶贫开发工作重点县的人民代表大会常务委员会应当每年听取同级人民政府扶贫开发工作报告[，适时开展对扶贫开发工作的监督检查。 -/
def norm_3fe91283670b_21 : Norm := ⟨"扶贫开发工作重点县的人民代表大会常务委员会", "每年听取同级人民政府扶贫开发工作报告[，适时开展对扶贫开发工作的监督检查", .require⟩
theorem cases_3fe91283670b_21 : Cases norm_3fe91283670b_21 .aligned .opposed := obligation _ _

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
-/
/- 原文节选　第五条　县级以上人民政府应当加强对本行政区域内农村集体经济组织管理工作的组织领导。 -/
def norm_dfdb2f762c2a_5 : Norm := ⟨"县级以上人民政府", "加强对本行政区域内农村集体经济组织管理工作的组织领导", .require⟩
theorem cases_dfdb2f762c2a_5 : Cases norm_dfdb2f762c2a_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　农村集体经济组织应当依据有关法律、法规，按照尊重历史、兼顾现实、程序规范、群众认可的原则，统筹考虑户籍关系、土地承包关系、与集体经济组织利益关系等因素，在民主讨论的基础上，对本集体经济组织成员的身份进行确认。 -/
def norm_dfdb2f762c2a_9 : Norm := ⟨"农村集体经济组织", "依据有关法律、法规，按照尊重历史、兼顾现实、程序规范、群众认可的原则，统筹考虑户籍关系、土地承包关系、与集体经济组织利益关系等因素，在民主讨论的基础上，对本集体经济组织成员的身份进行确认", .require⟩
theorem cases_dfdb2f762c2a_9 : Cases norm_dfdb2f762c2a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农村集体经济组织应当在乡（镇）人民政府或者街道办事处指导下起草章程，经成员大会表决通过，在县级农业农村行政主管部门的监督下实施。 -/
def norm_dfdb2f762c2a_18 : Norm := ⟨"农村集体经济组织", "在乡（镇）人民政府或者街道办事处指导下起草章程，经成员大会表决通过，在县级农业农村行政主管部门的监督下实施", .require⟩
theorem cases_dfdb2f762c2a_18 : Cases norm_dfdb2f762c2a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何组织和个人不得平调、挪用、截留、侵占、哄抢、私分、破坏或者非法查封、扣押、冻结、没收集体资产。 -/
def norm_dfdb2f762c2a_25 : Norm := ⟨"任何组织和个人", "平调、挪用、截留、侵占、哄抢、私分、破坏或者非法查封、扣押、冻结、没收集体资产", .forbid⟩
theorem cases_dfdb2f762c2a_25 : Cases norm_dfdb2f762c2a_25 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　农村集体经济组织应当单独设置财会人员。 -/
def norm_dfdb2f762c2a_34 : Norm := ⟨"农村集体经济组织", "单独设置财会人员", .require⟩
theorem cases_dfdb2f762c2a_34 : Cases norm_dfdb2f762c2a_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　农村集体经济组织财会人员应当接受乡（镇）人民政府或者街道办事处、县级以上农业农村行政主管部门的指导和监督管理。 -/
def norm_dfdb2f762c2a_35 : Norm := ⟨"农村集体经济组织财会人员", "接受乡（镇）人民政府或者街道办事处、县级以上农业农村行政主管部门的指导和监督管理", .require⟩
theorem cases_dfdb2f762c2a_35 : Cases norm_dfdb2f762c2a_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　农村集体经济组织应当按照国家规定的会计科目进行会计核算。 -/
def norm_dfdb2f762c2a_37 : Norm := ⟨"农村集体经济组织", "按照国家规定的会计科目进行会计核算", .require⟩
theorem cases_dfdb2f762c2a_37 : Cases norm_dfdb2f762c2a_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上农业农村行政主管部门应当对农村集体经济组织开展审计监督。 -/
def norm_dfdb2f762c2a_44 : Norm := ⟨"县级以上农业农村行政主管部门", "对农村集体经济组织开展审计监督", .require⟩
theorem cases_dfdb2f762c2a_44 : Cases norm_dfdb2f762c2a_44 .aligned .opposed := obligation _ _

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
-/
/- 原文节选　第三条　各级人民政府应当加强对农田水利工作的领导，将农田水利建设纳入国民经济和社会发展规划，采取有效措施，保障农田水利事业的发展。 -/
def norm_342de8a767b8_3 : Norm := ⟨"各级人民政府", "加强对农田水利工作的领导，将农田水利建设纳入国民经济和社会发展规划，采取有效措施，保障农田水利事业的发展", .require⟩
theorem cases_342de8a767b8_3 : Cases norm_342de8a767b8_3 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当根据经济发展和农田水利建设的需要，逐步增加对农田水利建设的投入，建立稳定的农田水利建设投入机制。 -/
def norm_342de8a767b8_12 : Norm := ⟨"各级人民政府", "根据经济发展和农田水利建设的需要，逐步增加对农田水利建设的投入，建立稳定的农田水利建设投入机制", .require⟩
theorem cases_342de8a767b8_12 : Cases norm_342de8a767b8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当按照农田水利规划，统筹安排项目，集中整合使用农田水利建设资金和农业综合开发、扶贫开发、以工代赈、商品粮基地建设、土地整理等与农田水利建设有关的资金，提高资金使用效率。 -/
def norm_342de8a767b8_13 : Norm := ⟨"各级人民政府", "按照农田水利规划，统筹安排项目，集中整合使用农田水利建设资金和农业综合开发、扶贫开发、以工代赈、商品粮基地建设、土地整理等与农田水利建设有关的资金，提高资金使用效率", .require⟩
theorem cases_342de8a767b8_13 : Cases norm_342de8a767b8_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县以上人民政府应当按照国家和省的有关规定划定农田水利工程的管理范围，明确边界，设立标志，并发给土地权属凭证。 -/
def norm_342de8a767b8_22 : Norm := ⟨"县以上人民政府", "按照国家和省的有关规定划定农田水利工程的管理范围，明确边界，设立标志，并发给土地权属凭证", .require⟩
theorem cases_342de8a767b8_22 : Cases norm_342de8a767b8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当科学界定农田水利工程管理单位的类别，合理定岗定编，将纯公益性农田水利工程管理单位和准公益性农田水利工程管理单位公益性部分的基本支出列入本级财政预算，保证农田水利工程运行费和维修养护费足额到位。 -/
def norm_342de8a767b8_28 : Norm := ⟨"各级人民政府", "科学界定农田水利工程管理单位的类别，合理定岗定编，将纯公益性农田水利工程管理单位和准公益性农田水利工程管理单位公益性部分的基本支出列入本级财政预算，保证农田水利工程运行费和维修养护费足额到位", .require⟩
theorem cases_342de8a767b8_28 : Cases norm_342de8a767b8_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供水单位应当保证正常供水，形成完善的供水管理模式和经营机制，降低运行成本，提高供水服务质量。 -/
def norm_342de8a767b8_33 : Norm := ⟨"供水单位", "保证正常供水，形成完善的供水管理模式和经营机制，降低运行成本，提高供水服务质量", .require⟩
theorem cases_342de8a767b8_33 : Cases norm_342de8a767b8_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级水行政主管部门应当扶持和规范农民用水合作组织，发挥其在灌溉、排水管理和农田水利工程使用中的作用。 -/
def norm_342de8a767b8_35 : Norm := ⟨"各级水行政主管部门", "扶持和规范农民用水合作组织，发挥其在灌溉、排水管理和农田水利工程使用中的作用", .require⟩
theorem cases_342de8a767b8_35 : Cases norm_342de8a767b8_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当加强节水灌溉的组织、指导和宣传。 -/
def norm_342de8a767b8_36 : Norm := ⟨"各级人民政府", "加强节水灌溉的组织、指导和宣传", .require⟩
theorem cases_342de8a767b8_36 : Cases norm_342de8a767b8_36 .aligned .opposed := obligation _ _

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
-/
/- 原文节选　第七条　县级以上人民政府应当推进动物防疫信息化建设和推广应用，加强动物防疫信息采集、传输、汇总、分析和评估工作，建立动物防疫信息可追溯体系。 -/
def norm_d327951cded6_7 : Norm := ⟨"县级以上人民政府", "推进动物防疫信息化建设和推广应用，加强动物防疫信息采集、传输、汇总、分析和评估工作，建立动物防疫信息可追溯体系", .require⟩
theorem cases_d327951cded6_7 : Cases norm_d327951cded6_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　饲养动物的单位和个人应当依法履行动物疫病强制免疫义务。 -/
def norm_d327951cded6_9 : Norm := ⟨"饲养动物的单位和个人", "依法履行动物疫病强制免疫义务", .require⟩
theorem cases_d327951cded6_9 : Cases norm_d327951cded6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上动物疫病预防控制机构应当根据强制免疫密度和抗体水平，对本行政区域强制免疫效果进行评价。 -/
def norm_d327951cded6_10 : Norm := ⟨"县级以上动物疫病预防控制机构", "根据强制免疫密度和抗体水平，对本行政区域强制免疫效果进行评价", .require⟩
theorem cases_d327951cded6_10 : Cases norm_d327951cded6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府农业农村主管部门应当根据国家动物疫病监测计划，制定全省动物疫病监测计划。 -/
def norm_d327951cded6_11 : Norm := ⟨"省人民政府农业农村主管部门", "根据国家动物疫病监测计划，制定全省动物疫病监测计划", .require⟩
theorem cases_d327951cded6_11 : Cases norm_d327951cded6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当根据国务院农业农村主管部门动物疫病净化、消灭规划，逐级制定并组织实施净化、消灭计划。 -/
def norm_d327951cded6_14 : Norm := ⟨"县级以上人民政府", "根据国务院农业农村主管部门动物疫病净化、消灭规划，逐级制定并组织实施净化、消灭计划", .require⟩
theorem cases_d327951cded6_14 : Cases norm_d327951cded6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当组织卫生健康、农业农村、林业和草原等部门建立人畜共患传染病防治的协作机制。 -/
def norm_d327951cded6_17 : Norm := ⟨"县级以上人民政府", "组织卫生健康、农业农村、林业和草原等部门建立人畜共患传染病防治的协作机制", .require⟩
theorem cases_d327951cded6_17 : Cases norm_d327951cded6_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当按照国家规定，配备与当地动物、动物产品检疫工作相适应的官方兽医。 -/
def norm_d327951cded6_20 : Norm := ⟨"县级以上人民政府", "按照国家规定，配备与当地动物、动物产品检疫工作相适应的官方兽医", .require⟩
theorem cases_d327951cded6_20 : Cases norm_d327951cded6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级动物卫生监督机构应当根据动物养殖规模以及分布情况，合理设置动物检疫申报点，并将动物检疫申报点、检疫范围、检疫对象和联系电话等有关事项向社会公布。 -/
def norm_d327951cded6_22 : Norm := ⟨"县级动物卫生监督机构", "根据动物养殖规模以及分布情况，合理设置动物检疫申报点，并将动物检疫申报点、检疫范围、检疫对象和联系电话等有关事项向社会公布", .require⟩
theorem cases_d327951cded6_22 : Cases norm_d327951cded6_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　省人民政府应当制定动物疫情应急处置防疫物资分级储备标准。 -/
def norm_d327951cded6_34 : Norm := ⟨"省人民政府", "制定动物疫情应急处置防疫物资分级储备标准", .require⟩
theorem cases_d327951cded6_34 : Cases norm_d327951cded6_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　各级人民政府应当扶持动物防疫社会化服务组织发展，鼓励兽医行业协会、执业兽医、乡村兽医等单位和个人提供动物防疫服务并参与动物防疫工作。 -/
def norm_d327951cded6_36 : Norm := ⟨"各级人民政府", "扶持动物防疫社会化服务组织发展，鼓励兽医行业协会、执业兽医、乡村兽医等单位和个人提供动物防疫服务并参与动物防疫工作", .require⟩
theorem cases_d327951cded6_36 : Cases norm_d327951cded6_36 .aligned .opposed := obligation _ _

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
-/
/- 原文节选　第八条　县级以上人民政府应当将劳动保障监察所需经费列入本级财政预算。 -/
def norm_87247e0a3ac6_8 : Norm := ⟨"县级以上人民政府", "将劳动保障监察所需经费列入本级财政预算", .require⟩
theorem cases_87247e0a3ac6_8 : Cases norm_87247e0a3ac6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　人力资源和社会保障行政部门应当建立举报、投诉制度，向社会公布举报、投诉电话，设置举报、投诉信箱和电子信箱，指定人员受理举报、投诉。 -/
def norm_87247e0a3ac6_15 : Norm := ⟨"人力资源和社会保障行政部门", "建立举报、投诉制度，向社会公布举报、投诉电话，设置举报、投诉信箱和电子信箱，指定人员受理举报、投诉", .require⟩
theorem cases_87247e0a3ac6_15 : Cases norm_87247e0a3ac6_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　人力资源和社会保障行政部门应当建立劳动保障守法诚信档案及劳动保障诚信等级评价制度。 -/
def norm_87247e0a3ac6_28 : Norm := ⟨"人力资源和社会保障行政部门", "建立劳动保障守法诚信档案及劳动保障诚信等级评价制度", .require⟩
theorem cases_87247e0a3ac6_28 : Cases norm_87247e0a3ac6_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　各级人民政府应当建立有欠薪记录用人单位工资支付保障金制度。 -/
def norm_87247e0a3ac6_29 : Norm := ⟨"各级人民政府", "建立有欠薪记录用人单位工资支付保障金制度", .require⟩
theorem cases_87247e0a3ac6_29 : Cases norm_87247e0a3ac6_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　各级人民政府应当逐步建立应急工资支付保障金制度。 -/
def norm_87247e0a3ac6_30 : Norm := ⟨"各级人民政府", "逐步建立应急工资支付保障金制度", .require⟩
theorem cases_87247e0a3ac6_30 : Cases norm_87247e0a3ac6_30 .aligned .opposed := obligation _ _

/- 《黑龙江省劳动力市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48cc64a3d61
-/
/- 原文节选　第四条　各级人民政府应当把培育和发展劳动力市场纳入国民经济和社会发展规划，坚持积极的就业方针，鼓励和引导劳动者多形式、多渠道实现就业，确保劳动力资源得到合理开发和有效配置，促进经济发展，保障社会稳定。 -/
def norm_84da2867285b_4 : Norm := ⟨"各级人民政府", "把培育和发展劳动力市场纳入国民经济和社会发展规划，坚持积极的就业方针，鼓励和引导劳动者多形式、多渠道实现就业，确保劳动力资源得到合理开发和有效配置，促进经济发展，保障社会稳定", .require⟩
theorem cases_84da2867285b_4 : Cases norm_84da2867285b_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　人力资源和社会保障行政部门应当对职业中介机构和用人单位执行劳动和社会保障法律、法规的情况进行监督检查。 -/
def norm_84da2867285b_6 : Norm := ⟨"人力资源和社会保障行政部门", "对职业中介机构和用人单位执行劳动和社会保障法律、法规的情况进行监督检查", .require⟩
theorem cases_84da2867285b_6 : Cases norm_84da2867285b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　人力资源和社会保障行政部门应当及时开展空岗调查，了解用人单位空岗信息。 -/
def norm_84da2867285b_16 : Norm := ⟨"人力资源和社会保障行政部门", "及时开展空岗调查，了解用人单位空岗信息", .require⟩
theorem cases_84da2867285b_16 : Cases norm_84da2867285b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用人单位应当自确定招用之日起一个月内与被招用人员依法签订书面劳动合同，并参加社会保险。 -/
def norm_84da2867285b_17 : Norm := ⟨"用人单位", "自确定招用之日起一个月内与被招用人员依法签订书面劳动合同，并参加社会保险", .require⟩
theorem cases_84da2867285b_17 : Cases norm_84da2867285b_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　职业中介机构应当按规定向批准机关如实填报有关统计报表。 -/
def norm_84da2867285b_27 : Norm := ⟨"职业中介机构", "按规定向批准机关如实填报有关统计报表", .require⟩
theorem cases_84da2867285b_27 : Cases norm_84da2867285b_27 .aligned .opposed := obligation _ _

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
-/
/- 原文节选　第四条　县级以上人民政府应当加强对医疗保障基金监督管理工作的领导，建立健全医疗保障基金监督管理机制和执法体系，加强人员力量，强化技术手段，建立医疗保障基金监督管理联席会议制度，协调解决医疗保障基金监督管理工作中的重大问题，按照财政事权与支出责任相适应原则，将所需工作经费纳入本级财政预算。 -/
def norm_afcbd31cdcbd_4 : Norm := ⟨"县级以上人民政府", "加强对医疗保障基金监督管理工作的领导，建立健全医疗保障基金监督管理机制和执法体系，加强人员力量，强化技术手段，建立医疗保障基金监督管理联席会议制度，协调解决医疗保障基金监督管理工作中的重大问题，按照财政事权与支出责任相适应原则，将所需工作经费纳入本级财政预算", .require⟩
theorem cases_afcbd31cdcbd_4 : Cases norm_afcbd31cdcbd_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　税务部门应当依法按时足额征收基本医疗保险费，通过信息共享平台及时准确向医疗保障经办机构反馈征收信息。 -/
def norm_afcbd31cdcbd_14 : Norm := ⟨"税务部门", "依法按时足额征收基本医疗保险费，通过信息共享平台及时准确向医疗保障经办机构反馈征收信息", .require⟩
theorem cases_afcbd31cdcbd_14 : Cases norm_afcbd31cdcbd_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当及时足额安排本级城乡居民基本医疗保险补助资金、医疗救助资金。 -/
def norm_afcbd31cdcbd_18 : Norm := ⟨"县级以上人民政府", "及时足额安排本级城乡居民基本医疗保险补助资金、医疗救助资金", .require⟩
theorem cases_afcbd31cdcbd_18 : Cases norm_afcbd31cdcbd_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府医疗保障行政部门应当建立健全医疗保障基金监测分析机制，实施基金运行监控和风险预警。 -/
def norm_afcbd31cdcbd_19 : Norm := ⟨"县级以上人民政府医疗保障行政部门", "建立健全医疗保障基金监测分析机制，实施基金运行监控和风险预警", .require⟩
theorem cases_afcbd31cdcbd_19 : Cases norm_afcbd31cdcbd_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府医疗保障行政部门应当会同财政部门、税务部门建立医疗保障基金预算绩效管理制度，对医疗保障基金运行实施全过程预算绩效管理。 -/
def norm_afcbd31cdcbd_20 : Norm := ⟨"县级以上人民政府医疗保障行政部门", "会同财政部门、税务部门建立医疗保障基金预算绩效管理制度，对医疗保障基金运行实施全过程预算绩效管理", .require⟩
theorem cases_afcbd31cdcbd_20 : Cases norm_afcbd31cdcbd_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府医疗保障行政部门和医疗保障经办机构应当执行医疗保障待遇清单制度，统筹推进医保支付方式改革，实行医保目录动态管理，深化药品和医用耗材集中带量采购制度改革，完善价格治理机制，促进医疗保障基金合理有效使用。 -/
def norm_afcbd31cdcbd_21 : Norm := ⟨"县级以上人民政府医疗保障行政部门和医疗保障经办机构", "执行医疗保障待遇清单制度，统筹推进医保支付方式改革，实行医保目录动态管理，深化药品和医用耗材集中带量采购制度改革，完善价格治理机制，促进医疗保障基金合理有效使用", .require⟩
theorem cases_afcbd31cdcbd_21 : Cases norm_afcbd31cdcbd_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府医疗保障行政部门应当加强医疗保障信息化、标准化建设，建立完善医疗保障信息系统，推进电子处方、电子病历和医保电子凭证等应用，实现医疗保障信息互联互通、数据共享。 -/
def norm_afcbd31cdcbd_22 : Norm := ⟨"县级以上人民政府医疗保障行政部门", "加强医疗保障信息化、标准化建设，建立完善医疗保障信息系统，推进电子处方、电子病历和医保电子凭证等应用，实现医疗保障信息互联互通、数据共享", .require⟩
theorem cases_afcbd31cdcbd_22 : Cases norm_afcbd31cdcbd_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　医疗保障经办机构应当规范并向社会公开经办程序，提高经办效率，完善异地就医直接结算机制，推进联网结算，提供标准化、规范化、便利化的医疗保障经办服务。 -/
def norm_afcbd31cdcbd_24 : Norm := ⟨"医疗保障经办机构", "规范并向社会公开经办程序，提高经办效率，完善异地就医直接结算机制，推进联网结算，提供标准化、规范化、便利化的医疗保障经办服务", .require⟩
theorem cases_afcbd31cdcbd_24 : Cases norm_afcbd31cdcbd_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　医疗保障经办机构应当建立健全业务、财务、安全和风险管理制度，做好服务协议管理、费用监控、基金拨付、待遇审核及支付等工作，定期聘请第三方机构对内控风险进行评估，并按照年度向社会公开医疗保障基金的收入、支出、结余等情况，接受社会监督。 -/
def norm_afcbd31cdcbd_25 : Norm := ⟨"医疗保障经办机构", "建立健全业务、财务、安全和风险管理制度，做好服务协议管理、费用监控、基金拨付、待遇审核及支付等工作，定期聘请第三方机构对内控风险进行评估，并按照年度向社会公开医疗保障基金的收入、支出、结余等情况，接受社会监督", .require⟩
theorem cases_afcbd31cdcbd_25 : Cases norm_afcbd31cdcbd_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　医疗保障经办机构应当完善核算制度，对定点医药机构上传的医药费用信息实行初审、复审两级审核，逐步通过医疗保障信息系统实现医药费用审核全覆盖。 -/
def norm_afcbd31cdcbd_28 : Norm := ⟨"医疗保障经办机构", "完善核算制度，对定点医药机构上传的医药费用信息实行初审、复审两级审核，逐步通过医疗保障信息系统实现医药费用审核全覆盖", .require⟩
theorem cases_afcbd31cdcbd_28 : Cases norm_afcbd31cdcbd_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　医疗保障经办机构应当建立定期对账制度，按月进行业务与财务对账，以及与财政部门、税务部门、银行、定点医药机构对账，确保医疗保障基金与相关各方数据准确、一致。 -/
def norm_afcbd31cdcbd_29 : Norm := ⟨"医疗保障经办机构", "建立定期对账制度，按月进行业务与财务对账，以及与财政部门、税务部门、银行、定点医药机构对账，确保医疗保障基金与相关各方数据准确、一致", .require⟩
theorem cases_afcbd31cdcbd_29 : Cases norm_afcbd31cdcbd_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　医疗保障经办机构应当对定点医药机构每年至少开展一次履行服务协议情况的稽核检查。 -/
def norm_afcbd31cdcbd_30 : Norm := ⟨"医疗保障经办机构", "对定点医药机构每年至少开展一次履行服务协议情况的稽核检查", .require⟩
theorem cases_afcbd31cdcbd_30 : Cases norm_afcbd31cdcbd_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　医疗保障经办机构应当制定定点医药机构考核管理办法，对定点医药机构实行年度考核，并根据考核结果实施激励和惩戒。 -/
def norm_afcbd31cdcbd_31 : Norm := ⟨"医疗保障经办机构", "制定定点医药机构考核管理办法，对定点医药机构实行年度考核，并根据考核结果实施激励和惩戒", .require⟩
theorem cases_afcbd31cdcbd_31 : Cases norm_afcbd31cdcbd_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　定点医药机构应当落实医疗保障基金使用自我管理主体责任，按月检查本单位医疗保障基金使用情况，及时纠正医疗保障基金使用不规范的行为。 -/
def norm_afcbd31cdcbd_34 : Norm := ⟨"定点医药机构", "落实医疗保障基金使用自我管理主体责任，按月检查本单位医疗保障基金使用情况，及时纠正医疗保障基金使用不规范的行为", .require⟩
theorem cases_afcbd31cdcbd_34 : Cases norm_afcbd31cdcbd_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　定点医药机构及其工作人员应当执行实名就医和购药管理规定，核验参保人员医疗保障凭证，按照诊疗规范提供合理、必要的医药服务，向参保人员如实出具费用单据和相关资料。 -/
def norm_afcbd31cdcbd_35 : Norm := ⟨"定点医药机构及其工作人员", "执行实名就医和购药管理规定，核验参保人员医疗保障凭证，按照诊疗规范提供合理、必要的医药服务，向参保人员如实出具费用单据和相关资料", .require⟩
theorem cases_afcbd31cdcbd_35 : Cases norm_afcbd31cdcbd_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　定点医药机构应当按照规定保管财务账目、会计凭证、处方、病历、治疗检查记录、费用明细、药品和医用耗材出入库记录等资料，及时通过医疗保障信息系统全面准确传送参保人员处方信息、费用明细、出入院信息、医疗保障基金结算信息等医疗保障基金使用有关数据。 -/
def norm_afcbd31cdcbd_36 : Norm := ⟨"定点医药机构", "按照规定保管财务账目、会计凭证、处方、病历、治疗检查记录、费用明细、药品和医用耗材出入库记录等资料，及时通过医疗保障信息系统全面准确传送参保人员处方信息、费用明细、出入院信息、医疗保障基金结算信息等医疗保障基金使用有关数据", .require⟩
theorem cases_afcbd31cdcbd_36 : Cases norm_afcbd31cdcbd_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　参保人员应当持本人医疗保障凭证就医、购药，并主动出示接受查验。 -/
def norm_afcbd31cdcbd_43 : Norm := ⟨"参保人员", "持本人医疗保障凭证就医、购药，并主动出示接受查验", .require⟩
theorem cases_afcbd31cdcbd_43 : Cases norm_afcbd31cdcbd_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　参保人员不得利用其享受医疗保障待遇的机会转卖药品，接受返还现金、实物或者获得其他非法利益。 -/
def norm_afcbd31cdcbd_44 : Norm := ⟨"参保人员", "利用其享受医疗保障待遇的机会转卖药品，接受返还现金、实物或者获得其他非法利益", .forbid⟩
theorem cases_afcbd31cdcbd_44 : Cases norm_afcbd31cdcbd_44 .opposed .aligned := prohibition _ _

/- 原文节选　第四十六条　县级以上人民政府医疗保障行政部门应当加强对医疗保障经办机构、定点医药机构以及其工作人员、参保人员及医疗救助对象等涉及医疗保障基金使用管理情况的监督检查。 -/
def norm_afcbd31cdcbd_46 : Norm := ⟨"县级以上人民政府医疗保障行政部门", "加强对医疗保障经办机构、定点医药机构以及其工作人员、参保人员及医疗救助对象等涉及医疗保障基金使用管理情况的监督检查", .require⟩
theorem cases_afcbd31cdcbd_46 : Cases norm_afcbd31cdcbd_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府医疗保障行政部门应当依托医疗保障信息系统，建立医疗保障基金智能监控系统，运用大数据技术，加强医疗保障基金使用事前违规提醒、事中违规审核、事后违规线索筛查，提高医疗保障基金监管效能。 -/
def norm_afcbd31cdcbd_48 : Norm := ⟨"县级以上人民政府医疗保障行政部门", "依托医疗保障信息系统，建立医疗保障基金智能监控系统，运用大数据技术，加强医疗保障基金使用事前违规提醒、事中违规审核、事后违规线索筛查，提高医疗保障基金监管效能", .require⟩
theorem cases_afcbd31cdcbd_48 : Cases norm_afcbd31cdcbd_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府医疗保障行政部门应当定期向社会公布医疗保障基金监督检查结果，依法对违法违规使用医疗保障基金的典型案件公开曝光，并接受社会监督。 -/
def norm_afcbd31cdcbd_51 : Norm := ⟨"县级以上人民政府医疗保障行政部门", "定期向社会公布医疗保障基金监督检查结果，依法对违法违规使用医疗保障基金的典型案件公开曝光，并接受社会监督", .require⟩
theorem cases_afcbd31cdcbd_51 : Cases norm_afcbd31cdcbd_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　省人民政府医疗保障行政部门应当建立医疗保障信用管理制度，对参保单位、参保人员、定点医药机构及其医保医师、药师、护师、技师等从业人员实施分级分类信用管理，开展医疗保障信用评价，并将信用评价结果与预算管理、检查稽核、服务协议管理等相关联，推送至公共信用信息平台，依法依规实施守信激励和失信惩戒。 -/
def norm_afcbd31cdcbd_52 : Norm := ⟨"省人民政府医疗保障行政部门", "建立医疗保障信用管理制度，对参保单位、参保人员、定点医药机构及其医保医师、药师、护师、技师等从业人员实施分级分类信用管理，开展医疗保障信用评价，并将信用评价结果与预算管理、检查稽核、服务协议管理等相关联，推送至公共信用信息平台，依法依规实施守信激励和失信惩戒", .require⟩
theorem cases_afcbd31cdcbd_52 : Cases norm_afcbd31cdcbd_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　医疗保障行政部门应当定期对其行政执法人员开展执法能力培训。 -/
def norm_afcbd31cdcbd_55 : Norm := ⟨"医疗保障行政部门", "定期对其行政执法人员开展执法能力培训", .require⟩
theorem cases_afcbd31cdcbd_55 : Cases norm_afcbd31cdcbd_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府医疗保障行政部门应当建立医疗保障基金社会监督员制度，聘请人大代表、政协委员、参保人员代表和新闻媒体代表等担任社会监督员，参与医疗保障基金监督活动。 -/
def norm_afcbd31cdcbd_56 : Norm := ⟨"县级以上人民政府医疗保障行政部门", "建立医疗保障基金社会监督员制度，聘请人大代表、政协委员、参保人员代表和新闻媒体代表等担任社会监督员，参与医疗保障基金监督活动", .require⟩
theorem cases_afcbd31cdcbd_56 : Cases norm_afcbd31cdcbd_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　县级以上人民政府应当将医疗保障基金预算执行情况纳入政府上一年预算执行情况报告，接受同级人民代表大会及其常务委员会监督。 -/
def norm_afcbd31cdcbd_57 : Norm := ⟨"县级以上人民政府", "将医疗保障基金预算执行情况纳入政府上一年预算执行情况报告，接受同级人民代表大会及其常务委员会监督", .require⟩
theorem cases_afcbd31cdcbd_57 : Cases norm_afcbd31cdcbd_57 .aligned .opposed := obligation _ _

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
-/
/- 原文节选　第七条　县级以上人民政府应当采取措施，鼓励、支持单位和个人以投资、捐赠、提供技术服务、志愿服务等方式，参与历史文化建筑的保护和保护性利用。 -/
def norm_6a7768162515_7 : Norm := ⟨"县级以上人民政府", "采取措施，鼓励、支持单位和个人以投资、捐赠、提供技术服务、志愿服务等方式，参与历史文化建筑的保护和保护性利用", .require⟩
theorem cases_6a7768162515_7 : Cases norm_6a7768162515_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当将历史文化建筑保护规划纳入城乡规划。 -/
def norm_6a7768162515_21 : Norm := ⟨"县级以上人民政府", "将历史文化建筑保护规划纳入城乡规划", .require⟩
theorem cases_6a7768162515_21 : Cases norm_6a7768162515_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当鼓励、支持符合历史文化建筑保护要求的保护性利用活动，发展与保护相适应的文化、旅游等相关产业。 -/
def norm_6a7768162515_31 : Norm := ⟨"县级以上人民政府", "鼓励、支持符合历史文化建筑保护要求的保护性利用活动，发展与保护相适应的文化、旅游等相关产业", .require⟩
theorem cases_6a7768162515_31 : Cases norm_6a7768162515_31 .aligned .opposed := obligation _ _

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
-/
/- 原文节选　第五十一条　公民不得同时担任两个以上无隶属关系的行政区域的人民代表大会代表。 -/
def norm_187968d4aeae_51 : Norm := ⟨"公民", "同时担任两个以上无隶属关系的行政区域的人民代表大会代表", .forbid⟩
theorem cases_187968d4aeae_51 : Cases norm_187968d4aeae_51 .opposed .aligned := prohibition _ _

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
-/
/- 原文节选　第四条　各级人民政府应当采取措施，制止不正当竞争行为，为公平竞争创造良好的环境和条件。 -/
def norm_edfff2d48ad5_4 : Norm := ⟨"各级人民政府", "采取措施，制止不正当竞争行为，为公平竞争创造良好的环境和条件", .require⟩
theorem cases_edfff2d48ad5_4 : Cases norm_edfff2d48ad5_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　国家机关工作人员不得支持、包庇不正当竞争行为。 -/
def norm_edfff2d48ad5_6 : Norm := ⟨"国家机关工作人员", "支持、包庇不正当竞争行为", .forbid⟩
theorem cases_edfff2d48ad5_6 : Cases norm_edfff2d48ad5_6 .opposed .aligned := prohibition _ _

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
-/
/- 原文节选　第七条　供电企业应当加大预防窃电的投入，采用先进、实用的技术措施和设备预防窃电行为的发生。 -/
def norm_ad98c66443ab_7 : Norm := ⟨"供电企业", "加大预防窃电的投入，采用先进、实用的技术措施和设备预防窃电行为的发生", .require⟩
theorem cases_ad98c66443ab_7 : Cases norm_ad98c66443ab_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　供电企业应当依法建立、健全供用电管理制度，加强内部职工的法制教育和职业道德教育，按规定对供电线路、用电计量装置和用电户用电情况进行用电检查，维护电网安全和供电秩序。 -/
def norm_ad98c66443ab_8 : Norm := ⟨"供电企业", "依法建立、健全供用电管理制度，加强内部职工的法制教育和职业道德教育，按规定对供电线路、用电计量装置和用电户用电情况进行用电检查，维护电网安全和供电秩序", .require⟩
theorem cases_ad98c66443ab_8 : Cases norm_ad98c66443ab_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　用电检查人员不得私自保管涉嫌窃电的工具、装置。 -/
def norm_ad98c66443ab_26 : Norm := ⟨"用电检查人员", "私自保管涉嫌窃电的工具、装置", .forbid⟩
theorem cases_ad98c66443ab_26 : Cases norm_ad98c66443ab_26 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　供电企业配备的用电检查人员应当熟悉与供用电业务有关的法律、法规、规章、技术标准以及供用电管理规章制度，并经省供电企业统一考试，取得用电检查证后，方可从事用电检查工作。 -/
def norm_ad98c66443ab_27 : Norm := ⟨"供电企业配备的用电检查人员", "熟悉与供用电业务有关的法律、法规、规章、技术标准以及供用电管理规章制度，并经省供电企业统一考试，取得用电检查证后，方可从事用电检查工作", .require⟩
theorem cases_ad98c66443ab_27 : Cases norm_ad98c66443ab_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　电力行政管理部门应当从供电企业中选拔熟悉有关法律、法规、规章，掌握有关电力专业技术知识的人员，对其进行培训、考核，协助各级电力行政管理部门进行反窃电的相关工作。 -/
def norm_ad98c66443ab_36 : Norm := ⟨"电力行政管理部门", "从供电企业中选拔熟悉有关法律、法规、规章，掌握有关电力专业技术知识的人员，对其进行培训、考核，协助各级电力行政管理部门进行反窃电的相关工作", .require⟩
theorem cases_ad98c66443ab_36 : Cases norm_ad98c66443ab_36 .aligned .opposed := obligation _ _

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
-/
/- 原文节选　第七条　国家安全机关应当制定反间谍安全防范工作规划、计划，协调、指导机关、人民团体、重点企业事业组织等建立国家安全人民防线组织，制定工作制度，指导、检查其开展工作，会同有关部门对其工作情况进行考核。 -/
def norm_1f71c0aa5ab6_7 : Norm := ⟨"国家安全机关", "制定反间谍安全防范工作规划、计划，协调、指导机关、人民团体、重点企业事业组织等建立国家安全人民防线组织，制定工作制度，指导、检查其开展工作，会同有关部门对其工作情况进行考核", .require⟩
theorem cases_1f71c0aa5ab6_7 : Cases norm_1f71c0aa5ab6_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　国家安全机关应当会同有关部门，研究确定反间谍安全防范工作重点地区和重点单位范围，支持和帮助重点地区、重点单位开展反间谍安全防范工作。 -/
def norm_1f71c0aa5ab6_8 : Norm := ⟨"国家安全机关", "会同有关部门，研究确定反间谍安全防范工作重点地区和重点单位范围，支持和帮助重点地区、重点单位开展反间谍安全防范工作", .require⟩
theorem cases_1f71c0aa5ab6_8 : Cases norm_1f71c0aa5ab6_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　国家安全机关应当定期协调、指导有关部门对本单位、本系统、本行业反间谍安全防范工作进行检查，及时发现、消除安全隐患。 -/
def norm_1f71c0aa5ab6_10 : Norm := ⟨"国家安全机关", "定期协调、指导有关部门对本单位、本系统、本行业反间谍安全防范工作进行检查，及时发现、消除安全隐患", .require⟩
theorem cases_1f71c0aa5ab6_10 : Cases norm_1f71c0aa5ab6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　国家安全机关应当对重点单位反间谍安全防范的技术、网络、设施设备、周边环境等情况，定期进行风险评估，根据评估结果提出整改意见。 -/
def norm_1f71c0aa5ab6_11 : Norm := ⟨"国家安全机关", "对重点单位反间谍安全防范的技术、网络、设施设备、周边环境等情况，定期进行风险评估，根据评估结果提出整改意见", .require⟩
theorem cases_1f71c0aa5ab6_11 : Cases norm_1f71c0aa5ab6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　国家安全机关应当利用综合治理工作信息化平台，加强反间谍安全防范平台建设，推进反间谍安全防范工作的信息化、智能化。 -/
def norm_1f71c0aa5ab6_12 : Norm := ⟨"国家安全机关", "利用综合治理工作信息化平台，加强反间谍安全防范平台建设，推进反间谍安全防范工作的信息化、智能化", .require⟩
theorem cases_1f71c0aa5ab6_12 : Cases norm_1f71c0aa5ab6_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　国家安全机关应当编写、制作反间谍安全防范宣传册、宣传画、宣传片等，为机关、人民团体、企业事业组织、其他社会组织提供学习和宣传教育资料。 -/
def norm_1f71c0aa5ab6_25 : Norm := ⟨"国家安全机关", "编写、制作反间谍安全防范宣传册、宣传画、宣传片等，为机关、人民团体、企业事业组织、其他社会组织提供学习和宣传教育资料", .require⟩
theorem cases_1f71c0aa5ab6_25 : Cases norm_1f71c0aa5ab6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　教育行政部门应当组织高等院校和中小学校开展反间谍安全防范教育，并检查其落实情况。 -/
def norm_1f71c0aa5ab6_28 : Norm := ⟨"教育行政部门", "组织高等院校和中小学校开展反间谍安全防范教育，并检查其落实情况", .require⟩
theorem cases_1f71c0aa5ab6_28 : Cases norm_1f71c0aa5ab6_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　人力资源和社会保障部门应当将反间谍安全防范法律法规和知识纳入专业技术人员继续教育培训的内容。 -/
def norm_1f71c0aa5ab6_29 : Norm := ⟨"人力资源和社会保障部门", "将反间谍安全防范法律法规和知识纳入专业技术人员继续教育培训的内容", .require⟩
theorem cases_1f71c0aa5ab6_29 : Cases norm_1f71c0aa5ab6_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　司法行政部门应当将反间谍安全防范法律法规和知识纳入法治宣传教育总体规划和年度计划，推动反间谍安全防范等法律法规宣传工作进机关、进学校、进企业、进乡村、进社区、进家庭。 -/
def norm_1f71c0aa5ab6_30 : Norm := ⟨"司法行政部门", "将反间谍安全防范法律法规和知识纳入法治宣传教育总体规划和年度计划，推动反间谍安全防范等法律法规宣传工作进机关、进学校、进企业、进乡村、进社区、进家庭", .require⟩
theorem cases_1f71c0aa5ab6_30 : Cases norm_1f71c0aa5ab6_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当开展反间谍安全防范工作，对人民防线组织建设、开展宣传教育、配备设施设备、表彰、奖励等工作纳入同级政府部门预算统筹保障。 -/
def norm_1f71c0aa5ab6_34 : Norm := ⟨"县级以上人民政府", "开展反间谍安全防范工作，对人民防线组织建设、开展宣传教育、配备设施设备、表彰、奖励等工作纳入同级政府部门预算统筹保障", .require⟩
theorem cases_1f71c0aa5ab6_34 : Cases norm_1f71c0aa5ab6_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　国家安全机关和其他有关机关应当严格为举报人保密，保护举报人的人身财产安全。 -/
def norm_1f71c0aa5ab6_36 : Norm := ⟨"国家安全机关和其他有关机关", "严格为举报人保密，保护举报人的人身财产安全", .require⟩
theorem cases_1f71c0aa5ab6_36 : Cases norm_1f71c0aa5ab6_36 .aligned .opposed := obligation _ _

/- 《黑龙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017370700aa705b2
-/
/- 原文节选　第四条　司法鉴定机构应当统筹规划、合理布局、优化结构、有序发展。 -/
def norm_a7757cac9279_4 : Norm := ⟨"司法鉴定机构", "统筹规划、合理布局、优化结构、有序发展", .require⟩
theorem cases_a7757cac9279_4 : Cases norm_a7757cac9279_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当根据经济社会发展状况，将司法鉴定必需的工作经费以及符合法律援助条件的司法鉴定经费纳入本级司法行政部门预算。 -/
def norm_a7757cac9279_12 : Norm := ⟨"县级以上人民政府", "根据经济社会发展状况，将司法鉴定必需的工作经费以及符合法律援助条件的司法鉴定经费纳入本级司法行政部门预算", .require⟩
theorem cases_a7757cac9279_12 : Cases norm_a7757cac9279_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　司法鉴定机构应当向省司法行政部门提交年度执业情况报告和名册编制申报材料，经省司法行政部门审核，对符合本条例规定执业条件的司法鉴定机构和司法鉴定人，编入年度名册。 -/
def norm_a7757cac9279_35 : Norm := ⟨"司法鉴定机构", "向省司法行政部门提交年度执业情况报告和名册编制申报材料，经省司法行政部门审核，对符合本条例规定执业条件的司法鉴定机构和司法鉴定人，编入年度名册", .require⟩
theorem cases_a7757cac9279_35 : Cases norm_a7757cac9279_35 .aligned .opposed := obligation _ _

/- 《黑龙江省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467ad3ee906b7
-/
/- 原文节选　第六条　县级以上各级人民代表大会常务委员会应当加强对规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，健全备案审查统筹协调、衔接联动等工作机制，持续推进备案审查信息化建设。 -/
def norm_f488c3c61add_6 : Norm := ⟨"县级以上各级人民代表大会常务委员会", "加强对规范性文件备案审查工作的组织领导，加强备案审查制度和能力建设，健全备案审查统筹协调、衔接联动等工作机制，持续推进备案审查信息化建设", .require⟩
theorem cases_f488c3c61add_6 : Cases norm_f488c3c61add_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上各级人民代表大会常务委员会应当加强对备案登记的规范性文件的主动审查工作。 -/
def norm_f488c3c61add_17 : Norm := ⟨"县级以上各级人民代表大会常务委员会", "加强对备案登记的规范性文件的主动审查工作", .require⟩
theorem cases_f488c3c61add_17 : Cases norm_f488c3c61add_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上各级人民代表大会常务委员会应当加强备案审查队伍建设，配备具有专业知识和业务能力的人员，加强人员培训，提高备案审查能力和工作质量。 -/
def norm_f488c3c61add_39 : Norm := ⟨"县级以上各级人民代表大会常务委员会", "加强备案审查队伍建设，配备具有专业知识和业务能力的人员，加强人员培训，提高备案审查能力和工作质量", .require⟩
theorem cases_f488c3c61add_39 : Cases norm_f488c3c61add_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　省人民代表大会常务委员会应当推动备案审查信息化建设的统一规划、建设实施和规范管理，逐步实现备案审查工作数字化、智能化。 -/
def norm_f488c3c61add_40 : Norm := ⟨"省人民代表大会常务委员会", "推动备案审查信息化建设的统一规划、建设实施和规范管理，逐步实现备案审查工作数字化、智能化", .require⟩
theorem cases_f488c3c61add_40 : Cases norm_f488c3c61add_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　备案审查工作机构应当在每年四月底前向人民代表大会常务委员会专项报告上一年度规范性文件备案审查工作情况。 -/
def norm_f488c3c61add_41 : Norm := ⟨"备案审查工作机构", "在每年四月底前向人民代表大会常务委员会专项报告上一年度规范性文件备案审查工作情况", .require⟩
theorem cases_f488c3c61add_41 : Cases norm_f488c3c61add_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　县级以上各级人民代表大会常务委员会应当建立备案审查衔接联动机制，加强与其他备案审查机关在移交处理、联合审查、会商协调、信息共享等方面的协作配合，增强备案审查工作成效。 -/
def norm_f488c3c61add_42 : Norm := ⟨"县级以上各级人民代表大会常务委员会", "建立备案审查衔接联动机制，加强与其他备案审查机关在移交处理、联合审查、会商协调、信息共享等方面的协作配合，增强备案审查工作成效", .require⟩
theorem cases_f488c3c61add_42 : Cases norm_f488c3c61add_42 .aligned .opposed := obligation _ _

/- 《黑龙江省哈尔滨新区条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736efcc5ee01c0
-/
/- 原文节选　第九条　省人民政府应当根据行政区划调整权限及新区发展的实际需要，及时推进新区行政区划调整。 -/
def norm_f25e31399f35_9 : Norm := ⟨"省人民政府", "根据行政区划调整权限及新区发展的实际需要，及时推进新区行政区划调整", .require⟩
theorem cases_f25e31399f35_9 : Cases norm_f25e31399f35_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府应当将新区建设用地指标实行单列,利用城乡建设用地增减挂钩政策解决新区建设用地指标不足问题，增减挂钩周转指标优先向新区倾斜，并在全省范围内对新区建设占用耕地指标实行易地占补平衡。 -/
def norm_f25e31399f35_12 : Norm := ⟨"省人民政府", "将新区建设用地指标实行单列,利用城乡建设用地增减挂钩政策解决新区建设用地指标不足问题，增减挂钩周转指标优先向新区倾斜，并在全省范围内对新区建设占用耕地指标实行易地占补平衡", .require⟩
theorem cases_f25e31399f35_12 : Cases norm_f25e31399f35_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省和哈尔滨市人民政府应当支持新区建设金融商务区。 -/
def norm_f25e31399f35_19 : Norm := ⟨"省和哈尔滨市人民政府", "支持新区建设金融商务区", .require⟩
theorem cases_f25e31399f35_19 : Cases norm_f25e31399f35_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省和哈尔滨市人民政府应当支持新区交通体系建设，构建综合立体的航空、铁路、公路交通体系，建设地铁、越江隧道、快速公交系统等，统筹从高速公路到城市主次干道、公交车道、轨道交通、慢行交通系统的相互衔接和换乘，保障居民便利出行。 -/
def norm_f25e31399f35_36 : Norm := ⟨"省和哈尔滨市人民政府", "支持新区交通体系建设，构建综合立体的航空、铁路、公路交通体系，建设地铁、越江隧道、快速公交系统等，统筹从高速公路到城市主次干道、公交车道、轨道交通、慢行交通系统的相互衔接和换乘，保障居民便利出行", .require⟩
theorem cases_f25e31399f35_36 : Cases norm_f25e31399f35_36 .aligned .opposed := obligation _ _

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
-/
/- 原文节选　第九条　县级以上人民政府应当将哲学社会科学普及工作纳入本级国民经济和社会发展规划以及年度工作计划，列入公共文化服务体系和精神文明建设内容，制定促进哲学社会科学普及工作的政策措施。 -/
def norm_0f36afe8b8b3_9 : Norm := ⟨"县级以上人民政府", "将哲学社会科学普及工作纳入本级国民经济和社会发展规划以及年度工作计划，列入公共文化服务体系和精神文明建设内容，制定促进哲学社会科学普及工作的政策措施", .require⟩
theorem cases_0f36afe8b8b3_9 : Cases norm_0f36afe8b8b3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府教育主管部门应当将哲学社会科学普及作为素质教育的重要内容，建立健全教育普及工作机制，发挥思想政治理论课主渠道作用，加强青少年、儿童哲学社会科学普及教育，指导学校及其他教育机构根据学生身心特点开展以理想信念、社会公德、法律知识、人文素养等为内容的哲学社会科学普及教育。 -/
def norm_0f36afe8b8b3_12 : Norm := ⟨"县级以上人民政府教育主管部门", "将哲学社会科学普及作为素质教育的重要内容，建立健全教育普及工作机制，发挥思想政治理论课主渠道作用，加强青少年、儿童哲学社会科学普及教育，指导学校及其他教育机构根据学生身心特点开展以理想信念、社会公德、法律知识、人文素养等为内容的哲学社会科学普及教育", .require⟩
theorem cases_0f36afe8b8b3_12 : Cases norm_0f36afe8b8b3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府人力资源和社会保障主管部门应当指导职业培训机构开展以法治观念、职业道德、职业规范、质量意识、工匠精神等为内容的哲学社会科学普及教育。 -/
def norm_0f36afe8b8b3_13 : Norm := ⟨"县级以上人民政府人力资源和社会保障主管部门", "指导职业培训机构开展以法治观念、职业道德、职业规范、质量意识、工匠精神等为内容的哲学社会科学普及教育", .require⟩
theorem cases_0f36afe8b8b3_13 : Cases norm_0f36afe8b8b3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府卫生健康主管部门应当会同有关部门和单位，建立健全卫生健康普及工作机制，开展生命教育、健康教育等活动，普及健康科学知识和生活方式。 -/
def norm_0f36afe8b8b3_14 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "会同有关部门和单位，建立健全卫生健康普及工作机制，开展生命教育、健康教育等活动，普及健康科学知识和生活方式", .require⟩
theorem cases_0f36afe8b8b3_14 : Cases norm_0f36afe8b8b3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应急管理主管部门应当会同有关部门和单位，建立健全应急普及工作机制，开展安全生产、防灾减灾、应急避险等宣传教育活动，提高公民的应急安全意识和防范能力。 -/
def norm_0f36afe8b8b3_15 : Norm := ⟨"县级以上人民政府应急管理主管部门", "会同有关部门和单位，建立健全应急普及工作机制，开展安全生产、防灾减灾、应急避险等宣传教育活动，提高公民的应急安全意识和防范能力", .require⟩
theorem cases_0f36afe8b8b3_15 : Cases norm_0f36afe8b8b3_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府司法行政主管部门应当会同有关部门和单位，建立健全普法工作机制，开展社会主义法治精神、社会主义法治文化宣传教育活动，增强全民法治观念。 -/
def norm_0f36afe8b8b3_17 : Norm := ⟨"县级以上人民政府司法行政主管部门", "会同有关部门和单位，建立健全普法工作机制，开展社会主义法治精神、社会主义法治文化宣传教育活动，增强全民法治观念", .require⟩
theorem cases_0f36afe8b8b3_17 : Cases norm_0f36afe8b8b3_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当加大对哲学社会科学普及事业的投入，将哲学社会科学普及经费列入本级财政预算，保障哲学社会科学普及工作正常开展。 -/
def norm_0f36afe8b8b3_32 : Norm := ⟨"县级以上人民政府", "加大对哲学社会科学普及事业的投入，将哲学社会科学普及经费列入本级财政预算，保障哲学社会科学普及工作正常开展", .require⟩
theorem cases_0f36afe8b8b3_32 : Cases norm_0f36afe8b8b3_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当将哲学社会科学普及场馆、设施建设纳入城乡建设规划，加强现有哲学社会科学普及场馆、设施的利用、维修和改造。 -/
def norm_0f36afe8b8b3_33 : Norm := ⟨"县级以上人民政府", "将哲学社会科学普及场馆、设施建设纳入城乡建设规划，加强现有哲学社会科学普及场馆、设施的利用、维修和改造", .require⟩
theorem cases_0f36afe8b8b3_33 : Cases norm_0f36afe8b8b3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当加强哲学社会科学普及人才的培养和储备，建设专兼职相结合的哲学社会科学普及队伍。 -/
def norm_0f36afe8b8b3_34 : Norm := ⟨"县级以上人民政府", "加强哲学社会科学普及人才的培养和储备，建设专兼职相结合的哲学社会科学普及队伍", .require⟩
theorem cases_0f36afe8b8b3_34 : Cases norm_0f36afe8b8b3_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当支持依法建立哲学社会科学普及志愿者组织，开展志愿者培训工作，鼓励和支持志愿者到基层开展哲学社会科学普及活动。 -/
def norm_0f36afe8b8b3_35 : Norm := ⟨"县级以上人民政府", "支持依法建立哲学社会科学普及志愿者组织，开展志愿者培训工作，鼓励和支持志愿者到基层开展哲学社会科学普及活动", .require⟩
theorem cases_0f36afe8b8b3_35 : Cases norm_0f36afe8b8b3_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　各级人民政府应当加强哲学社会科学普及信息化建设，推动哲学社会科学普及资源的共享、交流、利用。 -/
def norm_0f36afe8b8b3_38 : Norm := ⟨"各级人民政府", "加强哲学社会科学普及信息化建设，推动哲学社会科学普及资源的共享、交流、利用", .require⟩
theorem cases_0f36afe8b8b3_38 : Cases norm_0f36afe8b8b3_38 .aligned .opposed := obligation _ _

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
-/
/- 原文节选　第五条　代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。 -/
def norm_84ad85b43a94_5 : Norm := ⟨"代表", "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督", .require⟩
theorem cases_84ad85b43a94_5 : Cases norm_84ad85b43a94_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　代表应当忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。 -/
def norm_84ad85b43a94_6 : Norm := ⟨"代表", "忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量", .require⟩
theorem cases_84ad85b43a94_6 : Cases norm_84ad85b43a94_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　代表应当按时出席本级人民代表大会会议。 -/
def norm_84ad85b43a94_13 : Norm := ⟨"代表", "按时出席本级人民代表大会会议", .require⟩
theorem cases_84ad85b43a94_13 : Cases norm_84ad85b43a94_13 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上的地方各级人民代表大会常务委员会应当采取多种方式同本级人民代表大会代表保持联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与。 -/
def norm_84ad85b43a94_43 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "采取多种方式同本级人民代表大会代表保持联系，建立健全常务委员会组成人员、各专门委员会和常务委员会办事机构、工作机构联系代表的工作机制，扩大代表对立法、监督等各项工作的参与", .require⟩
theorem cases_84ad85b43a94_43 : Cases norm_84ad85b43a94_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上的地方各级人民代表大会常务委员会应当加强同本行政区域内的代表的联系，为代表依法履职提供必要的条件。 -/
def norm_84ad85b43a94_44 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "加强同本行政区域内的代表的联系，为代表依法履职提供必要的条件", .require⟩
theorem cases_84ad85b43a94_44 : Cases norm_84ad85b43a94_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上的地方各级人民代表大会常务委员会应当有计划地组织代表参加履职学习培训和交流，提高代表履职能力。 -/
def norm_84ad85b43a94_46 : Norm := ⟨"县级以上的地方各级人民代表大会常务委员会", "有计划地组织代表参加履职学习培训和交流，提高代表履职能力", .require⟩
theorem cases_84ad85b43a94_46 : Cases norm_84ad85b43a94_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　代表应当坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象。 -/
def norm_84ad85b43a94_56 : Norm := ⟨"代表", "坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象", .require⟩
theorem cases_84ad85b43a94_56 : Cases norm_84ad85b43a94_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　代表应当采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督。 -/
def norm_84ad85b43a94_57 : Norm := ⟨"代表", "采取多种方式经常听取人民群众对代表履职的意见，回答原选区选民或者原选举单位对代表工作和代表活动的询问，接受监督", .require⟩
theorem cases_84ad85b43a94_57 : Cases norm_84ad85b43a94_57 .aligned .opposed := obligation _ _

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
-/
/- 原文节选　第四条　各级人民政府应当坚持民主决策和科学论证，加强城乡规划信息化建设，建立公众参与制度，广泛听取意见，从本地实际出发，吸收和借鉴先进规划理念和成果，保障城乡规划的科学制定和有效实施。 -/
def norm_2f5df1a2147b_4 : Norm := ⟨"各级人民政府", "坚持民主决策和科学论证，加强城乡规划信息化建设，建立公众参与制度，广泛听取意见，从本地实际出发，吸收和借鉴先进规划理念和成果，保障城乡规划的科学制定和有效实施", .require⟩
theorem cases_2f5df1a2147b_4 : Cases norm_2f5df1a2147b_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当设立城乡规划委员会。 -/
def norm_2f5df1a2147b_5 : Norm := ⟨"各级人民政府", "设立城乡规划委员会", .require⟩
theorem cases_2f5df1a2147b_5 : Cases norm_2f5df1a2147b_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城乡规划的组织编制机关应当对城乡规划的实施情况进行评估。 -/
def norm_2f5df1a2147b_19 : Norm := ⟨"城乡规划的组织编制机关", "对城乡规划的实施情况进行评估", .require⟩
theorem cases_2f5df1a2147b_19 : Cases norm_2f5df1a2147b_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城乡规划主管部门应当在城乡规划确定的建设用地范围内，依法对建设项目实施规划许可。 -/
def norm_2f5df1a2147b_24 : Norm := ⟨"城乡规划主管部门", "在城乡规划确定的建设用地范围内，依法对建设项目实施规划许可", .require⟩
theorem cases_2f5df1a2147b_24 : Cases norm_2f5df1a2147b_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　各级人民政府应当每年向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督。 -/
def norm_2f5df1a2147b_45 : Norm := ⟨"各级人民政府", "每年向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_2f5df1a2147b_45 : Cases norm_2f5df1a2147b_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　省人民政府应当建立城乡规划督察制度，对城乡规划的编制、审批、实施和修改情况进行督察。 -/
def norm_2f5df1a2147b_48 : Norm := ⟨"省人民政府", "建立城乡规划督察制度，对城乡规划的编制、审批、实施和修改情况进行督察", .require⟩
theorem cases_2f5df1a2147b_48 : Cases norm_2f5df1a2147b_48 .aligned .opposed := obligation _ _

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
-/
/- 原文节选　第六条　各级人民政府应当按照建筑节能技术和设计规范，推广科学先进、节能环保的供用热方式和技术。 -/
def norm_4e963ceef32e_6 : Norm := ⟨"各级人民政府", "按照建筑节能技术和设计规范，推广科学先进、节能环保的供用热方式和技术", .require⟩
theorem cases_4e963ceef32e_6 : Cases norm_4e963ceef32e_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　任何单位和个人不得擅自变更供热专项规划。 -/
def norm_4e963ceef32e_8 : Norm := ⟨"任何单位和个人", "擅自变更供热专项规划", .forbid⟩
theorem cases_4e963ceef32e_8 : Cases norm_4e963ceef32e_8 .opposed .aligned := prohibition _ _

/- 原文节选　第九条　供热主管部门应当根据供热专项规划，统筹安排热源建设和管网布局。 -/
def norm_4e963ceef32e_9 : Norm := ⟨"供热主管部门", "根据供热专项规划，统筹安排热源建设和管网布局", .require⟩
theorem cases_4e963ceef32e_9 : Cases norm_4e963ceef32e_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供热单位应当自行建设、管理热源厂区外至住宅小区或者单体建筑用地规划红线以外的供热设施。 -/
def norm_4e963ceef32e_26 : Norm := ⟨"供热单位", "自行建设、管理热源厂区外至住宅小区或者单体建筑用地规划红线以外的供热设施", .require⟩
theorem cases_4e963ceef32e_26 : Cases norm_4e963ceef32e_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　供热单位和供热主管部门应当使用经检定、校准、测试合格的测温器具，在10时至14时之外的时段对用户进行现场测温。 -/
def norm_4e963ceef32e_35 : Norm := ⟨"供热单位和供热主管部门", "使用经检定、校准、测试合格的测温器具，在10时至14时之外的时段对用户进行现场测温", .require⟩
theorem cases_4e963ceef32e_35 : Cases norm_4e963ceef32e_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　供热单位应当建立供热设施巡检制度，对管理范围内的供热设施进行检查，并作好记录。 -/
def norm_4e963ceef32e_46 : Norm := ⟨"供热单位", "建立供热设施巡检制度，对管理范围内的供热设施进行检查，并作好记录", .require⟩
theorem cases_4e963ceef32e_46 : Cases norm_4e963ceef32e_46 .aligned .opposed := obligation _ _

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
-/
/- 原文节选　第四条　县级以上人民政府应当将城市市容环境卫生事业纳入国民经济和社会发展规划，将城市市容和环境卫生事业所需资金纳入本级财政预算。 -/
def norm_0de4efdd2590_4 : Norm := ⟨"县级以上人民政府", "将城市市容环境卫生事业纳入国民经济和社会发展规划，将城市市容和环境卫生事业所需资金纳入本级财政预算", .require⟩
theorem cases_0de4efdd2590_4 : Cases norm_0de4efdd2590_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　城市市容环境卫生行政主管部门应当根据城市总体规划，会同有关部门编制城市环境卫生专项规划，经省建设行政主管部门组织技术鉴定后，报同级人民政府批准实施。 -/
def norm_0de4efdd2590_5 : Norm := ⟨"城市市容环境卫生行政主管部门", "根据城市总体规划，会同有关部门编制城市环境卫生专项规划，经省建设行政主管部门组织技术鉴定后，报同级人民政府批准实施", .require⟩
theorem cases_0de4efdd2590_5 : Cases norm_0de4efdd2590_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市人民政府应当加强对城市市容和环境卫生工作的宣传教育，提高公民的市容和环境卫生意识。 -/
def norm_0de4efdd2590_7 : Norm := ⟨"城市人民政府", "加强对城市市容和环境卫生工作的宣传教育，提高公民的市容和环境卫生意识", .require⟩
theorem cases_0de4efdd2590_7 : Cases norm_0de4efdd2590_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市人民政府应当支持环境卫生科学研究和技术开发推广，应用先进的科学技术装备及手段，改善环境卫生作业条件，实施垃圾分类收集和处理，推动垃圾无害化、资源化、减量化，逐步实现资源的有效和循环利用。 -/
def norm_0de4efdd2590_8 : Norm := ⟨"城市人民政府", "支持环境卫生科学研究和技术开发推广，应用先进的科学技术装备及手段，改善环境卫生作业条件，实施垃圾分类收集和处理，推动垃圾无害化、资源化、减量化，逐步实现资源的有效和循环利用", .require⟩
theorem cases_0de4efdd2590_8 : Cases norm_0de4efdd2590_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　城市市容环境卫生行政主管部门应当依照城市容貌标准和城市环境卫生质量标准、规范，对市容环境卫生责任人进行业务指导和监督检查，并依法出示证件。 -/
def norm_0de4efdd2590_12 : Norm := ⟨"城市市容环境卫生行政主管部门", "依照城市容貌标准和城市环境卫生质量标准、规范，对市容环境卫生责任人进行业务指导和监督检查，并依法出示证件", .require⟩
theorem cases_0de4efdd2590_12 : Cases norm_0de4efdd2590_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市人民政府应当组织有关市容环境卫生责任人，在道路两侧、居民住宅区等处选择适当场所设置公共信息栏，供市民发布个人信息，并负责管理和保洁。 -/
def norm_0de4efdd2590_20 : Norm := ⟨"城市人民政府", "组织有关市容环境卫生责任人，在道路两侧、居民住宅区等处选择适当场所设置公共信息栏，供市民发布个人信息，并负责管理和保洁", .require⟩
theorem cases_0de4efdd2590_20 : Cases norm_0de4efdd2590_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市市容环境卫生行政主管部门应当根据城市总体规划和城市环境卫生专项规划，参加城市公共、民用建筑中环境卫生设施配套工程的规划审查。 -/
def norm_0de4efdd2590_25 : Norm := ⟨"城市市容环境卫生行政主管部门", "根据城市总体规划和城市环境卫生专项规划，参加城市公共、民用建筑中环境卫生设施配套工程的规划审查", .require⟩
theorem cases_0de4efdd2590_25 : Cases norm_0de4efdd2590_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市市容环境卫生行政主管部门应当根据城市环境卫生专项规划，设置公共厕所。 -/
def norm_0de4efdd2590_28 : Norm := ⟨"城市市容环境卫生行政主管部门", "根据城市环境卫生专项规划，设置公共厕所", .require⟩
theorem cases_0de4efdd2590_28 : Cases norm_0de4efdd2590_28 .aligned .opposed := obligation _ _

/- 《黑龙江省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a5e501c559d
-/
/- 原文节选　第十二条　住房和城乡建设主管部门应当按照国家有关规定，根据国民经济和社会发展规划、国土空间规划，会同有关部门编制住房发展规划和年度计划，报同级人民政府批准。 -/
def norm_cd1a5c8936f2_12 : Norm := ⟨"住房和城乡建设主管部门", "按照国家有关规定，根据国民经济和社会发展规划、国土空间规划，会同有关部门编制住房发展规划和年度计划，报同级人民政府批准", .require⟩
theorem cases_cd1a5c8936f2_12 : Cases norm_cd1a5c8936f2_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　开发企业应当将开发项目建设过程中的主要事项和有关部门对房地产开发活动的审查处理意见，记录在房地产开发项目手册中，并定期送住房和城乡建设主管部门备案。 -/
def norm_cd1a5c8936f2_16 : Norm := ⟨"开发企业", "将开发项目建设过程中的主要事项和有关部门对房地产开发活动的审查处理意见，记录在房地产开发项目手册中，并定期送住房和城乡建设主管部门备案", .require⟩
theorem cases_cd1a5c8936f2_16 : Cases norm_cd1a5c8936f2_16 .aligned .opposed := obligation _ _

/- 《黑龙江省城市清除冰雪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6ee53f0dab
-/
/- 原文节选　第十六条　城市人民政府应当按照国家和省有关清除冰雪作业标准定额加大资金投入，提高清除冰雪机械化程度。 -/
def norm_b7c3712e1ee0_16 : Norm := ⟨"城市人民政府", "按照国家和省有关清除冰雪作业标准定额加大资金投入，提高清除冰雪机械化程度", .require⟩
theorem cases_b7c3712e1ee0_16 : Cases norm_b7c3712e1ee0_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市人民政府应当建立清除冰雪监督检查制度，公布清除冰雪监督举报电话和电子信箱，及时受理社会投诉。 -/
def norm_b7c3712e1ee0_20 : Norm := ⟨"城市人民政府", "建立清除冰雪监督检查制度，公布清除冰雪监督举报电话和电子信箱，及时受理社会投诉", .require⟩
theorem cases_b7c3712e1ee0_20 : Cases norm_b7c3712e1ee0_20 .aligned .opposed := obligation _ _

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
-/
/- 原文节选　第四条　县级以上人民政府应当加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，并建立相关部门参与的燃气管理工作机制。 -/
def norm_0a5e361c8c30_4 : Norm := ⟨"县级以上人民政府", "加强对燃气工作的领导，将燃气工作纳入国民经济和社会发展规划，并建立相关部门参与的燃气管理工作机制", .require⟩
theorem cases_0a5e361c8c30_4 : Cases norm_0a5e361c8c30_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上燃气管理部门应当会同有关部门，依据国民经济和社会发展规划、土地利用总体规划、城乡规划、能源规划、上一级燃气发展规划以及国家有关技术规范，组织编制本行政区域的燃气发展规划，经本级城乡规划委员会专家评审论证后，报本级人民政府批准并组织实施。 -/
def norm_0a5e361c8c30_6 : Norm := ⟨"县级以上燃气管理部门", "会同有关部门，依据国民经济和社会发展规划、土地利用总体规划、城乡规划、能源规划、上一级燃气发展规划以及国家有关技术规范，组织编制本行政区域的燃气发展规划，经本级城乡规划委员会专家评审论证后，报本级人民政府批准并组织实施", .require⟩
theorem cases_0a5e361c8c30_6 : Cases norm_0a5e361c8c30_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当根据燃气发展规划，加大对燃气设施建设的投入，并鼓励社会资本投资建设燃气设施。 -/
def norm_0a5e361c8c30_9 : Norm := ⟨"县级以上人民政府", "根据燃气发展规划，加大对燃气设施建设的投入，并鼓励社会资本投资建设燃气设施", .require⟩
theorem cases_0a5e361c8c30_9 : Cases norm_0a5e361c8c30_9 .aligned .opposed := obligation _ _

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
-/
/- 原文节选　第六条　企业事业单位和其他生产经营者应当采取有效措施，防止和减少大气污染和生态破坏，节约集约利用资源，控制温室气体排放，履行绿色低碳发展义务，对所造成的损害依法承担责任。 -/
def norm_97badc8bd6e7_6 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止和减少大气污染和生态破坏，节约集约利用资源，控制温室气体排放，履行绿色低碳发展义务，对所造成的损害依法承担责任", .require⟩
theorem cases_97badc8bd6e7_6 : Cases norm_97badc8bd6e7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府应当分解落实国务院下达的总量控制指标，控制或者削减本行政区域的重点大气污染物排放总量。 -/
def norm_97badc8bd6e7_11 : Norm := ⟨"省人民政府", "分解落实国务院下达的总量控制指标，控制或者削减本行政区域的重点大气污染物排放总量", .require⟩
theorem cases_97badc8bd6e7_11 : Cases norm_97badc8bd6e7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　设区的市级人民政府和县级人民政府应当研究分析本行政区域大气污染来源及其变化趋势，编制大气污染物源排放清单，并向社会公布。 -/
def norm_97badc8bd6e7_15 : Norm := ⟨"设区的市级人民政府和县级人民政府", "研究分析本行政区域大气污染来源及其变化趋势，编制大气污染物源排放清单，并向社会公布", .require⟩
theorem cases_97badc8bd6e7_15 : Cases norm_97badc8bd6e7_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省生态环境主管部门应当加强大气环境管理信息化建设，建立健全环境空气质量、重点大气污染源监控、综合执法、应急管理、信息发布、数据中心等为一体的省大气环境大数据管理平台，实现各级各部门数据交换、联通与共享。 -/
def norm_97badc8bd6e7_20 : Norm := ⟨"省生态环境主管部门", "加强大气环境管理信息化建设，建立健全环境空气质量、重点大气污染源监控、综合执法、应急管理、信息发布、数据中心等为一体的省大气环境大数据管理平台，实现各级各部门数据交换、联通与共享", .require⟩
theorem cases_97badc8bd6e7_20 : Cases norm_97badc8bd6e7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　各级人民政府应当优化煤炭使用方式，减少煤炭生产、贮存、运输、使用、转化过程中的大气污染物排放。 -/
def norm_97badc8bd6e7_22 : Norm := ⟨"各级人民政府", "优化煤炭使用方式，减少煤炭生产、贮存、运输、使用、转化过程中的大气污染物排放", .require⟩
theorem cases_97badc8bd6e7_22 : Cases norm_97badc8bd6e7_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当发展工业循环经济，调整、优化产业结构，推进清洁生产，鼓励产业集聚发展，按照主体功能区划合理规划工业园区的布局，引导工业企业入驻工业园区。 -/
def norm_97badc8bd6e7_30 : Norm := ⟨"县级以上人民政府", "发展工业循环经济，调整、优化产业结构，推进清洁生产，鼓励产业集聚发展，按照主体功能区划合理规划工业园区的布局，引导工业企业入驻工业园区", .require⟩
theorem cases_97badc8bd6e7_30 : Cases norm_97badc8bd6e7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　各级人民政府应当推进转变农业发展方式，调整农业结构，发展农业循环经济，加大对废弃物综合处理的支持力度，加强对农业生产经营活动排放大气污染物的控制。 -/
def norm_97badc8bd6e7_32 : Norm := ⟨"各级人民政府", "推进转变农业发展方式，调整农业结构，发展农业循环经济，加大对废弃物综合处理的支持力度，加强对农业生产经营活动排放大气污染物的控制", .require⟩
theorem cases_97badc8bd6e7_32 : Cases norm_97badc8bd6e7_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上农业农村主管部门应当推广农业清洁生产技术，指导农业生产经营者科学合理安全使用农业投入品，减少排放氨、挥发性有机物等大气污染物。 -/
def norm_97badc8bd6e7_33 : Norm := ⟨"县级以上农业农村主管部门", "推广农业清洁生产技术，指导农业生产经营者科学合理安全使用农业投入品，减少排放氨、挥发性有机物等大气污染物", .require⟩
theorem cases_97badc8bd6e7_33 : Cases norm_97badc8bd6e7_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当制定鼓励和支持政策，推广秸秆肥料化、饲料化、能源化、原料化、基料化等综合利用，组织建立健全秸秆收集、贮存、运输、处置和综合利用服务体系，采用财政补贴等措施支持农村集体经济组织、农民专业合作社、企业等开展秸秆收集、贮存、运输、处置和综合利用服务。 -/
def norm_97badc8bd6e7_34 : Norm := ⟨"各级人民政府", "制定鼓励和支持政策，推广秸秆肥料化、饲料化、能源化、原料化、基料化等综合利用，组织建立健全秸秆收集、贮存、运输、处置和综合利用服务体系，采用财政补贴等措施支持农村集体经济组织、农民专业合作社、企业等开展秸秆收集、贮存、运输、处置和综合利用服务", .require⟩
theorem cases_97badc8bd6e7_34 : Cases norm_97badc8bd6e7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当科学精准加强秸秆等焚烧的组织、指导和管理。 -/
def norm_97badc8bd6e7_35 : Norm := ⟨"各级人民政府", "科学精准加强秸秆等焚烧的组织、指导和管理", .require⟩
theorem cases_97badc8bd6e7_35 : Cases norm_97badc8bd6e7_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当加强和改善城市交通管理，优先发展公共交通，优化路网结构，在主次干路规划、建设非机动车道和人行道，引导公众低碳、环保出行。 -/
def norm_97badc8bd6e7_37 : Norm := ⟨"县级以上人民政府", "加强和改善城市交通管理，优先发展公共交通，优化路网结构，在主次干路规划、建设非机动车道和人行道，引导公众低碳、环保出行", .require⟩
theorem cases_97badc8bd6e7_37 : Cases norm_97badc8bd6e7_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　设区的市级人民政府应当推广符合国家标准的节能与新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车、市容环境卫生、邮政、快递、机场通勤等行业用车和公务用车使用节能与新能源汽车。 -/
def norm_97badc8bd6e7_38 : Norm := ⟨"设区的市级人民政府", "推广符合国家标准的节能与新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车、市容环境卫生、邮政、快递、机场通勤等行业用车和公务用车使用节能与新能源汽车", .require⟩
theorem cases_97badc8bd6e7_38 : Cases norm_97badc8bd6e7_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当科学合理扩大绿地、水面、湿地和地面铺装面积，规划、组织建设建筑垃圾和工程渣土处置场，防治扬尘污染。 -/
def norm_97badc8bd6e7_44 : Norm := ⟨"各级人民政府", "科学合理扩大绿地、水面、湿地和地面铺装面积，规划、组织建设建筑垃圾和工程渣土处置场，防治扬尘污染", .require⟩
theorem cases_97badc8bd6e7_44 : Cases norm_97badc8bd6e7_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　建设单位应当将防治扬尘污染的费用列入工程造价，并在施工合同中明确施工单位的扬尘污染防治责任。 -/
def norm_97badc8bd6e7_45 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，并在施工合同中明确施工单位的扬尘污染防治责任", .require⟩
theorem cases_97badc8bd6e7_45 : Cases norm_97badc8bd6e7_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　矿山企业应当按照设计和开发利用方案作业，设置废石、废渣、泥土等专门存放地，并采取围挡、硬化施工道路、洒水降尘、设置防风抑尘网或者防尘布等防尘、降尘措施。 -/
def norm_97badc8bd6e7_48 : Norm := ⟨"矿山企业", "按照设计和开发利用方案作业，设置废石、废渣、泥土等专门存放地，并采取围挡、硬化施工道路、洒水降尘、设置防风抑尘网或者防尘布等防尘、降尘措施", .require⟩
theorem cases_97badc8bd6e7_48 : Cases norm_97badc8bd6e7_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　排放油烟污染物的餐饮服务业经营者应当按照规定安装油烟净化等污染防治设施并保持正常使用，采取有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_97badc8bd6e7_49 : Norm := ⟨"排放油烟污染物的餐饮服务业经营者", "按照规定安装油烟净化等污染防治设施并保持正常使用，采取有效措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_97badc8bd6e7_49 : Cases norm_97badc8bd6e7_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　各级人民政府应当引导公民文明、绿色祭祀。 -/
def norm_97badc8bd6e7_50 : Norm := ⟨"各级人民政府", "引导公民文明、绿色祭祀", .require⟩
theorem cases_97badc8bd6e7_50 : Cases norm_97badc8bd6e7_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　重点区域内设区的市级人民政府和县级人民政府应当建立联合防治协调机制，开展区域合作。 -/
def norm_97badc8bd6e7_52 : Norm := ⟨"重点区域内设区的市级人民政府和县级人民政府", "建立联合防治协调机制，开展区域合作", .require⟩
theorem cases_97badc8bd6e7_52 : Cases norm_97badc8bd6e7_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　重点区域内设区的市级人民政府应当根据城乡规划，合理制定符合大气污染防治要求的经营性煤炭堆场和民用煤配送网点的布局规划，并按照规划组织建设经营性煤炭堆场。 -/
def norm_97badc8bd6e7_55 : Norm := ⟨"重点区域内设区的市级人民政府", "根据城乡规划，合理制定符合大气污染防治要求的经营性煤炭堆场和民用煤配送网点的布局规划，并按照规划组织建设经营性煤炭堆场", .require⟩
theorem cases_97badc8bd6e7_55 : Cases norm_97badc8bd6e7_55 .aligned .opposed := obligation _ _

/- 《黑龙江省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2f051fe3879
-/
/- 原文节选　第三条　县级以上人民政府应当加强对女职工劳动保护工作的领导，将女职工劳动保护工作纳入妇女发展规划，协调解决女职工劳动保护工作中的重大问题。 -/
def norm_5fdd8cd342ff_3 : Norm := ⟨"县级以上人民政府", "加强对女职工劳动保护工作的领导，将女职工劳动保护工作纳入妇女发展规划，协调解决女职工劳动保护工作中的重大问题", .require⟩
theorem cases_5fdd8cd342ff_3 : Cases norm_5fdd8cd342ff_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　用人单位应当结合本单位工作特点，依法预防、制止以言语、文字、图像、肢体行为等方式对女职工实施的性骚扰。 -/
def norm_5fdd8cd342ff_5 : Norm := ⟨"用人单位", "结合本单位工作特点，依法预防、制止以言语、文字、图像、肢体行为等方式对女职工实施的性骚扰", .require⟩
theorem cases_5fdd8cd342ff_5 : Cases norm_5fdd8cd342ff_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　用人单位应当遵守国家关于女职工禁忌从事的劳动范围规定。 -/
def norm_5fdd8cd342ff_6 : Norm := ⟨"用人单位", "遵守国家关于女职工禁忌从事的劳动范围规定", .require⟩
theorem cases_5fdd8cd342ff_6 : Cases norm_5fdd8cd342ff_6 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　用人单位应当每年组织女职工进行体检和妇科检查，并且每二年组织女职工进行至少一次乳腺癌、宫颈癌筛查。 -/
def norm_5fdd8cd342ff_17 : Norm := ⟨"用人单位", "每年组织女职工进行体检和妇科检查，并且每二年组织女职工进行至少一次乳腺癌、宫颈癌筛查", .require⟩
theorem cases_5fdd8cd342ff_17 : Cases norm_5fdd8cd342ff_17 .aligned .opposed := obligation _ _

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
-/
/- 原文节选　第六条　各级人民政府应当加强宗教工作，保障行政执法工作力量和必要的行政执法工作条件，宣传宗教法律、法规、规章和政策，教育引导群众自觉抵制违法宗教活动，防范化解宗教领域风险隐患。 -/
def norm_38e54e2cbd06_6 : Norm := ⟨"各级人民政府", "加强宗教工作，保障行政执法工作力量和必要的行政执法工作条件，宣传宗教法律、法规、规章和政策，教育引导群众自觉抵制违法宗教活动，防范化解宗教领域风险隐患", .require⟩
theorem cases_38e54e2cbd06_6 : Cases norm_38e54e2cbd06_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上宗教事务部门应当加强宗教工作人员培养，提升工作能力素质，并对本行政区域内宗教团体、宗教院校、宗教活动场所进行指导、监督和检查。 -/
def norm_38e54e2cbd06_7 : Norm := ⟨"县级以上宗教事务部门", "加强宗教工作人员培养，提升工作能力素质，并对本行政区域内宗教团体、宗教院校、宗教活动场所进行指导、监督和检查", .require⟩
theorem cases_38e54e2cbd06_7 : Cases norm_38e54e2cbd06_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当建立健全宗教领域联合执法工作机制，加强宗教事务部门与各有关部门在宗教领域行政执法中的协同配合。 -/
def norm_38e54e2cbd06_8 : Norm := ⟨"县级以上人民政府", "建立健全宗教领域联合执法工作机制，加强宗教事务部门与各有关部门在宗教领域行政执法中的协同配合", .require⟩
theorem cases_38e54e2cbd06_8 : Cases norm_38e54e2cbd06_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上宗教事务部门应当建立健全宗教违法行为举报机制，公开举报电话，实行受理举报首接首办登记制度，对举报予以及时处理，对举报人的信息予以保密。 -/
def norm_38e54e2cbd06_9 : Norm := ⟨"县级以上宗教事务部门", "建立健全宗教违法行为举报机制，公开举报电话，实行受理举报首接首办登记制度，对举报予以及时处理，对举报人的信息予以保密", .require⟩
theorem cases_38e54e2cbd06_9 : Cases norm_38e54e2cbd06_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上宗教事务部门应当加强宗教领域信用建设，引导宗教团体、宗教院校、宗教活动场所和宗教教职人员诚实守信。 -/
def norm_38e54e2cbd06_10 : Norm := ⟨"县级以上宗教事务部门", "加强宗教领域信用建设，引导宗教团体、宗教院校、宗教活动场所和宗教教职人员诚实守信", .require⟩
theorem cases_38e54e2cbd06_10 : Cases norm_38e54e2cbd06_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　宗教团体应当履行法律、法规、规章和本团体章程规定的职能，联系、服务宗教教职人员和信教公民，维护宗教教职人员和信教公民的合法权益，引导宗教教职人员和信教公民履行公民义务。 -/
def norm_38e54e2cbd06_12 : Norm := ⟨"宗教团体", "履行法律、法规、规章和本团体章程规定的职能，联系、服务宗教教职人员和信教公民，维护宗教教职人员和信教公民的合法权益，引导宗教教职人员和信教公民履行公民义务", .require⟩
theorem cases_38e54e2cbd06_12 : Cases norm_38e54e2cbd06_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　全省性宗教团体应当指导宗教院校明确培养目标以及制定办学章程和课程设置计划，加强对宗教院校的管理和服务。 -/
def norm_38e54e2cbd06_14 : Norm := ⟨"全省性宗教团体", "指导宗教院校明确培养目标以及制定办学章程和课程设置计划，加强对宗教院校的管理和服务", .require⟩
theorem cases_38e54e2cbd06_14 : Cases norm_38e54e2cbd06_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　宗教团体应当建立健全宗教教职人员档案以及宗教团体、宗教院校、宗教活动场所的宗教教职人员信息共享机制，并将宗教教职人员信息变更情况报送县级以上宗教事务部门。 -/
def norm_38e54e2cbd06_19 : Norm := ⟨"宗教团体", "建立健全宗教教职人员档案以及宗教团体、宗教院校、宗教活动场所的宗教教职人员信息共享机制，并将宗教教职人员信息变更情况报送县级以上宗教事务部门", .require⟩
theorem cases_38e54e2cbd06_19 : Cases norm_38e54e2cbd06_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　宗教教职人员应当按照宗教团体确定的职责和教务活动区域从事宗教教务活动。 -/
def norm_38e54e2cbd06_20 : Norm := ⟨"宗教教职人员", "按照宗教团体确定的职责和教务活动区域从事宗教教务活动", .require⟩
theorem cases_38e54e2cbd06_20 : Cases norm_38e54e2cbd06_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　宗教团体应当加强自建网络平台管理，指导、监督宗教院校、宗教活动场所依法开展互联网宗教信息服务，规范宗教教职人员在互联网上发布信息的行为。 -/
def norm_38e54e2cbd06_38 : Norm := ⟨"宗教团体", "加强自建网络平台管理，指导、监督宗教院校、宗教活动场所依法开展互联网宗教信息服务，规范宗教教职人员在互联网上发布信息的行为", .require⟩
theorem cases_38e54e2cbd06_38 : Cases norm_38e54e2cbd06_38 .aligned .opposed := obligation _ _

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
-/
/- 原文节选　第二十三条　县级以上人民政府应当在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准。 -/
def norm_4c1bc09cc0a7_23 : Norm := ⟨"县级以上人民政府", "在每年六月至九月期间，将上一年度的本级决算草案提请本级人民代表大会常务委员会审查和批准", .require⟩
theorem cases_4c1bc09cc0a7_23 : Cases norm_4c1bc09cc0a7_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况。 -/
def norm_4c1bc09cc0a7_27 : Norm := ⟨"县级以上人民政府", "在每年六月至九月期间，向本级人民代表大会常务委员会报告本年度上一阶段国民经济和社会发展计划、预算的执行情况", .require⟩
theorem cases_4c1bc09cc0a7_27 : Cases norm_4c1bc09cc0a7_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交有关专门委员会进行初步审查，或者依法送交常务委员会有关工作部门征求意见。 -/
def norm_4c1bc09cc0a7_30 : Norm := ⟨"县级以上人民政府财政部门", "在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交有关专门委员会进行初步审查，或者依法送交常务委员会有关工作部门征求意见", .require⟩
theorem cases_4c1bc09cc0a7_30 : Cases norm_4c1bc09cc0a7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　常务委员会应当对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度。 -/
def norm_4c1bc09cc0a7_33 : Norm := ⟨"常务委员会", "对国有资产管理情况进行监督，建立健全国有资产管理情况报告制度", .require⟩
theorem cases_4c1bc09cc0a7_33 : Cases norm_4c1bc09cc0a7_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　常务委员会应当对政府债务进行监督，建立健全政府债务管理情况报告制度。 -/
def norm_4c1bc09cc0a7_34 : Norm := ⟨"常务委员会", "对政府债务进行监督，建立健全政府债务管理情况报告制度", .require⟩
theorem cases_4c1bc09cc0a7_34 : Cases norm_4c1bc09cc0a7_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　常务委员会应当对金融工作进行监督，建立健全金融工作情况报告制度。 -/
def norm_4c1bc09cc0a7_35 : Norm := ⟨"常务委员会", "对金融工作进行监督，建立健全金融工作情况报告制度", .require⟩
theorem cases_4c1bc09cc0a7_35 : Cases norm_4c1bc09cc0a7_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府应当在向本级人民代表大会常务委员会提交上一年度的本级决算草案的同时，提交关于上一年度预算执行和其他财政收支的审计工作报告。 -/
def norm_4c1bc09cc0a7_36 : Norm := ⟨"县级以上人民政府", "在向本级人民代表大会常务委员会提交上一年度的本级决算草案的同时，提交关于上一年度预算执行和其他财政收支的审计工作报告", .require⟩
theorem cases_4c1bc09cc0a7_36 : Cases norm_4c1bc09cc0a7_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当在本级人民代表大会常务委员会举行会议的三十日前，将审计工作报告提交有关专门委员会和常务委员会有关工作部门征求意见。 -/
def norm_4c1bc09cc0a7_37 : Norm := ⟨"县级以上人民政府", "在本级人民代表大会常务委员会举行会议的三十日前，将审计工作报告提交有关专门委员会和常务委员会有关工作部门征求意见", .require⟩
theorem cases_4c1bc09cc0a7_37 : Cases norm_4c1bc09cc0a7_37 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　调查委员会应当向产生它的常务委员会提出调查报告。 -/
def norm_4c1bc09cc0a7_64 : Norm := ⟨"调查委员会", "向产生它的常务委员会提出调查报告", .require⟩
theorem cases_4c1bc09cc0a7_64 : Cases norm_4c1bc09cc0a7_64 .aligned .opposed := obligation _ _

/- 《黑龙江省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e90a41285c
-/
/- 原文节选　第三条　各级人民政府及有关部门应当按照男女平等的基本国策，健全和完善保障妇女权益的各项制度，采取必要的措施，保障妇女在政治的、经济的、文化的、社会的和家庭的生活等方面享有同男子平等的权利。 -/
def norm_2e9ac0e0265f_3 : Norm := ⟨"各级人民政府及有关部门", "按照男女平等的基本国策，健全和完善保障妇女权益的各项制度，采取必要的措施，保障妇女在政治的、经济的、文化的、社会的和家庭的生活等方面享有同男子平等的权利", .require⟩
theorem cases_2e9ac0e0265f_3 : Cases norm_2e9ac0e0265f_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级人民政府应当重视和加强妇女权益的保障工作，组织好《中华人民共和国妇女权益保障法》和本办法的实施。 -/
def norm_2e9ac0e0265f_4 : Norm := ⟨"各级人民政府", "重视和加强妇女权益的保障工作，组织好《中华人民共和国妇女权益保障法》和本办法的实施", .require⟩
theorem cases_2e9ac0e0265f_4 : Cases norm_2e9ac0e0265f_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　企业工会的女职工委员会的代表应当参加企业管理委员会。 -/
def norm_2e9ac0e0265f_10 : Norm := ⟨"企业工会的女职工委员会的代表", "参加企业管理委员会", .require⟩
theorem cases_2e9ac0e0265f_10 : Cases norm_2e9ac0e0265f_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府及有关部门应当采取措施，推行和落实生育保险制度，并为贫困妇女提供必要的生育救助。 -/
def norm_2e9ac0e0265f_23 : Norm := ⟨"各级人民政府及有关部门", "采取措施，推行和落实生育保险制度，并为贫困妇女提供必要的生育救助", .require⟩
theorem cases_2e9ac0e0265f_23 : Cases norm_2e9ac0e0265f_23 .aligned .opposed := obligation _ _

end LocalLaw.Duty
