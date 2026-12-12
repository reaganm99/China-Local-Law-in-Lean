import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《哈尔滨市全民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9d40bc83597
-/
/- 原文节选　第六条　市人民政府应当按照国家对城市公共体育设施用地定额指标的规定，把公共体育设施建设纳入城市总体规划和土地利用总体规划。 -/
def norm_9caed8fef630_6 : Norm := ⟨"市人民政府", "按照国家对城市公共体育设施用地定额指标的规定，把公共体育设施建设纳入城市总体规划和土地利用总体规划", .require⟩
theorem cases_9caed8fef630_6 : Cases norm_9caed8fef630_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　体育行政部门应当根据国家的有关标准，制定公民体质监测方案，会同有关部门组织实施，并定期公布监测结果。 -/
def norm_9caed8fef630_11 : Norm := ⟨"体育行政部门", "根据国家的有关标准，制定公民体质监测方案，会同有关部门组织实施，并定期公布监测结果", .require⟩
theorem cases_9caed8fef630_11 : Cases norm_9caed8fef630_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　体育行政部门应当加强全民体育健身公共信息服务网络建设，提高全民体育健身公共信息服务能力和管理水平。 -/
def norm_9caed8fef630_24 : Norm := ⟨"体育行政部门", "加强全民体育健身公共信息服务网络建设，提高全民体育健身公共信息服务能力和管理水平", .require⟩
theorem cases_9caed8fef630_24 : Cases norm_9caed8fef630_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　体育行政部门应当依法加强高危险性体育项目的审批管理。 -/
def norm_9caed8fef630_25 : Norm := ⟨"体育行政部门", "依法加强高危险性体育项目的审批管理", .require⟩
theorem cases_9caed8fef630_25 : Cases norm_9caed8fef630_25 .aligned .opposed := obligation _ _

/- 《哈尔滨市寒冷季节室外劳动保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35433017c210072971559
-/
/- 原文节选　第五条　用人单位应当为寒冷季节室外劳动者提供必要的劳动防护用品、劳动保护设施。 -/
def norm_9922a33d71d1_5 : Norm := ⟨"用人单位", "为寒冷季节室外劳动者提供必要的劳动防护用品、劳动保护设施", .require⟩
theorem cases_9922a33d71d1_5 : Cases norm_9922a33d71d1_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　用人单位不得以调整寒冷季节室外劳动时间、减轻劳动强度、发放低温津贴及个人防护用品等为理由扣除、降低劳动者工资。 -/
def norm_9922a33d71d1_7 : Norm := ⟨"用人单位", "以调整寒冷季节室外劳动时间、减轻劳动强度、发放低温津贴及个人防护用品等为理由扣除、降低劳动者工资", .forbid⟩
theorem cases_9922a33d71d1_7 : Cases norm_9922a33d71d1_7 .opposed .aligned := prohibition _ _

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
-/
/- 原文节选　第八条　公民应当弘扬中华民族传统美德，遵守社会公德、严守职业道德、恪守家庭美德、提升个人品德，强化社会责任意识、规则意识、诚信意识、奉献意识。 -/
def norm_0f638236db51_8 : Norm := ⟨"公民", "弘扬中华民族传统美德，遵守社会公德、严守职业道德、恪守家庭美德、提升个人品德，强化社会责任意识、规则意识、诚信意识、奉献意识", .require⟩
theorem cases_0f638236db51_8 : Cases norm_0f638236db51_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公民应当文明就医，遵守医疗机构管理规定，尊重医务人员，配合开展诊疗活动，通过合法途径解决医疗纠纷。 -/
def norm_0f638236db51_13 : Norm := ⟨"公民", "文明就医，遵守医疗机构管理规定，尊重医务人员，配合开展诊疗活动，通过合法途径解决医疗纠纷", .require⟩
theorem cases_0f638236db51_13 : Cases norm_0f638236db51_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公民应当文明旅游，尊重当地民族及风俗习惯、传统文化和宗教信仰，爱护文物古迹、旅游设施。 -/
def norm_0f638236db51_14 : Norm := ⟨"公民", "文明旅游，尊重当地民族及风俗习惯、传统文化和宗教信仰，爱护文物古迹、旅游设施", .require⟩
theorem cases_0f638236db51_14 : Cases norm_0f638236db51_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市精神文明建设指导委员会办事机构应当制定关爱扶持办法，对生活有困难的道德模范、优秀志愿者等文明行为先进人物给予帮扶。 -/
def norm_0f638236db51_22 : Norm := ⟨"市精神文明建设指导委员会办事机构", "制定关爱扶持办法，对生活有困难的道德模范、优秀志愿者等文明行为先进人物给予帮扶", .require⟩
theorem cases_0f638236db51_22 : Cases norm_0f638236db51_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府及有关部门应当建立文明行为记录制度，记录单位和个人参加慈善公益、志愿服务等表现突出的文明行为和受到行政处罚的不文明行为。 -/
def norm_0f638236db51_27 : Norm := ⟨"市人民政府及有关部门", "建立文明行为记录制度，记录单位和个人参加慈善公益、志愿服务等表现突出的文明行为和受到行政处罚的不文明行为", .require⟩
theorem cases_0f638236db51_27 : Cases norm_0f638236db51_27 .aligned .opposed := obligation _ _

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
-/
/- 原文节选　第五条　文化旅游部门应当会同退役军人事务、史志研究、老区建设促进等单位，开展东北抗联革命文物调查，征集文献资料、口述资料，做好东北抗联文化抢救性和预防性保护工作。 -/
def norm_99afa30fb275_5 : Norm := ⟨"文化旅游部门", "会同退役军人事务、史志研究、老区建设促进等单位，开展东北抗联革命文物调查，征集文献资料、口述资料，做好东北抗联文化抢救性和预防性保护工作", .require⟩
theorem cases_99afa30fb275_5 : Cases norm_99afa30fb275_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　检察机关应当依法办理侵害东北抗联英雄烈士名誉、荣誉和污损英雄烈士纪念设施的公益诉讼案件。 -/
def norm_99afa30fb275_24 : Norm := ⟨"检察机关", "依法办理侵害东北抗联英雄烈士名誉、荣誉和污损英雄烈士纪念设施的公益诉讼案件", .require⟩
theorem cases_99afa30fb275_24 : Cases norm_99afa30fb275_24 .aligned .opposed := obligation _ _

/- 《哈尔滨市中央大街步行街区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185850cc14b11d7
-/
/- 原文节选　第七条　道里区人民政府应当会同市自然资源和规划、商务、城市管理、住房和城乡建设、发展和改革、文化广电和旅游、生态环境等部门编制步行街区发展规划，明确步行街区功能定位、空间布局、容量规模、业态分布、街区风貌、保护要求、市政公共基础设施和其他相关事项，报市人民政府批准后公布实施。 -/
def norm_e068ee31c40a_7 : Norm := ⟨"道里区人民政府", "会同市自然资源和规划、商务、城市管理、住房和城乡建设、发展和改革、文化广电和旅游、生态环境等部门编制步行街区发展规划，明确步行街区功能定位、空间布局、容量规模、业态分布、街区风貌、保护要求、市政公共基础设施和其他相关事项，报市人民政府批准后公布实施", .require⟩
theorem cases_e068ee31c40a_7 : Cases norm_e068ee31c40a_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　道里区人民政府及有关部门应当加强步行街区历史文化研究，挖掘街区文化内涵，赓续城市文脉，打造具有鲜明文化特色的百年老街城市标识。 -/
def norm_e068ee31c40a_8 : Norm := ⟨"道里区人民政府及有关部门", "加强步行街区历史文化研究，挖掘街区文化内涵，赓续城市文脉，打造具有鲜明文化特色的百年老街城市标识", .require⟩
theorem cases_e068ee31c40a_8 : Cases norm_e068ee31c40a_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　道里区人民政府应当依托步行街区建筑文化资源，采取设立街区历史博物馆、建设体现街区历史文化的风貌展示区、复原具有历史代表性的景观点等方式，营造富有历史感的文化体验场景。 -/
def norm_e068ee31c40a_9 : Norm := ⟨"道里区人民政府", "依托步行街区建筑文化资源，采取设立街区历史博物馆、建设体现街区历史文化的风貌展示区、复原具有历史代表性的景观点等方式，营造富有历史感的文化体验场景", .require⟩
theorem cases_e068ee31c40a_9 : Cases norm_e068ee31c40a_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　街区管理机构应当利用文化主题广场、音乐厅、音乐阳台等场地，组织举办特色音乐品牌文化活动，展现音乐之城的文化魅力。 -/
def norm_e068ee31c40a_10 : Norm := ⟨"街区管理机构", "利用文化主题广场、音乐厅、音乐阳台等场地，组织举办特色音乐品牌文化活动，展现音乐之城的文化魅力", .require⟩
theorem cases_e068ee31c40a_10 : Cases norm_e068ee31c40a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　街区管理机构应当发挥步行街区餐饮文化资源优势，依托餐饮特色文化活动，打造餐饮文化体验街区。 -/
def norm_e068ee31c40a_11 : Norm := ⟨"街区管理机构", "发挥步行街区餐饮文化资源优势，依托餐饮特色文化活动，打造餐饮文化体验街区", .require⟩
theorem cases_e068ee31c40a_11 : Cases norm_e068ee31c40a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　道里区人民政府应当依托步行街区资源优势，推进街区历史文化、旅游、商业融合发展。 -/
def norm_e068ee31c40a_14 : Norm := ⟨"道里区人民政府", "依托步行街区资源优势，推进街区历史文化、旅游、商业融合发展", .require⟩
theorem cases_e068ee31c40a_14 : Cases norm_e068ee31c40a_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　道里区人民政府应当根据步行街区发展规划，结合辅街实际情况，加强辅街与主街在空间布局上的有机联动和业态配置上的资源统筹，形成辅街特色商业业态，促进步行街区整体协调发展。 -/
def norm_e068ee31c40a_15 : Norm := ⟨"道里区人民政府", "根据步行街区发展规划，结合辅街实际情况，加强辅街与主街在空间布局上的有机联动和业态配置上的资源统筹，形成辅街特色商业业态，促进步行街区整体协调发展", .require⟩
theorem cases_e068ee31c40a_15 : Cases norm_e068ee31c40a_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　街区管理机构应当根据步行街区发展规划，按照提升传统业态、布局新兴业态、发展壮大本地特色名优品牌和老字号品牌、推动民宿品牌化发展的原则，编制步行街区业态指导目录和负面清单，报道里区人民政府批准后公布实施。 -/
def norm_e068ee31c40a_16 : Norm := ⟨"街区管理机构", "根据步行街区发展规划，按照提升传统业态、布局新兴业态、发展壮大本地特色名优品牌和老字号品牌、推动民宿品牌化发展的原则，编制步行街区业态指导目录和负面清单，报道里区人民政府批准后公布实施", .require⟩
theorem cases_e068ee31c40a_16 : Cases norm_e068ee31c40a_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　街区管理机构应当联合步行街区商会、行业协会，鼓励街区经营者发挥市场主体作用，提升业态品质，营造良性竞争、共同发展的商业氛围。 -/
def norm_e068ee31c40a_17 : Norm := ⟨"街区管理机构", "联合步行街区商会、行业协会，鼓励街区经营者发挥市场主体作用，提升业态品质，营造良性竞争、共同发展的商业氛围", .require⟩
theorem cases_e068ee31c40a_17 : Cases norm_e068ee31c40a_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　街区管理机构应当加强步行街区诚信文化建设，建立多元参与信用评价的诚信机制，激励守信经营，打造诚信示范街区。 -/
def norm_e068ee31c40a_18 : Norm := ⟨"街区管理机构", "加强步行街区诚信文化建设，建立多元参与信用评价的诚信机制，激励守信经营，打造诚信示范街区", .require⟩
theorem cases_e068ee31c40a_18 : Cases norm_e068ee31c40a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　道里区人民政府应当加强步行街区的智慧街区建设，利用大数据、人工智能等新技术做好客流疏导、智慧停车等管理服务工作。 -/
def norm_e068ee31c40a_20 : Norm := ⟨"道里区人民政府", "加强步行街区的智慧街区建设，利用大数据、人工智能等新技术做好客流疏导、智慧停车等管理服务工作", .require⟩
theorem cases_e068ee31c40a_20 : Cases norm_e068ee31c40a_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　街区管理机构及有关部门应当综合考虑步行街区空间、客流、交通等因素，根据街区发展规划合理设置停车场、停车泊位、休闲座椅、行李寄存站等公共服务设施。 -/
def norm_e068ee31c40a_22 : Norm := ⟨"街区管理机构及有关部门", "综合考虑步行街区空间、客流、交通等因素，根据街区发展规划合理设置停车场、停车泊位、休闲座椅、行李寄存站等公共服务设施", .require⟩
theorem cases_e068ee31c40a_22 : Cases norm_e068ee31c40a_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　街区管理机构应当根据街区夜间文化、旅游、商业活动需要，组织完善夜间指引标识、夜游景观灯光亮化等配套设施，并对景观灯光亮化设施的开启等作出规定。 -/
def norm_e068ee31c40a_23 : Norm := ⟨"街区管理机构", "根据街区夜间文化、旅游、商业活动需要，组织完善夜间指引标识、夜游景观灯光亮化等配套设施，并对景观灯光亮化设施的开启等作出规定", .require⟩
theorem cases_e068ee31c40a_23 : Cases norm_e068ee31c40a_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关交通管理部门应当在步行街区周边划定出租汽车专用停靠区域，并设置明显标志。 -/
def norm_e068ee31c40a_26 : Norm := ⟨"公安机关交通管理部门", "在步行街区周边划定出租汽车专用停靠区域，并设置明显标志", .require⟩
theorem cases_e068ee31c40a_26 : Cases norm_e068ee31c40a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　街区管理机构应当加强步行街区文明行为规范宣传，引导步行街区经营者诚信、文明经营，倡导游客安全、文明、绿色旅游。 -/
def norm_e068ee31c40a_27 : Norm := ⟨"街区管理机构", "加强步行街区文明行为规范宣传，引导步行街区经营者诚信、文明经营，倡导游客安全、文明、绿色旅游", .require⟩
theorem cases_e068ee31c40a_27 : Cases norm_e068ee31c40a_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　街区管理机构应当在步行街区配置必要的急救药品和急救设备，安排经过急救培训的工作人员或者志愿服务人员在岗，在院前医疗急救和突发事件中协助开展现场救护。 -/
def norm_e068ee31c40a_29 : Norm := ⟨"街区管理机构", "在步行街区配置必要的急救药品和急救设备，安排经过急救培训的工作人员或者志愿服务人员在岗，在院前医疗急救和突发事件中协助开展现场救护", .require⟩
theorem cases_e068ee31c40a_29 : Cases norm_e068ee31c40a_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　街区管理机构应当建立健全投诉、举报机制，在步行街区显著位置公示受理电话，及时处理有关投诉、举报。 -/
def norm_e068ee31c40a_30 : Norm := ⟨"街区管理机构", "建立健全投诉、举报机制，在步行街区显著位置公示受理电话，及时处理有关投诉、举报", .require⟩
theorem cases_e068ee31c40a_30 : Cases norm_e068ee31c40a_30 .aligned .opposed := obligation _ _

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
-/
/- 原文节选　第十三条　乡（镇）人民政府应当保持利用高射炮、火箭发射装置实施人工影响天气作业人员的相对稳定。 -/
def norm_b2d3751c88c0_13 : Norm := ⟨"乡（镇）人民政府", "保持利用高射炮、火箭发射装置实施人工影响天气作业人员的相对稳定", .require⟩
theorem cases_b2d3751c88c0_13 : Cases norm_b2d3751c88c0_13 .aligned .opposed := obligation _ _

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
-/
/- 原文节选　第十二条　市人民代表大会及其常务委员会应当加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用。 -/
def norm_bfd4409ecff7_12 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对地方立法工作的组织协调，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_bfd4409ecff7_12 : Cases norm_bfd4409ecff7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　常务委员会应当根据实际，设立具有代表性、专业性的基层立法联系点，深入听取基层群众、有关方面对地方性法规草案以及立法工作的意见建议。 -/
def norm_bfd4409ecff7_13 : Norm := ⟨"常务委员会", "根据实际，设立具有代表性、专业性的基层立法联系点，深入听取基层群众、有关方面对地方性法规草案以及立法工作的意见建议", .require⟩
theorem cases_bfd4409ecff7_13 : Cases norm_bfd4409ecff7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　常务委员会法制工作机构应当向市人民政府、市人民代表大会专门委员会发函征集立法规划和年度立法计划建议项目。 -/
def norm_bfd4409ecff7_17 : Norm := ⟨"常务委员会法制工作机构", "向市人民政府、市人民代表大会专门委员会发函征集立法规划和年度立法计划建议项目", .require⟩
theorem cases_bfd4409ecff7_17 : Cases norm_bfd4409ecff7_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　常务委员会法制工作机构应当围绕年度立法计划征求意见稿确定的建议项目，从立法必要性、可行性、合理性、预期实施效果等方面逐一论证，形成年度立法计划草案。 -/
def norm_bfd4409ecff7_21 : Norm := ⟨"常务委员会法制工作机构", "围绕年度立法计划征求意见稿确定的建议项目，从立法必要性、可行性、合理性、预期实施效果等方面逐一论证，形成年度立法计划草案", .require⟩
theorem cases_bfd4409ecff7_21 : Cases norm_bfd4409ecff7_21 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　常务委员会法制工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表，区、县（市）人民代表大会常务委员会以及有关部门、组织和专家征求意见。 -/
def norm_bfd4409ecff7_47 : Norm := ⟨"常务委员会法制工作机构", "将地方性法规草案发送相关领域的市人民代表大会代表，区、县（市）人民代表大会常务委员会以及有关部门、组织和专家征求意见", .require⟩
theorem cases_bfd4409ecff7_47 : Cases norm_bfd4409ecff7_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。 -/
def norm_bfd4409ecff7_48 : Norm := ⟨"常务委员会法制工作机构", "收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议", .require⟩
theorem cases_bfd4409ecff7_48 : Cases norm_bfd4409ecff7_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　常务委员会应当加强立法宣传工作，通过新闻发布会等多种形式发布立法信息、介绍情况、回应关切、解读条文。 -/
def norm_bfd4409ecff7_58 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过新闻发布会等多种形式发布立法信息、介绍情况、回应关切、解读条文", .require⟩
theorem cases_bfd4409ecff7_58 : Cases norm_bfd4409ecff7_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　市人民代表大会有关专门委员会和常务委员会工作机构应当将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈。 -/
def norm_bfd4409ecff7_68 : Norm := ⟨"市人民代表大会有关专门委员会和常务委员会工作机构", "将审查情况向提出审查建议的国家机关、社会团体、企业事业组织以及公民反馈", .require⟩
theorem cases_bfd4409ecff7_68 : Cases norm_bfd4409ecff7_68 .aligned .opposed := obligation _ _

/- 《哈尔滨市侵华日军第七三一部队旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3af83437cb
-/
/- 原文节选　第十一条　旧址保护管理机构应当按照保护区域规定，在旧址保护范围和建设控制地带设置保护标志、界桩或者说明。 -/
def norm_5b477d01b66e_11 : Norm := ⟨"旧址保护管理机构", "按照保护区域规定，在旧址保护范围和建设控制地带设置保护标志、界桩或者说明", .require⟩
theorem cases_5b477d01b66e_11 : Cases norm_5b477d01b66e_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　旧址建筑的使用人应当依法负责旧址建筑的修缮、保养和安全防范，接受旧址保护管理机构指导和监督。 -/
def norm_5b477d01b66e_21 : Norm := ⟨"旧址建筑的使用人", "依法负责旧址建筑的修缮、保养和安全防范，接受旧址保护管理机构指导和监督", .require⟩
theorem cases_5b477d01b66e_21 : Cases norm_5b477d01b66e_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　旧址保护管理机构应当按照旧址保护规划开展保护管理工作，并有计划地组织旧址挖掘、科学研究和宣传展示工作。 -/
def norm_5b477d01b66e_23 : Norm := ⟨"旧址保护管理机构", "按照旧址保护规划开展保护管理工作，并有计划地组织旧址挖掘、科学研究和宣传展示工作", .require⟩
theorem cases_5b477d01b66e_23 : Cases norm_5b477d01b66e_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　旧址保护管理机构应当按照不改变旧址原状的原则，及时对旧址进行修缮、保养。 -/
def norm_5b477d01b66e_24 : Norm := ⟨"旧址保护管理机构", "按照不改变旧址原状的原则，及时对旧址进行修缮、保养", .require⟩
theorem cases_5b477d01b66e_24 : Cases norm_5b477d01b66e_24 .aligned .opposed := obligation _ _

/- 《哈尔滨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca3dafc43815
-/
/- 原文节选　第十四条　社区居民委员会应当协助有关行政管理部门开展依法养犬、文明养犬的宣传教育，调解因养犬行为引起的纠纷。 -/
def norm_fe3a14d16910_14 : Norm := ⟨"社区居民委员会", "协助有关行政管理部门开展依法养犬、文明养犬的宣传教育，调解因养犬行为引起的纠纷", .require⟩
theorem cases_fe3a14d16910_14 : Cases norm_fe3a14d16910_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　养犬协会等社会团体和组织应当协助有关行政管理部门做好养犬管理工作，开展文明养犬宣传，引导养犬人自觉遵守养犬管理法律、法规。 -/
def norm_fe3a14d16910_15 : Norm := ⟨"养犬协会等社会团体和组织", "协助有关行政管理部门做好养犬管理工作，开展文明养犬宣传，引导养犬人自觉遵守养犬管理法律、法规", .require⟩
theorem cases_fe3a14d16910_15 : Cases norm_fe3a14d16910_15 .aligned .opposed := obligation _ _

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
-/
/- 原文节选　第六条　各级人民政府应当鼓励开展秸秆利用、垃圾发电、畜禽粪污无害化处理和资源化利用等技术研究，推广先进技术，提高农村环境卫生工作的科技化水平。 -/
def norm_88a5f9195744_6 : Norm := ⟨"各级人民政府", "鼓励开展秸秆利用、垃圾发电、畜禽粪污无害化处理和资源化利用等技术研究，推广先进技术，提高农村环境卫生工作的科技化水平", .require⟩
theorem cases_88a5f9195744_6 : Cases norm_88a5f9195744_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当加强农村精神文明建设，组织开展适应农村特点的文明实践活动，提振村民精神风貌，培育文明乡风。 -/
def norm_88a5f9195744_7 : Norm := ⟨"各级人民政府", "加强农村精神文明建设，组织开展适应农村特点的文明实践活动，提振村民精神风貌，培育文明乡风", .require⟩
theorem cases_88a5f9195744_7 : Cases norm_88a5f9195744_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　区县（市）人民政府应当探索符合本地农村实际、简便易行的垃圾处理模式。 -/
def norm_88a5f9195744_11 : Norm := ⟨"区县（市）人民政府", "探索符合本地农村实际、简便易行的垃圾处理模式", .require⟩
theorem cases_88a5f9195744_11 : Cases norm_88a5f9195744_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　村民委员会应当建立村保洁制度，配备保洁人员，按照约定支付保洁费用，并对保洁服务进行监督。 -/
def norm_88a5f9195744_13 : Norm := ⟨"村民委员会", "建立村保洁制度，配备保洁人员，按照约定支付保洁费用，并对保洁服务进行监督", .require⟩
theorem cases_88a5f9195744_13 : Cases norm_88a5f9195744_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　乡镇人民政府应当根据本地地域特点和民俗特色，指导村民委员会提升乡村风貌，鼓励、引导村民建设体现村庄整体风貌的宜居住房。 -/
def norm_88a5f9195744_15 : Norm := ⟨"乡镇人民政府", "根据本地地域特点和民俗特色，指导村民委员会提升乡村风貌，鼓励、引导村民建设体现村庄整体风貌的宜居住房", .require⟩
theorem cases_88a5f9195744_15 : Cases norm_88a5f9195744_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　乡镇人民政府应当指导村民委员会实施乡村绿化美化行动，依法保护山体田园、河湖湿地、原生植被、古树名木。 -/
def norm_88a5f9195744_16 : Norm := ⟨"乡镇人民政府", "指导村民委员会实施乡村绿化美化行动，依法保护山体田园、河湖湿地、原生植被、古树名木", .require⟩
theorem cases_88a5f9195744_16 : Cases norm_88a5f9195744_16 .aligned .opposed := obligation _ _

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
-/
/- 原文节选　第八条　市人民政府应当加强冰雪运动的交流，通过举办或者参加高水平赛事，提升我市冰雪运动竞技水平和影响力，打造冰雪运动赛事之都。 -/
def norm_f34730251f66_8 : Norm := ⟨"市人民政府", "加强冰雪运动的交流，通过举办或者参加高水平赛事，提升我市冰雪运动竞技水平和影响力，打造冰雪运动赛事之都", .require⟩
theorem cases_f34730251f66_8 : Cases norm_f34730251f66_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当结合实际，定期组织举办全市综合性冬季运动会。 -/
def norm_f34730251f66_9 : Norm := ⟨"市人民政府", "结合实际，定期组织举办全市综合性冬季运动会", .require⟩
theorem cases_f34730251f66_9 : Cases norm_f34730251f66_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　区县（市）人民政府应当设立免费公益性冰雪运动场地。 -/
def norm_f34730251f66_11 : Norm := ⟨"区县（市）人民政府", "设立免费公益性冰雪运动场地", .require⟩
theorem cases_f34730251f66_11 : Cases norm_f34730251f66_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当建立全市冰雪竞技运动人才数据库，逐步完善冰雪竞技运动后备人才输送奖励政策。 -/
def norm_f34730251f66_18 : Norm := ⟨"市人民政府", "建立全市冰雪竞技运动人才数据库，逐步完善冰雪竞技运动后备人才输送奖励政策", .require⟩
theorem cases_f34730251f66_18 : Cases norm_f34730251f66_18 .aligned .opposed := obligation _ _

/- 《哈尔滨市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b4aa9c34cdd
-/
/- 原文节选　第十条　用人单位应当将本单位遵守劳动保障法律、法规、规章有关情况报送人社部门审查。 -/
def norm_0827004afcca_10 : Norm := ⟨"用人单位", "将本单位遵守劳动保障法律、法规、规章有关情况报送人社部门审查", .require⟩
theorem cases_0827004afcca_10 : Cases norm_0827004afcca_10 .aligned .opposed := obligation _ _

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
-/
/- 原文节选　第八条　市人民政府应当组织建立包含地理信息、地名信息、历史信息等历史文化名城保护信息管理系统。 -/
def norm_826390397154_8 : Norm := ⟨"市人民政府", "组织建立包含地理信息、地名信息、历史信息等历史文化名城保护信息管理系统", .require⟩
theorem cases_826390397154_8 : Cases norm_826390397154_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　资源规划部门应当自历史城区、历史文化街区、历史文化风貌区、历史院落和历史建筑批准之日起一年内编制完成保护规划，由本级人民政府批准，并报同级人民代表大会常务委员会备案。 -/
def norm_826390397154_24 : Norm := ⟨"资源规划部门", "自历史城区、历史文化街区、历史文化风貌区、历史院落和历史建筑批准之日起一年内编制完成保护规划，由本级人民政府批准，并报同级人民代表大会常务委员会备案", .require⟩
theorem cases_826390397154_24 : Cases norm_826390397154_24 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　区县（市）人民政府应当确定历史文化街区、历史文化风貌区的保护责任人，并向社会公布。 -/
def norm_826390397154_49 : Norm := ⟨"区县（市）人民政府", "确定历史文化街区、历史文化风貌区的保护责任人，并向社会公布", .require⟩
theorem cases_826390397154_49 : Cases norm_826390397154_49 .aligned .opposed := obligation _ _

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
-/
/- 原文节选　第十二条　市市容环卫部门应当会同有关部门，根据国家城市容貌标准，结合本市实际，制定市城市容貌标准，报市人民政府批准后公布施行。 -/
def norm_3dc8d3147aba_12 : Norm := ⟨"市市容环卫部门", "会同有关部门，根据国家城市容貌标准，结合本市实际，制定市城市容貌标准，报市人民政府批准后公布施行", .require⟩
theorem cases_3dc8d3147aba_12 : Cases norm_3dc8d3147aba_12 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　物业服务企业和社区物业服务机构应当加强居住小区和居民庭院环境卫生的服务，设置专人负责小区、庭院和楼道的清扫保洁及清冰雪作业，按照规定时间收集垃圾，保持居住区整洁、干净。 -/
def norm_3dc8d3147aba_48 : Norm := ⟨"物业服务企业和社区物业服务机构", "加强居住小区和居民庭院环境卫生的服务，设置专人负责小区、庭院和楼道的清扫保洁及清冰雪作业，按照规定时间收集垃圾，保持居住区整洁、干净", .require⟩
theorem cases_3dc8d3147aba_48 : Cases norm_3dc8d3147aba_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　镇和乡人民政府应当依据镇、村容貌标准，从实际出发，因地制宜，组织开展容貌和环境卫生管理工作。 -/
def norm_3dc8d3147aba_58 : Norm := ⟨"镇和乡人民政府", "依据镇、村容貌标准，从实际出发，因地制宜，组织开展容貌和环境卫生管理工作", .require⟩
theorem cases_3dc8d3147aba_58 : Cases norm_3dc8d3147aba_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　村民委员会应当根据村容貌标准，并结合新农村建设的需要，组织制定维护本区域容貌和环境卫生的村规民约，组织村民开展自律管理，规范垃圾收集、清运、污水排放、清冰雪以及道路的清扫和保洁等行为，推进实施新能源，具体管理方式和所需费用由村民委员会组织村民讨论确定。 -/
def norm_3dc8d3147aba_59 : Norm := ⟨"村民委员会", "根据村容貌标准，并结合新农村建设的需要，组织制定维护本区域容貌和环境卫生的村规民约，组织村民开展自律管理，规范垃圾收集、清运、污水排放、清冰雪以及道路的清扫和保洁等行为，推进实施新能源，具体管理方式和所需费用由村民委员会组织村民讨论确定", .require⟩
theorem cases_3dc8d3147aba_59 : Cases norm_3dc8d3147aba_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十六条　公共厕所的管理单位应当及时清淘粪便，保持公共厕所的清洁卫生。 -/
def norm_3dc8d3147aba_66 : Norm := ⟨"公共厕所的管理单位", "及时清淘粪便，保持公共厕所的清洁卫生", .require⟩
theorem cases_3dc8d3147aba_66 : Cases norm_3dc8d3147aba_66 .aligned .opposed := obligation _ _

/- 原文节选　第七十三条　市容环卫部门应当建立城乡容貌和环境卫生特许经营服务企业综合信用评价制度。 -/
def norm_3dc8d3147aba_73 : Norm := ⟨"市容环卫部门", "建立城乡容貌和环境卫生特许经营服务企业综合信用评价制度", .require⟩
theorem cases_3dc8d3147aba_73 : Cases norm_3dc8d3147aba_73 .aligned .opposed := obligation _ _

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
-/
/- 原文节选　第八条　各级人民政府和城乡规划主管部门应当建立城乡规划工作的公众参与制度。 -/
def norm_74a9f6ad62ef_8 : Norm := ⟨"各级人民政府和城乡规划主管部门", "建立城乡规划工作的公众参与制度", .require⟩
theorem cases_74a9f6ad62ef_8 : Cases norm_74a9f6ad62ef_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　城乡规划主管部门应当建立规划管理信息系统，加强自然资源和地理空间数据库建设，实现与有关行政管理部门之间的信息共享。 -/
def norm_74a9f6ad62ef_9 : Norm := ⟨"城乡规划主管部门", "建立规划管理信息系统，加强自然资源和地理空间数据库建设，实现与有关行政管理部门之间的信息共享", .require⟩
theorem cases_74a9f6ad62ef_9 : Cases norm_74a9f6ad62ef_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　建设单位应当在选址意见书核发后二年内取得立项批准文件。 -/
def norm_74a9f6ad62ef_28 : Norm := ⟨"建设单位", "在选址意见书核发后二年内取得立项批准文件", .require⟩
theorem cases_74a9f6ad62ef_28 : Cases norm_74a9f6ad62ef_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　建设单位应当在建设用地规划许可证核发后二年内取得土地使用权属文件。 -/
def norm_74a9f6ad62ef_30 : Norm := ⟨"建设单位", "在建设用地规划许可证核发后二年内取得土地使用权属文件", .require⟩
theorem cases_74a9f6ad62ef_30 : Cases norm_74a9f6ad62ef_30 .aligned .opposed := obligation _ _

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
-/
/- 原文节选　第九条　城市供水主管部门应当统筹协调城市供水设施的建设与改造。 -/
def norm_5631913bfe46_9 : Norm := ⟨"城市供水主管部门", "统筹协调城市供水设施的建设与改造", .require⟩
theorem cases_5631913bfe46_9 : Cases norm_5631913bfe46_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供水设施维护单位应当按照国家有关技术标准和规范，对所负责的供水设施进行定期检查、及时维修，确保供水设施安全和正常运行。 -/
def norm_5631913bfe46_17 : Norm := ⟨"供水设施维护单位", "按照国家有关技术标准和规范，对所负责的供水设施进行定期检查、及时维修，确保供水设施安全和正常运行", .require⟩
theorem cases_5631913bfe46_17 : Cases norm_5631913bfe46_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市公共供水企业应当在城市公共供水水源取水设施安全保护区边界，设置明确的地理界标和明显的警示标志，加强巡视和检查。 -/
def norm_5631913bfe46_22 : Norm := ⟨"城市公共供水企业", "在城市公共供水水源取水设施安全保护区边界，设置明确的地理界标和明显的警示标志，加强巡视和检查", .require⟩
theorem cases_5631913bfe46_22 : Cases norm_5631913bfe46_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供水单位应当建立、健全水质检测制度，保证供水水质符合国家规定标准，按照国家规定的检测项目、检测频次和标准、方法，定期检测原水、出厂水、管网水水质，并将检测结果报送有管理权限的城市供水、水务、生态环境、卫生等主管部门。 -/
def norm_5631913bfe46_31 : Norm := ⟨"供水单位", "建立、健全水质检测制度，保证供水水质符合国家规定标准，按照国家规定的检测项目、检测频次和标准、方法，定期检测原水、出厂水、管网水水质，并将检测结果报送有管理权限的城市供水、水务、生态环境、卫生等主管部门", .require⟩
theorem cases_5631913bfe46_31 : Cases norm_5631913bfe46_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　供水单位应当设立专用电话、信箱或者电子邮箱，受理用户的查询、投诉，及时答复、处理用户反映的用水问题。 -/
def norm_5631913bfe46_46 : Norm := ⟨"供水单位", "设立专用电话、信箱或者电子邮箱，受理用户的查询、投诉，及时答复、处理用户反映的用水问题", .require⟩
theorem cases_5631913bfe46_46 : Cases norm_5631913bfe46_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　城市供水主管部门应当会同有关部门制定城市供水突发事件应急预案。 -/
def norm_5631913bfe46_48 : Norm := ⟨"城市供水主管部门", "会同有关部门制定城市供水突发事件应急预案", .require⟩
theorem cases_5631913bfe46_48 : Cases norm_5631913bfe46_48 .aligned .opposed := obligation _ _

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
-/
/- 原文节选　第七条　市人民政府应当利用高新技术和先进的管理方式，改进城市公共交通系统，推进智能化城市公共交通体系建设。 -/
def norm_b5fb1aad4ce3_7 : Norm := ⟨"市人民政府", "利用高新技术和先进的管理方式，改进城市公共交通系统，推进智能化城市公共交通体系建设", .require⟩
theorem cases_b5fb1aad4ce3_7 : Cases norm_b5fb1aad4ce3_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公交企业应当根据行业要求，采取各种方式对从业人员进行培训，不断提高从业人员职业素质，提高服务质量。 -/
def norm_b5fb1aad4ce3_8 : Norm := ⟨"公交企业", "根据行业要求，采取各种方式对从业人员进行培训，不断提高从业人员职业素质，提高服务质量", .require⟩
theorem cases_b5fb1aad4ce3_8 : Cases norm_b5fb1aad4ce3_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市交通运输行政主管部门应当会同有关行政管理部门，根据本市经济社会发展、城市建设、环境保护和人民生活需要，编制公共汽车、电车和轮渡船客运交通规划，经市人民政府批准后纳入城市公共交通规划。 -/
def norm_b5fb1aad4ce3_9 : Norm := ⟨"市交通运输行政主管部门", "会同有关行政管理部门，根据本市经济社会发展、城市建设、环境保护和人民生活需要，编制公共汽车、电车和轮渡船客运交通规划，经市人民政府批准后纳入城市公共交通规划", .require⟩
theorem cases_b5fb1aad4ce3_9 : Cases norm_b5fb1aad4ce3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当根据城市公共交通规划，建设换乘枢纽中心，并配备建设相应的机动车停车场及换乘服务设施。 -/
def norm_b5fb1aad4ce3_12 : Norm := ⟨"市人民政府", "根据城市公共交通规划，建设换乘枢纽中心，并配备建设相应的机动车停车场及换乘服务设施", .require⟩
theorem cases_b5fb1aad4ce3_12 : Cases norm_b5fb1aad4ce3_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市交通运输行政主管部门应当依据公共汽车、电车和轮渡船客运交通规划，建设城市公共交通线路运行显示系统、乘客服务信息系统等。 -/
def norm_b5fb1aad4ce3_13 : Norm := ⟨"市交通运输行政主管部门", "依据公共汽车、电车和轮渡船客运交通规划，建设城市公共交通线路运行显示系统、乘客服务信息系统等", .require⟩
theorem cases_b5fb1aad4ce3_13 : Cases norm_b5fb1aad4ce3_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自拆除、迁移公共汽车、电车和轮渡船场站设施。 -/
def norm_b5fb1aad4ce3_15 : Norm := ⟨"任何单位和个人", "擅自拆除、迁移公共汽车、电车和轮渡船场站设施", .forbid⟩
theorem cases_b5fb1aad4ce3_15 : Cases norm_b5fb1aad4ce3_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十四条　任何单位和个人不得使用伪造、出租或者串用《经营许可证》、《线路（航线）许可证》和《营运证》。 -/
def norm_b5fb1aad4ce3_24 : Norm := ⟨"任何单位和个人", "使用伪造、出租或者串用《经营许可证》、《线路（航线）许可证》和《营运证》", .forbid⟩
theorem cases_b5fb1aad4ce3_24 : Cases norm_b5fb1aad4ce3_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　市交通运输行政主管部门应当定期对营运公共汽车、电车、轮渡船和《营运证》进行免费审验。 -/
def norm_b5fb1aad4ce3_25 : Norm := ⟨"市交通运输行政主管部门", "定期对营运公共汽车、电车、轮渡船和《营运证》进行免费审验", .require⟩
theorem cases_b5fb1aad4ce3_25 : Cases norm_b5fb1aad4ce3_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　公交企业应当按照行业卫生标准的要求，保持营运车辆内外整洁。 -/
def norm_b5fb1aad4ce3_29 : Norm := ⟨"公交企业", "按照行业卫生标准的要求，保持营运车辆内外整洁", .require⟩
theorem cases_b5fb1aad4ce3_29 : Cases norm_b5fb1aad4ce3_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公交企业应当按照规定定期对车辆、船只进行维修保养和检测，保证技术性能和设施完好。 -/
def norm_b5fb1aad4ce3_39 : Norm := ⟨"公交企业", "按照规定定期对车辆、船只进行维修保养和检测，保证技术性能和设施完好", .require⟩
theorem cases_b5fb1aad4ce3_39 : Cases norm_b5fb1aad4ce3_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市交通运输行政主管部门应当会同有关管理部门针对自然灾害、突发事件和重、特大公共交通运营安全事故制定公共交通应急预案，报市人民政府批准后实施。 -/
def norm_b5fb1aad4ce3_46 : Norm := ⟨"市交通运输行政主管部门", "会同有关管理部门针对自然灾害、突发事件和重、特大公共交通运营安全事故制定公共交通应急预案，报市人民政府批准后实施", .require⟩
theorem cases_b5fb1aad4ce3_46 : Cases norm_b5fb1aad4ce3_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　交通运输行政主管部门应当加强对公共汽车、电车和轮渡船客运秩序，车辆、船只管理，场站设施管理等情况的监督检查，及时制止和查处扰乱公共交通秩序的行为。 -/
def norm_b5fb1aad4ce3_47 : Norm := ⟨"交通运输行政主管部门", "加强对公共汽车、电车和轮渡船客运秩序，车辆、船只管理，场站设施管理等情况的监督检查，及时制止和查处扰乱公共交通秩序的行为", .require⟩
theorem cases_b5fb1aad4ce3_47 : Cases norm_b5fb1aad4ce3_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市交通运输行政主管部门应当建立公共汽车、电车和轮渡船客运服务质量考核制度，将考核结果记入信用档案，并作为政府财政补贴，经营权授予和收回的依据。 -/
def norm_b5fb1aad4ce3_48 : Norm := ⟨"市交通运输行政主管部门", "建立公共汽车、电车和轮渡船客运服务质量考核制度，将考核结果记入信用档案，并作为政府财政补贴，经营权授予和收回的依据", .require⟩
theorem cases_b5fb1aad4ce3_48 : Cases norm_b5fb1aad4ce3_48 .aligned .opposed := obligation _ _

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
-/
/- 原文节选　第十六条　城市公共排水设施维护运营单位应当对公共排水设施定期进行巡查、维护，并建立检查档案，保证各项设施完好、畅通，安全运行。 -/
def norm_36aa82c3d685_16 : Norm := ⟨"城市公共排水设施维护运营单位", "对公共排水设施定期进行巡查、维护，并建立检查档案，保证各项设施完好、畅通，安全运行", .require⟩
theorem cases_36aa82c3d685_16 : Cases norm_36aa82c3d685_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市排水主管部门应当通过招标、委托等方式，确定符合条件的单位对污水处理设施进行维护运营。 -/
def norm_36aa82c3d685_27 : Norm := ⟨"城市排水主管部门", "通过招标、委托等方式，确定符合条件的单位对污水处理设施进行维护运营", .require⟩
theorem cases_36aa82c3d685_27 : Cases norm_36aa82c3d685_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　排水单位和个人应当按照有关规定缴纳污水处理费。 -/
def norm_36aa82c3d685_31 : Norm := ⟨"排水单位和个人", "按照有关规定缴纳污水处理费", .require⟩
theorem cases_36aa82c3d685_31 : Cases norm_36aa82c3d685_31 .aligned .opposed := obligation _ _

/- 《哈尔滨市城市环卫作业人员安全保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c98715dc5
-/
/- 原文节选　第九条　市环卫部门应当根据我市实际，制定环卫作业安全规范并组织实施。 -/
def norm_9f4c47e96ee3_9 : Norm := ⟨"市环卫部门", "根据我市实际，制定环卫作业安全规范并组织实施", .require⟩
theorem cases_9f4c47e96ee3_9 : Cases norm_9f4c47e96ee3_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　环卫作业单位应当依法为环卫作业人员办理保险，足额缴纳保险费。 -/
def norm_9f4c47e96ee3_11 : Norm := ⟨"环卫作业单位", "依法为环卫作业人员办理保险，足额缴纳保险费", .require⟩
theorem cases_9f4c47e96ee3_11 : Cases norm_9f4c47e96ee3_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市环卫部门应当和公安交通管理部门共同制定具备警示作用的我市环卫作业人员专业标志服装以及环卫作业设施、设备的标准。 -/
def norm_9f4c47e96ee3_14 : Norm := ⟨"市环卫部门", "和公安交通管理部门共同制定具备警示作用的我市环卫作业人员专业标志服装以及环卫作业设施、设备的标准", .require⟩
theorem cases_9f4c47e96ee3_14 : Cases norm_9f4c47e96ee3_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　环卫作业人员应当增强自我保护意识和提高安全防护技能，依法享有作业安全保障的权利，并履行相关作业安全的义务。 -/
def norm_9f4c47e96ee3_15 : Norm := ⟨"环卫作业人员", "增强自我保护意识和提高安全防护技能，依法享有作业安全保障的权利，并履行相关作业安全的义务", .require⟩
theorem cases_9f4c47e96ee3_15 : Cases norm_9f4c47e96ee3_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　公安交通管理部门应当加强安全事故多发区域、路段的监管，并设置必要的警示标志。 -/
def norm_9f4c47e96ee3_22 : Norm := ⟨"公安交通管理部门", "加强安全事故多发区域、路段的监管，并设置必要的警示标志", .require⟩
theorem cases_9f4c47e96ee3_22 : Cases norm_9f4c47e96ee3_22 .aligned .opposed := obligation _ _

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
-/
/- 原文节选　第四条　本市各级人民政府应当把城市绿化纳入国民经济和社会发展规划，确定城市绿化发展目标，加大城市绿化科研经费投入，保障城市绿化所需资金及用地，落实城市绿化责任。 -/
def norm_89070957948b_4 : Norm := ⟨"本市各级人民政府", "把城市绿化纳入国民经济和社会发展规划，确定城市绿化发展目标，加大城市绿化科研经费投入，保障城市绿化所需资金及用地，落实城市绿化责任", .require⟩
theorem cases_89070957948b_4 : Cases norm_89070957948b_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市城市绿化主管部门应当会同有关部门，根据城市绿地系统规划编制公园发展规划，报同级人民政府批准后实施。 -/
def norm_89070957948b_15 : Norm := ⟨"市城市绿化主管部门", "会同有关部门，根据城市绿地系统规划编制公园发展规划，报同级人民政府批准后实施", .require⟩
theorem cases_89070957948b_15 : Cases norm_89070957948b_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　施工单位应当按照施工合同约定的期限承担养护责任。 -/
def norm_89070957948b_29 : Norm := ⟨"施工单位", "按照施工合同约定的期限承担养护责任", .require⟩
theorem cases_89070957948b_29 : Cases norm_89070957948b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　城市绿化主管部门应当建立城市绿化信息管理系统，定期对城市绿地位置、面积、植物种类、数量、城市绿地养护管理责任单位、养护管理情况等信息进行采集、整理、分析、更新，并且每年向社会公布。 -/
def norm_89070957948b_36 : Norm := ⟨"城市绿化主管部门", "建立城市绿化信息管理系统，定期对城市绿地位置、面积、植物种类、数量、城市绿地养护管理责任单位、养护管理情况等信息进行采集、整理、分析、更新，并且每年向社会公布", .require⟩
theorem cases_89070957948b_36 : Cases norm_89070957948b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市城市绿化主管部门应当依据国家有关规定，结合我市城市绿化养护管理实际，编制城市绿化养护地方标准，经市场监督管理部门审定发布后执行。 -/
def norm_89070957948b_37 : Norm := ⟨"市城市绿化主管部门", "依据国家有关规定，结合我市城市绿化养护管理实际，编制城市绿化养护地方标准，经市场监督管理部门审定发布后执行", .require⟩
theorem cases_89070957948b_37 : Cases norm_89070957948b_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城市绿化主管部门应当加强苗木生产基地规划和建设的指导，组织搞好城市绿化的科学研究，培育优良品种，保证城市绿化需要。 -/
def norm_89070957948b_38 : Norm := ⟨"城市绿化主管部门", "加强苗木生产基地规划和建设的指导，组织搞好城市绿化的科学研究，培育优良品种，保证城市绿化需要", .require⟩
theorem cases_89070957948b_38 : Cases norm_89070957948b_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　城市绿化主管部门应当组织园林植物检疫、病虫害预测预报工作，并指导、监督养护管理责任单位做好园林植物的病虫害防治工作。 -/
def norm_89070957948b_39 : Norm := ⟨"城市绿化主管部门", "组织园林植物检疫、病虫害预测预报工作，并指导、监督养护管理责任单位做好园林植物的病虫害防治工作", .require⟩
theorem cases_89070957948b_39 : Cases norm_89070957948b_39 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　市人民政府应当每年组织对一级保护地块内的城市绿地以及其范围内古树名木保护情况的专项检查，并将检查情况报市人大常委会审议。 -/
def norm_89070957948b_52 : Norm := ⟨"市人民政府", "每年组织对一级保护地块内的城市绿地以及其范围内古树名木保护情况的专项检查，并将检查情况报市人大常委会审议", .require⟩
theorem cases_89070957948b_52 : Cases norm_89070957948b_52 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　城市绿化主管部门应当会同城市管理行政执法部门建立日常巡查制度，及时纠正和查处损害城市绿化的行为。 -/
def norm_89070957948b_56 : Norm := ⟨"城市绿化主管部门", "会同城市管理行政执法部门建立日常巡查制度，及时纠正和查处损害城市绿化的行为", .require⟩
theorem cases_89070957948b_56 : Cases norm_89070957948b_56 .aligned .opposed := obligation _ _

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
-/
/- 原文节选　第四条　市人民政府应当加强对城市轨道交通工作的领导，建立综合协调机制，统筹解决城市轨道交通发展中的重大问题。 -/
def norm_8bb90a4ad258_4 : Norm := ⟨"市人民政府", "加强对城市轨道交通工作的领导，建立综合协调机制，统筹解决城市轨道交通发展中的重大问题", .require⟩
theorem cases_8bb90a4ad258_4 : Cases norm_8bb90a4ad258_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市轨道交通经营单位应当在具备条件的特别保护区和一般保护区设置警示标志，并做好警示标志的维护工作。 -/
def norm_8bb90a4ad258_20 : Norm := ⟨"城市轨道交通经营单位", "在具备条件的特别保护区和一般保护区设置警示标志，并做好警示标志的维护工作", .require⟩
theorem cases_8bb90a4ad258_20 : Cases norm_8bb90a4ad258_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市交通运输主管部门应当制定城市轨道交通运营服务规范和城市轨道交通乘客守则，并向社会公布。 -/
def norm_8bb90a4ad258_25 : Norm := ⟨"市交通运输主管部门", "制定城市轨道交通运营服务规范和城市轨道交通乘客守则，并向社会公布", .require⟩
theorem cases_8bb90a4ad258_25 : Cases norm_8bb90a4ad258_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市轨道交通经营单位应当配备满足运营需要的从业人员，并按照国家有关规定和标准进行培训、考核、审查、测试和管理。 -/
def norm_8bb90a4ad258_27 : Norm := ⟨"城市轨道交通经营单位", "配备满足运营需要的从业人员，并按照国家有关规定和标准进行培训、考核、审查、测试和管理", .require⟩
theorem cases_8bb90a4ad258_27 : Cases norm_8bb90a4ad258_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市轨道交通经营单位应当设置安全检查设施设备，按照有关标准和操作规范，对乘客及其携带的物品实施必要的安全检查。 -/
def norm_8bb90a4ad258_32 : Norm := ⟨"城市轨道交通经营单位", "设置安全检查设施设备，按照有关标准和操作规范，对乘客及其携带的物品实施必要的安全检查", .require⟩
theorem cases_8bb90a4ad258_32 : Cases norm_8bb90a4ad258_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　城市轨道交通经营单位应当利用车站公共空间或者车站广告灯箱、站台显示器、车载显示器等设施开展公益宣传，传播地域民俗文化，宣传东北抗联精神、北大荒精神、大庆精神（铁人精神），打造开放包容、时尚活力、诚信敬业、和谐奋进的城市形象，弘扬社会主义核心价值观。 -/
def norm_8bb90a4ad258_35 : Norm := ⟨"城市轨道交通经营单位", "利用车站公共空间或者车站广告灯箱、站台显示器、车载显示器等设施开展公益宣传，传播地域民俗文化，宣传东北抗联精神、北大荒精神、大庆精神（铁人精神），打造开放包容、时尚活力、诚信敬业、和谐奋进的城市形象，弘扬社会主义核心价值观", .require⟩
theorem cases_8bb90a4ad258_35 : Cases norm_8bb90a4ad258_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　市交通运输主管部门应当组织有关部门制定城市轨道交通运营专项应急预案，报市人民政府批准后实施。 -/
def norm_8bb90a4ad258_42 : Norm := ⟨"市交通运输主管部门", "组织有关部门制定城市轨道交通运营专项应急预案，报市人民政府批准后实施", .require⟩
theorem cases_8bb90a4ad258_42 : Cases norm_8bb90a4ad258_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　城市轨道交通经营单位应当按照有关规定，建立和完善城市轨道交通突发事件应急预案体系，制定综合应急预案、专项应急预案和现场处置方案。 -/
def norm_8bb90a4ad258_43 : Norm := ⟨"城市轨道交通经营单位", "按照有关规定，建立和完善城市轨道交通突发事件应急预案体系，制定综合应急预案、专项应急预案和现场处置方案", .require⟩
theorem cases_8bb90a4ad258_43 : Cases norm_8bb90a4ad258_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　城市轨道交通经营单位应当根据客流变化，及时调整运力。 -/
def norm_8bb90a4ad258_44 : Norm := ⟨"城市轨道交通经营单位", "根据客流变化，及时调整运力", .require⟩
theorem cases_8bb90a4ad258_44 : Cases norm_8bb90a4ad258_44 .aligned .opposed := obligation _ _

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
-/
/- 原文节选　第六条　市人民政府应当组织市发展和改革、住房和城乡建设、自然资源和规划、财政、城管、公安交通、交通运输等主管部门依据城市总体规划和国民经济社会发展规划，编制城市道路发展规划。 -/
def norm_764f5b15458f_6 : Norm := ⟨"市人民政府", "组织市发展和改革、住房和城乡建设、自然资源和规划、财政、城管、公安交通、交通运输等主管部门依据城市总体规划和国民经济社会发展规划，编制城市道路发展规划", .require⟩
theorem cases_764f5b15458f_6 : Cases norm_764f5b15458f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市住房和城乡建设主管部门应当根据城市道路发展规划，编制城市道路建设年度计划，纳入年度城建计划实行统一管理。 -/
def norm_764f5b15458f_7 : Norm := ⟨"市住房和城乡建设主管部门", "根据城市道路发展规划，编制城市道路建设年度计划，纳入年度城建计划实行统一管理", .require⟩
theorem cases_764f5b15458f_7 : Cases norm_764f5b15458f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市城管部门应当根据城市道路类别、养护等级、养护维修定额和检测评估结果，测算城市道路年度养护维修经费，编制年度养护维修计划，经市发展和改革、住房和城乡建设、财政、公安交通等部门综合平衡，报市人民政府批准后，由市城管部门组织实施。 -/
def norm_764f5b15458f_19 : Norm := ⟨"市城管部门", "根据城市道路类别、养护等级、养护维修定额和检测评估结果，测算城市道路年度养护维修经费，编制年度养护维修计划，经市发展和改革、住房和城乡建设、财政、公安交通等部门综合平衡，报市人民政府批准后，由市城管部门组织实施", .require⟩
theorem cases_764f5b15458f_19 : Cases norm_764f5b15458f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市道路养护维修责任单位应当按照技术规范和周期对城市道路进行养护维修，并在规定的期限内完成，确保道路畅通和车辆安全通行。 -/
def norm_764f5b15458f_22 : Norm := ⟨"城市道路养护维修责任单位", "按照技术规范和周期对城市道路进行养护维修，并在规定的期限内完成，确保道路畅通和车辆安全通行", .require⟩
theorem cases_764f5b15458f_22 : Cases norm_764f5b15458f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　城市道路养护维修责任单位应当按照有关规定对城市道路进行经常性检查、定期检测和特殊检测，并根据检测评定结果进行养护维修，保障城市道路功能完好。 -/
def norm_764f5b15458f_23 : Norm := ⟨"城市道路养护维修责任单位", "按照有关规定对城市道路进行经常性检查、定期检测和特殊检测，并根据检测评定结果进行养护维修，保障城市道路功能完好", .require⟩
theorem cases_764f5b15458f_23 : Cases norm_764f5b15458f_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市道路养护维修责任单位应当实行养护维修信息化管理，建立养护维修技术档案和养护管理系统。 -/
def norm_764f5b15458f_24 : Norm := ⟨"城市道路养护维修责任单位", "实行养护维修信息化管理，建立养护维修技术档案和养护管理系统", .require⟩
theorem cases_764f5b15458f_24 : Cases norm_764f5b15458f_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城管部门应当建立检查井登记备案制度。 -/
def norm_764f5b15458f_28 : Norm := ⟨"城管部门", "建立检查井登记备案制度", .require⟩
theorem cases_764f5b15458f_28 : Cases norm_764f5b15458f_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市城管部门应当按照国家养护技术规范要求，在城市道路上设置限载、限高等标志。 -/
def norm_764f5b15458f_31 : Norm := ⟨"市城管部门", "按照国家养护技术规范要求，在城市道路上设置限载、限高等标志", .require⟩
theorem cases_764f5b15458f_31 : Cases norm_764f5b15458f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　任何单位和个人不得擅自占用城市道路。 -/
def norm_764f5b15458f_37 : Norm := ⟨"任何单位和个人", "擅自占用城市道路", .forbid⟩
theorem cases_764f5b15458f_37 : Cases norm_764f5b15458f_37 .opposed .aligned := prohibition _ _

/- 原文节选　第四十一条　市人民政府应当严格控制占用城市道路作为集贸市场。 -/
def norm_764f5b15458f_41 : Norm := ⟨"市人民政府", "严格控制占用城市道路作为集贸市场", .require⟩
theorem cases_764f5b15458f_41 : Cases norm_764f5b15458f_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　任何单位和个人不得擅自挖掘城市道路（包括改变道路结构）。 -/
def norm_764f5b15458f_42 : Norm := ⟨"任何单位和个人", "擅自挖掘城市道路（包括改变道路结构）", .forbid⟩
theorem cases_764f5b15458f_42 : Cases norm_764f5b15458f_42 .opposed .aligned := prohibition _ _

/- 原文节选　第四十七条　挖掘城市道路的施工单位应当按照批准的位置、面积、时限挖掘城市道路。 -/
def norm_764f5b15458f_47 : Norm := ⟨"挖掘城市道路的施工单位", "按照批准的位置、面积、时限挖掘城市道路", .require⟩
theorem cases_764f5b15458f_47 : Cases norm_764f5b15458f_47 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　市城管部门应当按照国家有关规定和本市桥梁的具体技术特点、结构安全条件等情况，划定城市桥梁安全保护区域范围，经市人民政府批准后，公布实施。 -/
def norm_764f5b15458f_53 : Norm := ⟨"市城管部门", "按照国家有关规定和本市桥梁的具体技术特点、结构安全条件等情况，划定城市桥梁安全保护区域范围，经市人民政府批准后，公布实施", .require⟩
theorem cases_764f5b15458f_53 : Cases norm_764f5b15458f_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市城管部门应当严格控制桥下空间占用行为，合理利用桥下空间资源，适当设置桥下空间的封闭围挡设施。 -/
def norm_764f5b15458f_55 : Norm := ⟨"市城管部门", "严格控制桥下空间占用行为，合理利用桥下空间资源，适当设置桥下空间的封闭围挡设施", .require⟩
theorem cases_764f5b15458f_55 : Cases norm_764f5b15458f_55 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　市城管部门应当建立、健全城市桥梁安全检测评估制度，定期组织专业检测机构对城市桥梁的安全检测评估。 -/
def norm_764f5b15458f_58 : Norm := ⟨"市城管部门", "建立、健全城市桥梁安全检测评估制度，定期组织专业检测机构对城市桥梁的安全检测评估", .require⟩
theorem cases_764f5b15458f_58 : Cases norm_764f5b15458f_58 .aligned .opposed := obligation _ _

/- 《哈尔滨市城市道路限制交通若干规定》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f6eeae251efa
-/
/- 原文节选　第六条　市公安交通管理部门应当对城市道路交通流量数据进行收集、分析。 -/
def norm_1f4e67c5cacd_6 : Norm := ⟨"市公安交通管理部门", "对城市道路交通流量数据进行收集、分析", .require⟩
theorem cases_1f4e67c5cacd_6 : Cases norm_1f4e67c5cacd_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市公安交通管理部门应当对限制交通实施效果组织评估，并根据评估结果，及时调整限制交通措施。 -/
def norm_1f4e67c5cacd_14 : Norm := ⟨"市公安交通管理部门", "对限制交通实施效果组织评估，并根据评估结果，及时调整限制交通措施", .require⟩
theorem cases_1f4e67c5cacd_14 : Cases norm_1f4e67c5cacd_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当每年向市人民代表大会常务委员会报告本规定执行情况、全年限制交通情况以及限制交通实施效果评估情况。 -/
def norm_1f4e67c5cacd_16 : Norm := ⟨"市人民政府", "每年向市人民代表大会常务委员会报告本规定执行情况、全年限制交通情况以及限制交通实施效果评估情况", .require⟩
theorem cases_1f4e67c5cacd_16 : Cases norm_1f4e67c5cacd_16 .aligned .opposed := obligation _ _

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
-/
/- 原文节选　第十四条　用人单位应当保障女职工职业卫生安全，减少职业病的发生，并按规定给女职工发放卫生费用。 -/
def norm_7cb2c352e524_14 : Norm := ⟨"用人单位", "保障女职工职业卫生安全，减少职业病的发生，并按规定给女职工发放卫生费用", .require⟩
theorem cases_7cb2c352e524_14 : Cases norm_7cb2c352e524_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　有条件的用人单位应当安排女职工进行妇科疾病检查，并承担费用。 -/
def norm_7cb2c352e524_16 : Norm := ⟨"有条件的用人单位", "安排女职工进行妇科疾病检查，并承担费用", .require⟩
theorem cases_7cb2c352e524_16 : Cases norm_7cb2c352e524_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　用人单位和公共场所管理单位应当采取措施预防和制止对妇女的性骚扰行为。 -/
def norm_7cb2c352e524_23 : Norm := ⟨"用人单位和公共场所管理单位", "采取措施预防和制止对妇女的性骚扰行为", .require⟩
theorem cases_7cb2c352e524_23 : Cases norm_7cb2c352e524_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　妇女儿童工作委员会应当根据需要，组织公安、司法行政、卫生、民政、妇女联合会等有关单位建立工作协调机制，为家庭暴力受害妇女提供法律援助、医疗救治、心理咨询等服务。 -/
def norm_7cb2c352e524_29 : Norm := ⟨"妇女儿童工作委员会", "根据需要，组织公安、司法行政、卫生、民政、妇女联合会等有关单位建立工作协调机制，为家庭暴力受害妇女提供法律援助、医疗救治、心理咨询等服务", .require⟩
theorem cases_7cb2c352e524_29 : Cases norm_7cb2c352e524_29 .aligned .opposed := obligation _ _

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
-/
/- 原文节选　第六条　学校应当开展食品安全、健康饮食相关知识教育，增强学生的食品安全意识，提高学生的健康素养。 -/
def norm_1d5d10721ebf_6 : Norm := ⟨"学校", "开展食品安全、健康饮食相关知识教育，增强学生的食品安全意识，提高学生的健康素养", .require⟩
theorem cases_1d5d10721ebf_6 : Cases norm_1d5d10721ebf_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市食品安全监督管理部门应当在政府网站公布集体用餐配送单位（以下称配餐单位）的量化分级食品安全管理等级，并告知市教育行政部门。 -/
def norm_1d5d10721ebf_10 : Norm := ⟨"市食品安全监督管理部门", "在政府网站公布集体用餐配送单位（以下称配餐单位）的量化分级食品安全管理等级，并告知市教育行政部门", .require⟩
theorem cases_1d5d10721ebf_10 : Cases norm_1d5d10721ebf_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　学校应当向家长公布量化分级食品安全管理为最高等级的配餐单位名单，组织家长投票选出三至五家配餐单位。 -/
def norm_1d5d10721ebf_11 : Norm := ⟨"学校", "向家长公布量化分级食品安全管理为最高等级的配餐单位名单，组织家长投票选出三至五家配餐单位", .require⟩
theorem cases_1d5d10721ebf_11 : Cases norm_1d5d10721ebf_11 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　配餐单位应当配备专用的密闭容器和车辆配送食品。 -/
def norm_1d5d10721ebf_18 : Norm := ⟨"配餐单位", "配备专用的密闭容器和车辆配送食品", .require⟩
theorem cases_1d5d10721ebf_18 : Cases norm_1d5d10721ebf_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当在每学期开学时，对学生的用餐方式进行调查，及时掌握学生由校外餐饮提供者提供餐食加工制作服务的情况，并向所在地食品安全监督管理、教育行政部门报告。 -/
def norm_1d5d10721ebf_19 : Norm := ⟨"学校", "在每学期开学时，对学生的用餐方式进行调查，及时掌握学生由校外餐饮提供者提供餐食加工制作服务的情况，并向所在地食品安全监督管理、教育行政部门报告", .require⟩
theorem cases_1d5d10721ebf_19 : Cases norm_1d5d10721ebf_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　食品安全监督管理部门应当对辖区内的学校食堂、配餐单位开展专项检查，重点检查从业人员健康证明、食品原料采购、食品加工制作、餐用具清洗消毒等内容，并采取不定期检查、随机抽查等方式，加强日常监管。 -/
def norm_1d5d10721ebf_20 : Norm := ⟨"食品安全监督管理部门", "对辖区内的学校食堂、配餐单位开展专项检查，重点检查从业人员健康证明、食品原料采购、食品加工制作、餐用具清洗消毒等内容，并采取不定期检查、随机抽查等方式，加强日常监管", .require⟩
theorem cases_1d5d10721ebf_20 : Cases norm_1d5d10721ebf_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　食品安全监督管理部门应当加强对学校周边食品经营者的监管，及时查处涉及食品安全的违法行为。 -/
def norm_1d5d10721ebf_21 : Norm := ⟨"食品安全监督管理部门", "加强对学校周边食品经营者的监管，及时查处涉及食品安全的违法行为", .require⟩
theorem cases_1d5d10721ebf_21 : Cases norm_1d5d10721ebf_21 .aligned .opposed := obligation _ _

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
-/
/- 原文节选　第八条　学校应当根据学生的年龄、性别和体质状况，采取适合学生特点的体育教学与运动形式，指导学生开展体育锻炼，激发运动兴趣，培养运动特长。 -/
def norm_a8eb9c3d8121_8 : Norm := ⟨"学校", "根据学生的年龄、性别和体质状况，采取适合学生特点的体育教学与运动形式，指导学生开展体育锻炼，激发运动兴趣，培养运动特长", .require⟩
theorem cases_a8eb9c3d8121_8 : Cases norm_a8eb9c3d8121_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　学校应当贯彻落实国家要求，利用体育课、课间活动等形式，保证学生每日综合体育活动时间不低于两小时。 -/
def norm_a8eb9c3d8121_9 : Norm := ⟨"学校", "贯彻落实国家要求，利用体育课、课间活动等形式，保证学生每日综合体育活动时间不低于两小时", .require⟩
theorem cases_a8eb9c3d8121_9 : Cases norm_a8eb9c3d8121_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　学校应当按照国家和省有关规定开设体育课，在保证现有体育课时的基础上，推行小学、初级中学、职业高中、普通中专每周五节体育课（含体育活动课），普通高中每周保障至少三节体育课（含体育活动课）。 -/
def norm_a8eb9c3d8121_10 : Norm := ⟨"学校", "按照国家和省有关规定开设体育课，在保证现有体育课时的基础上，推行小学、初级中学、职业高中、普通中专每周五节体育课（含体育活动课），普通高中每周保障至少三节体育课（含体育活动课）", .require⟩
theorem cases_a8eb9c3d8121_10 : Cases norm_a8eb9c3d8121_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　学校应当结合实际在冬季浇建校园冰场（冰道）或者雪道，开设冰雪体育课，开展滑冰、滑雪、冰球等冰雪体育教学和冰雪活动，使学生掌握至少一项冰雪运动基本技能。 -/
def norm_a8eb9c3d8121_13 : Norm := ⟨"学校", "结合实际在冬季浇建校园冰场（冰道）或者雪道，开设冰雪体育课，开展滑冰、滑雪、冰球等冰雪体育教学和冰雪活动，使学生掌握至少一项冰雪运动基本技能", .require⟩
theorem cases_a8eb9c3d8121_13 : Cases norm_a8eb9c3d8121_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当根据国家有关规定，组织学生开展军训活动，保证军训质量。 -/
def norm_a8eb9c3d8121_16 : Norm := ⟨"学校", "根据国家有关规定，组织学生开展军训活动，保证军训质量", .require⟩
theorem cases_a8eb9c3d8121_16 : Cases norm_a8eb9c3d8121_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　学校应当向学生传授科学用眼的知识和方法，每日组织学生至少开展两次视力保健活动，每学期至少进行一次学生视力状况检测。 -/
def norm_a8eb9c3d8121_17 : Norm := ⟨"学校", "向学生传授科学用眼的知识和方法，每日组织学生至少开展两次视力保健活动，每学期至少进行一次学生视力状况检测", .require⟩
theorem cases_a8eb9c3d8121_17 : Cases norm_a8eb9c3d8121_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　学校应当建立和完善学生健康体检制度，每年依托健康体检机构对学生进行健康体检，建立学生健康档案。 -/
def norm_a8eb9c3d8121_19 : Norm := ⟨"学校", "建立和完善学生健康体检制度，每年依托健康体检机构对学生进行健康体检，建立学生健康档案", .require⟩
theorem cases_a8eb9c3d8121_19 : Cases norm_a8eb9c3d8121_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当建立体育运动风险防控制度，制定体育运动伤害事故处理预案，开展体育安全教育，在组织学生进行体育活动时落实安全防护措施。 -/
def norm_a8eb9c3d8121_23 : Norm := ⟨"学校", "建立体育运动风险防控制度，制定体育运动伤害事故处理预案，开展体育安全教育，在组织学生进行体育活动时落实安全防护措施", .require⟩
theorem cases_a8eb9c3d8121_23 : Cases norm_a8eb9c3d8121_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　学校应当将理想信念教育、道德与法治教育、国家安全教育、国防教育等融入教学内容，弘扬爱国主义、集体主义、社会主义精神，培育家国情怀。 -/
def norm_a8eb9c3d8121_25 : Norm := ⟨"学校", "将理想信念教育、道德与法治教育、国家安全教育、国防教育等融入教学内容，弘扬爱国主义、集体主义、社会主义精神，培育家国情怀", .require⟩
theorem cases_a8eb9c3d8121_25 : Cases norm_a8eb9c3d8121_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　学校应当在学生开学初、寒暑假前、中考和高考前等时段加强学生心理健康监测，开展专题心理辅导，帮助学生调整心态、疏解压力。 -/
def norm_a8eb9c3d8121_29 : Norm := ⟨"学校", "在学生开学初、寒暑假前、中考和高考前等时段加强学生心理健康监测，开展专题心理辅导，帮助学生调整心态、疏解压力", .require⟩
theorem cases_a8eb9c3d8121_29 : Cases norm_a8eb9c3d8121_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当建立健全学伴互助体系，通过共产主义青年团、学生会、少年先锋队等组织和学生心理社团开展互助活动。 -/
def norm_a8eb9c3d8121_30 : Norm := ⟨"学校", "建立健全学伴互助体系，通过共产主义青年团、学生会、少年先锋队等组织和学生心理社团开展互助活动", .require⟩
theorem cases_a8eb9c3d8121_30 : Cases norm_a8eb9c3d8121_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级教育行政部门应当依托专业机构，按照有关规定组织辖区内学校选择适合学生年龄特点的心理健康测评工具，每年对学生至少开展一次心理健康测评，并为每位参评学生建立心理健康档案，指导学校科学运用测评结果，对可能存在心理问题的学生进行跟踪关注。 -/
def norm_a8eb9c3d8121_31 : Norm := ⟨"县级教育行政部门", "依托专业机构，按照有关规定组织辖区内学校选择适合学生年龄特点的心理健康测评工具，每年对学生至少开展一次心理健康测评，并为每位参评学生建立心理健康档案，指导学校科学运用测评结果，对可能存在心理问题的学生进行跟踪关注", .require⟩
theorem cases_a8eb9c3d8121_31 : Cases norm_a8eb9c3d8121_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　卫生健康部门应当会同教育行政部门组建学生心理健康专家团队，加强对学生常见心理问题和心理障碍的分析研究，为学校开展心理健康教育工作提供培训和技术指导，协助学校开展心理危机干预等工作。 -/
def norm_a8eb9c3d8121_32 : Norm := ⟨"卫生健康部门", "会同教育行政部门组建学生心理健康专家团队，加强对学生常见心理问题和心理障碍的分析研究，为学校开展心理健康教育工作提供培训和技术指导，协助学校开展心理危机干预等工作", .require⟩
theorem cases_a8eb9c3d8121_32 : Cases norm_a8eb9c3d8121_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　学校应当综合考虑在校学生人数等因素，按照相关标准和要求设立心理辅导室，设置学生心理信箱。 -/
def norm_a8eb9c3d8121_34 : Norm := ⟨"学校", "综合考虑在校学生人数等因素，按照相关标准和要求设立心理辅导室，设置学生心理信箱", .require⟩
theorem cases_a8eb9c3d8121_34 : Cases norm_a8eb9c3d8121_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　学校应当创造有利于学生健康成长的校园环境，促进建立相互尊重、平等和睦的师生、同学关系。 -/
def norm_a8eb9c3d8121_39 : Norm := ⟨"学校", "创造有利于学生健康成长的校园环境，促进建立相互尊重、平等和睦的师生、同学关系", .require⟩
theorem cases_a8eb9c3d8121_39 : Cases norm_a8eb9c3d8121_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　学校应当将师德师风融入教师教育培训内容，建立教师师德信用记录，完善教师师德考评制度，将师德考评结果作为教师年度考核、职称评定、表彰奖励的重要依据，体现奖优罚劣。 -/
def norm_a8eb9c3d8121_40 : Norm := ⟨"学校", "将师德师风融入教师教育培训内容，建立教师师德信用记录，完善教师师德考评制度，将师德考评结果作为教师年度考核、职称评定、表彰奖励的重要依据，体现奖优罚劣", .require⟩
theorem cases_a8eb9c3d8121_40 : Cases norm_a8eb9c3d8121_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　学校应当落实食品安全管理责任，安排专门人员负责学校食品安全管理工作，确保校园食品和饮用水安全。 -/
def norm_a8eb9c3d8121_44 : Norm := ⟨"学校", "落实食品安全管理责任，安排专门人员负责学校食品安全管理工作，确保校园食品和饮用水安全", .require⟩
theorem cases_a8eb9c3d8121_44 : Cases norm_a8eb9c3d8121_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　学校应当按照有关规定配备卫生技术人员或者保健教师，与医疗机构、疾病预防控制机构合作，共同做好学生传染病、常见疾病的预防和控制。 -/
def norm_a8eb9c3d8121_45 : Norm := ⟨"学校", "按照有关规定配备卫生技术人员或者保健教师，与医疗机构、疾病预防控制机构合作，共同做好学生传染病、常见疾病的预防和控制", .require⟩
theorem cases_a8eb9c3d8121_45 : Cases norm_a8eb9c3d8121_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　学校应当做好突发公共卫生事件以及学生极端心理危机事件的预防控制工作，依法制定应急工作预案，建立健全应急处置机制，定期组织演练。 -/
def norm_a8eb9c3d8121_46 : Norm := ⟨"学校", "做好突发公共卫生事件以及学生极端心理危机事件的预防控制工作，依法制定应急工作预案，建立健全应急处置机制，定期组织演练", .require⟩
theorem cases_a8eb9c3d8121_46 : Cases norm_a8eb9c3d8121_46 .aligned .opposed := obligation _ _

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
-/
/- 原文节选　第四条　市人民政府应当将客运出租汽车行业发展纳入本市综合交通运输体系发展规划，建立客运出租汽车管理综合协调机制，统筹发展巡游车和网约车，促进业态融合，构建多样化、差异化出行体系，维护公平竞争的市场秩序。 -/
def norm_cde91cab2cd8_4 : Norm := ⟨"市人民政府", "将客运出租汽车行业发展纳入本市综合交通运输体系发展规划，建立客运出租汽车管理综合协调机制，统筹发展巡游车和网约车，促进业态融合，构建多样化、差异化出行体系，维护公平竞争的市场秩序", .require⟩
theorem cases_cde91cab2cd8_4 : Cases norm_cde91cab2cd8_4 .aligned .opposed := obligation _ _

/- 原文节选　第八条　客运出租汽车行业协会应当加强行业自律，依法参与行业治理，化解行业矛盾，维护行业经营者及从业人员的合法权益，促进行业健康发展。 -/
def norm_cde91cab2cd8_8 : Norm := ⟨"客运出租汽车行业协会", "加强行业自律，依法参与行业治理，化解行业矛盾，维护行业经营者及从业人员的合法权益，促进行业健康发展", .require⟩
theorem cases_cde91cab2cd8_8 : Cases norm_cde91cab2cd8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　巡游车个体经营者应当直接从事巡游车经营活动，并实行委托管理。 -/
def norm_cde91cab2cd8_12 : Norm := ⟨"巡游车个体经营者", "直接从事巡游车经营活动，并实行委托管理", .require⟩
theorem cases_cde91cab2cd8_12 : Cases norm_cde91cab2cd8_12 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　交通运输部门应当加强对客运出租汽车营运情况的监督检查，及时制止和查处扰乱客运出租汽车市场秩序的行为。 -/
def norm_cde91cab2cd8_38 : Norm := ⟨"交通运输部门", "加强对客运出租汽车营运情况的监督检查，及时制止和查处扰乱客运出租汽车市场秩序的行为", .require⟩
theorem cases_cde91cab2cd8_38 : Cases norm_cde91cab2cd8_38 .aligned .opposed := obligation _ _

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
-/
/- 原文节选　第二十一条　民政部门应当建设智慧健康养老服务综合信息系统平台，依托居家养老服务设施，推进养老补贴、养老服务、行业监管信息化，实现老年人信息的动态管理。 -/
def norm_4e8c88a4fc02_21 : Norm := ⟨"民政部门", "建设智慧健康养老服务综合信息系统平台，依托居家养老服务设施，推进养老补贴、养老服务、行业监管信息化，实现老年人信息的动态管理", .require⟩
theorem cases_4e8c88a4fc02_21 : Cases norm_4e8c88a4fc02_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当及时制定居家养老服务设施配建、移交和使用等相关实施办法以及鼓励政策，并与本条例配套实施。 -/
def norm_4e8c88a4fc02_24 : Norm := ⟨"市人民政府", "及时制定居家养老服务设施配建、移交和使用等相关实施办法以及鼓励政策，并与本条例配套实施", .require⟩
theorem cases_4e8c88a4fc02_24 : Cases norm_4e8c88a4fc02_24 .aligned .opposed := obligation _ _

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
-/
/- 原文节选　第五条　市建设主管部门应当编制本市散装水泥、预拌混凝土发展应用规划和年度计划，并组织实施。 -/
def norm_09fb2516b39b_5 : Norm := ⟨"市建设主管部门", "编制本市散装水泥、预拌混凝土发展应用规划和年度计划，并组织实施", .require⟩
theorem cases_09fb2516b39b_5 : Cases norm_09fb2516b39b_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市建设主管部门应当将散装水泥的运输、销售、统计和预拌混凝土的生产、质量、运输、使用、统计等关键环节的监管，纳入散装水泥行业智能信息化管理平台，实行智能动态监管。 -/
def norm_09fb2516b39b_7 : Norm := ⟨"市建设主管部门", "将散装水泥的运输、销售、统计和预拌混凝土的生产、质量、运输、使用、统计等关键环节的监管，纳入散装水泥行业智能信息化管理平台，实行智能动态监管", .require⟩
theorem cases_09fb2516b39b_7 : Cases norm_09fb2516b39b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市建设主管部门应当会同市有关部门，根据城市发展规划，按照供需平衡、分布合理、符合环境保护要求的原则，编制本市预拌混凝土生产企业搅拌站布局方案。 -/
def norm_09fb2516b39b_12 : Norm := ⟨"市建设主管部门", "会同市有关部门，根据城市发展规划，按照供需平衡、分布合理、符合环境保护要求的原则，编制本市预拌混凝土生产企业搅拌站布局方案", .require⟩
theorem cases_09fb2516b39b_12 : Cases norm_09fb2516b39b_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　预拌混凝土生产企业应当推广先进技术，加强管理，降低产品成本，提高产品质量。 -/
def norm_09fb2516b39b_15 : Norm := ⟨"预拌混凝土生产企业", "推广先进技术，加强管理，降低产品成本，提高产品质量", .require⟩
theorem cases_09fb2516b39b_15 : Cases norm_09fb2516b39b_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设主管部门应当按照有关规定，对预拌混凝土生产企业实行信用管理，建立信用档案，并向社会公布企业的信用情况。 -/
def norm_09fb2516b39b_16 : Norm := ⟨"建设主管部门", "按照有关规定，对预拌混凝土生产企业实行信用管理，建立信用档案，并向社会公布企业的信用情况", .require⟩
theorem cases_09fb2516b39b_16 : Cases norm_09fb2516b39b_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　工程监理单位应当按照有关法律、法规规定及设计文件要求对建设工程使用预拌混凝土的施工过程进行监理，对涉及建筑工程结构安全的地基基础和主体结构等关键部位和工序的混凝土施工实行旁站监理。 -/
def norm_09fb2516b39b_18 : Norm := ⟨"工程监理单位", "按照有关法律、法规规定及设计文件要求对建设工程使用预拌混凝土的施工过程进行监理，对涉及建筑工程结构安全的地基基础和主体结构等关键部位和工序的混凝土施工实行旁站监理", .require⟩
theorem cases_09fb2516b39b_18 : Cases norm_09fb2516b39b_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　建设主管部门应当对散装水泥和预拌混凝土的生产、经销、运输、使用情况进行监督检查。 -/
def norm_09fb2516b39b_24 : Norm := ⟨"建设主管部门", "对散装水泥和预拌混凝土的生产、经销、运输、使用情况进行监督检查", .require⟩
theorem cases_09fb2516b39b_24 : Cases norm_09fb2516b39b_24 .aligned .opposed := obligation _ _

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
-/
/- 原文节选　第三十条　市建设行政主管部门应当按照国家和省的有关规定对建设、勘察、设计、施工、中介服务单位及其执业人员和评标专业人员实行信用管理制度，建立信用档案系统。 -/
def norm_8b7cb6ae18ec_30 : Norm := ⟨"市建设行政主管部门", "按照国家和省的有关规定对建设、勘察、设计、施工、中介服务单位及其执业人员和评标专业人员实行信用管理制度，建立信用档案系统", .require⟩
theorem cases_8b7cb6ae18ec_30 : Cases norm_8b7cb6ae18ec_30 .aligned .opposed := obligation _ _

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
-/
/- 原文节选　第七条　市住房和城乡建设主管部门应当建立房地产经纪网上管理和服务平台。 -/
def norm_149080b38a14_7 : Norm := ⟨"市住房和城乡建设主管部门", "建立房地产经纪网上管理和服务平台", .require⟩
theorem cases_149080b38a14_7 : Cases norm_149080b38a14_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　住房和城乡建设主管部门应当建立健全房地产经纪机构和房地产经纪从业人员信用评价体系，依法向市信用信息共享平台提供信用评价结果，并向社会公布。 -/
def norm_149080b38a14_8 : Norm := ⟨"住房和城乡建设主管部门", "建立健全房地产经纪机构和房地产经纪从业人员信用评价体系，依法向市信用信息共享平台提供信用评价结果，并向社会公布", .require⟩
theorem cases_149080b38a14_8 : Cases norm_149080b38a14_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　房地产经纪行业协会应当按照章程履行自律管理职责，接受住房和城乡建设主管部门的业务指导和监督，开展行业教育，建立争议调解机制。 -/
def norm_149080b38a14_9 : Norm := ⟨"房地产经纪行业协会", "按照章程履行自律管理职责，接受住房和城乡建设主管部门的业务指导和监督，开展行业教育，建立争议调解机制", .require⟩
theorem cases_149080b38a14_9 : Cases norm_149080b38a14_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　房地产经纪从业人员应当如实告知贷款购房人商业银行的贷款条件、贷款利率、最低首付款比例等信息，由购房人自主选择贷款银行。 -/
def norm_149080b38a14_22 : Norm := ⟨"房地产经纪从业人员", "如实告知贷款购房人商业银行的贷款条件、贷款利率、最低首付款比例等信息，由购房人自主选择贷款银行", .require⟩
theorem cases_149080b38a14_22 : Cases norm_149080b38a14_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　房地产经纪机构应当及时协助房屋交易当事人签订存量房买卖合同，提供办理不动产转移登记咨询服务。 -/
def norm_149080b38a14_24 : Norm := ⟨"房地产经纪机构", "及时协助房屋交易当事人签订存量房买卖合同，提供办理不动产转移登记咨询服务", .require⟩
theorem cases_149080b38a14_24 : Cases norm_149080b38a14_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　网络交易平台经营者应当定期维护所发布的房源信息，及时整合重复的房源信息。 -/
def norm_149080b38a14_31 : Norm := ⟨"网络交易平台经营者", "定期维护所发布的房源信息，及时整合重复的房源信息", .require⟩
theorem cases_149080b38a14_31 : Cases norm_149080b38a14_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　住房和城乡建设主管部门应当通过房地产经纪网上管理和服务平台公示房地产经纪机构备案信息、房地产经纪从业人员实名登记信息、房地产经纪机构和房地产经纪从业人员信用信息，为房屋交易当事人提供存量房买卖资金监管、不动产转移登记、房屋抵押登记等信息查询服务。 -/
def norm_149080b38a14_33 : Norm := ⟨"住房和城乡建设主管部门", "通过房地产经纪网上管理和服务平台公示房地产经纪机构备案信息、房地产经纪从业人员实名登记信息、房地产经纪机构和房地产经纪从业人员信用信息，为房屋交易当事人提供存量房买卖资金监管、不动产转移登记、房屋抵押登记等信息查询服务", .require⟩
theorem cases_149080b38a14_33 : Cases norm_149080b38a14_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　房屋交易当事人应当委托商业银行（以下称受托银行）进行存量房买卖资金监管，与其签订存量房买卖资金监管协议，并通过房地产经纪网上管理和服务平台进行监管资金到账确认。 -/
def norm_149080b38a14_35 : Norm := ⟨"房屋交易当事人", "委托商业银行（以下称受托银行）进行存量房买卖资金监管，与其签订存量房买卖资金监管协议，并通过房地产经纪网上管理和服务平台进行监管资金到账确认", .require⟩
theorem cases_149080b38a14_35 : Cases norm_149080b38a14_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　金融服务主管部门应当协调金融监管部门，加强对商业银行存量房买卖资金监管工作的指导。 -/
def norm_149080b38a14_38 : Norm := ⟨"金融服务主管部门", "协调金融监管部门，加强对商业银行存量房买卖资金监管工作的指导", .require⟩
theorem cases_149080b38a14_38 : Cases norm_149080b38a14_38 .aligned .opposed := obligation _ _

/- 《哈尔滨市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cbd7c3380b
-/
/- 原文节选　第十二条　建设单位应当按照法律、法规规定和合同约定，在保修范围和保修期限内承担房屋保修责任。 -/
def norm_5c720787244a_12 : Norm := ⟨"建设单位", "按照法律、法规规定和合同约定，在保修范围和保修期限内承担房屋保修责任", .require⟩
theorem cases_5c720787244a_12 : Cases norm_5c720787244a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　区县（市）住房和城乡建设主管部门应当对本辖区内房屋使用安全情况进行检查，发现房屋存在安全隐患的，及时告知房屋使用安全责任人，并督促房屋使用安全责任人及时采取必要措施消除隐患。 -/
def norm_5c720787244a_13 : Norm := ⟨"区县（市）住房和城乡建设主管部门", "对本辖区内房屋使用安全情况进行检查，发现房屋存在安全隐患的，及时告知房屋使用安全责任人，并督促房屋使用安全责任人及时采取必要措施消除隐患", .require⟩
theorem cases_5c720787244a_13 : Cases norm_5c720787244a_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　区县（市）住房和城乡建设主管部门应当建立危险房屋档案，登记房屋使用安全责任人、房屋安全隐患的基本状况、危险房屋维修加固等相关信息。 -/
def norm_5c720787244a_27 : Norm := ⟨"区县（市）住房和城乡建设主管部门", "建立危险房屋档案，登记房屋使用安全责任人、房屋安全隐患的基本状况、危险房屋维修加固等相关信息", .require⟩
theorem cases_5c720787244a_27 : Cases norm_5c720787244a_27 .aligned .opposed := obligation _ _

/- 《哈尔滨市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761d856e2f4ab1
-/
/- 原文节选　第五条　各级人民政府应当建设公平竞争、规范有序的技术市场环境，引导技术市场健康发展。 -/
def norm_4bb0702fabce_5 : Norm := ⟨"各级人民政府", "建设公平竞争、规范有序的技术市场环境，引导技术市场健康发展", .require⟩
theorem cases_4bb0702fabce_5 : Cases norm_4bb0702fabce_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　技术交易中介服务机构应当依法登记注册，依照法律、法规以及行业规范开展技术交易服务活动。 -/
def norm_4bb0702fabce_17 : Norm := ⟨"技术交易中介服务机构", "依法登记注册，依照法律、法规以及行业规范开展技术交易服务活动", .require⟩
theorem cases_4bb0702fabce_17 : Cases norm_4bb0702fabce_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　技术市场各类同业协会应当依据协会章程开展活动，并对会员进行职业道德、行为规范以及执业技能等自律性管理，提供技术交易信用服务，定期公布技术交易当事人的信誉信息。 -/
def norm_4bb0702fabce_18 : Norm := ⟨"技术市场各类同业协会", "依据协会章程开展活动，并对会员进行职业道德、行为规范以及执业技能等自律性管理，提供技术交易信用服务，定期公布技术交易当事人的信誉信息", .require⟩
theorem cases_4bb0702fabce_18 : Cases norm_4bb0702fabce_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市科学技术行政部门应当建设技术市场信息网络平台，收集、发布技术成果供求信息，拓宽信息渠道，实现信息资源共享。 -/
def norm_4bb0702fabce_19 : Norm := ⟨"市科学技术行政部门", "建设技术市场信息网络平台，收集、发布技术成果供求信息，拓宽信息渠道，实现信息资源共享", .require⟩
theorem cases_4bb0702fabce_19 : Cases norm_4bb0702fabce_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市科学技术行政部门应当定期进行技术市场的统计和分析，为政府制定政策提供依据。 -/
def norm_4bb0702fabce_20 : Norm := ⟨"市科学技术行政部门", "定期进行技术市场的统计和分析，为政府制定政策提供依据", .require⟩
theorem cases_4bb0702fabce_20 : Cases norm_4bb0702fabce_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市科学技术行政部门应当安排资金，用于组织技术交流、交易活动和技术市场的基础性建设，支持技术市场发展。 -/
def norm_4bb0702fabce_21 : Norm := ⟨"市科学技术行政部门", "安排资金，用于组织技术交流、交易活动和技术市场的基础性建设，支持技术市场发展", .require⟩
theorem cases_4bb0702fabce_21 : Cases norm_4bb0702fabce_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　技术合同认定登记机构不得从事任何经营活动。 -/
def norm_4bb0702fabce_23 : Norm := ⟨"技术合同认定登记机构", "从事任何经营活动", .forbid⟩
theorem cases_4bb0702fabce_23 : Cases norm_4bb0702fabce_23 .opposed .aligned := prohibition _ _

/- 《哈尔滨市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b647ebe5945
-/
/- 原文节选　第六条　市人民政府应当建立停车场管理协调机制，解决停车场规划、建设、使用、管理中的重大问题。 -/
def norm_5bb1250bb6e6_6 : Norm := ⟨"市人民政府", "建立停车场管理协调机制，解决停车场规划、建设、使用、管理中的重大问题", .require⟩
theorem cases_5bb1250bb6e6_6 : Cases norm_5bb1250bb6e6_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府应当将停车场建设纳入城市总体规划，保障对公共停车场的用地供给和资金投入。 -/
def norm_5bb1250bb6e6_8 : Norm := ⟨"市人民政府", "将停车场建设纳入城市总体规划，保障对公共停车场的用地供给和资金投入", .require⟩
theorem cases_5bb1250bb6e6_8 : Cases norm_5bb1250bb6e6_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市自然资源和规划管理部门应当会同市公安机关交通管理、住房和城乡建设等管理部门，依据城市综合交通规划编制停车场专项规划，报市人民政府批准后实施。 -/
def norm_5bb1250bb6e6_9 : Norm := ⟨"市自然资源和规划管理部门", "会同市公安机关交通管理、住房和城乡建设等管理部门，依据城市综合交通规划编制停车场专项规划，报市人民政府批准后实施", .require⟩
theorem cases_5bb1250bb6e6_9 : Cases norm_5bb1250bb6e6_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市住房和城乡建设管理部门应当根据停车场专项规划，编制停车场年度建设计划，列入年度城建重点工程及维护改造建设计划。 -/
def norm_5bb1250bb6e6_12 : Norm := ⟨"市住房和城乡建设管理部门", "根据停车场专项规划，编制停车场年度建设计划，列入年度城建重点工程及维护改造建设计划", .require⟩
theorem cases_5bb1250bb6e6_12 : Cases norm_5bb1250bb6e6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市自然资源和规划管理部门应当会同市公安机关交通管理、住房和城乡建设等管理部门，结合本市停车需求情况，制定停车场配建标准，报市人民政府批准后实施。 -/
def norm_5bb1250bb6e6_13 : Norm := ⟨"市自然资源和规划管理部门", "会同市公安机关交通管理、住房和城乡建设等管理部门，结合本市停车需求情况，制定停车场配建标准，报市人民政府批准后实施", .require⟩
theorem cases_5bb1250bb6e6_13 : Cases norm_5bb1250bb6e6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市公安机关交通管理部门应当根据国家有关规定，按照各类停车场需要具备的设施条件，制定各类停车场管理规范。 -/
def norm_5bb1250bb6e6_14 : Norm := ⟨"市公安机关交通管理部门", "根据国家有关规定，按照各类停车场需要具备的设施条件，制定各类停车场管理规范", .require⟩
theorem cases_5bb1250bb6e6_14 : Cases norm_5bb1250bb6e6_14 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　停车场经营者应当按照收费标准收取停车服务费，使用由税务部门统一印制的发票。 -/
def norm_5bb1250bb6e6_42 : Norm := ⟨"停车场经营者", "按照收费标准收取停车服务费，使用由税务部门统一印制的发票", .require⟩
theorem cases_5bb1250bb6e6_42 : Cases norm_5bb1250bb6e6_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市公安机关交通管理部门应当定期向社会公告停车场的具体位置、泊位数量和收费标准等信息。 -/
def norm_5bb1250bb6e6_43 : Norm := ⟨"市公安机关交通管理部门", "定期向社会公告停车场的具体位置、泊位数量和收费标准等信息", .require⟩
theorem cases_5bb1250bb6e6_43 : Cases norm_5bb1250bb6e6_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市公安机关交通管理部门应当组织全市公共停车信息系统建设和运行，推广应用停车诱导、自动计时收费系统等信息化、智能化手段管理停车场。 -/
def norm_5bb1250bb6e6_44 : Norm := ⟨"市公安机关交通管理部门", "组织全市公共停车信息系统建设和运行，推广应用停车诱导、自动计时收费系统等信息化、智能化手段管理停车场", .require⟩
theorem cases_5bb1250bb6e6_44 : Cases norm_5bb1250bb6e6_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市公安机关交通管理部门及有关管理部门应当建立健全停车场管理工作信息共享、监管联动机制和查处违法行为信息抄告反馈制度等监督机制，依法对停车场规划、建设、使用、管理进行监督检查。 -/
def norm_5bb1250bb6e6_45 : Norm := ⟨"市公安机关交通管理部门及有关管理部门", "建立健全停车场管理工作信息共享、监管联动机制和查处违法行为信息抄告反馈制度等监督机制，依法对停车场规划、建设、使用、管理进行监督检查", .require⟩
theorem cases_5bb1250bb6e6_45 : Cases norm_5bb1250bb6e6_45 .aligned .opposed := obligation _ _

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
-/
/- 原文节选　第五条　市人民政府应当将松花江新发饮用水水源保护纳入国民经济和社会发展规划、国土空间规划、生态环境保护规划，建立水源保护工作协调机制，健全水源保护责任考评体系，保障水源保护资金投入。 -/
def norm_56d712278cb2_5 : Norm := ⟨"市人民政府", "将松花江新发饮用水水源保护纳入国民经济和社会发展规划、国土空间规划、生态环境保护规划，建立水源保护工作协调机制，健全水源保护责任考评体系，保障水源保护资金投入", .require⟩
theorem cases_56d712278cb2_5 : Cases norm_56d712278cb2_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市生态环境主管部门应当开展松花江新发饮用水水源保护区规范化建设，在饮用水水源保护区边界设立明确的地理界标和明显的警示标志，在水源一级保护区周边人类活动频繁的区域设置隔离防护设施，在取水口安装视频监控设备。 -/
def norm_56d712278cb2_9 : Norm := ⟨"市生态环境主管部门", "开展松花江新发饮用水水源保护区规范化建设，在饮用水水源保护区边界设立明确的地理界标和明显的警示标志，在水源一级保护区周边人类活动频繁的区域设置隔离防护设施，在取水口安装视频监控设备", .require⟩
theorem cases_56d712278cb2_9 : Cases norm_56d712278cb2_9 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当建立水源生态保护补偿机制，明确生态保护补偿对象、标准和方式。 -/
def norm_56d712278cb2_16 : Norm := ⟨"市人民政府", "建立水源生态保护补偿机制，明确生态保护补偿对象、标准和方式", .require⟩
theorem cases_56d712278cb2_16 : Cases norm_56d712278cb2_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市生态环境主管部门应当定期对松花江新发饮用水水源保护区的环境状况和污染风险进行调查评估，筛查可能存在的污染风险因素，并会同道里区、双城区人民政府和市人民政府有关部门采取有效的污染防治措施。 -/
def norm_56d712278cb2_20 : Norm := ⟨"市生态环境主管部门", "定期对松花江新发饮用水水源保护区的环境状况和污染风险进行调查评估，筛查可能存在的污染风险因素，并会同道里区、双城区人民政府和市人民政府有关部门采取有效的污染防治措施", .require⟩
theorem cases_56d712278cb2_20 : Cases norm_56d712278cb2_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当与绥化市人民政府协商建立松花江新发饮用水水源保护合作机制，协调解决规划统筹、建设协商、应急联动、行政执法等重大事项，并明确具体部门承担日常工作。 -/
def norm_56d712278cb2_25 : Norm := ⟨"市人民政府", "与绥化市人民政府协商建立松花江新发饮用水水源保护合作机制，协调解决规划统筹、建设协商、应急联动、行政执法等重大事项，并明确具体部门承担日常工作", .require⟩
theorem cases_56d712278cb2_25 : Cases norm_56d712278cb2_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当与绥化市人民政府协商建立健全信息共享平台，共享应急联动和行政执法等信息，实行信息共享、动态化监管。 -/
def norm_56d712278cb2_27 : Norm := ⟨"市人民政府", "与绥化市人民政府协商建立健全信息共享平台，共享应急联动和行政执法等信息，实行信息共享、动态化监管", .require⟩
theorem cases_56d712278cb2_27 : Cases norm_56d712278cb2_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民代表大会常务委员会应当与绥化市人民代表大会常务委员会协商建立监督协作机制，协同开展执法检查、视察、专题调查研究等活动，加强对松花江新发饮用水水源保护法律法规实施情况的监督。 -/
def norm_56d712278cb2_28 : Norm := ⟨"市人民代表大会常务委员会", "与绥化市人民代表大会常务委员会协商建立监督协作机制，协同开展执法检查、视察、专题调查研究等活动，加强对松花江新发饮用水水源保护法律法规实施情况的监督", .require⟩
theorem cases_56d712278cb2_28 : Cases norm_56d712278cb2_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当与松花江新发饮用水水源保护区上游非本行政区域城市人民政府协商建立水生态环境保护协调机制。 -/
def norm_56d712278cb2_29 : Norm := ⟨"市人民政府", "与松花江新发饮用水水源保护区上游非本行政区域城市人民政府协商建立水生态环境保护协调机制", .require⟩
theorem cases_56d712278cb2_29 : Cases norm_56d712278cb2_29 .aligned .opposed := obligation _ _

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
-/
/- 原文节选　第十六条　市人民政府应当借助哈尔滨国际经济贸易洽谈会、东北亚文化艺术创意设计博览会等国际博览会、交易会、文化艺术交流会、学术研讨会等，吸引游客前来洽谈贸易、观光旅游，开发特色会展旅游产品，促进会展旅游专业化、国际化、精品化发展。 -/
def norm_f97717d27600_16 : Norm := ⟨"市人民政府", "借助哈尔滨国际经济贸易洽谈会、东北亚文化艺术创意设计博览会等国际博览会、交易会、文化艺术交流会、学术研讨会等，吸引游客前来洽谈贸易、观光旅游，开发特色会展旅游产品，促进会展旅游专业化、国际化、精品化发展", .require⟩
theorem cases_f97717d27600_16 : Cases norm_f97717d27600_16 .aligned .opposed := obligation _ _

/- 《哈尔滨市查处假冒巡游出租汽车若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168273e5ef20132
-/
/- 原文节选　第四条　交通运输行政主管部门应当建立假冒巡游出租汽车举报制度，公布举报电话、电子邮箱等举报方式。 -/
def norm_274815285f86_4 : Norm := ⟨"交通运输行政主管部门", "建立假冒巡游出租汽车举报制度，公布举报电话、电子邮箱等举报方式", .require⟩
theorem cases_274815285f86_4 : Cases norm_274815285f86_4 .aligned .opposed := obligation _ _

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
-/
/- 原文节选　第十六条　学校应当对教师、学生及其监护人进行交通安全教育，向学生讲解校车安全乘坐知识和校车安全事故应急处理技能，并定期组织校车安全事故应急处置演练。 -/
def norm_ed2472ebe6fb_16 : Norm := ⟨"学校", "对教师、学生及其监护人进行交通安全教育，向学生讲解校车安全乘坐知识和校车安全事故应急处理技能，并定期组织校车安全事故应急处置演练", .require⟩
theorem cases_ed2472ebe6fb_16 : Cases norm_ed2472ebe6fb_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　教育部门应当会同公安机关交通管理、交通运输、应急管理等有关部门建立健全校车安全管理信息共享机制、工作会商机制和联合检查机制，及时通报校车交通安全违法行为、交通事故信息以及其他相关工作情况。 -/
def norm_ed2472ebe6fb_17 : Norm := ⟨"教育部门", "会同公安机关交通管理、交通运输、应急管理等有关部门建立健全校车安全管理信息共享机制、工作会商机制和联合检查机制，及时通报校车交通安全违法行为、交通事故信息以及其他相关工作情况", .require⟩
theorem cases_ed2472ebe6fb_17 : Cases norm_ed2472ebe6fb_17 .aligned .opposed := obligation _ _

/- 《哈尔滨市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9dec6f13645
-/
/- 原文节选　第十六条　各级各类档案馆和各单位档案机构应当配置适宜档案安全保存的专门库房和必要设施，防止档案破损、褪变、霉变或者散失。 -/
def norm_0dff670eab84_16 : Norm := ⟨"各级各类档案馆和各单位档案机构", "配置适宜档案安全保存的专门库房和必要设施，防止档案破损、褪变、霉变或者散失", .require⟩
theorem cases_0dff670eab84_16 : Cases norm_0dff670eab84_16 .aligned .opposed := obligation _ _

/- 《哈尔滨市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768416cfe4035c
-/
/- 原文节选　第四条　各级人民政府应当把殡葬事业发展纳入国民经济和社会发展计划，合理安排殡葬设施建设用地和资金，适应殡葬改革的需要。 -/
def norm_1b7ca53c8619_4 : Norm := ⟨"各级人民政府", "把殡葬事业发展纳入国民经济和社会发展计划，合理安排殡葬设施建设用地和资金，适应殡葬改革的需要", .require⟩
theorem cases_1b7ca53c8619_4 : Cases norm_1b7ca53c8619_4 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公墓经营单位应当加强墓地的绿化、美化建设，创造整洁优美的环境。 -/
def norm_1b7ca53c8619_21 : Norm := ⟨"公墓经营单位", "加强墓地的绿化、美化建设，创造整洁优美的环境", .require⟩
theorem cases_1b7ca53c8619_21 : Cases norm_1b7ca53c8619_21 .aligned .opposed := obligation _ _

/- 《哈尔滨市民营企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c20fa656a1797
-/
/- 原文节选　第四条　市和区县（市）人民政府应当建立民营企业促进工作协调机制，统筹政策制定，督促检查政策落实，协调解决促进民营企业发展中的重大问题。 -/
def norm_afde33c0db01_4 : Norm := ⟨"市和区县（市）人民政府", "建立民营企业促进工作协调机制，统筹政策制定，督促检查政策落实，协调解决促进民营企业发展中的重大问题", .require⟩
theorem cases_afde33c0db01_4 : Cases norm_afde33c0db01_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　民营企业应当强化和创新管理，推进现代企业制度建设，完善企业治理结构，规范经营行为，建立健全企业决策机制，形成有效内部监督和风险防控机制，促进企业健康可持续发展。 -/
def norm_afde33c0db01_7 : Norm := ⟨"民营企业", "强化和创新管理，推进现代企业制度建设，完善企业治理结构，规范经营行为，建立健全企业决策机制，形成有效内部监督和风险防控机制，促进企业健康可持续发展", .require⟩
theorem cases_afde33c0db01_7 : Cases norm_afde33c0db01_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市和区县（市）人民政府应当实施国家的市场准入负面清单制度。 -/
def norm_afde33c0db01_8 : Norm := ⟨"市和区县（市）人民政府", "实施国家的市场准入负面清单制度", .require⟩
theorem cases_afde33c0db01_8 : Cases norm_afde33c0db01_8 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市和县（市）人民政府及其有关部门应当结合实际制定人才政策，为民营企业引进、留住、用好人才提供职称、住房、落户、子女入学和配偶就业等支持。 -/
def norm_afde33c0db01_15 : Norm := ⟨"市和县（市）人民政府及其有关部门", "结合实际制定人才政策，为民营企业引进、留住、用好人才提供职称、住房、落户、子女入学和配偶就业等支持", .require⟩
theorem cases_afde33c0db01_15 : Cases norm_afde33c0db01_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当制定激励政策，推动金融机构提高民营企业融资各环节效率。 -/
def norm_afde33c0db01_18 : Norm := ⟨"市人民政府", "制定激励政策，推动金融机构提高民营企业融资各环节效率", .require⟩
theorem cases_afde33c0db01_18 : Cases norm_afde33c0db01_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市和区县（市）人民政府应当推动建立银企对接机制，定期发布民营企业融资需求，通过召开线上线下银企对接会、座谈会、项目推荐会，实现银企良性互动。 -/
def norm_afde33c0db01_19 : Norm := ⟨"市和区县（市）人民政府", "推动建立银企对接机制，定期发布民营企业融资需求，通过召开线上线下银企对接会、座谈会、项目推荐会，实现银企良性互动", .require⟩
theorem cases_afde33c0db01_19 : Cases norm_afde33c0db01_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市营商环境监督部门应当建立企业服务综合平台，归集共享各类数据，为民营企业提供政策推送与指导等服务，统一受理民营企业的政务咨询和投诉举报。 -/
def norm_afde33c0db01_24 : Norm := ⟨"市营商环境监督部门", "建立企业服务综合平台，归集共享各类数据，为民营企业提供政策推送与指导等服务，统一受理民营企业的政务咨询和投诉举报", .require⟩
theorem cases_afde33c0db01_24 : Cases norm_afde33c0db01_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市和区县（市）人民政府应当建立服务民营企业直通车机制，由政府负责人牵头推进单一职能部门无法解决的问题，并限期办理完成。 -/
def norm_afde33c0db01_25 : Norm := ⟨"市和区县（市）人民政府", "建立服务民营企业直通车机制，由政府负责人牵头推进单一职能部门无法解决的问题，并限期办理完成", .require⟩
theorem cases_afde33c0db01_25 : Cases norm_afde33c0db01_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　税务部门应当遵守税收服务规范，简化办理流程，及时向社会公布并落实各项税收优惠政策，做好事前告知和事中提醒，保障民营企业依法享受政策。 -/
def norm_afde33c0db01_26 : Norm := ⟨"税务部门", "遵守税收服务规范，简化办理流程，及时向社会公布并落实各项税收优惠政策，做好事前告知和事中提醒，保障民营企业依法享受政策", .require⟩
theorem cases_afde33c0db01_26 : Cases norm_afde33c0db01_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市工业和信息化主管部门应当协调供电企业，指导民营工业企业根据生产用电特点和变压器容量、合约最大需量、实际最大需量等实际情况，合理选择基本电费缴纳方式，及时为企业办理暂停、减容业务，帮助企业降低用电成本。 -/
def norm_afde33c0db01_27 : Norm := ⟨"市工业和信息化主管部门", "协调供电企业，指导民营工业企业根据生产用电特点和变压器容量、合约最大需量、实际最大需量等实际情况，合理选择基本电费缴纳方式，及时为企业办理暂停、减容业务，帮助企业降低用电成本", .require⟩
theorem cases_afde33c0db01_27 : Cases norm_afde33c0db01_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市和区县（市）人民政府应当建立健全风险监测制度，完善民营企业相关数据采集、分析和预警体系，利用大数据等技术对存在或者可能存在的市场风险进行分析和评估，及时向民营企业发出预警信息，防范区域性、行业性、系统性市场风险。 -/
def norm_afde33c0db01_28 : Norm := ⟨"市和区县（市）人民政府", "建立健全风险监测制度，完善民营企业相关数据采集、分析和预警体系，利用大数据等技术对存在或者可能存在的市场风险进行分析和评估，及时向民营企业发出预警信息，防范区域性、行业性、系统性市场风险", .require⟩
theorem cases_afde33c0db01_28 : Cases norm_afde33c0db01_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市场监督管理等有关部门应当优化企业注销办理流程，精简申请材料，压缩办理时间，降低注销成本。 -/
def norm_afde33c0db01_31 : Norm := ⟨"市场监督管理等有关部门", "优化企业注销办理流程，精简申请材料，压缩办理时间，降低注销成本", .require⟩
theorem cases_afde33c0db01_31 : Cases norm_afde33c0db01_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市和区县（市）人民政府及其有关部门应当落实国家关于信用修复的相关规定，完善失信信息修复的条件、标准、流程等要素。 -/
def norm_afde33c0db01_33 : Norm := ⟨"市和区县（市）人民政府及其有关部门", "落实国家关于信用修复的相关规定，完善失信信息修复的条件、标准、流程等要素", .require⟩
theorem cases_afde33c0db01_33 : Cases norm_afde33c0db01_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市统计部门应当会同有关部门建立民营企业统计监测制度，准确反映本市民营企业发展情况，为民营企业扶持政策的制定与调整提供决策参考。 -/
def norm_afde33c0db01_34 : Norm := ⟨"市统计部门", "会同有关部门建立民营企业统计监测制度，准确反映本市民营企业发展情况，为民营企业扶持政策的制定与调整提供决策参考", .require⟩
theorem cases_afde33c0db01_34 : Cases norm_afde33c0db01_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　检察机关应当加大对涉及民营企业案件的法律监督力度，加强涉及民营企业案件的立案、刑事诉讼未及时办结案件和行政非诉执行工作的监督。 -/
def norm_afde33c0db01_38 : Norm := ⟨"检察机关", "加大对涉及民营企业案件的法律监督力度，加强涉及民营企业案件的立案、刑事诉讼未及时办结案件和行政非诉执行工作的监督", .require⟩
theorem cases_afde33c0db01_38 : Cases norm_afde33c0db01_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　审判机关应当依法及时受理民营企业工作人员利用职务便利侵犯企业合法权益等案件，依法惩处违法犯罪行为。 -/
def norm_afde33c0db01_39 : Norm := ⟨"审判机关", "依法及时受理民营企业工作人员利用职务便利侵犯企业合法权益等案件，依法惩处违法犯罪行为", .require⟩
theorem cases_afde33c0db01_39 : Cases norm_afde33c0db01_39 .aligned .opposed := obligation _ _

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
-/
/- 原文节选　第七条　市水行政主管部门应当会同有关部门，根据市水生态保护与修复规划，组织编制市水生态监测规划，报市人民政府批准。 -/
def norm_06f057ae29d9_7 : Norm := ⟨"市水行政主管部门", "会同有关部门，根据市水生态保护与修复规划，组织编制市水生态监测规划，报市人民政府批准", .require⟩
theorem cases_06f057ae29d9_7 : Cases norm_06f057ae29d9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　水行政主管部门应当根据市水生态监测规划，组织设立水生态监测站点。 -/
def norm_06f057ae29d9_8 : Norm := ⟨"水行政主管部门", "根据市水生态监测规划，组织设立水生态监测站点", .require⟩
theorem cases_06f057ae29d9_8 : Cases norm_06f057ae29d9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　水行政主管部门应当根据水生态监测规划，在需要进行监测的水库、江河、湖泊等水域,组织设立监测断面。 -/
def norm_06f057ae29d9_10 : Norm := ⟨"水行政主管部门", "根据水生态监测规划，在需要进行监测的水库、江河、湖泊等水域,组织设立监测断面", .require⟩
theorem cases_06f057ae29d9_10 : Cases norm_06f057ae29d9_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市水行政主管部门应当按照水生态系统的特性和保护要求，建立水生态监测和评价指标体系。 -/
def norm_06f057ae29d9_16 : Norm := ⟨"市水行政主管部门", "按照水生态系统的特性和保护要求，建立水生态监测和评价指标体系", .require⟩
theorem cases_06f057ae29d9_16 : Cases norm_06f057ae29d9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　水行政主管部门应当根据水生态监测和评价指标体系，编制年度水生态评价报告。 -/
def norm_06f057ae29d9_17 : Norm := ⟨"水行政主管部门", "根据水生态监测和评价指标体系，编制年度水生态评价报告", .require⟩
theorem cases_06f057ae29d9_17 : Cases norm_06f057ae29d9_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　市人民政府应当根据年度水生态评价报告，对市水生态系统保护与修复规划进行调整，解决影响水生态系统保护与修复的相关问题。 -/
def norm_06f057ae29d9_18 : Norm := ⟨"市人民政府", "根据年度水生态评价报告，对市水生态系统保护与修复规划进行调整，解决影响水生态系统保护与修复的相关问题", .require⟩
theorem cases_06f057ae29d9_18 : Cases norm_06f057ae29d9_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市水生态监测机构应当建立水生态监测数据库，存储和保管水生态监测资料。 -/
def norm_06f057ae29d9_21 : Norm := ⟨"市水生态监测机构", "建立水生态监测数据库，存储和保管水生态监测资料", .require⟩
theorem cases_06f057ae29d9_21 : Cases norm_06f057ae29d9_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　水行政主管部门应当加强对水生态监测设施设备的保护和管理。 -/
def norm_06f057ae29d9_22 : Norm := ⟨"水行政主管部门", "加强对水生态监测设施设备的保护和管理", .require⟩
theorem cases_06f057ae29d9_22 : Cases norm_06f057ae29d9_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市水行政主管部门应当按照国家有关规定,划定水生态监测环境保护范围，报市人民政府批准后实施，并在保护范围边界设立地面标志。 -/
def norm_06f057ae29d9_24 : Norm := ⟨"市水行政主管部门", "按照国家有关规定,划定水生态监测环境保护范围，报市人民政府批准后实施，并在保护范围边界设立地面标志", .require⟩
theorem cases_06f057ae29d9_24 : Cases norm_06f057ae29d9_24 .aligned .opposed := obligation _ _

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
-/
/- 原文节选　第五条　各级人民政府应当有计划地组织对河道内的现有耕地进行退耕还水、还草，保护好滩地植被。 -/
def norm_1011717703fe_5 : Norm := ⟨"各级人民政府", "有计划地组织对河道内的现有耕地进行退耕还水、还草，保护好滩地植被", .require⟩
theorem cases_1011717703fe_5 : Cases norm_1011717703fe_5 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　建设单位应当按照经批准的文件及工程设计、度汛措施进行施工，并接受水行政主管部门的监督检查。 -/
def norm_1011717703fe_19 : Norm := ⟨"建设单位", "按照经批准的文件及工程设计、度汛措施进行施工，并接受水行政主管部门的监督检查", .require⟩
theorem cases_1011717703fe_19 : Cases norm_1011717703fe_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　水行政主管部门应当认真履行职责，加强河道工程养护，保持河道的整体功能，有计划地营造护堤护岸林草，保护滩地植被，防止水土流失和河道淤积。 -/
def norm_1011717703fe_29 : Norm := ⟨"水行政主管部门", "认真履行职责，加强河道工程养护，保持河道的整体功能，有计划地营造护堤护岸林草，保护滩地植被，防止水土流失和河道淤积", .require⟩
theorem cases_1011717703fe_29 : Cases norm_1011717703fe_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　水行政主管部门应当对采砂区域进行监测，并根据区域内河道变化状况及时调整采砂区域和采砂量，保障河道安全、畅通。 -/
def norm_1011717703fe_34 : Norm := ⟨"水行政主管部门", "对采砂区域进行监测，并根据区域内河道变化状况及时调整采砂区域和采砂量，保障河道安全、畅通", .require⟩
theorem cases_1011717703fe_34 : Cases norm_1011717703fe_34 .aligned .opposed := obligation _ _

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
-/
/- 原文节选　第九条　组织和个人应当继承和发扬爱国卫生运动优良传统，自觉参加爱国卫生活动。 -/
def norm_1f3345a79058_9 : Norm := ⟨"组织和个人", "继承和发扬爱国卫生运动优良传统，自觉参加爱国卫生活动", .require⟩
theorem cases_1f3345a79058_9 : Cases norm_1f3345a79058_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　卫生健康主管部门应当加强对传染病、慢性非传染性疾病、意外伤害等的防治知识和技能的培训、宣传。 -/
def norm_1f3345a79058_25 : Norm := ⟨"卫生健康主管部门", "加强对传染病、慢性非传染性疾病、意外伤害等的防治知识和技能的培训、宣传", .require⟩
theorem cases_1f3345a79058_25 : Cases norm_1f3345a79058_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市卫生健康主管部门应当制定公共场所自动体外除颤器配置规划，分阶段推广自动体外除颤器的配置及使用，组织自动体外除颤器使用及相关急救技能培训。 -/
def norm_1f3345a79058_29 : Norm := ⟨"市卫生健康主管部门", "制定公共场所自动体外除颤器配置规划，分阶段推广自动体外除颤器的配置及使用，组织自动体外除颤器使用及相关急救技能培训", .require⟩
theorem cases_1f3345a79058_29 : Cases norm_1f3345a79058_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　医疗卫生机构应当提高重大传染病疫情防控意识，在接诊病人时注意问诊和鉴别诊断，做到早发现、早诊断、早报告、早隔离、早治疗，避免因漏诊或者误诊造成重大传染病疫情的传播。 -/
def norm_1f3345a79058_34 : Norm := ⟨"医疗卫生机构", "提高重大传染病疫情防控意识，在接诊病人时注意问诊和鉴别诊断，做到早发现、早诊断、早报告、早隔离、早治疗，避免因漏诊或者误诊造成重大传染病疫情的传播", .require⟩
theorem cases_1f3345a79058_34 : Cases norm_1f3345a79058_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　街道办事处和乡镇人民政府应当按照传染病疫情防控统一部署，组织、安排、指导居民委员会、村民委员会、住宅物业服务企业或者其他管理人、志愿者组织等有针对性地采取防控措施，做好辖区内传染病疫情防控工作。 -/
def norm_1f3345a79058_35 : Norm := ⟨"街道办事处和乡镇人民政府", "按照传染病疫情防控统一部署，组织、安排、指导居民委员会、村民委员会、住宅物业服务企业或者其他管理人、志愿者组织等有针对性地采取防控措施，做好辖区内传染病疫情防控工作", .require⟩
theorem cases_1f3345a79058_35 : Cases norm_1f3345a79058_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　组织和个人应当遵守传染病疫情防控相关法律法规，服从人民政府发布的决定、命令，配合人民政府依法采取的应急处置措施。 -/
def norm_1f3345a79058_36 : Norm := ⟨"组织和个人", "遵守传染病疫情防控相关法律法规，服从人民政府发布的决定、命令，配合人民政府依法采取的应急处置措施", .require⟩
theorem cases_1f3345a79058_36 : Cases norm_1f3345a79058_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　个人应当了解传染病疫情防控相关知识，在传染病疫情防控期间按照防控规定科学佩戴口罩，保持社交距离，减少非必要的聚集性活动。 -/
def norm_1f3345a79058_38 : Norm := ⟨"个人", "了解传染病疫情防控相关知识，在传染病疫情防控期间按照防控规定科学佩戴口罩，保持社交距离，减少非必要的聚集性活动", .require⟩
theorem cases_1f3345a79058_38 : Cases norm_1f3345a79058_38 .aligned .opposed := obligation _ _

end LocalLaw.Duty
