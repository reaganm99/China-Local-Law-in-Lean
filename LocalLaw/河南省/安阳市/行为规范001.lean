import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
-/
/- 原文节选　第十九条　任何单位和个人不得在中小学校、幼儿园用地范围内、校园围墙上建造或者倚建与教育教学无关的建筑物、构筑物及其他设施。 -/
def norm_1854fdbb75aa_19 : Norm := ⟨"任何单位和个人", "在中小学校、幼儿园用地范围内、校园围墙上建造或者倚建与教育教学无关的建筑物、构筑物及其他设施", .forbid⟩
theorem cases_1854fdbb75aa_19 : Cases norm_1854fdbb75aa_19 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　市人民政府应当组织有关部门编制中小学校、幼儿园建设需要缴纳的行政事业性收费和政府性基金清单，并向社会公布。 -/
def norm_1854fdbb75aa_23 : Norm := ⟨"市人民政府", "组织有关部门编制中小学校、幼儿园建设需要缴纳的行政事业性收费和政府性基金清单，并向社会公布", .require⟩
theorem cases_1854fdbb75aa_23 : Cases norm_1854fdbb75aa_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　自然资源和规划部门应当对开发建设单位配套建设的中小学校、幼儿园是否符合规划条件、许可内容和建设时序进行核实。 -/
def norm_1854fdbb75aa_27 : Norm := ⟨"自然资源和规划部门", "对开发建设单位配套建设的中小学校、幼儿园是否符合规划条件、许可内容和建设时序进行核实", .require⟩
theorem cases_1854fdbb75aa_27 : Cases norm_1854fdbb75aa_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　开发建设单位应当在竣工验收合格后三个月内，按照协议移交配套建设的中小学校、幼儿园项目和相关资料，并协助办理不动产登记。 -/
def norm_1854fdbb75aa_29 : Norm := ⟨"开发建设单位", "在竣工验收合格后三个月内，按照协议移交配套建设的中小学校、幼儿园项目和相关资料，并协助办理不动产登记", .require⟩
theorem cases_1854fdbb75aa_29 : Cases norm_1854fdbb75aa_29 .aligned .opposed := obligation _ _

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
-/
/- 原文节选　第十条　市人民政府水行政主管部门应当会同有关部门编制南海泉域水资源保护规划，龙安区人民政府编制南海泉域发展规划，经市人民政府批准后实施。 -/
def norm_fb2c2dd231f7_10 : Norm := ⟨"市人民政府水行政主管部门", "会同有关部门编制南海泉域水资源保护规划，龙安区人民政府编制南海泉域发展规划，经市人民政府批准后实施", .require⟩
theorem cases_fb2c2dd231f7_10 : Cases norm_fb2c2dd231f7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　龙安区人民政府应当在南海泉域水资源一、二级保护区边界，设立明确的地理界标和明显的警示标志。 -/
def norm_fb2c2dd231f7_12 : Norm := ⟨"龙安区人民政府", "在南海泉域水资源一、二级保护区边界，设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_fb2c2dd231f7_12 : Cases norm_fb2c2dd231f7_12 .aligned .opposed := obligation _ _

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
-/
/- 原文节选　第八条　卫河流域各级人民政府应当加强卫河保护的宣传教育，普及生态保护和灾害防治知识。 -/
def norm_47cf90c40795_8 : Norm := ⟨"卫河流域各级人民政府", "加强卫河保护的宣传教育，普及生态保护和灾害防治知识", .require⟩
theorem cases_47cf90c40795_8 : Cases norm_47cf90c40795_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当对在卫河生态治理和保护、防洪减灾工作中作出显著成绩的单位和个人给予表彰奖励。 -/
def norm_47cf90c40795_9 : Norm := ⟨"县级以上人民政府", "对在卫河生态治理和保护、防洪减灾工作中作出显著成绩的单位和个人给予表彰奖励", .require⟩
theorem cases_47cf90c40795_9 : Cases norm_47cf90c40795_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当与焦作市、新乡市、鹤壁市、濮阳市人民政府和海河水利委员会及其所属管理机构共同建立卫河流域市际联席会议机制，推动跨区域协作，共同做好卫河保护工作。 -/
def norm_47cf90c40795_11 : Norm := ⟨"市人民政府", "与焦作市、新乡市、鹤壁市、濮阳市人民政府和海河水利委员会及其所属管理机构共同建立卫河流域市际联席会议机制，推动跨区域协作，共同做好卫河保护工作", .require⟩
theorem cases_47cf90c40795_11 : Cases norm_47cf90c40795_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当与焦作市、新乡市、鹤壁市、濮阳市人民政府和海河水利委员会及其所属管理机构共同加强卫河保护的行政执法，定期开展联合执法，依法查处破坏自然资源、侵占河道水域岸线、污染生态环境、破坏工程设施等方面的违法行为。 -/
def norm_47cf90c40795_15 : Norm := ⟨"市人民政府", "与焦作市、新乡市、鹤壁市、濮阳市人民政府和海河水利委员会及其所属管理机构共同加强卫河保护的行政执法，定期开展联合执法，依法查处破坏自然资源、侵占河道水域岸线、污染生态环境、破坏工程设施等方面的违法行为", .require⟩
theorem cases_47cf90c40795_15 : Cases norm_47cf90c40795_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当与焦作市、新乡市、鹤壁市、濮阳市人民政府共同加强卫河流域文化遗产保护工作，传承弘扬大运河文化。 -/
def norm_47cf90c40795_18 : Norm := ⟨"市人民政府", "与焦作市、新乡市、鹤壁市、濮阳市人民政府共同加强卫河流域文化遗产保护工作，传承弘扬大运河文化", .require⟩
theorem cases_47cf90c40795_18 : Cases norm_47cf90c40795_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生态环境主管部门应当会同水行政主管部门、海河水利委员会及其所属管理机构建立健全卫河水质监测网络，重点监测跨界断面和重要排污口的水质状况，并按规定向社会公布。 -/
def norm_47cf90c40795_24 : Norm := ⟨"生态环境主管部门", "会同水行政主管部门、海河水利委员会及其所属管理机构建立健全卫河水质监测网络，重点监测跨界断面和重要排污口的水质状况，并按规定向社会公布", .require⟩
theorem cases_47cf90c40795_24 : Cases norm_47cf90c40795_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　生态环境主管部门应当明确入河排污口设置、检查、监测、关闭等管理要求，规范入河排污口管理。 -/
def norm_47cf90c40795_25 : Norm := ⟨"生态环境主管部门", "明确入河排污口设置、检查、监测、关闭等管理要求，规范入河排污口管理", .require⟩
theorem cases_47cf90c40795_25 : Cases norm_47cf90c40795_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　农业农村部门应当根据农业生产需要，推广使用安全、高效、低毒和低残留的农药以及全生物降解农用地膜，指导科学、合理施用化肥和农药，防止和减少农业面源污染。 -/
def norm_47cf90c40795_30 : Norm := ⟨"农业农村部门", "根据农业生产需要，推广使用安全、高效、低毒和低残留的农药以及全生物降解农用地膜，指导科学、合理施用化肥和农药，防止和减少农业面源污染", .require⟩
theorem cases_47cf90c40795_30 : Cases norm_47cf90c40795_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当加强与海河水利委员会及其所属管理机构、省水行政主管部门的沟通联系，与焦作市、新乡市、鹤壁市、濮阳市人民政府共同建设卫河防洪减灾体系，有效提升卫河洪涝灾害防御能力。 -/
def norm_47cf90c40795_37 : Norm := ⟨"市人民政府", "加强与海河水利委员会及其所属管理机构、省水行政主管部门的沟通联系，与焦作市、新乡市、鹤壁市、濮阳市人民政府共同建设卫河防洪减灾体系，有效提升卫河洪涝灾害防御能力", .require⟩
theorem cases_47cf90c40795_37 : Cases norm_47cf90c40795_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当与焦作市、新乡市、鹤壁市、濮阳市人民政府共同推动卫河流域防洪规划编制，并纳入海河流域防洪规划、漳卫河系防洪规划。 -/
def norm_47cf90c40795_38 : Norm := ⟨"市人民政府", "与焦作市、新乡市、鹤壁市、濮阳市人民政府共同推动卫河流域防洪规划编制，并纳入海河流域防洪规划、漳卫河系防洪规划", .require⟩
theorem cases_47cf90c40795_38 : Cases norm_47cf90c40795_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当与焦作市、新乡市、鹤壁市、濮阳市人民政府在省人民政府领导下，共同建立卫河流域汛情险情通报机制，加强汛期监测预报预警、跨区域预报预警信息共享，实现上下游之间、海河水利委员会及其所属管理机构与地方人民政府之间及时互相通报汛情险情信息。 -/
def norm_47cf90c40795_39 : Norm := ⟨"市人民政府", "与焦作市、新乡市、鹤壁市、濮阳市人民政府在省人民政府领导下，共同建立卫河流域汛情险情通报机制，加强汛期监测预报预警、跨区域预报预警信息共享，实现上下游之间、海河水利委员会及其所属管理机构与地方人民政府之间及时互相通报汛情险情信息", .require⟩
theorem cases_47cf90c40795_39 : Cases norm_47cf90c40795_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府水行政主管部门应当与焦作市、新乡市、鹤壁市、濮阳市人民政府水行政主管部门和海河水利委员会及其所属管理机构共同建立联动清淤疏浚工作机制，定期开展河道淤积监测和河势调查，联动实施清淤疏浚，提高河道行洪能力。 -/
def norm_47cf90c40795_47 : Norm := ⟨"市人民政府水行政主管部门", "与焦作市、新乡市、鹤壁市、濮阳市人民政府水行政主管部门和海河水利委员会及其所属管理机构共同建立联动清淤疏浚工作机制，定期开展河道淤积监测和河势调查，联动实施清淤疏浚，提高河道行洪能力", .require⟩
theorem cases_47cf90c40795_47 : Cases norm_47cf90c40795_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　县人民政府应当在汛期前对蓄滞洪区的通信、预报警报、避洪、撤退道路等安全设施进行检查，及时消除安全隐患，做好紧急撤离和救生等准备工作。 -/
def norm_47cf90c40795_49 : Norm := ⟨"县人民政府", "在汛期前对蓄滞洪区的通信、预报警报、避洪、撤退道路等安全设施进行检查，及时消除安全隐患，做好紧急撤离和救生等准备工作", .require⟩
theorem cases_47cf90c40795_49 : Cases norm_47cf90c40795_49 .aligned .opposed := obligation _ _

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
-/
/- 原文节选　第八条　城市市容和环境卫生主管部门应当建立市容和环境卫生举报、投诉制度，设立举报、投诉电话和投诉网络服务平台，及时受理举报，依法处理，将处理结果告知举报人，并为举报人保密。 -/
def norm_9c84fe52b9f0_8 : Norm := ⟨"城市市容和环境卫生主管部门", "建立市容和环境卫生举报、投诉制度，设立举报、投诉电话和投诉网络服务平台，及时受理举报，依法处理，将处理结果告知举报人，并为举报人保密", .require⟩
theorem cases_9c84fe52b9f0_8 : Cases norm_9c84fe52b9f0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　任何单位和个人不得擅自占用城市道路、地下通道、人行天桥、城市绿地及其他公共场所设摊经营、兜售物品。 -/
def norm_9c84fe52b9f0_16 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、地下通道、人行天桥、城市绿地及其他公共场所设摊经营、兜售物品", .forbid⟩
theorem cases_9c84fe52b9f0_16 : Cases norm_9c84fe52b9f0_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　任何单位和个人不得将存在外观残旧破损、灰尘遍布、轮胎干瘪、号牌缺失等情形的机动车长时间占用公共道路及其两侧、城市绿地等公共区域停放。 -/
def norm_9c84fe52b9f0_22 : Norm := ⟨"任何单位和个人", "将存在外观残旧破损、灰尘遍布、轮胎干瘪、号牌缺失等情形的机动车长时间占用公共道路及其两侧、城市绿地等公共区域停放", .forbid⟩
theorem cases_9c84fe52b9f0_22 : Cases norm_9c84fe52b9f0_22 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　任何单位和个人不得损坏或者擅自关闭、闲置、拆除环境卫生收集、转运、处理设施。 -/
def norm_9c84fe52b9f0_31 : Norm := ⟨"任何单位和个人", "损坏或者擅自关闭、闲置、拆除环境卫生收集、转运、处理设施", .forbid⟩
theorem cases_9c84fe52b9f0_31 : Cases norm_9c84fe52b9f0_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十二条　城市市容和环境卫生主管部门应当根据国家规定的标准和要求，结合本市实际，建设、改造和支持有关单位建设、改造公共厕所。 -/
def norm_9c84fe52b9f0_32 : Norm := ⟨"城市市容和环境卫生主管部门", "根据国家规定的标准和要求，结合本市实际，建设、改造和支持有关单位建设、改造公共厕所", .require⟩
theorem cases_9c84fe52b9f0_32 : Cases norm_9c84fe52b9f0_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　任何单位和个人应当按照规定将城市生活垃圾投放到指定的垃圾容器或者收集场所。 -/
def norm_9c84fe52b9f0_33 : Norm := ⟨"任何单位和个人", "按照规定将城市生活垃圾投放到指定的垃圾容器或者收集场所", .require⟩
theorem cases_9c84fe52b9f0_33 : Cases norm_9c84fe52b9f0_33 .aligned .opposed := obligation _ _

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
-/
/- 原文节选　第四条　市人民政府应当加强对城市更新工作的领导，统筹全市城市更新工作，研究决定城市更新相关重大事项。 -/
def norm_5c2b80da91fe_4 : Norm := ⟨"市人民政府", "加强对城市更新工作的领导，统筹全市城市更新工作，研究决定城市更新相关重大事项", .require⟩
theorem cases_5c2b80da91fe_4 : Cases norm_5c2b80da91fe_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当建立统一的城市更新信息系统，完善数据共享机制，为城市更新工作提供信息化、数字化、智能化保障。 -/
def norm_5c2b80da91fe_6 : Norm := ⟨"市人民政府", "建立统一的城市更新信息系统，完善数据共享机制，为城市更新工作提供信息化、数字化、智能化保障", .require⟩
theorem cases_5c2b80da91fe_6 : Cases norm_5c2b80da91fe_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住房城乡建设主管部门应当会同自然资源和规划等部门按照国家和省有关标准和要求组织开展城市体检工作。 -/
def norm_5c2b80da91fe_8 : Norm := ⟨"住房城乡建设主管部门", "会同自然资源和规划等部门按照国家和省有关标准和要求组织开展城市体检工作", .require⟩
theorem cases_5c2b80da91fe_8 : Cases norm_5c2b80da91fe_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　住房城乡建设主管部门应当会同发展改革、财政、自然资源和规划等部门，综合考虑群众意愿和实施条件，从城市更新项目库中选取项目，编制城市更新年度计划。 -/
def norm_5c2b80da91fe_12 : Norm := ⟨"住房城乡建设主管部门", "会同发展改革、财政、自然资源和规划等部门，综合考虑群众意愿和实施条件，从城市更新项目库中选取项目，编制城市更新年度计划", .require⟩
theorem cases_5c2b80da91fe_12 : Cases norm_5c2b80da91fe_12 .aligned .opposed := obligation _ _

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
-/
/- 原文节选　第六条　城管执法人员应当取得行政执法资格。 -/
def norm_075d1a84ec31_6 : Norm := ⟨"城管执法人员", "取得行政执法资格", .require⟩
theorem cases_075d1a84ec31_6 : Cases norm_075d1a84ec31_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　城管执法部门应当严格遵守法定程序，依法进行城市管理综合执法活动。 -/
def norm_075d1a84ec31_15 : Norm := ⟨"城管执法部门", "严格遵守法定程序，依法进行城市管理综合执法活动", .require⟩
theorem cases_075d1a84ec31_15 : Cases norm_075d1a84ec31_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城管执法部门应当建立和完善日常巡查制度，及时发现和查处违法行为。 -/
def norm_075d1a84ec31_19 : Norm := ⟨"城管执法部门", "建立和完善日常巡查制度，及时发现和查处违法行为", .require⟩
theorem cases_075d1a84ec31_19 : Cases norm_075d1a84ec31_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城管执法部门应当依法、全面、客观收集相关证据，并完整保存。 -/
def norm_075d1a84ec31_20 : Norm := ⟨"城管执法部门", "依法、全面、客观收集相关证据，并完整保存", .require⟩
theorem cases_075d1a84ec31_20 : Cases norm_075d1a84ec31_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城管执法部门应当依照法定的权限、范围、条件和程序实施查封、扣押等行政强制措施。 -/
def norm_075d1a84ec31_25 : Norm := ⟨"城管执法部门", "依照法定的权限、范围、条件和程序实施查封、扣押等行政强制措施", .require⟩
theorem cases_075d1a84ec31_25 : Cases norm_075d1a84ec31_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城管执法部门和有关行政管理部门应当建立健全执法信息、城市管理互通共享机制，促进信息交流和资源共享。 -/
def norm_075d1a84ec31_34 : Norm := ⟨"城管执法部门和有关行政管理部门", "建立健全执法信息、城市管理互通共享机制，促进信息交流和资源共享", .require⟩
theorem cases_075d1a84ec31_34 : Cases norm_075d1a84ec31_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城管执法部门应当依法公开职责范围、执法主体、执法依据、处罚标准、执法程序、监督途径等事项，接受社会公众监督。 -/
def norm_075d1a84ec31_39 : Norm := ⟨"城管执法部门", "依法公开职责范围、执法主体、执法依据、处罚标准、执法程序、监督途径等事项，接受社会公众监督", .require⟩
theorem cases_075d1a84ec31_39 : Cases norm_075d1a84ec31_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城管执法部门应当建立和健全执法监督机制，实行执法检查、评议考核、督办督察、责任追究等监督制度，规范城管执法人员依法履行职责。 -/
def norm_075d1a84ec31_40 : Norm := ⟨"城管执法部门", "建立和健全执法监督机制，实行执法检查、评议考核、督办督察、责任追究等监督制度，规范城管执法人员依法履行职责", .require⟩
theorem cases_075d1a84ec31_40 : Cases norm_075d1a84ec31_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　城管执法部门应当建立和完善举报制度。 -/
def norm_075d1a84ec31_42 : Norm := ⟨"城管执法部门", "建立和完善举报制度", .require⟩
theorem cases_075d1a84ec31_42 : Cases norm_075d1a84ec31_42 .aligned .opposed := obligation _ _

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
-/
/- 原文节选　第九条　市城乡规划主管部门应当会同市园林绿化行政主管部门依照城市总体规划，编制城市绿地系统规划，按照法定程序审批后，向社会公布。 -/
def norm_8fc54c951ed8_9 : Norm := ⟨"市城乡规划主管部门", "会同市园林绿化行政主管部门依照城市总体规划，编制城市绿地系统规划，按照法定程序审批后，向社会公布", .require⟩
theorem cases_8fc54c951ed8_9 : Cases norm_8fc54c951ed8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市园林绿化行政主管部门应当会同市城乡规划主管部门，根据城市绿地系统规划，对规划确定的和已建成的城市绿地，划定城市绿地控制线（以下简称城市绿线），经市人民政府批准后实施，并向社会公示。 -/
def norm_8fc54c951ed8_10 : Norm := ⟨"市园林绿化行政主管部门", "会同市城乡规划主管部门，根据城市绿地系统规划，对规划确定的和已建成的城市绿地，划定城市绿地控制线（以下简称城市绿线），经市人民政府批准后实施，并向社会公示", .require⟩
theorem cases_8fc54c951ed8_10 : Cases norm_8fc54c951ed8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市园林绿化行政主管部门应当根据本地自然条件，编制符合本地特色的树种规划，保持植物群落多样性和合理性，注重使用乡土植物和市树市花。 -/
def norm_8fc54c951ed8_13 : Norm := ⟨"市园林绿化行政主管部门", "根据本地自然条件，编制符合本地特色的树种规划，保持植物群落多样性和合理性，注重使用乡土植物和市树市花", .require⟩
theorem cases_8fc54c951ed8_13 : Cases norm_8fc54c951ed8_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市园林绿化行政主管部门应当根据相关标准，结合本市实际，制定园林绿化养护技术规范。 -/
def norm_8fc54c951ed8_24 : Norm := ⟨"市园林绿化行政主管部门", "根据相关标准，结合本市实际，制定园林绿化养护技术规范", .require⟩
theorem cases_8fc54c951ed8_24 : Cases norm_8fc54c951ed8_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　任何单位和个人不得擅自占用城市绿地。 -/
def norm_8fc54c951ed8_26 : Norm := ⟨"任何单位和个人", "擅自占用城市绿地", .forbid⟩
theorem cases_8fc54c951ed8_26 : Cases norm_8fc54c951ed8_26 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　园林绿化行政主管部门应当加强对辖区园林绿化的日常监督检查，依法查处城市园林绿化违法行为。 -/
def norm_8fc54c951ed8_35 : Norm := ⟨"园林绿化行政主管部门", "加强对辖区园林绿化的日常监督检查，依法查处城市园林绿化违法行为", .require⟩
theorem cases_8fc54c951ed8_35 : Cases norm_8fc54c951ed8_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　园林绿化行政主管部门应当建立健全投诉举报管理制度，明确投诉举报受理条件、办理程序和信息管理等内容。 -/
def norm_8fc54c951ed8_36 : Norm := ⟨"园林绿化行政主管部门", "建立健全投诉举报管理制度，明确投诉举报受理条件、办理程序和信息管理等内容", .require⟩
theorem cases_8fc54c951ed8_36 : Cases norm_8fc54c951ed8_36 .aligned .opposed := obligation _ _

/- 《安阳市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ad596a5b0b10
-/
/- 原文节选　第十八条　城镇居民二次供水设施运行管理人员应当具备相应的专业技能，熟悉设施的技术性能和运行要求，严格遵守操作规程。 -/
def norm_2d399d8d95c9_18 : Norm := ⟨"城镇居民二次供水设施运行管理人员", "具备相应的专业技能，熟悉设施的技术性能和运行要求，严格遵守操作规程", .require⟩
theorem cases_2d399d8d95c9_18 : Cases norm_2d399d8d95c9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城镇居民二次供水设施运行管理单位应当按照规定的供水水压标准，保持不间断供水。 -/
def norm_2d399d8d95c9_21 : Norm := ⟨"城镇居民二次供水设施运行管理单位", "按照规定的供水水压标准，保持不间断供水", .require⟩
theorem cases_2d399d8d95c9_21 : Cases norm_2d399d8d95c9_21 .aligned .opposed := obligation _ _

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
-/
/- 原文节选　第四条　本市各级人民政府应当对本行政区域内大气环境质量负责。 -/
def norm_69e1f0ff1adc_4 : Norm := ⟨"本市各级人民政府", "对本行政区域内大气环境质量负责", .require⟩
theorem cases_69e1f0ff1adc_4 : Cases norm_69e1f0ff1adc_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府及其有关部门应当加强大气环境保护宣传教育，鼓励和支持大气污染防治科学技术研究、开发和应用。 -/
def norm_69e1f0ff1adc_6 : Norm := ⟨"各级人民政府及其有关部门", "加强大气环境保护宣传教育，鼓励和支持大气污染防治科学技术研究、开发和应用", .require⟩
theorem cases_69e1f0ff1adc_6 : Cases norm_69e1f0ff1adc_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当根据大气污染防治的需要，确定控制和削减重点大气污染物的种类和排放总量，将重点大气污染物排放总量控制指标分解到县（市、区）人民政府。 -/
def norm_69e1f0ff1adc_9 : Norm := ⟨"市人民政府", "根据大气污染防治的需要，确定控制和削减重点大气污染物的种类和排放总量，将重点大气污染物排放总量控制指标分解到县（市、区）人民政府", .require⟩
theorem cases_69e1f0ff1adc_9 : Cases norm_69e1f0ff1adc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　排放大气污染物的企业事业单位和其他生产经营者应当建立大气环境保护责任制度，明确单位负责人和相关人员的责任。 -/
def norm_69e1f0ff1adc_11 : Norm := ⟨"排放大气污染物的企业事业单位和其他生产经营者", "建立大气环境保护责任制度，明确单位负责人和相关人员的责任", .require⟩
theorem cases_69e1f0ff1adc_11 : Cases norm_69e1f0ff1adc_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　生态环境主管部门和其他负有大气环境保护监督管理职责的部门应当公布举报电话、电子邮箱、网址等，建立健全大气污染举报处理机制。 -/
def norm_69e1f0ff1adc_13 : Norm := ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门", "公布举报电话、电子邮箱、网址等，建立健全大气污染举报处理机制", .require⟩
theorem cases_69e1f0ff1adc_13 : Cases norm_69e1f0ff1adc_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　排放大气污染物的工业企业应当采用清洁生产工艺，配套建设大气污染物收集、处理装置，或者采取技术改造等其他控制大气污染物排放的措施。 -/
def norm_69e1f0ff1adc_21 : Norm := ⟨"排放大气污染物的工业企业", "采用清洁生产工艺，配套建设大气污染物收集、处理装置，或者采取技术改造等其他控制大气污染物排放的措施", .require⟩
theorem cases_69e1f0ff1adc_21 : Cases norm_69e1f0ff1adc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　机动车维修单位应当按照大气污染防治的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准。 -/
def norm_69e1f0ff1adc_28 : Norm := ⟨"机动车维修单位", "按照大气污染防治的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准", .require⟩
theorem cases_69e1f0ff1adc_28 : Cases norm_69e1f0ff1adc_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　纳入重污染天气应对预案的企业应当根据市、县（市、区）人民政府制定的重污染天气应对预案，制定重污染天气应对响应操作方案，并按规定备案和及时启动。 -/
def norm_69e1f0ff1adc_39 : Norm := ⟨"纳入重污染天气应对预案的企业", "根据市、县（市、区）人民政府制定的重污染天气应对预案，制定重污染天气应对响应操作方案，并按规定备案和及时启动", .require⟩
theorem cases_69e1f0ff1adc_39 : Cases norm_69e1f0ff1adc_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当及时召开联席会议，研究解决大气污染防治重大事项，推动节能减排、产业准入、落后产能淘汰和重污染天气应对的协调联动，开展大气污染联合防治。 -/
def norm_69e1f0ff1adc_41 : Norm := ⟨"市人民政府", "及时召开联席会议，研究解决大气污染防治重大事项，推动节能减排、产业准入、落后产能淘汰和重污染天气应对的协调联动，开展大气污染联合防治", .require⟩
theorem cases_69e1f0ff1adc_41 : Cases norm_69e1f0ff1adc_41 .aligned .opposed := obligation _ _

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
-/
/- 原文节选　第七条　各级人民政府应当加强消防宣传教育，通过广播、电视、新媒体等多种途径，利用消防科普基地、消防体验馆和消防主题公园等公益性宣传教育场所，有针对性地开展小型生产经营场所火灾风险和消防管理要求提示，加大典型火灾案例警示教育，提高群众消防安全意识。 -/
def norm_ed58b16a7439_7 : Norm := ⟨"各级人民政府", "加强消防宣传教育，通过广播、电视、新媒体等多种途径，利用消防科普基地、消防体验馆和消防主题公园等公益性宣传教育场所，有针对性地开展小型生产经营场所火灾风险和消防管理要求提示，加大典型火灾案例警示教育，提高群众消防安全意识", .require⟩
theorem cases_ed58b16a7439_7 : Cases norm_ed58b16a7439_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　各级人民政府应当建立健全消防安全信息通报和执法协作机制，定期组织有关部门对小型生产经营场所开展消防安全检查。 -/
def norm_ed58b16a7439_24 : Norm := ⟨"各级人民政府", "建立健全消防安全信息通报和执法协作机制，定期组织有关部门对小型生产经营场所开展消防安全检查", .require⟩
theorem cases_ed58b16a7439_24 : Cases norm_ed58b16a7439_24 .aligned .opposed := obligation _ _

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
-/
/- 原文节选　第十四条　养老服务机构应当规范服务流程，在服务场所显著位置公示服务项目、服务内容、收费标准、投诉举报方式等。 -/
def norm_0f3e22b9d0dd_14 : Norm := ⟨"养老服务机构", "规范服务流程，在服务场所显著位置公示服务项目、服务内容、收费标准、投诉举报方式等", .require⟩
theorem cases_0f3e22b9d0dd_14 : Cases norm_0f3e22b9d0dd_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府及其有关部门应当支持通过邻里互助、亲友相助、志愿服务等模式发展互助养老，鼓励基层老年协会、老年志愿服务组织开展各种形式的自助、互助服务。 -/
def norm_0f3e22b9d0dd_21 : Norm := ⟨"各级人民政府及其有关部门", "支持通过邻里互助、亲友相助、志愿服务等模式发展互助养老，鼓励基层老年协会、老年志愿服务组织开展各种形式的自助、互助服务", .require⟩
theorem cases_0f3e22b9d0dd_21 : Cases norm_0f3e22b9d0dd_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当建立全市统一的智慧养老服务平台，公布政府提供的基本养老服务清单、养老服务机构名录和服务项目，包括养老政策咨询、养老服务供需对接、服务质量评价等内容。 -/
def norm_0f3e22b9d0dd_24 : Norm := ⟨"市人民政府", "建立全市统一的智慧养老服务平台，公布政府提供的基本养老服务清单、养老服务机构名录和服务项目，包括养老政策咨询、养老服务供需对接、服务质量评价等内容", .require⟩
theorem cases_0f3e22b9d0dd_24 : Cases norm_0f3e22b9d0dd_24 .aligned .opposed := obligation _ _

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
-/
/- 原文节选　第九条　各级人民政府应当将政务服务大厅纳入基本公共服务体系建设。 -/
def norm_d835a1b409e5_9 : Norm := ⟨"各级人民政府", "将政务服务大厅纳入基本公共服务体系建设", .require⟩
theorem cases_d835a1b409e5_9 : Cases norm_d835a1b409e5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　政务服务有关部门应当按照减环节、减材料、减时限、减费用、减跑动、优流程的要求编制政务服务事项标准化工作流程和办事服务指南，依法明确政务服务事项的名称、设定依据、受理条件、申请材料、审查标准、办理程序和办结时限等信息，在政务服务大厅和在线政务服务平台等场所公示，并及时动态更新。 -/
def norm_d835a1b409e5_13 : Norm := ⟨"政务服务有关部门", "按照减环节、减材料、减时限、减费用、减跑动、优流程的要求编制政务服务事项标准化工作流程和办事服务指南，依法明确政务服务事项的名称、设定依据、受理条件、申请材料、审查标准、办理程序和办结时限等信息，在政务服务大厅和在线政务服务平台等场所公示，并及时动态更新", .require⟩
theorem cases_d835a1b409e5_13 : Cases norm_d835a1b409e5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　政务服务有关部门应当将政务服务事项集中到一个内设机构，代表本部门整体进驻政务服务大厅，统一受理、审批政务服务事项。 -/
def norm_d835a1b409e5_14 : Norm := ⟨"政务服务有关部门", "将政务服务事项集中到一个内设机构，代表本部门整体进驻政务服务大厅，统一受理、审批政务服务事项", .require⟩
theorem cases_d835a1b409e5_14 : Cases norm_d835a1b409e5_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　政务服务有关部门不得违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。 -/
def norm_d835a1b409e5_17 : Norm := ⟨"政务服务有关部门", "违法设定或者以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可", .forbid⟩
theorem cases_d835a1b409e5_17 : Cases norm_d835a1b409e5_17 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　政务服务有关部门应当选派熟悉业务、经验丰富的在编人员进驻政务服务大厅，在授权范围内行使受理、审查、决定、颁证及送达办理结果等职责。 -/
def norm_d835a1b409e5_20 : Norm := ⟨"政务服务有关部门", "选派熟悉业务、经验丰富的在编人员进驻政务服务大厅，在授权范围内行使受理、审查、决定、颁证及送达办理结果等职责", .require⟩
theorem cases_d835a1b409e5_20 : Cases norm_d835a1b409e5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　政务服务有关部门应当在实行告知承诺的行政许可事项办事服务指南中，列明告知承诺具体内容、要求和不实承诺可能承担的法律责任。 -/
def norm_d835a1b409e5_26 : Norm := ⟨"政务服务有关部门", "在实行告知承诺的行政许可事项办事服务指南中，列明告知承诺具体内容、要求和不实承诺可能承担的法律责任", .require⟩
theorem cases_d835a1b409e5_26 : Cases norm_d835a1b409e5_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民政府应当整合非紧急类政务服务热线，健全完善12345政务服务热线平台，实行集中受理、归口办理、分级负责、限时办结、监督考核的工作机制。 -/
def norm_d835a1b409e5_46 : Norm := ⟨"市人民政府", "整合非紧急类政务服务热线，健全完善12345政务服务热线平台，实行集中受理、归口办理、分级负责、限时办结、监督考核的工作机制", .require⟩
theorem cases_d835a1b409e5_46 : Cases norm_d835a1b409e5_46 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　政务服务有关部门应当建立健全政务服务工作内部监督管理制度，加强对本部门、本系统政务服务质量、服务水平的监督管理，并配合有关部门处理相关投诉举报。 -/
def norm_d835a1b409e5_54 : Norm := ⟨"政务服务有关部门", "建立健全政务服务工作内部监督管理制度，加强对本部门、本系统政务服务质量、服务水平的监督管理，并配合有关部门处理相关投诉举报", .require⟩
theorem cases_d835a1b409e5_54 : Cases norm_d835a1b409e5_54 .aligned .opposed := obligation _ _

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
-/
/- 原文节选　第十条　公民应当爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献。 -/
def norm_72fe52c6eb0c_10 : Norm := ⟨"公民", "爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献", .require⟩
theorem cases_72fe52c6eb0c_10 : Cases norm_72fe52c6eb0c_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　行政执法部门应当健全文明执法行为规范。 -/
def norm_72fe52c6eb0c_23 : Norm := ⟨"行政执法部门", "健全文明执法行为规范", .require⟩
theorem cases_72fe52c6eb0c_23 : Cases norm_72fe52c6eb0c_23 .aligned .opposed := obligation _ _

/- 《安阳市林州红旗渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e062cc36d39
-/
/- 原文节选　第五条　安阳市人民政府应当加强对红旗渠保护管理工作的领导。 -/
def norm_b7491f1d1ecf_5 : Norm := ⟨"安阳市人民政府", "加强对红旗渠保护管理工作的领导", .require⟩
theorem cases_b7491f1d1ecf_5 : Cases norm_b7491f1d1ecf_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　林州市人民政府应当加强对红旗渠的保护管理工作。 -/
def norm_b7491f1d1ecf_6 : Norm := ⟨"林州市人民政府", "加强对红旗渠的保护管理工作", .require⟩
theorem cases_b7491f1d1ecf_6 : Cases norm_b7491f1d1ecf_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　林州市人民政府应当充分发挥红旗渠教育基地的作用，加强红旗渠精神和红旗渠保护的宣传教育。 -/
def norm_b7491f1d1ecf_7 : Norm := ⟨"林州市人民政府", "充分发挥红旗渠教育基地的作用，加强红旗渠精神和红旗渠保护的宣传教育", .require⟩
theorem cases_b7491f1d1ecf_7 : Cases norm_b7491f1d1ecf_7 .aligned .opposed := obligation _ _

/- 《安阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919803bfc95465
-/
/- 原文节选　第二十条　任何单位和个人不得擅自挖掘、拆除、改动、占用或者损坏海绵城市设施及其配套监测设施。 -/
def norm_91f45789c93e_20 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用或者损坏海绵城市设施及其配套监测设施", .forbid⟩
theorem cases_91f45789c93e_20 : Cases norm_91f45789c93e_20 .opposed .aligned := prohibition _ _

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
-/
/- 原文节选　第二十四条　管道燃气经营者应当定期对燃气用户免费进行入户安全检查，城镇居民燃气用户每年不少于一次，非居民燃气用户和农村居民燃气用户每半年不少于一次。 -/
def norm_d80167cab51c_24 : Norm := ⟨"管道燃气经营者", "定期对燃气用户免费进行入户安全检查，城镇居民燃气用户每年不少于一次，非居民燃气用户和农村居民燃气用户每半年不少于一次", .require⟩
theorem cases_d80167cab51c_24 : Cases norm_d80167cab51c_24 .aligned .opposed := obligation _ _

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
-/
/- 原文节选　第十条　公安机关应当加强公安检查站、电子卡口等设施建设，完善智慧巡防体系，提高社会治安防控快速反应和处置能力。 -/
def norm_04113739a785_10 : Norm := ⟨"公安机关", "加强公安检查站、电子卡口等设施建设，完善智慧巡防体系，提高社会治安防控快速反应和处置能力", .require⟩
theorem cases_04113739a785_10 : Cases norm_04113739a785_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　公安机关应当加强旅馆、机动车改装、娱乐服务业等重点行业治安管理工作，督促相关单位落实法人或者负责人主体责任。 -/
def norm_04113739a785_24 : Norm := ⟨"公安机关", "加强旅馆、机动车改装、娱乐服务业等重点行业治安管理工作，督促相关单位落实法人或者负责人主体责任", .require⟩
theorem cases_04113739a785_24 : Cases norm_04113739a785_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　公安机关应当与中小学校建立防治学生欺凌工作沟通机制，加强对学生欺凌行为的监控和处置力度。 -/
def norm_04113739a785_30 : Norm := ⟨"公安机关", "与中小学校建立防治学生欺凌工作沟通机制，加强对学生欺凌行为的监控和处置力度", .require⟩
theorem cases_04113739a785_30 : Cases norm_04113739a785_30 .aligned .opposed := obligation _ _

/- 《安阳市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f44682aff5c07
-/
/- 原文节选　第九条　餐饮行业协会应当发挥行业自律、引导、服务作用，推广减少餐厨垃圾产生的技术和方法，将餐厨垃圾产生、投放的要求纳入行业自律规范。 -/
def norm_e2ec6d5a174b_9 : Norm := ⟨"餐饮行业协会", "发挥行业自律、引导、服务作用，推广减少餐厨垃圾产生的技术和方法，将餐厨垃圾产生、投放的要求纳入行业自律规范", .require⟩
theorem cases_e2ec6d5a174b_9 : Cases norm_e2ec6d5a174b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　餐饮服务经营者应当建立节约用餐提醒提示制度，提醒消费者餐前适量点餐，主动提供小份菜、小份饭等服务。 -/
def norm_e2ec6d5a174b_10 : Norm := ⟨"餐饮服务经营者", "建立节约用餐提醒提示制度，提醒消费者餐前适量点餐，主动提供小份菜、小份饭等服务", .require⟩
theorem cases_e2ec6d5a174b_10 : Cases norm_e2ec6d5a174b_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市管理部门应当建立联单管理制度，综合运用台账检查、日常巡查、随机抽查和信息平台监控等措施，对餐厨垃圾产生、收集、运输、处理活动实施监督管理。 -/
def norm_e2ec6d5a174b_18 : Norm := ⟨"城市管理部门", "建立联单管理制度，综合运用台账检查、日常巡查、随机抽查和信息平台监控等措施，对餐厨垃圾产生、收集、运输、处理活动实施监督管理", .require⟩
theorem cases_e2ec6d5a174b_18 : Cases norm_e2ec6d5a174b_18 .aligned .opposed := obligation _ _

end LocalLaw.Duty
