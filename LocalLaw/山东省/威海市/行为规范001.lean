import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
-/
/- 原文节选　第八条　市人民政府应当组织设立全市统一的涉外服务热线，为外籍人员的咨询和求助提供即时多语种服务。 -/
def norm_7ab13944d29f_8 : Norm := ⟨"市人民政府", "组织设立全市统一的涉外服务热线，为外籍人员的咨询和求助提供即时多语种服务", .require⟩
theorem cases_7ab13944d29f_8 : Cases norm_7ab13944d29f_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　本市中小学校应当加强学生的涉外社交礼仪、国外风俗习惯教育，鼓励开展第二外语教育。 -/
def norm_7ab13944d29f_22 : Norm := ⟨"本市中小学校", "加强学生的涉外社交礼仪、国外风俗习惯教育，鼓励开展第二外语教育", .require⟩
theorem cases_7ab13944d29f_22 : Cases norm_7ab13944d29f_22 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当建立城市国际化考核评价制度，加强对城市国际化工作的考核和督导。 -/
def norm_7ab13944d29f_47 : Norm := ⟨"市人民政府", "建立城市国际化考核评价制度，加强对城市国际化工作的考核和督导", .require⟩
theorem cases_7ab13944d29f_47 : Cases norm_7ab13944d29f_47 .aligned .opposed := obligation _ _

/- 《威海市生活垃圾资源化利用规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02405d73f7d8d
-/
/- 原文节选　第七条　市人民政府应当建设生活垃圾分类管理信息共享平台，提升生活垃圾分类投放、收集、运输和资源化利用水平。 -/
def norm_4bcd00716b3e_7 : Norm := ⟨"市人民政府", "建设生活垃圾分类管理信息共享平台，提升生活垃圾分类投放、收集、运输和资源化利用水平", .require⟩
theorem cases_4bcd00716b3e_7 : Cases norm_4bcd00716b3e_7 .aligned .opposed := obligation _ _

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
-/
/- 原文节选　第十九条　饮用水水源一级保护区内居民应当实施搬迁，具体搬迁方案由市人民政府组织制定。 -/
def norm_ccbaa8488601_19 : Norm := ⟨"饮用水水源一级保护区内居民", "实施搬迁，具体搬迁方案由市人民政府组织制定", .require⟩
theorem cases_ccbaa8488601_19 : Cases norm_ccbaa8488601_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当加强农村环境综合整治，完善生活污水、垃圾和病死畜禽的集中收集处理体系，防止污染水源。 -/
def norm_ccbaa8488601_20 : Norm := ⟨"各级人民政府", "加强农村环境综合整治，完善生活污水、垃圾和病死畜禽的集中收集处理体系，防止污染水源", .require⟩
theorem cases_ccbaa8488601_20 : Cases norm_ccbaa8488601_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当落实河湖长制，建立健全河道污染管控机制。 -/
def norm_ccbaa8488601_21 : Norm := ⟨"各级人民政府", "落实河湖长制，建立健全河道污染管控机制", .require⟩
theorem cases_ccbaa8488601_21 : Cases norm_ccbaa8488601_21 .aligned .opposed := obligation _ _

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
-/
/- 原文节选　第十六条　有关县级市人民政府应当加强传统村落范围内海草房保护，明确重点保护海草房的范围和保护要求。 -/
def norm_820066c043cf_16 : Norm := ⟨"有关县级市人民政府", "加强传统村落范围内海草房保护，明确重点保护海草房的范围和保护要求", .require⟩
theorem cases_820066c043cf_16 : Cases norm_820066c043cf_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　区（县级市）住房城乡建设部门应当会同自然资源、规划、农业农村、文化旅游等部门开展传统村落调查，建立传统村落档案，并实行动态管理。 -/
def norm_820066c043cf_18 : Norm := ⟨"区（县级市）住房城乡建设部门", "会同自然资源、规划、农业农村、文化旅游等部门开展传统村落调查，建立传统村落档案，并实行动态管理", .require⟩
theorem cases_820066c043cf_18 : Cases norm_820066c043cf_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　村民委员会应当对有损毁危险的传统建筑进行登记，对已经坍塌、散落且具有重要历史文化价值的传统建筑构件进行收集、保护。 -/
def norm_820066c043cf_20 : Norm := ⟨"村民委员会", "对有损毁危险的传统建筑进行登记，对已经坍塌、散落且具有重要历史文化价值的传统建筑构件进行收集、保护", .require⟩
theorem cases_820066c043cf_20 : Cases norm_820066c043cf_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　区（县级市）人民政府应当加强传统村落消防安全工作，组织相关部门定期开展消防安全检查，及时消除安全隐患。 -/
def norm_820066c043cf_24 : Norm := ⟨"区（县级市）人民政府", "加强传统村落消防安全工作，组织相关部门定期开展消防安全检查，及时消除安全隐患", .require⟩
theorem cases_820066c043cf_24 : Cases norm_820066c043cf_24 .aligned .opposed := obligation _ _

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
-/
/- 原文节选　第十八条　区（县级市）人民政府应当组织相关部门和镇人民政府、街道办事处根据非机动车停车需求，在不影响道路通行、便于管理的条件下合理设置非机动车停放点。 -/
def norm_b1f0c753829c_18 : Norm := ⟨"区（县级市）人民政府", "组织相关部门和镇人民政府、街道办事处根据非机动车停车需求，在不影响道路通行、便于管理的条件下合理设置非机动车停放点", .require⟩
theorem cases_b1f0c753829c_18 : Cases norm_b1f0c753829c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市公安机关交通管理部门应当建立统一的停车综合服务平台，向社会提供实时停车指引服务。 -/
def norm_b1f0c753829c_20 : Norm := ⟨"市公安机关交通管理部门", "建立统一的停车综合服务平台，向社会提供实时停车指引服务", .require⟩
theorem cases_b1f0c753829c_20 : Cases norm_b1f0c753829c_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得将达到国家强制报废标准或者闲置不再行驶的机动车停放在城市道路、广场、公共停车场、住宅小区非专有位置等场所。 -/
def norm_b1f0c753829c_31 : Norm := ⟨"任何单位和个人", "将达到国家强制报废标准或者闲置不再行驶的机动车停放在城市道路、广场、公共停车场、住宅小区非专有位置等场所", .forbid⟩
theorem cases_b1f0c753829c_31 : Cases norm_b1f0c753829c_31 .opposed .aligned := prohibition _ _

/- 原文节选　第三十四条　沿街单位应当加强自我管理，规范、有序停放本单位的非机动车。 -/
def norm_b1f0c753829c_34 : Norm := ⟨"沿街单位", "加强自我管理，规范、有序停放本单位的非机动车", .require⟩
theorem cases_b1f0c753829c_34 : Cases norm_b1f0c753829c_34 .aligned .opposed := obligation _ _

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
-/
/- 原文节选　第四条　市人民政府应当将刘公岛的保护纳入本市国民经济和社会发展规划，研究解决刘公岛保护的重大问题。 -/
def norm_c4c35e0d212c_4 : Norm := ⟨"市人民政府", "将刘公岛的保护纳入本市国民经济和社会发展规划，研究解决刘公岛保护的重大问题", .require⟩
theorem cases_c4c35e0d212c_4 : Cases norm_c4c35e0d212c_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当组织有关部门编制刘公岛保护规划，报市人民代表大会常务委员会审议通过后，向社会公布。 -/
def norm_c4c35e0d212c_7 : Norm := ⟨"市人民政府", "组织有关部门编制刘公岛保护规划，报市人民代表大会常务委员会审议通过后，向社会公布", .require⟩
theorem cases_c4c35e0d212c_7 : Cases norm_c4c35e0d212c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　刘公岛管理机构应当会同有关部门组织开展岛上文物、历史建筑、古树名木等的调查、认定和建立档案工作，并按照分级分类的原则编制和调整保护名录。 -/
def norm_c4c35e0d212c_10 : Norm := ⟨"刘公岛管理机构", "会同有关部门组织开展岛上文物、历史建筑、古树名木等的调查、认定和建立档案工作，并按照分级分类的原则编制和调整保护名录", .require⟩
theorem cases_c4c35e0d212c_10 : Cases norm_c4c35e0d212c_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当加强对刘公岛生态系统的保护和修复，增强生态系统的稳健性，推进生态海岛建设。 -/
def norm_c4c35e0d212c_13 : Norm := ⟨"市人民政府", "加强对刘公岛生态系统的保护和修复，增强生态系统的稳健性，推进生态海岛建设", .require⟩
theorem cases_c4c35e0d212c_13 : Cases norm_c4c35e0d212c_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　刘公岛管理机构应当采取措施保护林地资源和森林植被，综合运用视频监控、护林巡查等方式预防森林火灾。 -/
def norm_c4c35e0d212c_14 : Norm := ⟨"刘公岛管理机构", "采取措施保护林地资源和森林植被，综合运用视频监控、护林巡查等方式预防森林火灾", .require⟩
theorem cases_c4c35e0d212c_14 : Cases norm_c4c35e0d212c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　刘公岛管理机构应当加强森林病虫害等的监测与防治，建立定期排查机制，及时发现、清理病死树木，并且采取科学有效手段，防治森林病虫害。 -/
def norm_c4c35e0d212c_15 : Norm := ⟨"刘公岛管理机构", "加强森林病虫害等的监测与防治，建立定期排查机制，及时发现、清理病死树木，并且采取科学有效手段，防治森林病虫害", .require⟩
theorem cases_c4c35e0d212c_15 : Cases norm_c4c35e0d212c_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　刘公岛管理机构应当向社会公布景区主管部门核定的每日进岛游客最大承载量，并制定进岛人员控制方案，科学合理调节人员流动，保证岛上秩序和安全。 -/
def norm_c4c35e0d212c_16 : Norm := ⟨"刘公岛管理机构", "向社会公布景区主管部门核定的每日进岛游客最大承载量，并制定进岛人员控制方案，科学合理调节人员流动，保证岛上秩序和安全", .require⟩
theorem cases_c4c35e0d212c_16 : Cases norm_c4c35e0d212c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　刘公岛管理机构应当加强对进岛人员的国家安全教育，增强进岛人员的国家安全意识。 -/
def norm_c4c35e0d212c_17 : Norm := ⟨"刘公岛管理机构", "加强对进岛人员的国家安全教育，增强进岛人员的国家安全意识", .require⟩
theorem cases_c4c35e0d212c_17 : Cases norm_c4c35e0d212c_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　刘公岛管理机构应当监督指导岛上各生产经营单位做好安全生产工作，定期组织开展安全隐患排查和专项整治活动，保障刘公岛安全运营。 -/
def norm_c4c35e0d212c_18 : Norm := ⟨"刘公岛管理机构", "监督指导岛上各生产经营单位做好安全生产工作，定期组织开展安全隐患排查和专项整治活动，保障刘公岛安全运营", .require⟩
theorem cases_c4c35e0d212c_18 : Cases norm_c4c35e0d212c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　刘公岛管理机构应当在岛上设置规范的道路交通、旅游服务设施、安全警示等标识牌。 -/
def norm_c4c35e0d212c_26 : Norm := ⟨"刘公岛管理机构", "在岛上设置规范的道路交通、旅游服务设施、安全警示等标识牌", .require⟩
theorem cases_c4c35e0d212c_26 : Cases norm_c4c35e0d212c_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当推进刘公岛智慧岛屿建设，采用现代科技手段，整合各方资源，提升刘公岛保护和历史文化资源挖掘的数字化水平。 -/
def norm_c4c35e0d212c_29 : Norm := ⟨"市人民政府", "推进刘公岛智慧岛屿建设，采用现代科技手段，整合各方资源，提升刘公岛保护和历史文化资源挖掘的数字化水平", .require⟩
theorem cases_c4c35e0d212c_29 : Cases norm_c4c35e0d212c_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　刘公岛管理机构应当通过建立数字化博物馆、数字化展厅等方式，发挥互联网传播优势，拓展宣传教育方式和范围，提升服务质量。 -/
def norm_c4c35e0d212c_30 : Norm := ⟨"刘公岛管理机构", "通过建立数字化博物馆、数字化展厅等方式，发挥互联网传播优势，拓展宣传教育方式和范围，提升服务质量", .require⟩
theorem cases_c4c35e0d212c_30 : Cases norm_c4c35e0d212c_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　刘公岛管理机构应当会同有关部门充分利用刘公岛特殊的历史文化资源，加强与相关国家、地区的交流与合作。 -/
def norm_c4c35e0d212c_34 : Norm := ⟨"刘公岛管理机构", "会同有关部门充分利用刘公岛特殊的历史文化资源，加强与相关国家、地区的交流与合作", .require⟩
theorem cases_c4c35e0d212c_34 : Cases norm_c4c35e0d212c_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府及其有关部门应当加强刘公岛历史文化品牌建设，推动商标、域名注册和相关知识产权保护。 -/
def norm_c4c35e0d212c_35 : Norm := ⟨"市人民政府及其有关部门", "加强刘公岛历史文化品牌建设，推动商标、域名注册和相关知识产权保护", .require⟩
theorem cases_c4c35e0d212c_35 : Cases norm_c4c35e0d212c_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　刘公岛管理机构应当充分利用自然资源优势，打造好帆船、游泳等体育竞赛品牌，提升刘公岛“中国十大美丽海岛”的品牌影响力。 -/
def norm_c4c35e0d212c_36 : Norm := ⟨"刘公岛管理机构", "充分利用自然资源优势，打造好帆船、游泳等体育竞赛品牌，提升刘公岛“中国十大美丽海岛”的品牌影响力", .require⟩
theorem cases_c4c35e0d212c_36 : Cases norm_c4c35e0d212c_36 .aligned .opposed := obligation _ _

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
-/
/- 原文节选　第十条　市人民代表大会及其常务委员会应当加强对制定地方性法规工作的组织协调，发挥在制定地方性法规工作中的主导作用。 -/
def norm_8dabf71afec6_10 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对制定地方性法规工作的组织协调，发挥在制定地方性法规工作中的主导作用", .require⟩
theorem cases_8dabf71afec6_10 : Cases norm_8dabf71afec6_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　市人民代表大会及其常务委员会应当完善立法工作机制，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高地方立法质量和效率。 -/
def norm_8dabf71afec6_46 : Norm := ⟨"市人民代表大会及其常务委员会", "完善立法工作机制，加强对法规项目立法进程的统筹协调和法规内容的审核把关，提高地方立法质量和效率", .require⟩
theorem cases_8dabf71afec6_46 : Cases norm_8dabf71afec6_46 .aligned .opposed := obligation _ _

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
-/
/- 原文节选　第十条　企业事业单位应当合理选择和利用原材料、能源和其他资源，采用先进的生产工艺和设备，减少危险废物产生量。 -/
def norm_95c2a9fe0e96_10 : Norm := ⟨"企业事业单位", "合理选择和利用原材料、能源和其他资源，采用先进的生产工艺和设备，减少危险废物产生量", .require⟩
theorem cases_95c2a9fe0e96_10 : Cases norm_95c2a9fe0e96_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　工业园区管理机构应当根据园区产业规划和企业需求，建立健全规章制度，推进对危险废物的集约化、专业化管理。 -/
def norm_95c2a9fe0e96_23 : Norm := ⟨"工业园区管理机构", "根据园区产业规划和企业需求，建立健全规章制度，推进对危险废物的集约化、专业化管理", .require⟩
theorem cases_95c2a9fe0e96_23 : Cases norm_95c2a9fe0e96_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　区（县级市）人民政府应当根据需要在辖区内设立医疗废物临时贮存点，按照有关规定集中收集符合国家规定豁免条件的医疗卫生机构产生的医疗废物。 -/
def norm_95c2a9fe0e96_25 : Norm := ⟨"区（县级市）人民政府", "根据需要在辖区内设立医疗废物临时贮存点，按照有关规定集中收集符合国家规定豁免条件的医疗卫生机构产生的医疗废物", .require⟩
theorem cases_95c2a9fe0e96_25 : Cases norm_95c2a9fe0e96_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　区（县级市）人民政府应当合理布设生活源危险废物集中收集场所或者设施，收集的危险废物交由从事危险废物经营活动的单位进行处置，所需费用由所在地人民政府确定。 -/
def norm_95c2a9fe0e96_27 : Norm := ⟨"区（县级市）人民政府", "合理布设生活源危险废物集中收集场所或者设施，收集的危险废物交由从事危险废物经营活动的单位进行处置，所需费用由所在地人民政府确定", .require⟩
theorem cases_95c2a9fe0e96_27 : Cases norm_95c2a9fe0e96_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　生态环境主管部门和其他负有危险废物监督管理职责的部门应当加强监督检查，依法查处危险废物污染环境的行为。 -/
def norm_95c2a9fe0e96_31 : Norm := ⟨"生态环境主管部门和其他负有危险废物监督管理职责的部门", "加强监督检查，依法查处危险废物污染环境的行为", .require⟩
theorem cases_95c2a9fe0e96_31 : Cases norm_95c2a9fe0e96_31 .aligned .opposed := obligation _ _

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
-/
/- 原文节选　第七条　城乡供水单位应当对供水安全负责。 -/
def norm_0aad0ee87cbc_7 : Norm := ⟨"城乡供水单位", "对供水安全负责", .require⟩
theorem cases_0aad0ee87cbc_7 : Cases norm_0aad0ee87cbc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人应当保护城乡供水水源与供水设施，有权对污染供水水源、损坏供水设施以及违法供水用水等行为进行投诉或者举报。 -/
def norm_0aad0ee87cbc_10 : Norm := ⟨"任何单位和个人", "保护城乡供水水源与供水设施，有权对污染供水水源、损坏供水设施以及违法供水用水等行为进行投诉或者举报", .require⟩
theorem cases_0aad0ee87cbc_10 : Cases norm_0aad0ee87cbc_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城乡供水单位应当按照国家和省有关规定确定的水质检测项目、频次、方法开展水质检测工作。 -/
def norm_0aad0ee87cbc_30 : Norm := ⟨"城乡供水单位", "按照国家和省有关规定确定的水质检测项目、频次、方法开展水质检测工作", .require⟩
theorem cases_0aad0ee87cbc_30 : Cases norm_0aad0ee87cbc_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　二次供水设施管理单位应当使用符合国家标准的净水剂、消毒剂，并至少每半年对二次供水设施进行一次清洗消毒。 -/
def norm_0aad0ee87cbc_31 : Norm := ⟨"二次供水设施管理单位", "使用符合国家标准的净水剂、消毒剂，并至少每半年对二次供水设施进行一次清洗消毒", .require⟩
theorem cases_0aad0ee87cbc_31 : Cases norm_0aad0ee87cbc_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　城乡供水单位不得擅自停业、歇业。 -/
def norm_0aad0ee87cbc_37 : Norm := ⟨"城乡供水单位", "擅自停业、歇业", .forbid⟩
theorem cases_0aad0ee87cbc_37 : Cases norm_0aad0ee87cbc_37 .opposed .aligned := prohibition _ _

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
-/
/- 原文节选　第五条　市人民政府应当加强对城市风貌保护工作的领导，监督指导有关部门依法履行相关职责，协调解决有关重大问题。 -/
def norm_aa6d0d64f364_5 : Norm := ⟨"市人民政府", "加强对城市风貌保护工作的领导，监督指导有关部门依法履行相关职责，协调解决有关重大问题", .require⟩
theorem cases_aa6d0d64f364_5 : Cases norm_aa6d0d64f364_5 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市城市风貌保护行政主管部门应当根据城市风貌保护名录建立城市风貌保护档案。 -/
def norm_aa6d0d64f364_16 : Norm := ⟨"市城市风貌保护行政主管部门", "根据城市风貌保护名录建立城市风貌保护档案", .require⟩
theorem cases_aa6d0d64f364_16 : Cases norm_aa6d0d64f364_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市城市风貌保护行政主管部门应当建立城市风貌保护数据库和管理信息系统，采集城市风貌保护相关信息，对城市风貌保护项目进行动态监测和管理。 -/
def norm_aa6d0d64f364_17 : Norm := ⟨"市城市风貌保护行政主管部门", "建立城市风貌保护数据库和管理信息系统，采集城市风貌保护相关信息，对城市风貌保护项目进行动态监测和管理", .require⟩
theorem cases_aa6d0d64f364_17 : Cases norm_aa6d0d64f364_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市城市风貌保护行政主管部门应当会同市城乡规划等有关部门和区人民政府，组织编制中心城区城市风貌保护规划，确定城市风貌分区控制体系和控制措施。 -/
def norm_aa6d0d64f364_19 : Norm := ⟨"市城市风貌保护行政主管部门", "会同市城乡规划等有关部门和区人民政府，组织编制中心城区城市风貌保护规划，确定城市风貌分区控制体系和控制措施", .require⟩
theorem cases_aa6d0d64f364_19 : Cases norm_aa6d0d64f364_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城乡规划主管部门应当组织编制城市设计导则，对规划区域的景观体系、街道、开敞空间以及建筑形体、色彩、体量、高度等，确定控制要求。 -/
def norm_aa6d0d64f364_21 : Norm := ⟨"城乡规划主管部门", "组织编制城市设计导则，对规划区域的景观体系、街道、开敞空间以及建筑形体、色彩、体量、高度等，确定控制要求", .require⟩
theorem cases_aa6d0d64f364_21 : Cases norm_aa6d0d64f364_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城乡规划主管部门应当会同相关部门依据国土空间规划，组织编制详细规划，明确保护范围、建设控制范围、风貌保护要素、保护实施方案等。 -/
def norm_aa6d0d64f364_22 : Norm := ⟨"城乡规划主管部门", "会同相关部门依据国土空间规划，组织编制详细规划，明确保护范围、建设控制范围、风貌保护要素、保护实施方案等", .require⟩
theorem cases_aa6d0d64f364_22 : Cases norm_aa6d0d64f364_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城乡规划主管部门应当将城市绿线、蓝线、紫线外侧的一定区域划为建设控制地带，明确建筑物退线距离以及其他建设控制要求。 -/
def norm_aa6d0d64f364_24 : Norm := ⟨"城乡规划主管部门", "将城市绿线、蓝线、紫线外侧的一定区域划为建设控制地带，明确建筑物退线距离以及其他建设控制要求", .require⟩
theorem cases_aa6d0d64f364_24 : Cases norm_aa6d0d64f364_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市人民政府应当结合海岸带自然环境、资源现状和开发情况，划定海岸带范围及自然岸线保护范围。 -/
def norm_aa6d0d64f364_26 : Norm := ⟨"市人民政府", "结合海岸带自然环境、资源现状和开发情况，划定海岸带范围及自然岸线保护范围", .require⟩
theorem cases_aa6d0d64f364_26 : Cases norm_aa6d0d64f364_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城乡规划主管部门应当根据相关法律法规和城市风貌保护规划，划定重点地段建筑高度控制线，确定建筑后退距离，保持视线通廊畅通，塑造良好的城市天际轮廓线，形成具有威海特色的城市空间格局。 -/
def norm_aa6d0d64f364_30 : Norm := ⟨"城乡规划主管部门", "根据相关法律法规和城市风貌保护规划，划定重点地段建筑高度控制线，确定建筑后退距离，保持视线通廊畅通，塑造良好的城市天际轮廓线，形成具有威海特色的城市空间格局", .require⟩
theorem cases_aa6d0d64f364_30 : Cases norm_aa6d0d64f364_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城乡规划主管部门应当划定重要观景点与主要山体之间的眺望视域，严格控制眺望视域内建筑的高度、体量。 -/
def norm_aa6d0d64f364_33 : Norm := ⟨"城乡规划主管部门", "划定重要观景点与主要山体之间的眺望视域，严格控制眺望视域内建筑的高度、体量", .require⟩
theorem cases_aa6d0d64f364_33 : Cases norm_aa6d0d64f364_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　市城乡规划主管部门应当按照不超过背景山体海拔高度三分之二的原则确定山体周边建筑高度控制线。 -/
def norm_aa6d0d64f364_34 : Norm := ⟨"市城乡规划主管部门", "按照不超过背景山体海拔高度三分之二的原则确定山体周边建筑高度控制线", .require⟩
theorem cases_aa6d0d64f364_34 : Cases norm_aa6d0d64f364_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　各区（县级市）人民政府应当对列入城市风貌保护名录的海草房、传统村落等乡土建筑制定保护措施，防止有关建筑遭到破坏或者拆除。 -/
def norm_aa6d0d64f364_41 : Norm := ⟨"各区（县级市）人民政府", "对列入城市风貌保护名录的海草房、传统村落等乡土建筑制定保护措施，防止有关建筑遭到破坏或者拆除", .require⟩
theorem cases_aa6d0d64f364_41 : Cases norm_aa6d0d64f364_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　市城市风貌保护行政主管部门以及有关部门应当加强对城市风貌保护情况的监督检查，依法查处破坏城市风貌的行为。 -/
def norm_aa6d0d64f364_48 : Norm := ⟨"市城市风貌保护行政主管部门以及有关部门", "加强对城市风貌保护情况的监督检查，依法查处破坏城市风貌的行为", .require⟩
theorem cases_aa6d0d64f364_48 : Cases norm_aa6d0d64f364_48 .aligned .opposed := obligation _ _

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
-/
/- 原文节选　第二十八条　养老专业服务机构以及其他组织和个人应当与长期居家养老服务对象建立服务合同关系，合理收取服务费用。 -/
def norm_f9d788f9021c_28 : Norm := ⟨"养老专业服务机构以及其他组织和个人", "与长期居家养老服务对象建立服务合同关系，合理收取服务费用", .require⟩
theorem cases_f9d788f9021c_28 : Cases norm_f9d788f9021c_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　设立养老机构应当符合国家规定的有关条件，并依法办理登记、备案等有关手续。 -/
def norm_f9d788f9021c_31 : Norm := ⟨"设立养老机构", "符合国家规定的有关条件，并依法办理登记、备案等有关手续", .require⟩
theorem cases_f9d788f9021c_31 : Cases norm_f9d788f9021c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　养老机构应当配备与服务、运营相适应的管理人员和专业技术人员，并按照不同护理等级配备相应的护理员。 -/
def norm_f9d788f9021c_37 : Norm := ⟨"养老机构", "配备与服务、运营相适应的管理人员和专业技术人员，并按照不同护理等级配备相应的护理员", .require⟩
theorem cases_f9d788f9021c_37 : Cases norm_f9d788f9021c_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　养老机构应当建立和完善消防、安全值守、设施设备、食品药品等安全管理制度，确定专人负责，定期开展安全检查，及时消除安全隐患。 -/
def norm_f9d788f9021c_38 : Norm := ⟨"养老机构", "建立和完善消防、安全值守、设施设备、食品药品等安全管理制度，确定专人负责，定期开展安全检查，及时消除安全隐患", .require⟩
theorem cases_f9d788f9021c_38 : Cases norm_f9d788f9021c_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　养老机构应当与收住的老年人或者其代理人（监护人）签订养老服务合同，明确双方的权利和义务。 -/
def norm_f9d788f9021c_39 : Norm := ⟨"养老机构", "与收住的老年人或者其代理人（监护人）签订养老服务合同，明确双方的权利和义务", .require⟩
theorem cases_f9d788f9021c_39 : Cases norm_f9d788f9021c_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　养老机构应当对收住的老年人的身体状况进行评估，确定照料护理等级，经老年人或者其代理人（监护人）确认后，在养老服务合同中予以载明。 -/
def norm_f9d788f9021c_40 : Norm := ⟨"养老机构", "对收住的老年人的身体状况进行评估，确定照料护理等级，经老年人或者其代理人（监护人）确认后，在养老服务合同中予以载明", .require⟩
theorem cases_f9d788f9021c_40 : Cases norm_f9d788f9021c_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　养老机构应当按照有关标准、规范以及养老服务合同约定，为收住的老年人提供住宿、生活照料、紧急救援、康复护理、精神慰藉、文化娱乐和临终关怀等方面的服务。 -/
def norm_f9d788f9021c_41 : Norm := ⟨"养老机构", "按照有关标准、规范以及养老服务合同约定，为收住的老年人提供住宿、生活照料、紧急救援、康复护理、精神慰藉、文化娱乐和临终关怀等方面的服务", .require⟩
theorem cases_f9d788f9021c_41 : Cases norm_f9d788f9021c_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　养老机构应当为收住的老年人建立健康档案，定期组织老年人检查身体，做好日常保健知识宣传和疾病预防工作。 -/
def norm_f9d788f9021c_42 : Norm := ⟨"养老机构", "为收住的老年人建立健康档案，定期组织老年人检查身体，做好日常保健知识宣传和疾病预防工作", .require⟩
theorem cases_f9d788f9021c_42 : Cases norm_f9d788f9021c_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各区（县级市）人民政府应当采取措施，优化农村敬老院布局，整合相关资源，对农村特困人员实行集中供养。 -/
def norm_f9d788f9021c_48 : Norm := ⟨"各区（县级市）人民政府", "采取措施，优化农村敬老院布局，整合相关资源，对农村特困人员实行集中供养", .require⟩
theorem cases_f9d788f9021c_48 : Cases norm_f9d788f9021c_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　养老服务人员应当遵守职业道德规范，掌握必要的养老服务知识，具有对老年人进行生活照料和技术护理的职业技能。 -/
def norm_f9d788f9021c_52 : Norm := ⟨"养老服务人员", "遵守职业道德规范，掌握必要的养老服务知识，具有对老年人进行生活照料和技术护理的职业技能", .require⟩
theorem cases_f9d788f9021c_52 : Cases norm_f9d788f9021c_52 .aligned .opposed := obligation _ _

/- 《威海市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
-/
/- 原文节选　第九条　市人民政府应当组织有关部门编制山体保护专项规划。 -/
def norm_59c3e7be575d_9 : Norm := ⟨"市人民政府", "组织有关部门编制山体保护专项规划", .require⟩
theorem cases_59c3e7be575d_9 : Cases norm_59c3e7be575d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　区（县级市）人民政府应当设立山体保护界桩或者标志牌，标明保护区域、保护级别以及责任单位等内容。 -/
def norm_59c3e7be575d_17 : Norm := ⟨"区（县级市）人民政府", "设立山体保护界桩或者标志牌，标明保护区域、保护级别以及责任单位等内容", .require⟩
theorem cases_59c3e7be575d_17 : Cases norm_59c3e7be575d_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　负有山体修复治理责任的单位和个人应当会同山体保护责任主体，依据山体保护专项规划和相关设计规范、技术标准编制山体修复治理方案，经专家论证后，报自然资源行政主管部门备案并组织实施。 -/
def norm_59c3e7be575d_25 : Norm := ⟨"负有山体修复治理责任的单位和个人", "会同山体保护责任主体，依据山体保护专项规划和相关设计规范、技术标准编制山体修复治理方案，经专家论证后，报自然资源行政主管部门备案并组织实施", .require⟩
theorem cases_59c3e7be575d_25 : Cases norm_59c3e7be575d_25 .aligned .opposed := obligation _ _

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
-/
/- 原文节选　第九条　公民应当爱国守法、明礼诚信、勤俭节约、敬业奉献、团结友善、敬老爱幼，遵守市民文明公约、村规民约、社区居民文明公约、行业守则等文明行为规范。 -/
def norm_7605d4e0e6dc_9 : Norm := ⟨"公民", "爱国守法、明礼诚信、勤俭节约、敬业奉献、团结友善、敬老爱幼，遵守市民文明公约、村规民约、社区居民文明公约、行业守则等文明行为规范", .require⟩
theorem cases_7605d4e0e6dc_9 : Cases norm_7605d4e0e6dc_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　公民应当维护国家利益和尊严，爱护国旗、国徽，尊重国歌。 -/
def norm_7605d4e0e6dc_10 : Norm := ⟨"公民", "维护国家利益和尊严，爱护国旗、国徽，尊重国歌", .require⟩
theorem cases_7605d4e0e6dc_10 : Cases norm_7605d4e0e6dc_10 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　公共信用信息管理部门应当加强公民文明行为信息录入公共信用信息管理系统的管理工作，并依法实施信息共享。 -/
def norm_7605d4e0e6dc_44 : Norm := ⟨"公共信用信息管理部门", "加强公民文明行为信息录入公共信用信息管理系统的管理工作，并依法实施信息共享", .require⟩
theorem cases_7605d4e0e6dc_44 : Cases norm_7605d4e0e6dc_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　教育行政部门应当指导教育机构制定校园文明公约，加强文明校园建设，推进中华优秀传统文化教育，开展文明行为、文明礼仪教育，并将其纳入中小学校、幼儿园的教学内容。 -/
def norm_7605d4e0e6dc_45 : Norm := ⟨"教育行政部门", "指导教育机构制定校园文明公约，加强文明校园建设，推进中华优秀传统文化教育，开展文明行为、文明礼仪教育，并将其纳入中小学校、幼儿园的教学内容", .require⟩
theorem cases_7605d4e0e6dc_45 : Cases norm_7605d4e0e6dc_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　民政部门应当加强移风易俗宣传教育，推进殡葬制度改革，为公民实施节地生态安葬提供便利和服务。 -/
def norm_7605d4e0e6dc_48 : Norm := ⟨"民政部门", "加强移风易俗宣传教育，推进殡葬制度改革，为公民实施节地生态安葬提供便利和服务", .require⟩
theorem cases_7605d4e0e6dc_48 : Cases norm_7605d4e0e6dc_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　司法行政部门应当将促进文明行为的法律、法规纳入法治宣传教育范围，并推动落实。 -/
def norm_7605d4e0e6dc_49 : Norm := ⟨"司法行政部门", "将促进文明行为的法律、法规纳入法治宣传教育范围，并推动落实", .require⟩
theorem cases_7605d4e0e6dc_49 : Cases norm_7605d4e0e6dc_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　旅游部门应当加强文明旅游宣传教育，引导旅游经营者和旅游者自觉遵守文明旅游管理规定和行为规范，并制止不文明旅游行为，查处旅游违法行为。 -/
def norm_7605d4e0e6dc_52 : Norm := ⟨"旅游部门", "加强文明旅游宣传教育，引导旅游经营者和旅游者自觉遵守文明旅游管理规定和行为规范，并制止不文明旅游行为，查处旅游违法行为", .require⟩
theorem cases_7605d4e0e6dc_52 : Cases norm_7605d4e0e6dc_52 .aligned .opposed := obligation _ _

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
-/
/- 原文节选　第五条　市人民政府应当发挥文登西洋参品牌的示范引领与辐射带动作用，统筹推进西洋参产业协同发展，推动品种培育、种植技术、质量标准、品牌营销等方面的协同攻关与合作共享。 -/
def norm_f1b72052fde5_5 : Norm := ⟨"市人民政府", "发挥文登西洋参品牌的示范引领与辐射带动作用，统筹推进西洋参产业协同发展，推动品种培育、种植技术、质量标准、品牌营销等方面的协同攻关与合作共享", .require⟩
theorem cases_f1b72052fde5_5 : Cases norm_f1b72052fde5_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　文登区人民政府应当组织农业农村、自然资源、生态环境、市场监督管理等部门，根据文登西洋参产地的气候、土壤、水质等自然生态条件和传统种植加工技艺等人文因素，编制文登西洋参产地保护规划。 -/
def norm_f1b72052fde5_9 : Norm := ⟨"文登区人民政府", "组织农业农村、自然资源、生态环境、市场监督管理等部门，根据文登西洋参产地的气候、土壤、水质等自然生态条件和传统种植加工技艺等人文因素，编制文登西洋参产地保护规划", .require⟩
theorem cases_f1b72052fde5_9 : Cases norm_f1b72052fde5_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　文登区人民政府应当加强对文登西洋参专业技术人才的培养、引进和储备。 -/
def norm_f1b72052fde5_19 : Norm := ⟨"文登区人民政府", "加强对文登西洋参专业技术人才的培养、引进和储备", .require⟩
theorem cases_f1b72052fde5_19 : Cases norm_f1b72052fde5_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府农业农村主管部门应当会同市场监督管理等部门，加强对文登西洋参相关标准的监督执行，完善管理规范，推动文登西洋参产业高质量发展。 -/
def norm_f1b72052fde5_20 : Norm := ⟨"市人民政府农业农村主管部门", "会同市场监督管理等部门，加强对文登西洋参相关标准的监督执行，完善管理规范，推动文登西洋参产业高质量发展", .require⟩
theorem cases_f1b72052fde5_20 : Cases norm_f1b72052fde5_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　文登西洋参行业协会应当加强行业自律，制定行业自律规范和标准，加强行业诚信建设，引导文登西洋参生产经营者依法生产经营。 -/
def norm_f1b72052fde5_21 : Norm := ⟨"文登西洋参行业协会", "加强行业自律，制定行业自律规范和标准，加强行业诚信建设，引导文登西洋参生产经营者依法生产经营", .require⟩
theorem cases_f1b72052fde5_21 : Cases norm_f1b72052fde5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市人民政府应当组织农业农村、市场监督管理、文化和旅游等部门，对文登西洋参等本市地理标志产品进行集中宣传推介。 -/
def norm_f1b72052fde5_25 : Norm := ⟨"市人民政府", "组织农业农村、市场监督管理、文化和旅游等部门，对文登西洋参等本市地理标志产品进行集中宣传推介", .require⟩
theorem cases_f1b72052fde5_25 : Cases norm_f1b72052fde5_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　文登区人民政府应当组织对适宜种植文登西洋参的土地开展调查，统筹种植用地，合理调控种植面积，使种植面积与产业发展规模相适应。 -/
def norm_f1b72052fde5_26 : Norm := ⟨"文登区人民政府", "组织对适宜种植文登西洋参的土地开展调查，统筹种植用地，合理调控种植面积，使种植面积与产业发展规模相适应", .require⟩
theorem cases_f1b72052fde5_26 : Cases norm_f1b72052fde5_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　文登区人民政府应当推进现代农业产业园区建设，完善文登西洋参产业配套设施。 -/
def norm_f1b72052fde5_28 : Norm := ⟨"文登区人民政府", "推进现代农业产业园区建设，完善文登西洋参产业配套设施", .require⟩
theorem cases_f1b72052fde5_28 : Cases norm_f1b72052fde5_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　文登区人民政府应当加强文登西洋参地理标志产品保护体系建设，规划并实施标准体系、检测体系和质量保证体系。 -/
def norm_f1b72052fde5_33 : Norm := ⟨"文登区人民政府", "加强文登西洋参地理标志产品保护体系建设，规划并实施标准体系、检测体系和质量保证体系", .require⟩
theorem cases_f1b72052fde5_33 : Cases norm_f1b72052fde5_33 .aligned .opposed := obligation _ _

/- 《威海市森林防火规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7a69306605b
-/
/- 原文节选　第五条　各级人民政府应当注重创新宣传手段，加强森林防火和野外用火安全宣传教育，提升全民安全用火、科学防火意识。 -/
def norm_58940e2b3e6b_5 : Norm := ⟨"各级人民政府", "注重创新宣传手段，加强森林防火和野外用火安全宣传教育，提升全民安全用火、科学防火意识", .require⟩
theorem cases_58940e2b3e6b_5 : Cases norm_58940e2b3e6b_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　村（居）民委员会应当根据森林防火需要制定村规民约、居民公约，采取措施预防森林火灾，协助做好森林火灾应急处置工作。 -/
def norm_58940e2b3e6b_7 : Norm := ⟨"村（居）民委员会", "根据森林防火需要制定村规民约、居民公约，采取措施预防森林火灾，协助做好森林火灾应急处置工作", .require⟩
theorem cases_58940e2b3e6b_7 : Cases norm_58940e2b3e6b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　区（县级市）人民政府应当根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，并向社会公布。 -/
def norm_58940e2b3e6b_11 : Norm := ⟨"区（县级市）人民政府", "根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，并向社会公布", .require⟩
theorem cases_58940e2b3e6b_11 : Cases norm_58940e2b3e6b_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　区（县级市）人民政府应当根据森林防火需要，在森林防火区划定森林高火险区，并向社会公布。 -/
def norm_58940e2b3e6b_12 : Norm := ⟨"区（县级市）人民政府", "根据森林防火需要，在森林防火区划定森林高火险区，并向社会公布", .require⟩
theorem cases_58940e2b3e6b_12 : Cases norm_58940e2b3e6b_12 .aligned .opposed := obligation _ _

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
-/
/- 原文节选　第五条　负有气瓶和瓶装气体安全监督管理职责的部门以及相关行业主管部门应当按照各自职责，依法做好气瓶安全管理工作，并加强工作沟通和信息共享。 -/
def norm_1dd54055c470_5 : Norm := ⟨"负有气瓶和瓶装气体安全监督管理职责的部门以及相关行业主管部门", "按照各自职责，依法做好气瓶安全管理工作，并加强工作沟通和信息共享", .require⟩
theorem cases_1dd54055c470_5 : Cases norm_1dd54055c470_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　相关行业协会应当依照法律法规的规定，加强行业安全自律建设，指导生产经营单位全面落实安全生产主体责任。 -/
def norm_1dd54055c470_6 : Norm := ⟨"相关行业协会", "依照法律法规的规定，加强行业安全自律建设，指导生产经营单位全面落实安全生产主体责任", .require⟩
theorem cases_1dd54055c470_6 : Cases norm_1dd54055c470_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　气瓶充装单位应当采购符合安全技术规范和标准的气瓶，采用二维码、射频识别技术等方式在气瓶上设置电子标签，并办理气瓶登记、申报定期检验以及报废等手续。 -/
def norm_1dd54055c470_10 : Norm := ⟨"气瓶充装单位", "采购符合安全技术规范和标准的气瓶，采用二维码、射频识别技术等方式在气瓶上设置电子标签，并办理气瓶登记、申报定期检验以及报废等手续", .require⟩
theorem cases_1dd54055c470_10 : Cases norm_1dd54055c470_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　气瓶充装单位应当将气瓶的充装信息及时上传至本市气瓶信息追溯平台。 -/
def norm_1dd54055c470_11 : Norm := ⟨"气瓶充装单位", "将气瓶的充装信息及时上传至本市气瓶信息追溯平台", .require⟩
theorem cases_1dd54055c470_11 : Cases norm_1dd54055c470_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　气瓶充装单位应当使用具备充装联锁控制功能的充装设施，依法提供充装服务。 -/
def norm_1dd54055c470_12 : Norm := ⟨"气瓶充装单位", "使用具备充装联锁控制功能的充装设施，依法提供充装服务", .require⟩
theorem cases_1dd54055c470_12 : Cases norm_1dd54055c470_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　气瓶充装单位应当在气瓶检验有效期届满前一个月，向气瓶检验机构提出定期检验申请并及时送交检验。 -/
def norm_1dd54055c470_14 : Norm := ⟨"气瓶充装单位", "在气瓶检验有效期届满前一个月，向气瓶检验机构提出定期检验申请并及时送交检验", .require⟩
theorem cases_1dd54055c470_14 : Cases norm_1dd54055c470_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　气瓶充装单位应当依法履行气瓶报废义务，按照安全技术规范的要求将气瓶送交气瓶检验机构进行报废处理。 -/
def norm_1dd54055c470_15 : Norm := ⟨"气瓶充装单位", "依法履行气瓶报废义务，按照安全技术规范的要求将气瓶送交气瓶检验机构进行报废处理", .require⟩
theorem cases_1dd54055c470_15 : Cases norm_1dd54055c470_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　气瓶充装单位应当在气瓶显著位置，以文字或者设置二维码等方式显示瓶装气体的充装记录和安全使用说明等信息，并且张贴规范明显的警示标签。 -/
def norm_1dd54055c470_16 : Norm := ⟨"气瓶充装单位", "在气瓶显著位置，以文字或者设置二维码等方式显示瓶装气体的充装记录和安全使用说明等信息，并且张贴规范明显的警示标签", .require⟩
theorem cases_1dd54055c470_16 : Cases norm_1dd54055c470_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　瓶装气体销售单位应当根据瓶装气体特性，定期对瓶装气体用户进行安全用气入户检查和安全知识宣传。 -/
def norm_1dd54055c470_18 : Norm := ⟨"瓶装气体销售单位", "根据瓶装气体特性，定期对瓶装气体用户进行安全用气入户检查和安全知识宣传", .require⟩
theorem cases_1dd54055c470_18 : Cases norm_1dd54055c470_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　任何单位和个人不得在人员聚集的公共区域、地下或者半地下建筑物以及城市建成区小区范围内的车库、储藏室等场所存放盛装燃气和危险化学品气体的气瓶。 -/
def norm_1dd54055c470_23 : Norm := ⟨"任何单位和个人", "在人员聚集的公共区域、地下或者半地下建筑物以及城市建成区小区范围内的车库、储藏室等场所存放盛装燃气和危险化学品气体的气瓶", .forbid⟩
theorem cases_1dd54055c470_23 : Cases norm_1dd54055c470_23 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　负有气瓶和瓶装气体安全监督管理职责的部门以及相关行业主管部门应当结合日常监督管理工作，加强用气安全宣传教育，普及安全知识，增强社会公众的安全意识。 -/
def norm_1dd54055c470_31 : Norm := ⟨"负有气瓶和瓶装气体安全监督管理职责的部门以及相关行业主管部门", "结合日常监督管理工作，加强用气安全宣传教育，普及安全知识，增强社会公众的安全意识", .require⟩
theorem cases_1dd54055c470_31 : Cases norm_1dd54055c470_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　气瓶充装单位应当及时追踪超过检验有效期或者达到报废期的气瓶信息，通知相关单位或者气体用户停止使用并交回气瓶。 -/
def norm_1dd54055c470_32 : Norm := ⟨"气瓶充装单位", "及时追踪超过检验有效期或者达到报废期的气瓶信息，通知相关单位或者气体用户停止使用并交回气瓶", .require⟩
theorem cases_1dd54055c470_32 : Cases norm_1dd54055c470_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　气瓶检验机构应当在依法核准的范围内开展气瓶检验和报废处理工作，出具检验报告和报废处理证明并对其负责。 -/
def norm_1dd54055c470_33 : Norm := ⟨"气瓶检验机构", "在依法核准的范围内开展气瓶检验和报废处理工作，出具检验报告和报废处理证明并对其负责", .require⟩
theorem cases_1dd54055c470_33 : Cases norm_1dd54055c470_33 .aligned .opposed := obligation _ _

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
-/
/- 原文节选　第九条　涉海相关行业协会应当制定相关行业自律规定，加强行业海上交通安全制度建设。 -/
def norm_8fc48d1f0467_9 : Norm := ⟨"涉海相关行业协会", "制定相关行业自律规定，加强行业海上交通安全制度建设", .require⟩
theorem cases_8fc48d1f0467_9 : Cases norm_8fc48d1f0467_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　交通运输行政管理部门应当依法组织制定港口章程，明确其所管辖港口的航道条件、港池水深等情况，并向社会公布。 -/
def norm_8fc48d1f0467_27 : Norm := ⟨"交通运输行政管理部门", "依法组织制定港口章程，明确其所管辖港口的航道条件、港池水深等情况，并向社会公布", .require⟩
theorem cases_8fc48d1f0467_27 : Cases norm_8fc48d1f0467_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市人民政府应当编制海上搜寻救助应急能力建设规划，统筹协调搜寻救助应急装备物资、救助力量和救助能力科学化发展，提升海上搜寻救助行动能力。 -/
def norm_8fc48d1f0467_38 : Norm := ⟨"市人民政府", "编制海上搜寻救助应急能力建设规划，统筹协调搜寻救助应急装备物资、救助力量和救助能力科学化发展，提升海上搜寻救助行动能力", .require⟩
theorem cases_8fc48d1f0467_38 : Cases norm_8fc48d1f0467_38 .aligned .opposed := obligation _ _

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
-/
/- 原文节选　第十条　市城乡规划主管部门应当会同发展改革、生态环境、住房城乡建设、交通运输、水行政、海洋、林业、海事等部门和区（县级市）人民政府，组织编制全市统一的海岸带保护专项规划，确定海岸带保护范围、分类保护体系和管控要求。 -/
def norm_329ec2c4b1d8_10 : Norm := ⟨"市城乡规划主管部门", "会同发展改革、生态环境、住房城乡建设、交通运输、水行政、海洋、林业、海事等部门和区（县级市）人民政府，组织编制全市统一的海岸带保护专项规划，确定海岸带保护范围、分类保护体系和管控要求", .require⟩
theorem cases_329ec2c4b1d8_10 : Cases norm_329ec2c4b1d8_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　区（县级市）人民政府应当制定海岸带整治修复计划，对因潮汐侵蚀等自然灾害和开发利用等人类活动破坏的海岸带进行整治修复。 -/
def norm_329ec2c4b1d8_22 : Norm := ⟨"区（县级市）人民政府", "制定海岸带整治修复计划，对因潮汐侵蚀等自然灾害和开发利用等人类活动破坏的海岸带进行整治修复", .require⟩
theorem cases_329ec2c4b1d8_22 : Cases norm_329ec2c4b1d8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公共休闲场所管理单位应当按照海岸带保护要求建立健全管理制度，科学合理设置服务项目，配备相应服务设施。 -/
def norm_329ec2c4b1d8_27 : Norm := ⟨"公共休闲场所管理单位", "按照海岸带保护要求建立健全管理制度，科学合理设置服务项目，配备相应服务设施", .require⟩
theorem cases_329ec2c4b1d8_27 : Cases norm_329ec2c4b1d8_27 .aligned .opposed := obligation _ _

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
-/
/- 原文节选　第八条　市渔业行政主管部门应当会同有关部门编制全市海洋牧场规划，报请市人民政府批准后组织实施。 -/
def norm_d5cae19aab85_8 : Norm := ⟨"市渔业行政主管部门", "会同有关部门编制全市海洋牧场规划，报请市人民政府批准后组织实施", .require⟩
theorem cases_d5cae19aab85_8 : Cases norm_d5cae19aab85_8 .aligned .opposed := obligation _ _

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
-/
/- 原文节选　第十四条　温泉资源开采单位应当遵守取水总量控制和定额管理要求，使用先进节约用水技术、工艺和设备，采取循环用水、综合利用等措施，推动数字化、智能化、绿色化技术改造，降低用水消耗。 -/
def norm_5aebaae81f5b_14 : Norm := ⟨"温泉资源开采单位", "遵守取水总量控制和定额管理要求，使用先进节约用水技术、工艺和设备，采取循环用水、综合利用等措施，推动数字化、智能化、绿色化技术改造，降低用水消耗", .require⟩
theorem cases_5aebaae81f5b_14 : Cases norm_5aebaae81f5b_14 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　温泉资源采矿权人应当依据地质条件、资源自然赋存状况对温泉资源实行保护性限量开采。 -/
def norm_5aebaae81f5b_18 : Norm := ⟨"温泉资源采矿权人", "依据地质条件、资源自然赋存状况对温泉资源实行保护性限量开采", .require⟩
theorem cases_5aebaae81f5b_18 : Cases norm_5aebaae81f5b_18 .aligned .opposed := obligation _ _

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
-/
/- 原文节选　第十九条　区（县级市）人民政府应当制定老旧居民小区改造提升规划，组织对小区内破损欠缺的基础设施、公共交通设施和建筑物、构筑物等进行修补更新，完善优化停车出行、园林绿化、文化娱乐、运动健身、卫生医疗、健康养老等服务功能。 -/
def norm_a351da003a05_19 : Norm := ⟨"区（县级市）人民政府", "制定老旧居民小区改造提升规划，组织对小区内破损欠缺的基础设施、公共交通设施和建筑物、构筑物等进行修补更新，完善优化停车出行、园林绿化、文化娱乐、运动健身、卫生医疗、健康养老等服务功能", .require⟩
theorem cases_a351da003a05_19 : Cases norm_a351da003a05_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　公安机关交通管理部门应当组织建设公共停车信息系统，向社会提供停车指引服务。 -/
def norm_a351da003a05_39 : Norm := ⟨"公安机关交通管理部门", "组织建设公共停车信息系统，向社会提供停车指引服务", .require⟩
theorem cases_a351da003a05_39 : Cases norm_a351da003a05_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　城市建设管理主管部门应当按照一次性集中建设和改造的原则，建立健全城市管网设施建设和改造综合协调机制，组织电力、通信、广播电视、给水、排水、燃气、热力等管网设施的集中建设和改造活动。 -/
def norm_a351da003a05_49 : Norm := ⟨"城市建设管理主管部门", "按照一次性集中建设和改造的原则，建立健全城市管网设施建设和改造综合协调机制，组织电力、通信、广播电视、给水、排水、燃气、热力等管网设施的集中建设和改造活动", .require⟩
theorem cases_a351da003a05_49 : Cases norm_a351da003a05_49 .aligned .opposed := obligation _ _

/- 原文节选　第七十七条　市人民政府应当定期组织开展精致城市载体评选活动，对体现精致理念的居民小区、街道、公园、公共厕所、绿道步道、校园、城市书房等予以表彰。 -/
def norm_a351da003a05_77 : Norm := ⟨"市人民政府", "定期组织开展精致城市载体评选活动，对体现精致理念的居民小区、街道、公园、公共厕所、绿道步道、校园、城市书房等予以表彰", .require⟩
theorem cases_a351da003a05_77 : Cases norm_a351da003a05_77 .aligned .opposed := obligation _ _

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
-/
/- 原文节选　第七条　各级人民政府应当广泛开展节水宣传教育活动，依法将节水纳入市民文明素质教育和中小学教育教学内容，普及节水知识，提高全社会保护水资源意识和节水意识。 -/
def norm_96c2df1d4fe3_7 : Norm := ⟨"各级人民政府", "广泛开展节水宣传教育活动，依法将节水纳入市民文明素质教育和中小学教育教学内容，普及节水知识，提高全社会保护水资源意识和节水意识", .require⟩
theorem cases_96c2df1d4fe3_7 : Cases norm_96c2df1d4fe3_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用水单位应当建立用水管理制度，做好用水记录和统计台账，加强对用水状况的日常管理。 -/
def norm_96c2df1d4fe3_15 : Norm := ⟨"用水单位", "建立用水管理制度，做好用水记录和统计台账，加强对用水状况的日常管理", .require⟩
theorem cases_96c2df1d4fe3_15 : Cases norm_96c2df1d4fe3_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当加大财政投入，支持节水农业设施和小型水利设施建设。 -/
def norm_96c2df1d4fe3_20 : Norm := ⟨"各级人民政府", "加大财政投入，支持节水农业设施和小型水利设施建设", .require⟩
theorem cases_96c2df1d4fe3_20 : Cases norm_96c2df1d4fe3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　工业企业应当采用先进的技术、工艺和设备，提高水的重复利用率。 -/
def norm_96c2df1d4fe3_21 : Norm := ⟨"工业企业", "采用先进的技术、工艺和设备，提高水的重复利用率", .require⟩
theorem cases_96c2df1d4fe3_21 : Cases norm_96c2df1d4fe3_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城市公共供水单位应当加强对供水管网的日常维护管理，建立巡查制度，采取措施控制水的漏损。 -/
def norm_96c2df1d4fe3_28 : Norm := ⟨"城市公共供水单位", "加强对供水管网的日常维护管理，建立巡查制度，采取措施控制水的漏损", .require⟩
theorem cases_96c2df1d4fe3_28 : Cases norm_96c2df1d4fe3_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当建设完善再生水输配管网等设施，提高再生水供水能力。 -/
def norm_96c2df1d4fe3_34 : Norm := ⟨"各级人民政府", "建设完善再生水输配管网等设施，提高再生水供水能力", .require⟩
theorem cases_96c2df1d4fe3_34 : Cases norm_96c2df1d4fe3_34 .aligned .opposed := obligation _ _

end LocalLaw.Duty
