import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
-/
/- 原文节选　第十一条　行政机关应当依照法律、法规和部门职责、政府数据共享目录和开放目录及有关标准规范，及时采集、管理和维护政府数据，确保数据真实、准确、完整。 -/
def norm_edf5d9e01731_11 : Norm := ⟨"行政机关", "依照法律、法规和部门职责、政府数据共享目录和开放目录及有关标准规范，及时采集、管理和维护政府数据，确保数据真实、准确、完整", .require⟩
theorem cases_edf5d9e01731_11 : Cases norm_edf5d9e01731_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　行政机关应当指定专门的数据管理机构或者专人负责本部门政府数据共享目录和开放目录编制以及数据的归集、发布、维护管理，负责配合政府数据共享开放协调调度工作。 -/
def norm_edf5d9e01731_13 : Norm := ⟨"行政机关", "指定专门的数据管理机构或者专人负责本部门政府数据共享目录和开放目录编制以及数据的归集、发布、维护管理，负责配合政府数据共享开放协调调度工作", .require⟩
theorem cases_edf5d9e01731_13 : Cases norm_edf5d9e01731_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　政府数据提供部门应当按照共享目录将共享数据及时、准确、完整的在政府数据共享平台上发布，并明确数据的共享范围和用途。 -/
def norm_edf5d9e01731_15 : Norm := ⟨"政府数据提供部门", "按照共享目录将共享数据及时、准确、完整的在政府数据共享平台上发布，并明确数据的共享范围和用途", .require⟩
theorem cases_edf5d9e01731_15 : Cases norm_edf5d9e01731_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其大数据主管部门应当定期通过政府数据开放平台或者其他渠道加强政府数据开放的宣传和推广，收集公众对政府数据开放的意见建议，改进政府数据开放工作。 -/
def norm_edf5d9e01731_27 : Norm := ⟨"县级以上人民政府及其大数据主管部门", "定期通过政府数据开放平台或者其他渠道加强政府数据开放的宣传和推广，收集公众对政府数据开放的意见建议，改进政府数据开放工作", .require⟩
theorem cases_edf5d9e01731_27 : Cases norm_edf5d9e01731_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其部门应当加强政府数据共享开放的安全管理，做好政府数据保密审查和风险防范，定期开展安全培训、风险评估等工作。 -/
def norm_edf5d9e01731_33 : Norm := ⟨"县级以上人民政府及其部门", "加强政府数据共享开放的安全管理，做好政府数据保密审查和风险防范，定期开展安全培训、风险评估等工作", .require⟩
theorem cases_edf5d9e01731_33 : Cases norm_edf5d9e01731_33 .aligned .opposed := obligation _ _

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
-/
/- 原文节选　第六条　各级人民政府应当制定教师队伍建设规划，并纳入国民经济和社会发展计划，对实施规划所需经费予以保障。 -/
def norm_94309a0da2f0_6 : Norm := ⟨"各级人民政府", "制定教师队伍建设规划，并纳入国民经济和社会发展计划，对实施规划所需经费予以保障", .require⟩
theorem cases_94309a0da2f0_6 : Cases norm_94309a0da2f0_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府教育督导机构应当定期对下级人民政府及其教育行政部门、学校或者其他教育机构执行《教师法》及有关法律、法规的情况进行检查，并将检查结果向本级人民政府报告。 -/
def norm_94309a0da2f0_7 : Norm := ⟨"县级以上人民政府教育督导机构", "定期对下级人民政府及其教育行政部门、学校或者其他教育机构执行《教师法》及有关法律、法规的情况进行检查，并将检查结果向本级人民政府报告", .require⟩
theorem cases_94309a0da2f0_7 : Cases norm_94309a0da2f0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当采取措施，稳定教师队伍。 -/
def norm_94309a0da2f0_17 : Norm := ⟨"各级人民政府", "采取措施，稳定教师队伍", .require⟩
theorem cases_94309a0da2f0_17 : Cases norm_94309a0da2f0_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当优先发展师范教育，加强师资培养培训，增加师范教育投入，逐步改善师范院校的办学条件，推进学校标准化、现代化建设。 -/
def norm_94309a0da2f0_19 : Norm := ⟨"县级以上人民政府", "优先发展师范教育，加强师资培养培训，增加师范教育投入，逐步改善师范院校的办学条件，推进学校标准化、现代化建设", .require⟩
theorem cases_94309a0da2f0_19 : Cases norm_94309a0da2f0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当采取特殊措施，为少数民族地区和边远贫困地区培养培训教师。 -/
def norm_94309a0da2f0_22 : Norm := ⟨"县级以上人民政府", "采取特殊措施，为少数民族地区和边远贫困地区培养培训教师", .require⟩
theorem cases_94309a0da2f0_22 : Cases norm_94309a0da2f0_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当保证教师工资的平均水平不低于或者高于国家公务员的平均工资水平。 -/
def norm_94309a0da2f0_23 : Norm := ⟨"各级人民政府", "保证教师工资的平均水平不低于或者高于国家公务员的平均工资水平", .require⟩
theorem cases_94309a0da2f0_23 : Cases norm_94309a0da2f0_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当建立教师工资按时足额发放保障制度。 -/
def norm_94309a0da2f0_25 : Norm := ⟨"各级人民政府", "建立教师工资按时足额发放保障制度", .require⟩
theorem cases_94309a0da2f0_25 : Cases norm_94309a0da2f0_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府教育行政部门应当制定教师考核办法，并对考核工作进行指导和监督。 -/
def norm_94309a0da2f0_30 : Norm := ⟨"省人民政府教育行政部门", "制定教师考核办法，并对考核工作进行指导和监督", .require⟩
theorem cases_94309a0da2f0_30 : Cases norm_94309a0da2f0_30 .aligned .opposed := obligation _ _

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
-/
/- 原文节选　第十一条　省人民政府数据主管部门应当会同有关部门制定公共数据资源目录编制规范。 -/
def norm_10153274ecca_11 : Norm := ⟨"省人民政府数据主管部门", "会同有关部门制定公共数据资源目录编制规范", .require⟩
theorem cases_10153274ecca_11 : Cases norm_10153274ecca_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府以及有关部门应当建立完善数据流通交易相关领域的人才引进、培育、评价、激励机制，落实鼓励创新、包容创新的容错纠错机制。 -/
def norm_10153274ecca_28 : Norm := ⟨"县级以上人民政府以及有关部门", "建立完善数据流通交易相关领域的人才引进、培育、评价、激励机制，落实鼓励创新、包容创新的容错纠错机制", .require⟩
theorem cases_10153274ecca_28 : Cases norm_10153274ecca_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　省人民政府财政部门应当依法组织企业落实企业数据资源会计处理相关规定，会同有关部门引导和规范相关企业对数据资产进行确认、评估、计量、披露等。 -/
def norm_10153274ecca_30 : Norm := ⟨"省人民政府财政部门", "依法组织企业落实企业数据资源会计处理相关规定，会同有关部门引导和规范相关企业对数据资产进行确认、评估、计量、披露等", .require⟩
theorem cases_10153274ecca_30 : Cases norm_10153274ecca_30 .aligned .opposed := obligation _ _

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
-/
/- 原文节选　第五条　县级以上人民政府文物行政主管部门应当定期开展文物普查登记工作，与其他相关部门实行文物信息资源共享，制定文物保护的科学技术研究规划，促进文物保护科技成果的推广和应用，提高文物保护的科学技术水平，组织文物和博物馆专业人才的培训工作。 -/
def norm_75e862d2e613_5 : Norm := ⟨"县级以上人民政府文物行政主管部门", "定期开展文物普查登记工作，与其他相关部门实行文物信息资源共享，制定文物保护的科学技术研究规划，促进文物保护科技成果的推广和应用，提高文物保护的科学技术水平，组织文物和博物馆专业人才的培训工作", .require⟩
theorem cases_75e862d2e613_5 : Cases norm_75e862d2e613_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府文物行政主管部门应当加强对反映本省少数民族历史发展、社会生产、生活习俗、节日庆典、信仰祭祀、游艺活动和民俗仪式的文献、典籍、契约、手稿、谱牒、器具、用具、服饰等具有代表性的可移动文物的抢救、保护和利用。 -/
def norm_75e862d2e613_6 : Norm := ⟨"县级以上人民政府文物行政主管部门", "加强对反映本省少数民族历史发展、社会生产、生活习俗、节日庆典、信仰祭祀、游艺活动和民俗仪式的文献、典籍、契约、手稿、谱牒、器具、用具、服饰等具有代表性的可移动文物的抢救、保护和利用", .require⟩
theorem cases_75e862d2e613_6 : Cases norm_75e862d2e613_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　国有文物保护单位应当在妥善保护的前提下，依法向社会开放。 -/
def norm_75e862d2e613_12 : Norm := ⟨"国有文物保护单位", "在妥善保护的前提下，依法向社会开放", .require⟩
theorem cases_75e862d2e613_12 : Cases norm_75e862d2e613_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　国有文物收藏单位应当建立购买、征集、移交、接受捐赠、拣选文物的入藏、保管及定期核查制度，并报主管的文物行政主管部门备案。 -/
def norm_75e862d2e613_19 : Norm := ⟨"国有文物收藏单位", "建立购买、征集、移交、接受捐赠、拣选文物的入藏、保管及定期核查制度，并报主管的文物行政主管部门备案", .require⟩
theorem cases_75e862d2e613_19 : Cases norm_75e862d2e613_19 .aligned .opposed := obligation _ _

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
-/
/- 原文节选　第五条　县级以上人民政府应当加强对发展新型墙体材料工作的领导，将发展新型墙体材料纳入国民经济和社会发展规划，协调解决新型墙体材料发展中的重大问题，加大宣传，促进新型墙体材料的发展。 -/
def norm_4a6f1fae5f98_5 : Norm := ⟨"县级以上人民政府", "加强对发展新型墙体材料工作的领导，将发展新型墙体材料纳入国民经济和社会发展规划，协调解决新型墙体材料发展中的重大问题，加大宣传，促进新型墙体材料的发展", .require⟩
theorem cases_4a6f1fae5f98_5 : Cases norm_4a6f1fae5f98_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　墙体材料生产企业应当利用工业固体废物、建筑固体废物和生活垃圾等原材料生产新型墙体材料。 -/
def norm_4a6f1fae5f98_10 : Norm := ⟨"墙体材料生产企业", "利用工业固体废物、建筑固体废物和生活垃圾等原材料生产新型墙体材料", .require⟩
theorem cases_4a6f1fae5f98_10 : Cases norm_4a6f1fae5f98_10 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省住房和城乡建设行政主管部门应当制定和编制应用新型墙体材料的设计、施工技术规程及通用图集，规范新型墙体材料的应用。 -/
def norm_4a6f1fae5f98_19 : Norm := ⟨"省住房和城乡建设行政主管部门", "制定和编制应用新型墙体材料的设计、施工技术规程及通用图集，规范新型墙体材料的应用", .require⟩
theorem cases_4a6f1fae5f98_19 : Cases norm_4a6f1fae5f98_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　建筑工程设计单位应当按照本条例规定采用新型墙体材料进行设计。 -/
def norm_4a6f1fae5f98_20 : Norm := ⟨"建筑工程设计单位", "按照本条例规定采用新型墙体材料进行设计", .require⟩
theorem cases_4a6f1fae5f98_20 : Cases norm_4a6f1fae5f98_20 .aligned .opposed := obligation _ _

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
-/
/- 原文节选　第四条　县级以上人民政府应当加强对旅游工作的组织和领导，将旅游业纳入国民经济和社会发展规划，建立健全旅游综合协调机制和激励机制，制定促进旅游业发展的政策措施，协调解决相关重大问题，优化旅游业发展环境。 -/
def norm_c368abf7ef45_4 : Norm := ⟨"县级以上人民政府", "加强对旅游工作的组织和领导，将旅游业纳入国民经济和社会发展规划，建立健全旅游综合协调机制和激励机制，制定促进旅游业发展的政策措施，协调解决相关重大问题，优化旅游业发展环境", .require⟩
theorem cases_c368abf7ef45_4 : Cases norm_c368abf7ef45_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当建立和完善旅游融合发展的体制机制，推进旅游业与文化、科技、教育、商务、体育、建设、交通、工业、农业、林业、水利、地质、食品药品、医疗卫生、环境保护、气象、养老等相关产业和行业融合联动发展，促进旅游大数据产业、大健康医药产业和旅游装备制造业等相关产业的发展。 -/
def norm_c368abf7ef45_6 : Norm := ⟨"县级以上人民政府", "建立和完善旅游融合发展的体制机制，推进旅游业与文化、科技、教育、商务、体育、建设、交通、工业、农业、林业、水利、地质、食品药品、医疗卫生、环境保护、气象、养老等相关产业和行业融合联动发展，促进旅游大数据产业、大健康医药产业和旅游装备制造业等相关产业的发展", .require⟩
theorem cases_c368abf7ef45_6 : Cases norm_c368abf7ef45_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府及其有关部门应当加强重要旅游城镇和旅游业重点发展地区的供水、排水、供电、通信、邮政、环保、环卫、林业绿化、消防、水利等基础设施和停车场、旅游厕所等公共服务设施建设以及文化遗产保护、文化设施等公共文化服务体系建设。 -/
def norm_c368abf7ef45_9 : Norm := ⟨"县级以上人民政府及其有关部门", "加强重要旅游城镇和旅游业重点发展地区的供水、排水、供电、通信、邮政、环保、环卫、林业绿化、消防、水利等基础设施和停车场、旅游厕所等公共服务设施建设以及文化遗产保护、文化设施等公共文化服务体系建设", .require⟩
theorem cases_c368abf7ef45_9 : Cases norm_c368abf7ef45_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府及其有关部门应当根据旅游发展的需要优先安排通往旅游景区的交通建设项目，完善旅游公共交通停车场（站）、充电桩、旅游标识、防护等配套设施建设，完善为散客和自备车旅游者服务的旅游交通体系。 -/
def norm_c368abf7ef45_10 : Norm := ⟨"县级以上人民政府及其有关部门", "根据旅游发展的需要优先安排通往旅游景区的交通建设项目，完善旅游公共交通停车场（站）、充电桩、旅游标识、防护等配套设施建设，完善为散客和自备车旅游者服务的旅游交通体系", .require⟩
theorem cases_c368abf7ef45_10 : Cases norm_c368abf7ef45_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及其有关部门应当建立健全旅游信息、救助、投诉处理等旅游公共服务体系，推进旅游公共服务信息化，提高游客满意度。 -/
def norm_c368abf7ef45_11 : Norm := ⟨"县级以上人民政府及其有关部门", "建立健全旅游信息、救助、投诉处理等旅游公共服务体系，推进旅游公共服务信息化，提高游客满意度", .require⟩
theorem cases_c368abf7ef45_11 : Cases norm_c368abf7ef45_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当促进智慧旅游基础设施建设，有效整合各级政务智慧旅游平台，优化管理、宣传、服务等智慧旅游功能，提升文化旅游业数智化发展水平，推动建立全省统一的智慧旅游服务平台。 -/
def norm_c368abf7ef45_13 : Norm := ⟨"县级以上人民政府", "促进智慧旅游基础设施建设，有效整合各级政务智慧旅游平台，优化管理、宣传、服务等智慧旅游功能，提升文化旅游业数智化发展水平，推动建立全省统一的智慧旅游服务平台", .require⟩
theorem cases_c368abf7ef45_13 : Cases norm_c368abf7ef45_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府及其有关部门应当加强旅游形象宣传推广。 -/
def norm_c368abf7ef45_16 : Norm := ⟨"县级以上人民政府及其有关部门", "加强旅游形象宣传推广", .require⟩
theorem cases_c368abf7ef45_16 : Cases norm_c368abf7ef45_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　旅游主管部门应当会同有关部门建立旅游项目库，提供信息和相关服务，引导具有市场潜力和地方特色的旅游项目投资。 -/
def norm_c368abf7ef45_17 : Norm := ⟨"旅游主管部门", "会同有关部门建立旅游项目库，提供信息和相关服务，引导具有市场潜力和地方特色的旅游项目投资", .require⟩
theorem cases_c368abf7ef45_17 : Cases norm_c368abf7ef45_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府及其有关部门应当积极采取措施协调、整合跨行政区域的旅游开发，消除区域之间壁垒，推进区域旅游合作。 -/
def norm_c368abf7ef45_19 : Norm := ⟨"县级以上人民政府及其有关部门", "积极采取措施协调、整合跨行政区域的旅游开发，消除区域之间壁垒，推进区域旅游合作", .require⟩
theorem cases_c368abf7ef45_19 : Cases norm_c368abf7ef45_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　旅游主管部门应当建立健全旅游统计制度，按照有关规定报同级人民政府统计机构审批，并在统计制度范围内开展旅游统计调查和分析预测。 -/
def norm_c368abf7ef45_20 : Norm := ⟨"旅游主管部门", "建立健全旅游统计制度，按照有关规定报同级人民政府统计机构审批，并在统计制度范围内开展旅游统计调查和分析预测", .require⟩
theorem cases_c368abf7ef45_20 : Cases norm_c368abf7ef45_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当采取人才引进、教育培训等措施，提高旅游从业人员素质。 -/
def norm_c368abf7ef45_21 : Norm := ⟨"县级以上人民政府", "采取人才引进、教育培训等措施，提高旅游从业人员素质", .require⟩
theorem cases_c368abf7ef45_21 : Cases norm_c368abf7ef45_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自改变旅游发展规划和旅游专项规划。 -/
def norm_c368abf7ef45_24 : Norm := ⟨"任何单位和个人", "擅自改变旅游发展规划和旅游专项规划", .forbid⟩
theorem cases_c368abf7ef45_24 : Cases norm_c368abf7ef45_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十七条　旅游主管部门应当会同有关部门调查、评价本行政区域内的旅游资源，建立旅游资源档案和旅游资源动态更新机制，适时向社会公布并及时更新相关信息。 -/
def norm_c368abf7ef45_27 : Norm := ⟨"旅游主管部门", "会同有关部门调查、评价本行政区域内的旅游资源，建立旅游资源档案和旅游资源动态更新机制，适时向社会公布并及时更新相关信息", .require⟩
theorem cases_c368abf7ef45_27 : Cases norm_c368abf7ef45_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当实施旅游精品战略，培育旅游品牌，推动旅游发展方式由规模扩张向质量提升转型升级。 -/
def norm_c368abf7ef45_29 : Norm := ⟨"县级以上人民政府", "实施旅游精品战略，培育旅游品牌，推动旅游发展方式由规模扩张向质量提升转型升级", .require⟩
theorem cases_c368abf7ef45_29 : Cases norm_c368abf7ef45_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当因地制宜制定支持乡村旅游发展的政策。 -/
def norm_c368abf7ef45_31 : Norm := ⟨"县级以上人民政府", "因地制宜制定支持乡村旅游发展的政策", .require⟩
theorem cases_c368abf7ef45_31 : Cases norm_c368abf7ef45_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　交通运输主管部门应当及时将具有包车客运、旅游客运资质的经营者和车辆的信息共享至旅游主管部门。 -/
def norm_c368abf7ef45_42 : Norm := ⟨"交通运输主管部门", "及时将具有包车客运、旅游客运资质的经营者和车辆的信息共享至旅游主管部门", .require⟩
theorem cases_c368abf7ef45_42 : Cases norm_c368abf7ef45_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当建立新兴住宿业发展统筹协调机制，定期召集商务、旅游、市场监管、公安、住房城乡建设、应急管理、消防救援、卫生健康、生态环境等有关部门，解决新兴住宿业发展中的重大问题。 -/
def norm_c368abf7ef45_44 : Norm := ⟨"县级以上人民政府", "建立新兴住宿业发展统筹协调机制，定期召集商务、旅游、市场监管、公安、住房城乡建设、应急管理、消防救援、卫生健康、生态环境等有关部门，解决新兴住宿业发展中的重大问题", .require⟩
theorem cases_c368abf7ef45_44 : Cases norm_c368abf7ef45_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　旅行社聘用建立劳动关系的导游人员和领队人员应当依法订立劳动合同。 -/
def norm_c368abf7ef45_50 : Norm := ⟨"旅行社聘用建立劳动关系的导游人员和领队人员", "依法订立劳动合同", .require⟩
theorem cases_c368abf7ef45_50 : Cases norm_c368abf7ef45_50 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　旅游主管部门应当配合有关主管部门推动行业信用体系建设，建立健全旅游经营者以及旅游从业人员的信用档案，依法采集和记录信用信息，及时、准确、全面归集至相关信用信息共享平台。 -/
def norm_c368abf7ef45_67 : Norm := ⟨"旅游主管部门", "配合有关主管部门推动行业信用体系建设，建立健全旅游经营者以及旅游从业人员的信用档案，依法采集和记录信用信息，及时、准确、全面归集至相关信用信息共享平台", .require⟩
theorem cases_c368abf7ef45_67 : Cases norm_c368abf7ef45_67 .aligned .opposed := obligation _ _

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
-/
/- 原文节选　第三条　省人民政府应当加强无线电管理工作的领导。 -/
def norm_930d5c4b7697_3 : Norm := ⟨"省人民政府", "加强无线电管理工作的领导", .require⟩
theorem cases_930d5c4b7697_3 : Cases norm_930d5c4b7697_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府无线电主管部门及其派出机构应当加强无线电管理相关法律、法规宣传，普及无线电管理知识，保护依法设置的无线电台（站）和设施设备。 -/
def norm_930d5c4b7697_6 : Norm := ⟨"省人民政府无线电主管部门及其派出机构", "加强无线电管理相关法律、法规宣传，普及无线电管理知识，保护依法设置的无线电台（站）和设施设备", .require⟩
theorem cases_930d5c4b7697_6 : Cases norm_930d5c4b7697_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府无线电主管部门应当根据国民经济和社会发展规划，按照国家规定的频率分配权限，编制本省无线电频率使用规划。 -/
def norm_930d5c4b7697_8 : Norm := ⟨"省人民政府无线电主管部门", "根据国民经济和社会发展规划，按照国家规定的频率分配权限，编制本省无线电频率使用规划", .require⟩
theorem cases_930d5c4b7697_8 : Cases norm_930d5c4b7697_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府无线电主管部门及其派出机构应当对无线电发射设备的生产、销售进行监督检查，检查设备是否取得型号核准证、销售商是否进行销售备案。 -/
def norm_930d5c4b7697_14 : Norm := ⟨"省人民政府无线电主管部门及其派出机构", "对无线电发射设备的生产、销售进行监督检查，检查设备是否取得型号核准证、销售商是否进行销售备案", .require⟩
theorem cases_930d5c4b7697_14 : Cases norm_930d5c4b7697_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　电磁波宁静区所在地县级人民政府应当在进入电磁波宁静区的重要交通路口设置警示、指引、访客须知等标识牌。 -/
def norm_930d5c4b7697_20 : Norm := ⟨"电磁波宁静区所在地县级人民政府", "在进入电磁波宁静区的重要交通路口设置警示、指引、访客须知等标识牌", .require⟩
theorem cases_930d5c4b7697_20 : Cases norm_930d5c4b7697_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　射电望远镜管理单位应当采取有效措施提高射电望远镜抵御电磁干扰的能力，及时向所在地派出机构报告无线电干扰的情况并协助查找干扰源。 -/
def norm_930d5c4b7697_28 : Norm := ⟨"射电望远镜管理单位", "采取有效措施提高射电望远镜抵御电磁干扰的能力，及时向所在地派出机构报告无线电干扰的情况并协助查找干扰源", .require⟩
theorem cases_930d5c4b7697_28 : Cases norm_930d5c4b7697_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得擅自设置、使用无线电技术阻断设备。 -/
def norm_930d5c4b7697_29 : Norm := ⟨"任何单位和个人", "擅自设置、使用无线电技术阻断设备", .forbid⟩
theorem cases_930d5c4b7697_29 : Cases norm_930d5c4b7697_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　省人民政府无线电主管部门应当根据国家无线电管理规划和本省经济社会发展需要，编制全省无线电管理技术设施建设规划。 -/
def norm_930d5c4b7697_31 : Norm := ⟨"省人民政府无线电主管部门", "根据国家无线电管理规划和本省经济社会发展需要，编制全省无线电管理技术设施建设规划", .require⟩
theorem cases_930d5c4b7697_31 : Cases norm_930d5c4b7697_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府无线电主管部门及其派出机构应当根据工作需要建设无线电管理技术设施。 -/
def norm_930d5c4b7697_32 : Norm := ⟨"省人民政府无线电主管部门及其派出机构", "根据工作需要建设无线电管理技术设施", .require⟩
theorem cases_930d5c4b7697_32 : Cases norm_930d5c4b7697_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　派出机构应当将已建射电望远镜、卫星地球站、无线电导航台、气象雷达站等重要无线电台（站）和无线电管理技术设施的电磁环境保护要求，报送所在地市州人民政府有关部门，并由所在地市州人民政府列入信息基础设施安全保护范围。 -/
def norm_930d5c4b7697_33 : Norm := ⟨"派出机构", "将已建射电望远镜、卫星地球站、无线电导航台、气象雷达站等重要无线电台（站）和无线电管理技术设施的电磁环境保护要求，报送所在地市州人民政府有关部门，并由所在地市州人民政府列入信息基础设施安全保护范围", .require⟩
theorem cases_930d5c4b7697_33 : Cases norm_930d5c4b7697_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　省人民政府无线电主管部门及其派出机构应当按照权限建立健全重大社会活动无线电安全服务保障机制，做好无线电设备检测、无线电监测与干扰查处等无线电安全保障工作。 -/
def norm_930d5c4b7697_35 : Norm := ⟨"省人民政府无线电主管部门及其派出机构", "按照权限建立健全重大社会活动无线电安全服务保障机制，做好无线电设备检测、无线电监测与干扰查处等无线电安全保障工作", .require⟩
theorem cases_930d5c4b7697_35 : Cases norm_930d5c4b7697_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　省人民政府无线电主管部门及其派出机构应当加强与军队电磁频谱管理机构的协调配合，共同做好军地无线电频率保护工作，配合重大军事任务无线电保障、军地无线电干扰协调、无线电监测协作等相关工作。 -/
def norm_930d5c4b7697_38 : Norm := ⟨"省人民政府无线电主管部门及其派出机构", "加强与军队电磁频谱管理机构的协调配合，共同做好军地无线电频率保护工作，配合重大军事任务无线电保障、军地无线电干扰协调、无线电监测协作等相关工作", .require⟩
theorem cases_930d5c4b7697_38 : Cases norm_930d5c4b7697_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民政府无线电主管部门及其派出机构应当对业余无线电爱好者进行业务指导、专业培训，鼓励和引导业余无线电爱好者利用业余无线电台参加重大自然灾害等突发事件应急通信服务。 -/
def norm_930d5c4b7697_39 : Norm := ⟨"省人民政府无线电主管部门及其派出机构", "对业余无线电爱好者进行业务指导、专业培训，鼓励和引导业余无线电爱好者利用业余无线电台参加重大自然灾害等突发事件应急通信服务", .require⟩
theorem cases_930d5c4b7697_39 : Cases norm_930d5c4b7697_39 .aligned .opposed := obligation _ _

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
-/
/- 原文节选　第四条　各级人民政府应当重视和加强未成年人保护工作。 -/
def norm_89d8fa268aac_4 : Norm := ⟨"各级人民政府", "重视和加强未成年人保护工作", .require⟩
theorem cases_89d8fa268aac_4 : Cases norm_89d8fa268aac_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当将未成年人保护工作纳入国民经济和社会发展规划及年度计划，组织制定和实施未成年人保护工作规划，所需经费纳入本级预算。 -/
def norm_89d8fa268aac_5 : Norm := ⟨"县级以上人民政府", "将未成年人保护工作纳入国民经济和社会发展规划及年度计划，组织制定和实施未成年人保护工作规划，所需经费纳入本级预算", .require⟩
theorem cases_89d8fa268aac_5 : Cases norm_89d8fa268aac_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当建立未成年人统计调查制度，运用人工智能、大数据等技术，开展未成年人健康、受教育等状况的统计、调查和分析，发布未成年人保护的有关信息。 -/
def norm_89d8fa268aac_8 : Norm := ⟨"县级以上人民政府", "建立未成年人统计调查制度，运用人工智能、大数据等技术，开展未成年人健康、受教育等状况的统计、调查和分析，发布未成年人保护的有关信息", .require⟩
theorem cases_89d8fa268aac_8 : Cases norm_89d8fa268aac_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当建立未成年学生保护工作制度，成立家长委员会，听取家长对未成年学生保护和教育工作的意见，对家长进行家庭教育指导，建立与家庭、乡镇人民政府、街道办事处、村（居）民委员会的联系制度。 -/
def norm_89d8fa268aac_20 : Norm := ⟨"学校", "建立未成年学生保护工作制度，成立家长委员会，听取家长对未成年学生保护和教育工作的意见，对家长进行家庭教育指导，建立与家庭、乡镇人民政府、街道办事处、村（居）民委员会的联系制度", .require⟩
theorem cases_89d8fa268aac_20 : Cases norm_89d8fa268aac_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当合理安排课时和作业，保证未成年学生的课外活动、娱乐、休息、睡眠时间和每天不少于一小时的体育锻炼时间。 -/
def norm_89d8fa268aac_27 : Norm := ⟨"学校", "合理安排课时和作业，保证未成年学生的课外活动、娱乐、休息、睡眠时间和每天不少于一小时的体育锻炼时间", .require⟩
theorem cases_89d8fa268aac_27 : Cases norm_89d8fa268aac_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当将学生欺凌的预防治理纳入学校安全工作，建立学生欺凌防控和处置机制，设立学生欺凌投诉、求助通道，健全应急处置预案，协同相关部门加强对校园及周边地区的综合治理，开展定期排查，公布举报、投诉电话，做好早期预警、及时上报、妥善处置及心理辅导、教育引导等工作。 -/
def norm_89d8fa268aac_30 : Norm := ⟨"学校", "将学生欺凌的预防治理纳入学校安全工作，建立学生欺凌防控和处置机制，设立学生欺凌投诉、求助通道，健全应急处置预案，协同相关部门加强对校园及周边地区的综合治理，开展定期排查，公布举报、投诉电话，做好早期预警、及时上报、妥善处置及心理辅导、教育引导等工作", .require⟩
theorem cases_89d8fa268aac_30 : Cases norm_89d8fa268aac_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　公安机关应当加强对学校、青少年活动中心、文化馆、图书馆等为未成年人提供互联网上网服务的场所进行安全监督检查，督促相关场所落实未成年人上网安全保护技术措施。 -/
def norm_89d8fa268aac_46 : Norm := ⟨"公安机关", "加强对学校、青少年活动中心、文化馆、图书馆等为未成年人提供互联网上网服务的场所进行安全监督检查，督促相关场所落实未成年人上网安全保护技术措施", .require⟩
theorem cases_89d8fa268aac_46 : Cases norm_89d8fa268aac_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　学校应当加强对未成年学生的网络素养及网络安全教育，定期开展预防未成年学生沉迷网络、识别网络不良信息、保护个人隐私、预防网络欺凌等的宣传教育。 -/
def norm_89d8fa268aac_48 : Norm := ⟨"学校", "加强对未成年学生的网络素养及网络安全教育，定期开展预防未成年学生沉迷网络、识别网络不良信息、保护个人隐私、预防网络欺凌等的宣传教育", .require⟩
theorem cases_89d8fa268aac_48 : Cases norm_89d8fa268aac_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府及其民政部门应当根据需要设立未成年人救助保护机构、儿童福利机构，负责收留、抚养由民政部门监护的未成年人。 -/
def norm_89d8fa268aac_52 : Norm := ⟨"县级以上人民政府及其民政部门", "根据需要设立未成年人救助保护机构、儿童福利机构，负责收留、抚养由民政部门监护的未成年人", .require⟩
theorem cases_89d8fa268aac_52 : Cases norm_89d8fa268aac_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府应当发展托育、学前教育事业，办好婴幼儿照护服务机构、幼儿园，加强城镇小区配套幼儿园、农村幼儿园供给，支持社会力量依法兴办母婴室、婴幼儿照护服务机构、幼儿园。 -/
def norm_89d8fa268aac_55 : Norm := ⟨"县级以上人民政府", "发展托育、学前教育事业，办好婴幼儿照护服务机构、幼儿园，加强城镇小区配套幼儿园、农村幼儿园供给，支持社会力量依法兴办母婴室、婴幼儿照护服务机构、幼儿园", .require⟩
theorem cases_89d8fa268aac_55 : Cases norm_89d8fa268aac_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府及其有关部门应当保障校园安全，监督、指导学校、幼儿园、托育机构、校外培训等单位落实安全责任，加强交通、消防、饮食、卫生健康、校园设施及周边环境等方面安全检查，建立突发事件的报告、处置和协调机制。 -/
def norm_89d8fa268aac_56 : Norm := ⟨"县级以上人民政府及其有关部门", "保障校园安全，监督、指导学校、幼儿园、托育机构、校外培训等单位落实安全责任，加强交通、消防、饮食、卫生健康、校园设施及周边环境等方面安全检查，建立突发事件的报告、处置和协调机制", .require⟩
theorem cases_89d8fa268aac_56 : Cases norm_89d8fa268aac_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　教育行政部门应当加强安全教育和安全管理，督促指导做好学校重大安全事件的处置工作。 -/
def norm_89d8fa268aac_58 : Norm := ⟨"教育行政部门", "加强安全教育和安全管理，督促指导做好学校重大安全事件的处置工作", .require⟩
theorem cases_89d8fa268aac_58 : Cases norm_89d8fa268aac_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　县级以上人民政府及其有关部门应当对未成年人进行卫生保健和营养指导，提供卫生保健服务。 -/
def norm_89d8fa268aac_59 : Norm := ⟨"县级以上人民政府及其有关部门", "对未成年人进行卫生保健和营养指导，提供卫生保健服务", .require⟩
theorem cases_89d8fa268aac_59 : Cases norm_89d8fa268aac_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　公安机关应当确定未成年人案件专门机构或者指定专门办案民警，负责办理涉及未成年人的违法犯罪案件。 -/
def norm_89d8fa268aac_64 : Norm := ⟨"公安机关", "确定未成年人案件专门机构或者指定专门办案民警，负责办理涉及未成年人的违法犯罪案件", .require⟩
theorem cases_89d8fa268aac_64 : Cases norm_89d8fa268aac_64 .aligned .opposed := obligation _ _

/- 原文节选　第七十二条　县级以上人民政府及其有关部门应当建立留守未成年人、困境未成年人监测预警机制，加强风险预警、分析研判和干预处置。 -/
def norm_89d8fa268aac_72 : Norm := ⟨"县级以上人民政府及其有关部门", "建立留守未成年人、困境未成年人监测预警机制，加强风险预警、分析研判和干预处置", .require⟩
theorem cases_89d8fa268aac_72 : Cases norm_89d8fa268aac_72 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　省人民政府民政部门应当建立健全全省留守未成年人、困境未成年人风险评估标准，对留守未成年人、困境未成年人实施分级分类评估。 -/
def norm_89d8fa268aac_73 : Norm := ⟨"省人民政府民政部门", "建立健全全省留守未成年人、困境未成年人风险评估标准，对留守未成年人、困境未成年人实施分级分类评估", .require⟩
theorem cases_89d8fa268aac_73 : Cases norm_89d8fa268aac_73 .aligned .opposed := obligation _ _

/- 原文节选　第七十四条　县级以上人民政府应当健全完善孤儿基本生活保障制度，孤儿养育标准实行自然增长机制。 -/
def norm_89d8fa268aac_74 : Norm := ⟨"县级以上人民政府", "健全完善孤儿基本生活保障制度，孤儿养育标准实行自然增长机制", .require⟩
theorem cases_89d8fa268aac_74 : Cases norm_89d8fa268aac_74 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　县级以上人民政府应当完善控辍保学工作机制，确保留守未成年人、困境未成年人入学和不失学辍学。 -/
def norm_89d8fa268aac_75 : Norm := ⟨"县级以上人民政府", "完善控辍保学工作机制，确保留守未成年人、困境未成年人入学和不失学辍学", .require⟩
theorem cases_89d8fa268aac_75 : Cases norm_89d8fa268aac_75 .aligned .opposed := obligation _ _

/- 原文节选　第七十六条　县级以上人民政府应当完善困境未成年人医疗康复保障政策，统筹实施城乡居民基本医疗保险、大病救助、残疾儿童康复救助、慈善援助等政策，减轻困境未成年人医疗康复费用负担。 -/
def norm_89d8fa268aac_76 : Norm := ⟨"县级以上人民政府", "完善困境未成年人医疗康复保障政策，统筹实施城乡居民基本医疗保险、大病救助、残疾儿童康复救助、慈善援助等政策，减轻困境未成年人医疗康复费用负担", .require⟩
theorem cases_89d8fa268aac_76 : Cases norm_89d8fa268aac_76 .aligned .opposed := obligation _ _

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
-/
/- 原文节选　第十七条　村民选举委员会应当及时公布确定的村民委员会主任、副主任、委员的职数，分职位的候选人名额。 -/
def norm_62ffca8ef43f_17 : Norm := ⟨"村民选举委员会", "及时公布确定的村民委员会主任、副主任、委员的职数，分职位的候选人名额", .require⟩
theorem cases_62ffca8ef43f_17 : Cases norm_62ffca8ef43f_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　村民选举委员会应当在投票选举前组织候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题。 -/
def norm_62ffca8ef43f_19 : Norm := ⟨"村民选举委员会", "在投票选举前组织候选人与村民见面，由候选人介绍履行职责的设想，回答村民提出的问题", .require⟩
theorem cases_62ffca8ef43f_19 : Cases norm_62ffca8ef43f_19 .aligned .opposed := obligation _ _

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
-/
/- 原文节选　第九条　各级人民政府应当建立政府扶持、村集体经济组织投入、村民自筹、产生者付费、社会资金支持的乡村清洁经费多元化投入机制。 -/
def norm_11dd5901e280_9 : Norm := ⟨"各级人民政府", "建立政府扶持、村集体经济组织投入、村民自筹、产生者付费、社会资金支持的乡村清洁经费多元化投入机制", .require⟩
theorem cases_11dd5901e280_9 : Cases norm_11dd5901e280_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当按照乡村清洁的要求，规划、建设和配备生产生活垃圾、污水、人畜粪污、农业废弃物的收集、清运、处理等清洁设施、设备，完善区域性集中处置设施场所。 -/
def norm_11dd5901e280_10 : Norm := ⟨"各级人民政府", "按照乡村清洁的要求，规划、建设和配备生产生活垃圾、污水、人畜粪污、农业废弃物的收集、清运、处理等清洁设施、设备，完善区域性集中处置设施场所", .require⟩
theorem cases_11dd5901e280_10 : Cases norm_11dd5901e280_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（市）人民政府应当建立和完善乡村生产生活垃圾城乡统筹收运处置机制，实现减量化、资源化、无害化处理。 -/
def norm_11dd5901e280_15 : Norm := ⟨"县（市）人民政府", "建立和完善乡村生产生活垃圾城乡统筹收运处置机制，实现减量化、资源化、无害化处理", .require⟩
theorem cases_11dd5901e280_15 : Cases norm_11dd5901e280_15 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当建立乡村清洁考核评价机制，定期开展检查、评比，采取表扬、通报、曝光、黄牌警示等方式促进乡村清洁责任的落实。 -/
def norm_11dd5901e280_31 : Norm := ⟨"各级人民政府", "建立乡村清洁考核评价机制，定期开展检查、评比，采取表扬、通报、曝光、黄牌警示等方式促进乡村清洁责任的落实", .require⟩
theorem cases_11dd5901e280_31 : Cases norm_11dd5901e280_31 .aligned .opposed := obligation _ _

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
-/
/- 原文节选　第五条　各级人民政府应当加强对林地管理工作的领导，负责组织本条例的实施。 -/
def norm_8c6fef6b2cdb_5 : Norm := ⟨"各级人民政府", "加强对林地管理工作的领导，负责组织本条例的实施", .require⟩
theorem cases_8c6fef6b2cdb_5 : Cases norm_8c6fef6b2cdb_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当组织自然资源主管部门对林地资源进行调查，建立林地权属档案和林地地籍档案。 -/
def norm_8c6fef6b2cdb_7 : Norm := ⟨"县级以上人民政府", "组织自然资源主管部门对林地资源进行调查，建立林地权属档案和林地地籍档案", .require⟩
theorem cases_8c6fef6b2cdb_7 : Cases norm_8c6fef6b2cdb_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级人民政府应当及时组织退耕还林工作，自然资源、林业、农业农村等主管部门对退耕还林地进行检查验收，验收合格的，进行首次登记，颁发不动产权属证书，并依法办理土地变更登记手续。 -/
def norm_8c6fef6b2cdb_10 : Norm := ⟨"县级人民政府", "及时组织退耕还林工作，自然资源、林业、农业农村等主管部门对退耕还林地进行检查验收，验收合格的，进行首次登记，颁发不动产权属证书，并依法办理土地变更登记手续", .require⟩
theorem cases_8c6fef6b2cdb_10 : Cases norm_8c6fef6b2cdb_10 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府林业主管部门应当根据土地利用总体规划和林业分类经营的原则，编制林地保护和利用总体规划，报同级人民政府批准实施。 -/
def norm_8c6fef6b2cdb_17 : Norm := ⟨"县级以上人民政府林业主管部门", "根据土地利用总体规划和林业分类经营的原则，编制林地保护和利用总体规划，报同级人民政府批准实施", .require⟩
theorem cases_8c6fef6b2cdb_17 : Cases norm_8c6fef6b2cdb_17 .aligned .opposed := obligation _ _

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
-/
/- 原文节选　第四条　县级以上人民政府应当根据林业发展需要和林木种苗发展规划，安排专项资金，用于林木种质资源调查保护、品种选育、良种繁育推广、种子基地和保障性苗圃建设、种苗质量监督管理、扶持林木种苗产业发展等工作。 -/
def norm_bf9b91065aed_4 : Norm := ⟨"县级以上人民政府", "根据林业发展需要和林木种苗发展规划，安排专项资金，用于林木种质资源调查保护、品种选育、良种繁育推广、种子基地和保障性苗圃建设、种苗质量监督管理、扶持林木种苗产业发展等工作", .require⟩
theorem cases_bf9b91065aed_4 : Cases norm_bf9b91065aed_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　省人民政府应当加强林木种质资源的保护和管理。 -/
def norm_bf9b91065aed_7 : Norm := ⟨"省人民政府", "加强林木种质资源的保护和管理", .require⟩
theorem cases_bf9b91065aed_7 : Cases norm_bf9b91065aed_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　省人民政府林业主管部门应当对需要保护的林木种质资源建立种质资源库、种质资源保护区、种质资源保护地予以保护。 -/
def norm_bf9b91065aed_9 : Norm := ⟨"省人民政府林业主管部门", "对需要保护的林木种质资源建立种质资源库、种质资源保护区、种质资源保护地予以保护", .require⟩
theorem cases_bf9b91065aed_9 : Cases norm_bf9b91065aed_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　省人民政府林业主管部门应当会同同级科技主管部门制定林木育种规划，指导有关科研、教学和生产单位开展林木品种选育工作。 -/
def norm_bf9b91065aed_16 : Norm := ⟨"省人民政府林业主管部门", "会同同级科技主管部门制定林木育种规划，指导有关科研、教学和生产单位开展林木品种选育工作", .require⟩
theorem cases_bf9b91065aed_16 : Cases norm_bf9b91065aed_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　林木种苗生产经营者应当对生产经营的林木种苗按照检验规程进行质量检验，制作标签和使用说明，建立和保存林木种苗生产经营档案，保证其真实性和可追溯，并将林木种苗生产经营档案报所在地县级人民政府林业主管部门备案，逐步实现电子数据档案报备。 -/
def norm_bf9b91065aed_26 : Norm := ⟨"林木种苗生产经营者", "对生产经营的林木种苗按照检验规程进行质量检验，制作标签和使用说明，建立和保存林木种苗生产经营档案，保证其真实性和可追溯，并将林木种苗生产经营档案报所在地县级人民政府林业主管部门备案，逐步实现电子数据档案报备", .require⟩
theorem cases_bf9b91065aed_26 : Cases norm_bf9b91065aed_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当支持企业、农民专业合作社、家庭林场、个人培育林木种苗，引导社会资金参与林木种苗产业发展。 -/
def norm_bf9b91065aed_31 : Norm := ⟨"县级以上人民政府", "支持企业、农民专业合作社、家庭林场、个人培育林木种苗，引导社会资金参与林木种苗产业发展", .require⟩
theorem cases_bf9b91065aed_31 : Cases norm_bf9b91065aed_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府林业主管部门应当指导林木种苗生产经营者规范生产经营行为。 -/
def norm_bf9b91065aed_35 : Norm := ⟨"县级以上人民政府林业主管部门", "指导林木种苗生产经营者规范生产经营行为", .require⟩
theorem cases_bf9b91065aed_35 : Cases norm_bf9b91065aed_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府林业主管部门和有关部门应当加强对林木种苗质量的监督管理，依法查处生产经营假、劣林木种苗等违法行为，保护林木种苗生产经营者和使用者的合法权益，维护公平竞争的市场秩序。 -/
def norm_bf9b91065aed_36 : Norm := ⟨"县级以上人民政府林业主管部门和有关部门", "加强对林木种苗质量的监督管理，依法查处生产经营假、劣林木种苗等违法行为，保护林木种苗生产经营者和使用者的合法权益，维护公平竞争的市场秩序", .require⟩
theorem cases_bf9b91065aed_36 : Cases norm_bf9b91065aed_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府林业主管部门应当对林木种苗质量，以及生产经营许可、生产经营档案、质量检验、检疫、标签、使用说明等林木种苗制度执行情况进行监督检查，通报监督检查结果，并建立监督检查档案。 -/
def norm_bf9b91065aed_37 : Norm := ⟨"县级以上人民政府林业主管部门", "对林木种苗质量，以及生产经营许可、生产经营档案、质量检验、检疫、标签、使用说明等林木种苗制度执行情况进行监督检查，通报监督检查结果，并建立监督检查档案", .require⟩
theorem cases_bf9b91065aed_37 : Cases norm_bf9b91065aed_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　省人民政府林业主管部门应当加强林木种苗信息化建设，建立林木种苗公共信息系统，促进林木种苗信息数据与其他公共数据的共享开放。 -/
def norm_bf9b91065aed_42 : Norm := ⟨"省人民政府林业主管部门", "加强林木种苗信息化建设，建立林木种苗公共信息系统，促进林木种苗信息数据与其他公共数据的共享开放", .require⟩
theorem cases_bf9b91065aed_42 : Cases norm_bf9b91065aed_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　林木种苗生产经营者应当根据林业主管部门要求提供真实的林木种苗信息数据。 -/
def norm_bf9b91065aed_43 : Norm := ⟨"林木种苗生产经营者", "根据林业主管部门要求提供真实的林木种苗信息数据", .require⟩
theorem cases_bf9b91065aed_43 : Cases norm_bf9b91065aed_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　省人民政府林业主管部门应当加强林木种苗诚信系统建设，构建科学有效的林木种苗诚信管理体系。 -/
def norm_bf9b91065aed_44 : Norm := ⟨"省人民政府林业主管部门", "加强林木种苗诚信系统建设，构建科学有效的林木种苗诚信管理体系", .require⟩
theorem cases_bf9b91065aed_44 : Cases norm_bf9b91065aed_44 .aligned .opposed := obligation _ _

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
-/
/- 原文节选　第五条　县级以上人民政府应当加强档案工作，把档案事业纳入本级国民经济和社会发展规划，建立健全档案机构，提供档案长久安全保管场所和设施，将档案事业发展经费列入本级预算，确保档案事业发展与国民经济和社会发展水平相适应。 -/
def norm_97a7792f7b11_5 : Norm := ⟨"县级以上人民政府", "加强档案工作，把档案事业纳入本级国民经济和社会发展规划，建立健全档案机构，提供档案长久安全保管场所和设施，将档案事业发展经费列入本级预算，确保档案事业发展与国民经济和社会发展水平相适应", .require⟩
theorem cases_97a7792f7b11_5 : Cases norm_97a7792f7b11_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府及其有关部门应当加强档案宣传教育工作，普及档案知识，传播档案文化，增强全社会档案意识。 -/
def norm_97a7792f7b11_6 : Norm := ⟨"县级以上人民政府及其有关部门", "加强档案宣传教育工作，普及档案知识，传播档案文化，增强全社会档案意识", .require⟩
theorem cases_97a7792f7b11_6 : Cases norm_97a7792f7b11_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当采取措施，保障国家档案馆依法接收档案所需的库房及设施设备。 -/
def norm_97a7792f7b11_20 : Norm := ⟨"县级以上人民政府", "采取措施，保障国家档案馆依法接收档案所需的库房及设施设备", .require⟩
theorem cases_97a7792f7b11_20 : Cases norm_97a7792f7b11_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　各级人民政府应当将档案信息化纳入信息化发展规划，保障电子档案、传统载体档案数字化成果等档案数字资源的安全保存和有效利用。 -/
def norm_97a7792f7b11_37 : Norm := ⟨"各级人民政府", "将档案信息化纳入信息化发展规划，保障电子档案、传统载体档案数字化成果等档案数字资源的安全保存和有效利用", .require⟩
theorem cases_97a7792f7b11_37 : Cases norm_97a7792f7b11_37 .aligned .opposed := obligation _ _

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
-/
/- 原文节选　第八条　省人民政府林业行政主管部门应当根据全省森林资源状况和土地利用总体规划制定全省森林公园发展规划，并与城乡规划等相关规划相衔接，征求有关部门意见后，报省人民政府批准实施。 -/
def norm_3449659e2555_8 : Norm := ⟨"省人民政府林业行政主管部门", "根据全省森林资源状况和土地利用总体规划制定全省森林公园发展规划，并与城乡规划等相关规划相衔接，征求有关部门意见后，报省人民政府批准实施", .require⟩
theorem cases_3449659e2555_8 : Cases norm_3449659e2555_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　森林公园管理组织应当建立、健全森林防火制度，设立义务消防组织，配备相应的消防设施器材，开展防火检查，消除火灾隐患。 -/
def norm_3449659e2555_23 : Norm := ⟨"森林公园管理组织", "建立、健全森林防火制度，设立义务消防组织，配备相应的消防设施器材，开展防火检查，消除火灾隐患", .require⟩
theorem cases_3449659e2555_23 : Cases norm_3449659e2555_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　森林公园管理组织应当报请有关行政主管部门对森林公园内的古树、大树、名木、古建筑、历史遗迹等进行鉴定，编号登记，建立档案，设置保护设施，并挂牌宣传。 -/
def norm_3449659e2555_26 : Norm := ⟨"森林公园管理组织", "报请有关行政主管部门对森林公园内的古树、大树、名木、古建筑、历史遗迹等进行鉴定，编号登记，建立档案，设置保护设施，并挂牌宣传", .require⟩
theorem cases_3449659e2555_26 : Cases norm_3449659e2555_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　森林公园管理组织应当根据生态承载力、安全等因素确定游客接待容量。 -/
def norm_3449659e2555_35 : Norm := ⟨"森林公园管理组织", "根据生态承载力、安全等因素确定游客接待容量", .require⟩
theorem cases_3449659e2555_35 : Cases norm_3449659e2555_35 .aligned .opposed := obligation _ _

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
-/
/- 原文节选　第四条　县级以上人民政府应当加强对森林、林木、林地流转工作的领导，为森林、林木、林地流转工作的开展及基础服务设施的建设提供经费保障。 -/
def norm_99079c04de67_4 : Norm := ⟨"县级以上人民政府", "加强对森林、林木、林地流转工作的领导，为森林、林木、林地流转工作的开展及基础服务设施的建设提供经费保障", .require⟩
theorem cases_99079c04de67_4 : Cases norm_99079c04de67_4 .aligned .opposed := obligation _ _

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
-/
/- 原文节选　第五条　县级以上人民政府应当将森林防火工作纳入国民经济和社会发展规划，将森林防火经费纳入本级财政预算，保障森林防火基础设施、宣传培训、预防巡查、队伍建设、扑救等工作。 -/
def norm_ac5a545a3520_5 : Norm := ⟨"县级以上人民政府", "将森林防火工作纳入国民经济和社会发展规划，将森林防火经费纳入本级财政预算，保障森林防火基础设施、宣传培训、预防巡查、队伍建设、扑救等工作", .require⟩
theorem cases_ac5a545a3520_5 : Cases norm_ac5a545a3520_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当建立森林防火指挥机构，负责组织、协调、指导本行政区域内的森林防火工作。 -/
def norm_ac5a545a3520_6 : Norm := ⟨"各级人民政府", "建立森林防火指挥机构，负责组织、协调、指导本行政区域内的森林防火工作", .require⟩
theorem cases_ac5a545a3520_6 : Cases norm_ac5a545a3520_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当支持森林防火科学研究，推广运用先进监测手段、防火扑火技术和防火设施设备，提高森林防火能力。 -/
def norm_ac5a545a3520_9 : Norm := ⟨"县级以上人民政府", "支持森林防火科学研究，推广运用先进监测手段、防火扑火技术和防火设施设备，提高森林防火能力", .require⟩
theorem cases_ac5a545a3520_9 : Cases norm_ac5a545a3520_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区。 -/
def norm_ac5a545a3520_12 : Norm := ⟨"县级以上人民政府", "根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区", .require⟩
theorem cases_ac5a545a3520_12 : Cases norm_ac5a545a3520_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应急管理部门应当编制森林火灾应急预案，经本级人民政府批准，并报上一级人民政府应急管理部门备案。 -/
def norm_ac5a545a3520_21 : Norm := ⟨"县级以上人民政府应急管理部门", "编制森林火灾应急预案，经本级人民政府批准，并报上一级人民政府应急管理部门备案", .require⟩
theorem cases_ac5a545a3520_21 : Cases norm_ac5a545a3520_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　森林防火指挥机构应当配备森林防火专用车辆和通讯设备。 -/
def norm_ac5a545a3520_27 : Norm := ⟨"森林防火指挥机构", "配备森林防火专用车辆和通讯设备", .require⟩
theorem cases_ac5a545a3520_27 : Cases norm_ac5a545a3520_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当建立和完善森林火险预警监测及信息发布系统，加强森林火险气象自动监测站建设，提高森林火险天气预报、警报的准确率和时效性。 -/
def norm_ac5a545a3520_28 : Norm := ⟨"县级以上人民政府", "建立和完善森林火险预警监测及信息发布系统，加强森林火险气象自动监测站建设，提高森林火险天气预报、警报的准确率和时效性", .require⟩
theorem cases_ac5a545a3520_28 : Cases norm_ac5a545a3520_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府森林防火指挥机构应当公布本行政区域内的森林防火报警电话。 -/
def norm_ac5a545a3520_32 : Norm := ⟨"县级以上人民政府森林防火指挥机构", "公布本行政区域内的森林防火报警电话", .require⟩
theorem cases_ac5a545a3520_32 : Cases norm_ac5a545a3520_32 .aligned .opposed := obligation _ _

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
-/
/- 原文节选　第四条　国家机关应当尊重残疾人对公共政策和残疾人事务的知情权、参与权、表达权和监督权，依法保障残疾人参与民主选举、民主决策、民主管理和民主监督。 -/
def norm_0cb752a9e8f6_4 : Norm := ⟨"国家机关", "尊重残疾人对公共政策和残疾人事务的知情权、参与权、表达权和监督权，依法保障残疾人参与民主选举、民主决策、民主管理和民主监督", .require⟩
theorem cases_0cb752a9e8f6_4 : Cases norm_0cb752a9e8f6_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府及其有关部门应当组织开展残疾预防工作，普及残疾预防知识，建立健全残疾预防体系，提高全民残疾预防水平。 -/
def norm_0cb752a9e8f6_11 : Norm := ⟨"县级以上人民政府及其有关部门", "组织开展残疾预防工作，普及残疾预防知识，建立健全残疾预防体系，提高全民残疾预防水平", .require⟩
theorem cases_0cb752a9e8f6_11 : Cases norm_0cb752a9e8f6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当组织开展残疾人康复工作，建立和完善残疾人康复服务体系，制定残疾人年度康复工作计划，实施残疾人重点康复项目。 -/
def norm_0cb752a9e8f6_12 : Norm := ⟨"县级以上人民政府", "组织开展残疾人康复工作，建立和完善残疾人康复服务体系，制定残疾人年度康复工作计划，实施残疾人重点康复项目", .require⟩
theorem cases_0cb752a9e8f6_12 : Cases norm_0cb752a9e8f6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当将低收入家庭中残疾人的基本医疗纳入救助范围，安排残疾人康复专项资金对有康复需求的低收入家庭中残疾人的康复训练、辅助器具适配等给予专项补助。 -/
def norm_0cb752a9e8f6_16 : Norm := ⟨"县级以上人民政府", "将低收入家庭中残疾人的基本医疗纳入救助范围，安排残疾人康复专项资金对有康复需求的低收入家庭中残疾人的康复训练、辅助器具适配等给予专项补助", .require⟩
theorem cases_0cb752a9e8f6_16 : Cases norm_0cb752a9e8f6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府有关部门应当组织和扶持康复器械、辅助器具的研究、开发、生产、供应、维修和信息咨询服务。 -/
def norm_0cb752a9e8f6_17 : Norm := ⟨"县级以上人民政府有关部门", "组织和扶持康复器械、辅助器具的研究、开发、生产、供应、维修和信息咨询服务", .require⟩
theorem cases_0cb752a9e8f6_17 : Cases norm_0cb752a9e8f6_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当将残疾人教育纳入教育事业发展的总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利。 -/
def norm_0cb752a9e8f6_18 : Norm := ⟨"县级以上人民政府", "将残疾人教育纳入教育事业发展的总体规划和教育发展评价考核体系，保障残疾人享有平等接受教育的权利", .require⟩
theorem cases_0cb752a9e8f6_18 : Cases norm_0cb752a9e8f6_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当根据残疾人的数量、分布状况和残疾类别等因素，采取多种方式分类、合理设置特殊教育学校。 -/
def norm_0cb752a9e8f6_19 : Norm := ⟨"县级以上人民政府", "根据残疾人的数量、分布状况和残疾类别等因素，采取多种方式分类、合理设置特殊教育学校", .require⟩
theorem cases_0cb752a9e8f6_19 : Cases norm_0cb752a9e8f6_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级人民政府应当支持特殊教育学前机构的创建和发展。 -/
def norm_0cb752a9e8f6_21 : Norm := ⟨"县级人民政府", "支持特殊教育学前机构的创建和发展", .require⟩
theorem cases_0cb752a9e8f6_21 : Cases norm_0cb752a9e8f6_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当有计划地组织开展特殊教育师资的培养和培训，适应各类教育机构特殊教育师资的需求。 -/
def norm_0cb752a9e8f6_22 : Norm := ⟨"县级以上人民政府", "有计划地组织开展特殊教育师资的培养和培训，适应各类教育机构特殊教育师资的需求", .require⟩
theorem cases_0cb752a9e8f6_22 : Cases norm_0cb752a9e8f6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府和有关部门应当健全和完善扶残助学制度，对残疾学生及经济困难残疾人家庭的子女接受学校教育给予资助。 -/
def norm_0cb752a9e8f6_23 : Norm := ⟨"各级人民政府和有关部门", "健全和完善扶残助学制度，对残疾学生及经济困难残疾人家庭的子女接受学校教育给予资助", .require⟩
theorem cases_0cb752a9e8f6_23 : Cases norm_0cb752a9e8f6_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当按照集中与分散安置相结合的方针，对残疾人就业进行统筹规划，给予优惠扶持和特殊保护，多渠道、多形式促进残疾人就业，保障残疾人的劳动权利。 -/
def norm_0cb752a9e8f6_25 : Norm := ⟨"各级人民政府", "按照集中与分散安置相结合的方针，对残疾人就业进行统筹规划，给予优惠扶持和特殊保护，多渠道、多形式促进残疾人就业，保障残疾人的劳动权利", .require⟩
theorem cases_0cb752a9e8f6_25 : Cases norm_0cb752a9e8f6_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当鼓励和扶持兴办残疾人福利企业、盲人按摩机构及其他福利性单位，集中安排残疾人就业，并按照有关规定减免税费。 -/
def norm_0cb752a9e8f6_28 : Norm := ⟨"县级以上人民政府", "鼓励和扶持兴办残疾人福利企业、盲人按摩机构及其他福利性单位，集中安排残疾人就业，并按照有关规定减免税费", .require⟩
theorem cases_0cb752a9e8f6_28 : Cases norm_0cb752a9e8f6_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府和有关部门应当通过报刊、广播、影视、网络等多种形式，宣传残疾人事业，免费刊播相关公益广告。 -/
def norm_0cb752a9e8f6_31 : Norm := ⟨"各级人民政府和有关部门", "通过报刊、广播、影视、网络等多种形式，宣传残疾人事业，免费刊播相关公益广告", .require⟩
theorem cases_0cb752a9e8f6_31 : Cases norm_0cb752a9e8f6_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当组织举办残疾人体育运动会和文艺汇演等，丰富残疾人精神文化生活。 -/
def norm_0cb752a9e8f6_32 : Norm := ⟨"县级以上人民政府", "组织举办残疾人体育运动会和文艺汇演等，丰富残疾人精神文化生活", .require⟩
theorem cases_0cb752a9e8f6_32 : Cases norm_0cb752a9e8f6_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当采取特殊措施，解决好作出突出贡献的优秀残疾人运动员、艺术人才的就学、就业等问题，对参加残疾人奥运会、亚洲残疾人运动会、全国残疾人运动会等国内外重大赛事获奖的残疾人运动员及其教练员给予奖励。 -/
def norm_0cb752a9e8f6_33 : Norm := ⟨"县级以上人民政府", "采取特殊措施，解决好作出突出贡献的优秀残疾人运动员、艺术人才的就学、就业等问题，对参加残疾人奥运会、亚洲残疾人运动会、全国残疾人运动会等国内外重大赛事获奖的残疾人运动员及其教练员给予奖励", .require⟩
theorem cases_0cb752a9e8f6_33 : Cases norm_0cb752a9e8f6_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当建立健全以公共服务机构为主体、其他社会服务机构为补充、社区服务为基础、家庭服务为依托，以生活照料、医疗康复、社会保障、教育就业、文化体育、权益保护等为主要内容的残疾人服务体系。 -/
def norm_0cb752a9e8f6_34 : Norm := ⟨"县级以上人民政府", "建立健全以公共服务机构为主体、其他社会服务机构为补充、社区服务为基础、家庭服务为依托，以生活照料、医疗康复、社会保障、教育就业、文化体育、权益保护等为主要内容的残疾人服务体系", .require⟩
theorem cases_0cb752a9e8f6_34 : Cases norm_0cb752a9e8f6_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当按照规定将符合条件的残疾人家庭纳入当地最低生活保障范围，并对低保对象中特别困难的残疾人和重度残疾人增发一定比例特殊补助金。 -/
def norm_0cb752a9e8f6_35 : Norm := ⟨"各级人民政府", "按照规定将符合条件的残疾人家庭纳入当地最低生活保障范围，并对低保对象中特别困难的残疾人和重度残疾人增发一定比例特殊补助金", .require⟩
theorem cases_0cb752a9e8f6_35 : Cases norm_0cb752a9e8f6_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　县级以上人民政府应当逐步建立残疾人生活补贴和护理补贴制度，对低收入残疾人、重度残疾人分别给予生活补贴和护理补贴。 -/
def norm_0cb752a9e8f6_39 : Norm := ⟨"县级以上人民政府", "逐步建立残疾人生活补贴和护理补贴制度，对低收入残疾人、重度残疾人分别给予生活补贴和护理补贴", .require⟩
theorem cases_0cb752a9e8f6_39 : Cases norm_0cb752a9e8f6_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当加强对无障碍环境的统筹规划、建设和管理，为残疾人无障碍享用物质环境、交通工具、信息通信设备以及其他设施提供服务。 -/
def norm_0cb752a9e8f6_44 : Norm := ⟨"各级人民政府", "加强对无障碍环境的统筹规划、建设和管理，为残疾人无障碍享用物质环境、交通工具、信息通信设备以及其他设施提供服务", .require⟩
theorem cases_0cb752a9e8f6_44 : Cases norm_0cb752a9e8f6_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民政府及其有关部门应当有计划地在残疾人集中的单位、学校、居住区、公共服务机构和公共文化体育场所进行无障碍设施建设、改造，对贫困残疾人家庭居住环境无障碍建设、改造提供资助。 -/
def norm_0cb752a9e8f6_46 : Norm := ⟨"县级以上人民政府及其有关部门", "有计划地在残疾人集中的单位、学校、居住区、公共服务机构和公共文化体育场所进行无障碍设施建设、改造，对贫困残疾人家庭居住环境无障碍建设、改造提供资助", .require⟩
theorem cases_0cb752a9e8f6_46 : Cases norm_0cb752a9e8f6_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府和有关部门应当为残疾人驾驶机动车提供便利、给予优惠。 -/
def norm_0cb752a9e8f6_49 : Norm := ⟨"各级人民政府和有关部门", "为残疾人驾驶机动车提供便利、给予优惠", .require⟩
theorem cases_0cb752a9e8f6_49 : Cases norm_0cb752a9e8f6_49 .aligned .opposed := obligation _ _

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
-/
/- 原文节选　第八条　医疗保健机构应当依法单独设立婚前医学检查门诊，开展婚前卫生指导、咨询和医学检查工作。 -/
def norm_2cdefc8ea881_8 : Norm := ⟨"医疗保健机构", "依法单独设立婚前医学检查门诊，开展婚前卫生指导、咨询和医学检查工作", .require⟩
theorem cases_2cdefc8ea881_8 : Cases norm_2cdefc8ea881_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　医疗保健机构应当按照检查的实际结果给受检者出具《婚前医学检查证明》。 -/
def norm_2cdefc8ea881_9 : Norm := ⟨"医疗保健机构", "按照检查的实际结果给受检者出具《婚前医学检查证明》", .require⟩
theorem cases_2cdefc8ea881_9 : Cases norm_2cdefc8ea881_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　医疗保健机构应当为育龄妇女和孕产妇提供生殖健康和孕产期保健服务。 -/
def norm_2cdefc8ea881_12 : Norm := ⟨"医疗保健机构", "为育龄妇女和孕产妇提供生殖健康和孕产期保健服务", .require⟩
theorem cases_2cdefc8ea881_12 : Cases norm_2cdefc8ea881_12 .aligned .opposed := obligation _ _

/- 《贵州省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c56d670644
-/
/- 原文节选　第五条　各级人民政府应当加强对民兵、预备役工作的领导，将其纳入国民经济和社会发展计划。 -/
def norm_c1eca703cd1d_5 : Norm := ⟨"各级人民政府", "加强对民兵、预备役工作的领导，将其纳入国民经济和社会发展计划", .require⟩
theorem cases_c1eca703cd1d_5 : Cases norm_c1eca703cd1d_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　企业事业单位应当按照国家有关规定设立人民武装部，完成当地人民政府和军事机关赋予的民兵、预备役工作任务。 -/
def norm_c1eca703cd1d_6 : Norm := ⟨"企业事业单位", "按照国家有关规定设立人民武装部，完成当地人民政府和军事机关赋予的民兵、预备役工作任务", .require⟩
theorem cases_c1eca703cd1d_6 : Cases norm_c1eca703cd1d_6 .aligned .opposed := obligation _ _

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
-/
/- 原文节选　第四条　县级以上人民政府应当加强对民用建筑节能工作的领导，健全民用建筑节能体制机制，将民用建筑节能工作纳入国民经济和社会发展规划。 -/
def norm_0149c14be79d_4 : Norm := ⟨"县级以上人民政府", "加强对民用建筑节能工作的领导，健全民用建筑节能体制机制，将民用建筑节能工作纳入国民经济和社会发展规划", .require⟩
theorem cases_0149c14be79d_4 : Cases norm_0149c14be79d_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　各级人民政府应当加强民用建筑节能宣传教育，普及民用建筑节能知识，增强全民节能意识。 -/
def norm_0149c14be79d_9 : Norm := ⟨"各级人民政府", "加强民用建筑节能宣传教育，普及民用建筑节能知识，增强全民节能意识", .require⟩
theorem cases_0149c14be79d_9 : Cases norm_0149c14be79d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当根据当地经济社会发展水平和地理气候条件等实际情况，统筹考虑以清洁能源利用、余热利用为主的冬季低能耗采暖方式，并在新区建设、大型住宅区等建设项目集中推广。 -/
def norm_0149c14be79d_10 : Norm := ⟨"县级以上人民政府", "根据当地经济社会发展水平和地理气候条件等实际情况，统筹考虑以清洁能源利用、余热利用为主的冬季低能耗采暖方式，并在新区建设、大型住宅区等建设项目集中推广", .require⟩
theorem cases_0149c14be79d_10 : Cases norm_0149c14be79d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当执行民用建筑节能强制性标准，在设计和施工合同中明确建筑节能技术要求，向施工单位和监理单位提供经审查合格的施工图设计文件，在施工现场公示采用的节能技术、措施等信息，按照建筑节能工程质量标准组织验收。 -/
def norm_0149c14be79d_12 : Norm := ⟨"建设单位", "执行民用建筑节能强制性标准，在设计和施工合同中明确建筑节能技术要求，向施工单位和监理单位提供经审查合格的施工图设计文件，在施工现场公示采用的节能技术、措施等信息，按照建筑节能工程质量标准组织验收", .require⟩
theorem cases_0149c14be79d_12 : Cases norm_0149c14be79d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　施工图设计文件审查机构应当按照民用建筑节能强制性标准对施工图设计文件进行审查。 -/
def norm_0149c14be79d_14 : Norm := ⟨"施工图设计文件审查机构", "按照民用建筑节能强制性标准对施工图设计文件进行审查", .require⟩
theorem cases_0149c14be79d_14 : Cases norm_0149c14be79d_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　施工单位应当依据标准规范和经审查合格的施工图设计文件进行施工，制定建筑节能工程专项施工方案，并经建设单位项目负责人和监理单位项目总监签字后实施。 -/
def norm_0149c14be79d_15 : Norm := ⟨"施工单位", "依据标准规范和经审查合格的施工图设计文件进行施工，制定建筑节能工程专项施工方案，并经建设单位项目负责人和监理单位项目总监签字后实施", .require⟩
theorem cases_0149c14be79d_15 : Cases norm_0149c14be79d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　监理单位应当依据标准规范和经审查合格的施工图设计文件实施监理。 -/
def norm_0149c14be79d_16 : Norm := ⟨"监理单位", "依据标准规范和经审查合格的施工图设计文件实施监理", .require⟩
theorem cases_0149c14be79d_16 : Cases norm_0149c14be79d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公共机构应当按照规定进行能源审计，对本单位用能系统、设备的运行及使用能源情况进行技术和经济性评价，根据审计结果采取提高能源利用效率的措施。 -/
def norm_0149c14be79d_25 : Norm := ⟨"公共机构", "按照规定进行能源审计，对本单位用能系统、设备的运行及使用能源情况进行技术和经济性评价，根据审计结果采取提高能源利用效率的措施", .require⟩
theorem cases_0149c14be79d_25 : Cases norm_0149c14be79d_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府住房和城乡建设行政主管部门应当会同有关部门，根据本级或者上级人民政府生态文明建设规划，制定绿色建筑和绿色生态城区发展规划或者行动方案，报同级人民政府批准后实施。 -/
def norm_0149c14be79d_30 : Norm := ⟨"县级以上人民政府住房和城乡建设行政主管部门", "会同有关部门，根据本级或者上级人民政府生态文明建设规划，制定绿色建筑和绿色生态城区发展规划或者行动方案，报同级人民政府批准后实施", .require⟩
theorem cases_0149c14be79d_30 : Cases norm_0149c14be79d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　施工图设计文件审查机构应当对绿色建筑项目是否符合绿色建筑标准进行审查。 -/
def norm_0149c14be79d_35 : Norm := ⟨"施工图设计文件审查机构", "对绿色建筑项目是否符合绿色建筑标准进行审查", .require⟩
theorem cases_0149c14be79d_35 : Cases norm_0149c14be79d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　绿色建筑项目的建设单位应当在施工现场公示绿色建筑等级和节能、节水等性能指标。 -/
def norm_0149c14be79d_37 : Norm := ⟨"绿色建筑项目的建设单位", "在施工现场公示绿色建筑等级和节能、节水等性能指标", .require⟩
theorem cases_0149c14be79d_37 : Cases norm_0149c14be79d_37 .aligned .opposed := obligation _ _

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
-/
/- 原文节选　第四条　省人民政府应当将机场建设和发展纳入国民经济和社会发展规划，采取必要措施鼓励、支持机场发展。 -/
def norm_c16980c9bd82_4 : Norm := ⟨"省人民政府", "将机场建设和发展纳入国民经济和社会发展规划，采取必要措施鼓励、支持机场发展", .require⟩
theorem cases_c16980c9bd82_4 : Cases norm_c16980c9bd82_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　省人民政府应当按照国务院民用航空主管部门有关全国民用机场布局规划要求，编制省内机场布局规划。 -/
def norm_c16980c9bd82_6 : Norm := ⟨"省人民政府", "按照国务院民用航空主管部门有关全国民用机场布局规划要求，编制省内机场布局规划", .require⟩
theorem cases_c16980c9bd82_6 : Cases norm_c16980c9bd82_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　机场管理机构及机场地区其他驻场单位应当按照经批准后的机场总体规划和控制性详细规划要求，合理开发和利用土地资源。 -/
def norm_c16980c9bd82_8 : Norm := ⟨"机场管理机构及机场地区其他驻场单位", "按照经批准后的机场总体规划和控制性详细规划要求，合理开发和利用土地资源", .require⟩
theorem cases_c16980c9bd82_8 : Cases norm_c16980c9bd82_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　机场运营主体及其他驻场单位应当按照民用航空管理机构、有关地方人民政府的规定和要求制定机场突发事件应急救援预案，并按照有关规定报批。 -/
def norm_c16980c9bd82_20 : Norm := ⟨"机场运营主体及其他驻场单位", "按照民用航空管理机构、有关地方人民政府的规定和要求制定机场突发事件应急救援预案，并按照有关规定报批", .require⟩
theorem cases_c16980c9bd82_20 : Cases norm_c16980c9bd82_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　机场管理机构应当制定机场地区经营活动管理制度，规范管理流程，提升服务质量。 -/
def norm_c16980c9bd82_24 : Norm := ⟨"机场管理机构", "制定机场地区经营活动管理制度，规范管理流程，提升服务质量", .require⟩
theorem cases_c16980c9bd82_24 : Cases norm_c16980c9bd82_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　机场管理机构应当组织提供对外经营服务的单位建立服务质量共同管理机制，协调解决服务质量问题。 -/
def norm_c16980c9bd82_25 : Norm := ⟨"机场管理机构", "组织提供对外经营服务的单位建立服务质量共同管理机制，协调解决服务质量问题", .require⟩
theorem cases_c16980c9bd82_25 : Cases norm_c16980c9bd82_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　机场管理机构应当编制不正常航班服务保障工作规范，并征求机场运营主体、航空运输企业及其他驻场单位意见。 -/
def norm_c16980c9bd82_26 : Norm := ⟨"机场管理机构", "编制不正常航班服务保障工作规范，并征求机场运营主体、航空运输企业及其他驻场单位意见", .require⟩
theorem cases_c16980c9bd82_26 : Cases norm_c16980c9bd82_26 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　机场所在地县级以上人民政府应当会同民用航空管理机构划定机场净空保护区域，向社会公布。 -/
def norm_c16980c9bd82_42 : Norm := ⟨"机场所在地县级以上人民政府", "会同民用航空管理机构划定机场净空保护区域，向社会公布", .require⟩
theorem cases_c16980c9bd82_42 : Cases norm_c16980c9bd82_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　机场所在地县级以上人民政府应当会同民用航空管理机构及机场所在地地方无线电管理机构划定机场电磁环境保护区域，书面征求机场管理机构意见，并向社会公布。 -/
def norm_c16980c9bd82_47 : Norm := ⟨"机场所在地县级以上人民政府", "会同民用航空管理机构及机场所在地地方无线电管理机构划定机场电磁环境保护区域，书面征求机场管理机构意见，并向社会公布", .require⟩
theorem cases_c16980c9bd82_47 : Cases norm_c16980c9bd82_47 .aligned .opposed := obligation _ _

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
-/
/- 原文节选　第五条　县级以上人民政府应当将促进民营经济发展工作纳入国民经济和社会发展规划，安排促进民营经济发展资金，建立健全促进民营经济发展工作协调机制，制定完善政策措施，健全服务保障体系，协调解决民营经济发展中的重大问题。 -/
def norm_8717252db81a_5 : Norm := ⟨"县级以上人民政府", "将促进民营经济发展工作纳入国民经济和社会发展规划，安排促进民营经济发展资金，建立健全促进民营经济发展工作协调机制，制定完善政策措施，健全服务保障体系，协调解决民营经济发展中的重大问题", .require⟩
theorem cases_8717252db81a_5 : Cases norm_8717252db81a_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　民营经济组织及其经营者应当拥护中国共产党的领导，坚持中国特色社会主义制度，积极投身社会主义现代化强国建设。 -/
def norm_8717252db81a_6 : Norm := ⟨"民营经济组织及其经营者", "拥护中国共产党的领导，坚持中国特色社会主义制度，积极投身社会主义现代化强国建设", .require⟩
theorem cases_8717252db81a_6 : Cases norm_8717252db81a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府及有关部门应当结合本行政区域发展规划和产业政策，制定完善促进民营经济投资政策措施，发布鼓励民营经济投资重大项目信息，引导民营经济投资重点领域。 -/
def norm_8717252db81a_18 : Norm := ⟨"县级以上人民政府及有关部门", "结合本行政区域发展规划和产业政策，制定完善促进民营经济投资政策措施，发布鼓励民营经济投资重大项目信息，引导民营经济投资重点领域", .require⟩
theorem cases_8717252db81a_18 : Cases norm_8717252db81a_18 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　登记机关应当为民营经济组织提供依法合规、规范统一、公开透明、便捷高效的设立、变更、注销等登记服务，降低市场进入和退出成本。 -/
def norm_8717252db81a_42 : Norm := ⟨"登记机关", "为民营经济组织提供依法合规、规范统一、公开透明、便捷高效的设立、变更、注销等登记服务，降低市场进入和退出成本", .require⟩
theorem cases_8717252db81a_42 : Cases norm_8717252db81a_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府及有关部门应当落实行政裁量权基准制度，规范行使行政裁量权，完善执法程序，推动严格规范公正文明执法。 -/
def norm_8717252db81a_46 : Norm := ⟨"各级人民政府及有关部门", "落实行政裁量权基准制度，规范行使行政裁量权，完善执法程序，推动严格规范公正文明执法", .require⟩
theorem cases_8717252db81a_46 : Cases norm_8717252db81a_46 .aligned .opposed := obligation _ _

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
-/
/- 原文节选　第四条　县级以上人民政府应当加强本行政区域内气候资源开发利用和保护等工作的领导，建立健全协调机制，将气候资源开发利用与保护纳入本级国民经济和社会发展规划。 -/
def norm_d084b077a4f8_4 : Norm := ⟨"县级以上人民政府", "加强本行政区域内气候资源开发利用和保护等工作的领导，建立健全协调机制，将气候资源开发利用与保护纳入本级国民经济和社会发展规划", .require⟩
theorem cases_d084b077a4f8_4 : Cases norm_d084b077a4f8_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县以上气象主管机构和有关部门应当按照各自职责，共同做好气候资源开发利用和保护等有关工作。 -/
def norm_d084b077a4f8_5 : Norm := ⟨"县以上气象主管机构和有关部门", "按照各自职责，共同做好气候资源开发利用和保护等有关工作", .require⟩
theorem cases_d084b077a4f8_5 : Cases norm_d084b077a4f8_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当根据本行政区域内气候资源开发利用和保护的需要，加强气候资源监测基础设施建设，组织气象等相关部门开展气候资源调查、评估和区划报告编制。 -/
def norm_d084b077a4f8_6 : Norm := ⟨"县级以上人民政府", "根据本行政区域内气候资源开发利用和保护的需要，加强气候资源监测基础设施建设，组织气象等相关部门开展气候资源调查、评估和区划报告编制", .require⟩
theorem cases_d084b077a4f8_6 : Cases norm_d084b077a4f8_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县以上气象主管机构应当对气候资源监测资料进行汇总分析，建立气候资源数据库，科学分析本行政区域内气候资源开发利用潜力和可用性，提出科学利用和保护的建议。 -/
def norm_d084b077a4f8_8 : Norm := ⟨"县以上气象主管机构", "对气候资源监测资料进行汇总分析，建立气候资源数据库，科学分析本行政区域内气候资源开发利用潜力和可用性，提出科学利用和保护的建议", .require⟩
theorem cases_d084b077a4f8_8 : Cases norm_d084b077a4f8_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县以上气象主管机构应当组织开展对本行政区域内的气候变化影响和气候资源评价工作，编制气候变化影响和气候资源评估报告。 -/
def norm_d084b077a4f8_9 : Norm := ⟨"县以上气象主管机构", "组织开展对本行政区域内的气候变化影响和气候资源评价工作，编制气候变化影响和气候资源评估报告", .require⟩
theorem cases_d084b077a4f8_9 : Cases norm_d084b077a4f8_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县以上气象主管机构应当定期发布本行政区域气候变化影响及气候资源公报。 -/
def norm_d084b077a4f8_10 : Norm := ⟨"县以上气象主管机构", "定期发布本行政区域气候变化影响及气候资源公报", .require⟩
theorem cases_d084b077a4f8_10 : Cases norm_d084b077a4f8_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当结合当地国民经济和社会发展规划，编制本行政区域内气候资源开发利用与保护规划，并组织实施。 -/
def norm_d084b077a4f8_12 : Norm := ⟨"县级以上人民政府", "结合当地国民经济和社会发展规划，编制本行政区域内气候资源开发利用与保护规划，并组织实施", .require⟩
theorem cases_d084b077a4f8_12 : Cases norm_d084b077a4f8_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当依照气候资源开发利用和保护规划，有计划地组织风能、太阳能资源的开发利用工作，鼓励和支持推广应用小型风电和太阳能技术，有关技术标准和规范按照国家规定执行。 -/
def norm_d084b077a4f8_14 : Norm := ⟨"县级以上人民政府", "依照气候资源开发利用和保护规划，有计划地组织风能、太阳能资源的开发利用工作，鼓励和支持推广应用小型风电和太阳能技术，有关技术标准和规范按照国家规定执行", .require⟩
theorem cases_d084b077a4f8_14 : Cases norm_d084b077a4f8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当组织气象等有关部门，根据经济社会发展和人民生活需要适时开展人工增雨等作业，合理开发利用空中云水资源。 -/
def norm_d084b077a4f8_16 : Norm := ⟨"县级以上人民政府", "组织气象等有关部门，根据经济社会发展和人民生活需要适时开展人工增雨等作业，合理开发利用空中云水资源", .require⟩
theorem cases_d084b077a4f8_16 : Cases norm_d084b077a4f8_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当根据气候资源开发利用和保护规划，在生态气候资源环境脆弱区域和立体气候资源敏感区域，划定气候资源保护范围。 -/
def norm_d084b077a4f8_17 : Norm := ⟨"县级以上人民政府", "根据气候资源开发利用和保护规划，在生态气候资源环境脆弱区域和立体气候资源敏感区域，划定气候资源保护范围", .require⟩
theorem cases_d084b077a4f8_17 : Cases norm_d084b077a4f8_17 .aligned .opposed := obligation _ _

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
-/
/- 原文节选　第六条　县级以上气象主管机构应当加强气候资源开发利用、农业综合开发、生态环境保护、防汛抗旱、森林防火、农作物气象产量预测、科技扶贫、节水节能、旅游等气象服务，开展气象科学知识普及和气象灾害防御技术、农业气象实用技术的推广应用，完成国家和省规定的其他项目。 -/
def norm_f284913e1242_6 : Norm := ⟨"县级以上气象主管机构", "加强气候资源开发利用、农业综合开发、生态环境保护、防汛抗旱、森林防火、农作物气象产量预测、科技扶贫、节水节能、旅游等气象服务，开展气象科学知识普及和气象灾害防御技术、农业气象实用技术的推广应用，完成国家和省规定的其他项目", .require⟩
theorem cases_f284913e1242_6 : Cases norm_f284913e1242_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当组织制定气象探测环境和设施保护专项规划，并纳入城乡规划后组织实施。 -/
def norm_f284913e1242_8 : Norm := ⟨"县级以上人民政府", "组织制定气象探测环境和设施保护专项规划，并纳入城乡规划后组织实施", .require⟩
theorem cases_f284913e1242_8 : Cases norm_f284913e1242_8 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上气象主管机构应当加强对气象灾害的监测、预测、预警，加强与有关方面的沟通衔接，通报有关气象信息，做好人工影响天气工作。 -/
def norm_f284913e1242_18 : Norm := ⟨"县级以上气象主管机构", "加强对气象灾害的监测、预测、预警，加强与有关方面的沟通衔接，通报有关气象信息，做好人工影响天气工作", .require⟩
theorem cases_f284913e1242_18 : Cases norm_f284913e1242_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府应当加强气候资源开发利用和保护，制定气候资源开发利用和保护规划，并组织实施。 -/
def norm_f284913e1242_20 : Norm := ⟨"县级以上人民政府", "加强气候资源开发利用和保护，制定气候资源开发利用和保护规划，并组织实施", .require⟩
theorem cases_f284913e1242_20 : Cases norm_f284913e1242_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当组织气象等相关部门开展气候资源综合调查、区划编制工作，气候资源区划每10年修编一次。 -/
def norm_f284913e1242_21 : Norm := ⟨"县级以上人民政府", "组织气象等相关部门开展气候资源综合调查、区划编制工作，气候资源区划每10年修编一次", .require⟩
theorem cases_f284913e1242_21 : Cases norm_f284913e1242_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　省气象主管机构应当加强应对气候变化研究，组织建立太阳能、风能监测网，为太阳能电站和风电场的建设、运行提供监测、评估、预报等技术支持。 -/
def norm_f284913e1242_23 : Norm := ⟨"省气象主管机构", "加强应对气候变化研究，组织建立太阳能、风能监测网，为太阳能电站和风电场的建设、运行提供监测、评估、预报等技术支持", .require⟩
theorem cases_f284913e1242_23 : Cases norm_f284913e1242_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当加强气候资源利用评估体系建设。 -/
def norm_f284913e1242_24 : Norm := ⟨"县级以上人民政府", "加强气候资源利用评估体系建设", .require⟩
theorem cases_f284913e1242_24 : Cases norm_f284913e1242_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　省气象主管机构应当会同有关行政主管部门加强气象标准化建设与监督工作，建立健全地方气象标准化体系。 -/
def norm_f284913e1242_26 : Norm := ⟨"省气象主管机构", "会同有关行政主管部门加强气象标准化建设与监督工作，建立健全地方气象标准化体系", .require⟩
theorem cases_f284913e1242_26 : Cases norm_f284913e1242_26 .aligned .opposed := obligation _ _

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
-/
/- 原文节选　第四条　县级以上人民政府应当将气象灾害防御工作纳入本级国民经济和社会发展规划，建立健全气象灾害防御指挥协调机制，所需经费纳入同级财政预算。 -/
def norm_4b4f544c5e69_4 : Norm := ⟨"县级以上人民政府", "将气象灾害防御工作纳入本级国民经济和社会发展规划，建立健全气象灾害防御指挥协调机制，所需经费纳入同级财政预算", .require⟩
theorem cases_4b4f544c5e69_4 : Cases norm_4b4f544c5e69_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当组织开展气象灾害普查，编制气象灾害防御规划、方案和应急预案，并组织实施。 -/
def norm_4b4f544c5e69_7 : Norm := ⟨"县级以上人民政府", "组织开展气象灾害普查，编制气象灾害防御规划、方案和应急预案，并组织实施", .require⟩
theorem cases_4b4f544c5e69_7 : Cases norm_4b4f544c5e69_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当加强气象灾害防御基础设施建设，在气象灾害易发区域、重点防御区域建立气象灾害自动监测点，设立警示标志。 -/
def norm_4b4f544c5e69_8 : Norm := ⟨"县级以上人民政府", "加强气象灾害防御基础设施建设，在气象灾害易发区域、重点防御区域建立气象灾害自动监测点，设立警示标志", .require⟩
theorem cases_4b4f544c5e69_8 : Cases norm_4b4f544c5e69_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上气象主管机构应当建立、完善气象雷达、卫星遥感、气象卫星综合处理应用及气象信息传输网络等气象灾害监测、预报、预警业务系统。 -/
def norm_4b4f544c5e69_9 : Norm := ⟨"县级以上气象主管机构", "建立、完善气象雷达、卫星遥感、气象卫星综合处理应用及气象信息传输网络等气象灾害监测、预报、预警业务系统", .require⟩
theorem cases_4b4f544c5e69_9 : Cases norm_4b4f544c5e69_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何组织和个人不得侵占、损毁或者擅自移动气象灾害防御设施。 -/
def norm_4b4f544c5e69_10 : Norm := ⟨"任何组织和个人", "侵占、损毁或者擅自移动气象灾害防御设施", .forbid⟩
theorem cases_4b4f544c5e69_10 : Cases norm_4b4f544c5e69_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十一条　县级以上人民政府应当组织有关部门建立气象灾害监测信息共享平台。 -/
def norm_4b4f544c5e69_11 : Norm := ⟨"县级以上人民政府", "组织有关部门建立气象灾害监测信息共享平台", .require⟩
theorem cases_4b4f544c5e69_11 : Cases norm_4b4f544c5e69_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省气象主管机构应当组织开展对气象灾害的联合监测，根据气象灾害防御的需要建立跨地区、跨部门的联合监测网络。 -/
def norm_4b4f544c5e69_12 : Norm := ⟨"省气象主管机构", "组织开展对气象灾害的联合监测，根据气象灾害防御的需要建立跨地区、跨部门的联合监测网络", .require⟩
theorem cases_4b4f544c5e69_12 : Cases norm_4b4f544c5e69_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上气象主管机构应当根据气象灾害防御的要求，组织对城市规划、国家重点建设工程、重大区域性经济开发项目以及大型气候资源开发利用项目进行气候可行性论证。 -/
def norm_4b4f544c5e69_21 : Norm := ⟨"县级以上气象主管机构", "根据气象灾害防御的要求，组织对城市规划、国家重点建设工程、重大区域性经济开发项目以及大型气候资源开发利用项目进行气候可行性论证", .require⟩
theorem cases_4b4f544c5e69_21 : Cases norm_4b4f544c5e69_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当加强人工影响天气的管理和规范化建设，建立相对稳定的人工影响天气作业队伍。 -/
def norm_4b4f544c5e69_23 : Norm := ⟨"县级以上人民政府", "加强人工影响天气的管理和规范化建设，建立相对稳定的人工影响天气作业队伍", .require⟩
theorem cases_4b4f544c5e69_23 : Cases norm_4b4f544c5e69_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上气象主管机构应当加强人工影响天气的科学技术研究，根据防灾、减灾、救灾的需要，在适宜的气象条件下组织实施人工影响天气作业。 -/
def norm_4b4f544c5e69_25 : Norm := ⟨"县级以上气象主管机构", "加强人工影响天气的科学技术研究，根据防灾、减灾、救灾的需要，在适宜的气象条件下组织实施人工影响天气作业", .require⟩
theorem cases_4b4f544c5e69_25 : Cases norm_4b4f544c5e69_25 .aligned .opposed := obligation _ _

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
-/
/- 原文节选　第三条　县级以上人民政府应当加强对水利工程管理和保护工作的领导，加大对水利工程管理和保护的投入，保障水利工程安全运行。 -/
def norm_7a1225cc6167_3 : Norm := ⟨"县级以上人民政府", "加强对水利工程管理和保护工作的领导，加大对水利工程管理和保护的投入，保障水利工程安全运行", .require⟩
theorem cases_7a1225cc6167_3 : Cases norm_7a1225cc6167_3 .aligned .opposed := obligation _ _

/- 原文节选　第十条　水利工程管理机构应当配备必要的安全设施、设备，开展安全检查。 -/
def norm_7a1225cc6167_10 : Norm := ⟨"水利工程管理机构", "配备必要的安全设施、设备，开展安全检查", .require⟩
theorem cases_7a1225cc6167_10 : Cases norm_7a1225cc6167_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　用水单位和个人应当节约用水、计划用水。 -/
def norm_7a1225cc6167_24 : Norm := ⟨"用水单位和个人", "节约用水、计划用水", .require⟩
theorem cases_7a1225cc6167_24 : Cases norm_7a1225cc6167_24 .aligned .opposed := obligation _ _

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
-/
/- 原文节选　第三条　县级以上人民政府应当将水土保持工作纳入国民经济和社会发展规划，制定年度目标任务，经费纳入财政预算，实行目标责任和考核奖惩制度。 -/
def norm_3fbbf88a4ed3_3 : Norm := ⟨"县级以上人民政府", "将水土保持工作纳入国民经济和社会发展规划，制定年度目标任务，经费纳入财政预算，实行目标责任和考核奖惩制度", .require⟩
theorem cases_3fbbf88a4ed3_3 : Cases norm_3fbbf88a4ed3_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府及其有关部门应当采取多种形式，加强水土保持宣传教育，将水土保持纳入公益性宣传范围和国民素质教育体系、中小学法制教育内容，普及水土保持科学知识，增强公众的水土保持意识。 -/
def norm_3fbbf88a4ed3_5 : Norm := ⟨"县级以上人民政府及其有关部门", "采取多种形式，加强水土保持宣传教育，将水土保持纳入公益性宣传范围和国民素质教育体系、中小学法制教育内容，普及水土保持科学知识，增强公众的水土保持意识", .require⟩
theorem cases_3fbbf88a4ed3_5 : Cases norm_3fbbf88a4ed3_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当制定政策、安排专项资金、提供科研实验场地和人才培养基地，鼓励和支持水土保持科研及推广工作，培养水土保持人才。 -/
def norm_3fbbf88a4ed3_6 : Norm := ⟨"县级以上人民政府", "制定政策、安排专项资金、提供科研实验场地和人才培养基地，鼓励和支持水土保持科研及推广工作，培养水土保持人才", .require⟩
theorem cases_3fbbf88a4ed3_6 : Cases norm_3fbbf88a4ed3_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当根据水土流失调查结果及区域社会经济发展规划，划定并公告水土流失重点预防区和重点治理区。 -/
def norm_3fbbf88a4ed3_7 : Norm := ⟨"县级以上人民政府", "根据水土流失调查结果及区域社会经济发展规划，划定并公告水土流失重点预防区和重点治理区", .require⟩
theorem cases_3fbbf88a4ed3_7 : Cases norm_3fbbf88a4ed3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当按照水土保持规划，采取封育保护、生态修复等措施，组织植树种草，扩大林草植被覆盖面积，涵养水源，控制石漠化，预防和减轻水土流失。 -/
def norm_3fbbf88a4ed3_10 : Norm := ⟨"各级人民政府", "按照水土保持规划，采取封育保护、生态修复等措施，组织植树种草，扩大林草植被覆盖面积，涵养水源，控制石漠化，预防和减轻水土流失", .require⟩
theorem cases_3fbbf88a4ed3_10 : Cases norm_3fbbf88a4ed3_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府水行政主管部门应当加强取土、挖砂、采石等活动的水土保持监督管理工作，预防和减轻水土流失。 -/
def norm_3fbbf88a4ed3_12 : Norm := ⟨"县级以上人民政府水行政主管部门", "加强取土、挖砂、采石等活动的水土保持监督管理工作，预防和减轻水土流失", .require⟩
theorem cases_3fbbf88a4ed3_12 : Cases norm_3fbbf88a4ed3_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　水土流失重点预防区和重点治理区人民政府应当加强水土保持重点工程建设，加大生态修复力度。 -/
def norm_3fbbf88a4ed3_24 : Norm := ⟨"水土流失重点预防区和重点治理区人民政府", "加强水土保持重点工程建设，加大生态修复力度", .require⟩
theorem cases_3fbbf88a4ed3_24 : Cases norm_3fbbf88a4ed3_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当组织有关部门按照职责分工做好石漠化综合防治工作。 -/
def norm_3fbbf88a4ed3_25 : Norm := ⟨"县级以上人民政府", "组织有关部门按照职责分工做好石漠化综合防治工作", .require⟩
theorem cases_3fbbf88a4ed3_25 : Cases norm_3fbbf88a4ed3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级人民政府应当加强坡耕地水土流失治理工作，采取措施减少水土流失，保护耕地资源。 -/
def norm_3fbbf88a4ed3_26 : Norm := ⟨"各级人民政府", "加强坡耕地水土流失治理工作，采取措施减少水土流失，保护耕地资源", .require⟩
theorem cases_3fbbf88a4ed3_26 : Cases norm_3fbbf88a4ed3_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当组织单位和个人，加大对饮用水水源保护区生态环境的保护力度，通过居民外迁等途径减少人为活动，采取水土流失综合治理措施，加强清洁小流域建设，依法严格控制化肥和农药的使用，防止和减少水土流失引起的面源污染，有效保护饮用水水源。 -/
def norm_3fbbf88a4ed3_27 : Norm := ⟨"县级以上人民政府及其有关部门", "组织单位和个人，加大对饮用水水源保护区生态环境的保护力度，通过居民外迁等途径减少人为活动，采取水土流失综合治理措施，加强清洁小流域建设，依法严格控制化肥和农药的使用，防止和减少水土流失引起的面源污染，有效保护饮用水水源", .require⟩
theorem cases_3fbbf88a4ed3_27 : Cases norm_3fbbf88a4ed3_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当培育、引进和扶持与水土保持密切相关的产业，制定资金补助、项目扶持、技术培训推广等方面的优惠政策，鼓励、支持单位和个人采取承包、租赁等方式参与水土流失治理，调动全社会参与水土流失治理的积极性，巩固治理成果，并依法保护其合法权益。 -/
def norm_3fbbf88a4ed3_30 : Norm := ⟨"县级以上人民政府", "培育、引进和扶持与水土保持密切相关的产业，制定资金补助、项目扶持、技术培训推广等方面的优惠政策，鼓励、支持单位和个人采取承包、租赁等方式参与水土流失治理，调动全社会参与水土流失治理的积极性，巩固治理成果，并依法保护其合法权益", .require⟩
theorem cases_3fbbf88a4ed3_30 : Cases norm_3fbbf88a4ed3_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强水土保持监测工作，建立健全监测机构，将监测工作经费列入同级财政预算，保障监测工作正常开展。 -/
def norm_3fbbf88a4ed3_33 : Norm := ⟨"县级以上人民政府", "加强水土保持监测工作，建立健全监测机构，将监测工作经费列入同级财政预算，保障监测工作正常开展", .require⟩
theorem cases_3fbbf88a4ed3_33 : Cases norm_3fbbf88a4ed3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当建设废弃土石渣综合利用信息平台，加强对生产建设活动废弃土石渣收集、清运、集中堆放的管理，鼓励开展综合利用。 -/
def norm_3fbbf88a4ed3_34 : Norm := ⟨"县级以上人民政府", "建设废弃土石渣综合利用信息平台，加强对生产建设活动废弃土石渣收集、清运、集中堆放的管理，鼓励开展综合利用", .require⟩
theorem cases_3fbbf88a4ed3_34 : Cases norm_3fbbf88a4ed3_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省人民政府水行政主管部门应当根据水土保持监测情况每五年发布水土保持公告。 -/
def norm_3fbbf88a4ed3_36 : Norm := ⟨"省人民政府水行政主管部门", "根据水土保持监测情况每五年发布水土保持公告", .require⟩
theorem cases_3fbbf88a4ed3_36 : Cases norm_3fbbf88a4ed3_36 .aligned .opposed := obligation _ _

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
-/
/- 原文节选　第六条　县级以上人民政府应当支持水污染防治科学技术的研究开发、成果转化和推广应用，提高水环境保护的科学技术水平，促进水污染防治产业持续良性发展。 -/
def norm_065fd24002b8_6 : Norm := ⟨"县级以上人民政府", "支持水污染防治科学技术的研究开发、成果转化和推广应用，提高水环境保护的科学技术水平，促进水污染防治产业持续良性发展", .require⟩
theorem cases_065fd24002b8_6 : Cases norm_065fd24002b8_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当加大保护和改善水环境、防治水污染的投入，加强水环境保护能力建设，建立政府和社会资本合作等多元化投入保障机制。 -/
def norm_065fd24002b8_7 : Norm := ⟨"县级以上人民政府", "加大保护和改善水环境、防治水污染的投入，加强水环境保护能力建设，建立政府和社会资本合作等多元化投入保障机制", .require⟩
theorem cases_065fd24002b8_7 : Cases norm_065fd24002b8_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　省人民政府应当根据主体功能区规划和生态保护的目标以及地区间经济社会发展水平，建立健全对饮用水水源保护区和江河、湖泊、水库上游地区以及有关重点生态功能区的水环境生态补偿机制，推动地区间建立横向生态补偿机制。 -/
def norm_065fd24002b8_8 : Norm := ⟨"省人民政府", "根据主体功能区规划和生态保护的目标以及地区间经济社会发展水平，建立健全对饮用水水源保护区和江河、湖泊、水库上游地区以及有关重点生态功能区的水环境生态补偿机制，推动地区间建立横向生态补偿机制", .require⟩
theorem cases_065fd24002b8_8 : Cases norm_065fd24002b8_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　生态环境主管部门应当按照国家和省的有关标准及要求组织对饮用水水源的水环境质量进行监测。 -/
def norm_065fd24002b8_29 : Norm := ⟨"生态环境主管部门", "按照国家和省的有关标准及要求组织对饮用水水源的水环境质量进行监测", .require⟩
theorem cases_065fd24002b8_29 : Cases norm_065fd24002b8_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府及其有关部门应当根据保护饮用水水源的实际需要，在穿越饮用水水源保护区和与饮用水水源保护区相邻的公路和航道上，采取必要的防护措施，防止运输危险化学物品的车辆和船舶发生事故污染饮用水水体。 -/
def norm_065fd24002b8_31 : Norm := ⟨"县级以上人民政府及其有关部门", "根据保护饮用水水源的实际需要，在穿越饮用水水源保护区和与饮用水水源保护区相邻的公路和航道上，采取必要的防护措施，防止运输危险化学物品的车辆和船舶发生事故污染饮用水水体", .require⟩
theorem cases_065fd24002b8_31 : Cases norm_065fd24002b8_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　县级以上人民政府有关部门应当采取控源截污、内源治理、生态修复等措施，整治城市黑臭水体，并定期公布治理情况。 -/
def norm_065fd24002b8_43 : Norm := ⟨"县级以上人民政府有关部门", "采取控源截污、内源治理、生态修复等措施，整治城市黑臭水体，并定期公布治理情况", .require⟩
theorem cases_065fd24002b8_43 : Cases norm_065fd24002b8_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当采取措施保证城镇污水集中处理设施及配套管网的有效运行。 -/
def norm_065fd24002b8_44 : Norm := ⟨"县级以上人民政府", "采取措施保证城镇污水集中处理设施及配套管网的有效运行", .require⟩
theorem cases_065fd24002b8_44 : Cases norm_065fd24002b8_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　各级人民政府应当根据水环境资源承载能力和水污染防治的要求，优化农村产业结构和产业发展布局，推动生态农业发展。 -/
def norm_065fd24002b8_49 : Norm := ⟨"各级人民政府", "根据水环境资源承载能力和水污染防治的要求，优化农村产业结构和产业发展布局，推动生态农业发展", .require⟩
theorem cases_065fd24002b8_49 : Cases norm_065fd24002b8_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　县级以上人民政府农业主管部门应当按照集中控制原则推动畜禽养殖废弃物集中处理和资源化利用。 -/
def norm_065fd24002b8_50 : Norm := ⟨"县级以上人民政府农业主管部门", "按照集中控制原则推动畜禽养殖废弃物集中处理和资源化利用", .require⟩
theorem cases_065fd24002b8_50 : Cases norm_065fd24002b8_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级人民政府应当依法划定畜禽养殖的禁养区，并向社会公布。 -/
def norm_065fd24002b8_51 : Norm := ⟨"县级人民政府", "依法划定畜禽养殖的禁养区，并向社会公布", .require⟩
theorem cases_065fd24002b8_51 : Cases norm_065fd24002b8_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　县级以上人民政府应当对畜禽养殖废弃物的综合利用、污染物处理设施建设等给予扶持，鼓励、引导建设集中式畜禽养殖废弃物综合利用和无害化处理设施。 -/
def norm_065fd24002b8_52 : Norm := ⟨"县级以上人民政府", "对畜禽养殖废弃物的综合利用、污染物处理设施建设等给予扶持，鼓励、引导建设集中式畜禽养殖废弃物综合利用和无害化处理设施", .require⟩
theorem cases_065fd24002b8_52 : Cases norm_065fd24002b8_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　各级人民政府应当完善农村生活垃圾和污水处理设施建设，对未纳入城镇排污管网村庄的生活垃圾和污水进行治理，优先采用生态、低能耗、资源化的污水处理技术。 -/
def norm_065fd24002b8_55 : Norm := ⟨"各级人民政府", "完善农村生活垃圾和污水处理设施建设，对未纳入城镇排污管网村庄的生活垃圾和污水进行治理，优先采用生态、低能耗、资源化的污水处理技术", .require⟩
theorem cases_065fd24002b8_55 : Cases norm_065fd24002b8_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　县级以上人民政府应当组织交通运输、生态环境、住房城乡建设、质量监督、农业等部门建立船舶水上污染防治执法联动机制，对船舶污染物实行从船上到岸上的全程监管。 -/
def norm_065fd24002b8_56 : Norm := ⟨"县级以上人民政府", "组织交通运输、生态环境、住房城乡建设、质量监督、农业等部门建立船舶水上污染防治执法联动机制，对船舶污染物实行从船上到岸上的全程监管", .require⟩
theorem cases_065fd24002b8_56 : Cases norm_065fd24002b8_56 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　省人民政府应当根据本省水功能区划以及相关技术规范，在重点生态功能区、生态环境敏感区和脆弱区所在流域依法划定生态保护红线，并向社会公布。 -/
def norm_065fd24002b8_59 : Norm := ⟨"省人民政府", "根据本省水功能区划以及相关技术规范，在重点生态功能区、生态环境敏感区和脆弱区所在流域依法划定生态保护红线，并向社会公布", .require⟩
theorem cases_065fd24002b8_59 : Cases norm_065fd24002b8_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　县级以上人民政府生态环境主管部门应当在江河、湖泊、水库、渠道的市（州）、县（市、区）交界处设置地表水环境质量监测断面，确定监测断面水体适用的水环境质量标准，按照国家和省的有关规定进行监测并发布监测信息。 -/
def norm_065fd24002b8_62 : Norm := ⟨"县级以上人民政府生态环境主管部门", "在江河、湖泊、水库、渠道的市（州）、县（市、区）交界处设置地表水环境质量监测断面，确定监测断面水体适用的水环境质量标准，按照国家和省的有关规定进行监测并发布监测信息", .require⟩
theorem cases_065fd24002b8_62 : Cases norm_065fd24002b8_62 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　县级以上人民政府有关部门应当按照不降低水环境质量的原则合理规划、开发利用水产资源，推广标准化水产养殖技术，科学确定流域内水产养殖范围、规模、品种、密度和方式，预防和减少水产养殖对水环境的污染。 -/
def norm_065fd24002b8_65 : Norm := ⟨"县级以上人民政府有关部门", "按照不降低水环境质量的原则合理规划、开发利用水产资源，推广标准化水产养殖技术，科学确定流域内水产养殖范围、规模、品种、密度和方式，预防和减少水产养殖对水环境的污染", .require⟩
theorem cases_065fd24002b8_65 : Cases norm_065fd24002b8_65 .aligned .opposed := obligation _ _

/- 原文节选　第七十条　负有水污染防治监督管理职责的部门应当按照各自职责对排污口、水污染防治设施、固体废物贮存和处置设施以及有毒有害物质存放场所进行环境安全监督检查。 -/
def norm_065fd24002b8_70 : Norm := ⟨"负有水污染防治监督管理职责的部门", "按照各自职责对排污口、水污染防治设施、固体废物贮存和处置设施以及有毒有害物质存放场所进行环境安全监督检查", .require⟩
theorem cases_065fd24002b8_70 : Cases norm_065fd24002b8_70 .aligned .opposed := obligation _ _

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
-/
/- 原文节选　第四条　县级以上人民政府应当将水资源保护工作纳入国民经济和社会发展规划，推行水资源保护目标绩效考核，加大对水资源保护的财政投入。 -/
def norm_1f2bc661ef49_4 : Norm := ⟨"县级以上人民政府", "将水资源保护工作纳入国民经济和社会发展规划，推行水资源保护目标绩效考核，加大对水资源保护的财政投入", .require⟩
theorem cases_1f2bc661ef49_4 : Cases norm_1f2bc661ef49_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府水行政主管部门应当按照国家确定的用水总量控制指标和消耗强度控制指标，分解制定市、州行政区域年度用水总量控制指标和消耗强度控制指标。 -/
def norm_1f2bc661ef49_11 : Norm := ⟨"省人民政府水行政主管部门", "按照国家确定的用水总量控制指标和消耗强度控制指标，分解制定市、州行政区域年度用水总量控制指标和消耗强度控制指标", .require⟩
theorem cases_1f2bc661ef49_11 : Cases norm_1f2bc661ef49_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府水行政主管部门应当对纳入取水许可管理的单位实行计划用水管理，建立用水单位重点监控名录。 -/
def norm_1f2bc661ef49_14 : Norm := ⟨"县级以上人民政府水行政主管部门", "对纳入取水许可管理的单位实行计划用水管理，建立用水单位重点监控名录", .require⟩
theorem cases_1f2bc661ef49_14 : Cases norm_1f2bc661ef49_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府生态环境主管部门应当会同水行政等主管部门根据上一级水功能区划拟定本行政区域内的江河、湖泊的水功能区划，报同级人民政府批准，报上一级人民政府生态环境主管部门备案，并向社会公布。 -/
def norm_1f2bc661ef49_15 : Norm := ⟨"县级以上人民政府生态环境主管部门", "会同水行政等主管部门根据上一级水功能区划拟定本行政区域内的江河、湖泊的水功能区划，报同级人民政府批准，报上一级人民政府生态环境主管部门备案，并向社会公布", .require⟩
theorem cases_1f2bc661ef49_15 : Cases norm_1f2bc661ef49_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当采取工程设施建设、污染源预防与治理、水生态保护与修复、监测和信息系统建设、应急防控与管理体系建设等措施，确保水功能区水量、水质及水生态状况达到水功能区管理目标要求。 -/
def norm_1f2bc661ef49_16 : Norm := ⟨"县级以上人民政府", "采取工程设施建设、污染源预防与治理、水生态保护与修复、监测和信息系统建设、应急防控与管理体系建设等措施，确保水功能区水量、水质及水生态状况达到水功能区管理目标要求", .require⟩
theorem cases_1f2bc661ef49_16 : Cases norm_1f2bc661ef49_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府水行政主管部门应当会同生态环境主管部门，制定本行政区域内饮用水水源地及其管理单位名录，并向社会公布。 -/
def norm_1f2bc661ef49_20 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同生态环境主管部门，制定本行政区域内饮用水水源地及其管理单位名录，并向社会公布", .require⟩
theorem cases_1f2bc661ef49_20 : Cases norm_1f2bc661ef49_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　县级以上人民政府应当加强集中式饮用水水源地水量、水质安全保障建设，完善监控体系，健全管理体系。 -/
def norm_1f2bc661ef49_21 : Norm := ⟨"县级以上人民政府", "加强集中式饮用水水源地水量、水质安全保障建设，完善监控体系，健全管理体系", .require⟩
theorem cases_1f2bc661ef49_21 : Cases norm_1f2bc661ef49_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当加强饮用水水源应急管理，制定突发事件应急预案，建设两个以上相对独立的饮用水水源地。 -/
def norm_1f2bc661ef49_22 : Norm := ⟨"县级以上人民政府", "加强饮用水水源应急管理，制定突发事件应急预案，建设两个以上相对独立的饮用水水源地", .require⟩
theorem cases_1f2bc661ef49_22 : Cases norm_1f2bc661ef49_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当加强农村饮水基础设施建设，并将必要的经费列入同级财政预算，支持采取市场化等方式筹集建设资金。 -/
def norm_1f2bc661ef49_23 : Norm := ⟨"县级以上人民政府", "加强农村饮水基础设施建设，并将必要的经费列入同级财政预算，支持采取市场化等方式筹集建设资金", .require⟩
theorem cases_1f2bc661ef49_23 : Cases norm_1f2bc661ef49_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　省人民政府水行政主管部门应当会同自然资源等有关部门根据地下水管理保护要求，在地下水严重超采区，组织划定地下水禁采区和限采区，经省人民政府批准后向社会公布。 -/
def norm_1f2bc661ef49_24 : Norm := ⟨"省人民政府水行政主管部门", "会同自然资源等有关部门根据地下水管理保护要求，在地下水严重超采区，组织划定地下水禁采区和限采区，经省人民政府批准后向社会公布", .require⟩
theorem cases_1f2bc661ef49_24 : Cases norm_1f2bc661ef49_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当编制本行政区域地下水超采综合治理方案，采取措施压减地下水开采量，实现采补平衡。 -/
def norm_1f2bc661ef49_25 : Norm := ⟨"县级以上人民政府", "编制本行政区域地下水超采综合治理方案，采取措施压减地下水开采量，实现采补平衡", .require⟩
theorem cases_1f2bc661ef49_25 : Cases norm_1f2bc661ef49_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当加强饮用水水源地、重要生态保护区、水源涵养区、江河源头区的保护，开展生态脆弱地区水生态修复工程建设，建立生态保护与修复维护管理机制，维护生态环境安全。 -/
def norm_1f2bc661ef49_29 : Norm := ⟨"县级以上人民政府", "加强饮用水水源地、重要生态保护区、水源涵养区、江河源头区的保护，开展生态脆弱地区水生态修复工程建设，建立生态保护与修复维护管理机制，维护生态环境安全", .require⟩
theorem cases_1f2bc661ef49_29 : Cases norm_1f2bc661ef49_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府水行政主管部门应当会同生态环境等主管部门，制定河湖生态流量管控指标，确定河流的合理流量和湖泊、水库的合理水位。 -/
def norm_1f2bc661ef49_30 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同生态环境等主管部门，制定河湖生态流量管控指标，确定河流的合理流量和湖泊、水库的合理水位", .require⟩
theorem cases_1f2bc661ef49_30 : Cases norm_1f2bc661ef49_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当组织有关部门开展水生态环境调查，制定修复方案，采取措施，对水生态系统进行综合治理，保护和修复水生态环境。 -/
def norm_1f2bc661ef49_31 : Norm := ⟨"县级以上人民政府", "组织有关部门开展水生态环境调查，制定修复方案，采取措施，对水生态系统进行综合治理，保护和修复水生态环境", .require⟩
theorem cases_1f2bc661ef49_31 : Cases norm_1f2bc661ef49_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府应当根据水功能区划和生态保护目标以及经济社会发展水平，建立饮用水水源地和河流、湖泊、水库上下游地区的水生态环境保护补偿机制。 -/
def norm_1f2bc661ef49_32 : Norm := ⟨"省人民政府", "根据水功能区划和生态保护目标以及经济社会发展水平，建立饮用水水源地和河流、湖泊、水库上下游地区的水生态环境保护补偿机制", .require⟩
theorem cases_1f2bc661ef49_32 : Cases norm_1f2bc661ef49_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府水行政主管部门应当会同自然资源、生态环境等主管部门组织开展地下水动态监测，并对地下水超采地区、漏斗区、集中式地下水水源地、地下水污染地区实施重点监测。 -/
def norm_1f2bc661ef49_34 : Norm := ⟨"县级以上人民政府水行政主管部门", "会同自然资源、生态环境等主管部门组织开展地下水动态监测，并对地下水超采地区、漏斗区、集中式地下水水源地、地下水污染地区实施重点监测", .require⟩
theorem cases_1f2bc661ef49_34 : Cases norm_1f2bc661ef49_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上人民政府水行政主管部门应当向社会公布水资源监测站点设置情况，定期公布水资源的监测信息。 -/
def norm_1f2bc661ef49_36 : Norm := ⟨"县级以上人民政府水行政主管部门", "向社会公布水资源监测站点设置情况，定期公布水资源的监测信息", .require⟩
theorem cases_1f2bc661ef49_36 : Cases norm_1f2bc661ef49_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　县级以上人民政府应当定期向同级人大常委会报告水资源保护情况。 -/
def norm_1f2bc661ef49_37 : Norm := ⟨"县级以上人民政府", "定期向同级人大常委会报告水资源保护情况", .require⟩
theorem cases_1f2bc661ef49_37 : Cases norm_1f2bc661ef49_37 .aligned .opposed := obligation _ _

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
-/
/- 原文节选　第四条　县级以上人民政府应当加强对水路交通工作的领导，将水路交通事业纳入国民经济和社会发展规划，统筹解决水路交通中的重大问题。 -/
def norm_0b4121f8d584_4 : Norm := ⟨"县级以上人民政府", "加强对水路交通工作的领导，将水路交通事业纳入国民经济和社会发展规划，统筹解决水路交通中的重大问题", .require⟩
theorem cases_0b4121f8d584_4 : Cases norm_0b4121f8d584_4 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当加大投入，加强水路交通基础设施建设和维护管理，保障水路交通安全畅通。 -/
def norm_0b4121f8d584_9 : Norm := ⟨"县级以上人民政府", "加大投入，加强水路交通基础设施建设和维护管理，保障水路交通安全畅通", .require⟩
theorem cases_0b4121f8d584_9 : Cases norm_0b4121f8d584_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府应当坚持统筹规划、节约高效、合理利用的原则，保护和有序开发港口岸线资源。 -/
def norm_0b4121f8d584_10 : Norm := ⟨"县级以上人民政府", "坚持统筹规划、节约高效、合理利用的原则，保护和有序开发港口岸线资源", .require⟩
theorem cases_0b4121f8d584_10 : Cases norm_0b4121f8d584_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府交通运输主管部门应当与毗邻地区同级交通运输主管部门加强交流与合作，统筹考虑连通航道上的航道工程建设时序。 -/
def norm_0b4121f8d584_12 : Norm := ⟨"县级以上人民政府交通运输主管部门", "与毗邻地区同级交通运输主管部门加强交流与合作，统筹考虑连通航道上的航道工程建设时序", .require⟩
theorem cases_0b4121f8d584_12 : Cases norm_0b4121f8d584_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府及其交通运输等有关部门应当加快推进水路交通信息基础设施建设，提高水路交通运行监测、调度指挥和安全管理信息化水平。 -/
def norm_0b4121f8d584_14 : Norm := ⟨"县级以上人民政府及其交通运输等有关部门", "加快推进水路交通信息基础设施建设，提高水路交通运行监测、调度指挥和安全管理信息化水平", .require⟩
theorem cases_0b4121f8d584_14 : Cases norm_0b4121f8d584_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府及其有关部门应当因地制宜发展临港经济，鼓励、支持关联产业项目临港布局，促进水路运输与相关产业融合发展。 -/
def norm_0b4121f8d584_27 : Norm := ⟨"县级以上人民政府及其有关部门", "因地制宜发展临港经济，鼓励、支持关联产业项目临港布局，促进水路运输与相关产业融合发展", .require⟩
theorem cases_0b4121f8d584_27 : Cases norm_0b4121f8d584_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当加强本行政区域内水上安全管理工作，建立健全水上安全管理责任制，督促交通运输、应急管理、公安、水行政、文化和旅游、农业农村、体育等主管部门在各自的职责范围内履行相关水上安全监督管理职责，及时协调解决水上安全管理中的重大问题。 -/
def norm_0b4121f8d584_33 : Norm := ⟨"县级以上人民政府", "加强本行政区域内水上安全管理工作，建立健全水上安全管理责任制，督促交通运输、应急管理、公安、水行政、文化和旅游、农业农村、体育等主管部门在各自的职责范围内履行相关水上安全监督管理职责，及时协调解决水上安全管理中的重大问题", .require⟩
theorem cases_0b4121f8d584_33 : Cases norm_0b4121f8d584_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当建立健全水上交通安全应急救助体系，制定水上交通事故应急预案，保障应急救助经费。 -/
def norm_0b4121f8d584_34 : Norm := ⟨"县级以上人民政府", "建立健全水上交通安全应急救助体系，制定水上交通事故应急预案，保障应急救助经费", .require⟩
theorem cases_0b4121f8d584_34 : Cases norm_0b4121f8d584_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当在大中型库区、重要渡口建设气象灾害监测、气象预警预报信息接收设施。 -/
def norm_0b4121f8d584_35 : Norm := ⟨"县级以上人民政府", "在大中型库区、重要渡口建设气象灾害监测、气象预警预报信息接收设施", .require⟩
theorem cases_0b4121f8d584_35 : Cases norm_0b4121f8d584_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　渡口所在地的县级人民政府应当建立健全渡口安全管理责任制，指定有关部门负责对渡口和渡运安全实施监督检查。 -/
def norm_0b4121f8d584_37 : Norm := ⟨"渡口所在地的县级人民政府", "建立健全渡口安全管理责任制，指定有关部门负责对渡口和渡运安全实施监督检查", .require⟩
theorem cases_0b4121f8d584_37 : Cases norm_0b4121f8d584_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县级以上人民政府交通运输主管部门应当与毗邻地区同级交通运输主管部门共同推进跨区域水上交通安全监管信息互联互通、信息共享等。 -/
def norm_0b4121f8d584_48 : Norm := ⟨"县级以上人民政府交通运输主管部门", "与毗邻地区同级交通运输主管部门共同推进跨区域水上交通安全监管信息互联互通、信息共享等", .require⟩
theorem cases_0b4121f8d584_48 : Cases norm_0b4121f8d584_48 .aligned .opposed := obligation _ _

end LocalLaw.Duty
