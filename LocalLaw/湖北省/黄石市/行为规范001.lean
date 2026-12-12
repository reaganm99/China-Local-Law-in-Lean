import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
-/
/- 原文节选　第七条　市人民代表大会及其常务委员会应当坚持以人为本、立法为民理念，推进科学立法、民主立法、依法立法，加强立法工作组织协调，发挥在立法工作中的主导作用。 -/
def norm_f063caa8ad81_7 : Norm := ⟨"市人民代表大会及其常务委员会", "坚持以人为本、立法为民理念，推进科学立法、民主立法、依法立法，加强立法工作组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_f063caa8ad81_7 : Cases norm_f063caa8ad81_7 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　常务委员会应当加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_f063caa8ad81_63 : Norm := ⟨"常务委员会", "加强立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_f063caa8ad81_63 : Cases norm_f063caa8ad81_63 .aligned .opposed := obligation _ _

/- 《黄石市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08dfad9c2608b
-/
/- 原文节选　第八条　市城市管理主管部门应当会同自然资源、住房和城市更新、公安机关交通管理、交通运输等部门，依据国土空间规划、城市综合交通体系规划和交通状况需求，组织编制停车场专项规划，报市人民政府批准后实施。 -/
def norm_526414e6e088_8 : Norm := ⟨"市城市管理主管部门", "会同自然资源、住房和城市更新、公安机关交通管理、交通运输等部门，依据国土空间规划、城市综合交通体系规划和交通状况需求，组织编制停车场专项规划，报市人民政府批准后实施", .require⟩
theorem cases_526414e6e088_8 : Cases norm_526414e6e088_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市城市管理主管部门应当会同自然资源、住房和城市更新、公安机关交通管理、交通运输等部门，根据停车场专项规划，制定公共停车场年度建设计划，报市人民政府批准后实施。 -/
def norm_526414e6e088_9 : Norm := ⟨"市城市管理主管部门", "会同自然资源、住房和城市更新、公安机关交通管理、交通运输等部门，根据停车场专项规划，制定公共停车场年度建设计划，报市人民政府批准后实施", .require⟩
theorem cases_526414e6e088_9 : Cases norm_526414e6e088_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市自然资源主管部门应当会同城市管理、住房和城市更新、公安机关交通管理、交通运输等部门，根据国家、省有关规定以及停车场专项规划，结合城区功能布局、土地开发强度、公共交通服务水平、道路通行能力等因素，科学制定建设项目停车位配建指标，报市人民政府批准后向社会公布实施。 -/
def norm_526414e6e088_11 : Norm := ⟨"市自然资源主管部门", "会同城市管理、住房和城市更新、公安机关交通管理、交通运输等部门，根据国家、省有关规定以及停车场专项规划，结合城区功能布局、土地开发强度、公共交通服务水平、道路通行能力等因素，科学制定建设项目停车位配建指标，报市人民政府批准后向社会公布实施", .require⟩
theorem cases_526414e6e088_11 : Cases norm_526414e6e088_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市城市管理主管部门应当会同市公安机关交通管理、市住房和城市更新等部门，建设全市智慧停车管理服务系统，依法采集、处理停车车位信息，推动资源共享和供需匹配，向社会实时提供停车信息服务。 -/
def norm_526414e6e088_20 : Norm := ⟨"市城市管理主管部门", "会同市公安机关交通管理、市住房和城市更新等部门，建设全市智慧停车管理服务系统，依法采集、处理停车车位信息，推动资源共享和供需匹配，向社会实时提供停车信息服务", .require⟩
theorem cases_526414e6e088_20 : Cases norm_526414e6e088_20 .aligned .opposed := obligation _ _

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
-/
/- 原文节选　第八条　交通运输主管部门应当会同发展改革、公安、自然资源和城乡建设等部门，根据国土空间总体规划、综合交通专项规划，编制公共交通专项规划，报本级人民政府批准后组织实施，并向社会公布。 -/
def norm_80299e21f8eb_8 : Norm := ⟨"交通运输主管部门", "会同发展改革、公安、自然资源和城乡建设等部门，根据国土空间总体规划、综合交通专项规划，编制公共交通专项规划，报本级人民政府批准后组织实施，并向社会公布", .require⟩
theorem cases_80299e21f8eb_8 : Cases norm_80299e21f8eb_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公安机关应当会同交通运输等有关部门，在有条件的道路合理设置公共交通专用车道以及优先通行的交通标识，提高公共交通的运行效率。 -/
def norm_80299e21f8eb_13 : Norm := ⟨"公安机关", "会同交通运输等有关部门，在有条件的道路合理设置公共交通专用车道以及优先通行的交通标识，提高公共交通的运行效率", .require⟩
theorem cases_80299e21f8eb_13 : Cases norm_80299e21f8eb_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自占用、迁移、拆除或者破坏、毁损公共交通设施。 -/
def norm_80299e21f8eb_15 : Norm := ⟨"任何单位和个人", "擅自占用、迁移、拆除或者破坏、毁损公共交通设施", .forbid⟩
theorem cases_80299e21f8eb_15 : Cases norm_80299e21f8eb_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　交通运输主管部门应当会同公安机关，根据公共交通专项规划和城市发展、公众出行的需要，广泛征求有关部门和社会公众意见，合理设置公共交通线路，并向社会公布。 -/
def norm_80299e21f8eb_21 : Norm := ⟨"交通运输主管部门", "会同公安机关，根据公共交通专项规划和城市发展、公众出行的需要，广泛征求有关部门和社会公众意见，合理设置公共交通线路，并向社会公布", .require⟩
theorem cases_80299e21f8eb_21 : Cases norm_80299e21f8eb_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　交通运输主管部门应当建立健全公共交通运营企业服务质量评价制度，定期组织评价，评价结果作为核定财政补贴、配置线路资源和线路运营权准入与退出的重要依据。 -/
def norm_80299e21f8eb_32 : Norm := ⟨"交通运输主管部门", "建立健全公共交通运营企业服务质量评价制度，定期组织评价，评价结果作为核定财政补贴、配置线路资源和线路运营权准入与退出的重要依据", .require⟩
theorem cases_80299e21f8eb_32 : Cases norm_80299e21f8eb_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当组织有关部门划定城市轨道交通线路安全保护区，制定安全保护区管理制度。 -/
def norm_80299e21f8eb_33 : Norm := ⟨"市人民政府", "组织有关部门划定城市轨道交通线路安全保护区，制定安全保护区管理制度", .require⟩
theorem cases_80299e21f8eb_33 : Cases norm_80299e21f8eb_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　交通运输主管部门应当会同有关部门制定公共交通突发事件应急预案，并报本级人民政府批准。 -/
def norm_80299e21f8eb_34 : Norm := ⟨"交通运输主管部门", "会同有关部门制定公共交通突发事件应急预案，并报本级人民政府批准", .require⟩
theorem cases_80299e21f8eb_34 : Cases norm_80299e21f8eb_34 .aligned .opposed := obligation _ _

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
-/
/- 原文节选　第十二条　商务行政主管部门应当定期对商业网点专项规划实施情况进行评估，并将评估结果作为修改、补充和完善商业网点专项规划的依据。 -/
def norm_0b16ab7dc0c1_12 : Norm := ⟨"商务行政主管部门", "定期对商业网点专项规划实施情况进行评估，并将评估结果作为修改、补充和完善商业网点专项规划的依据", .require⟩
theorem cases_0b16ab7dc0c1_12 : Cases norm_0b16ab7dc0c1_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市商务行政主管部门应当根据商业网点专项规划，会同本级发展和改革、规划、国土资源等行政主管部门，建立商业网点建设项目库，编制年度重点建设计划，定期发布商业网点建设指导目录。 -/
def norm_0b16ab7dc0c1_13 : Norm := ⟨"市商务行政主管部门", "根据商业网点专项规划，会同本级发展和改革、规划、国土资源等行政主管部门，建立商业网点建设项目库，编制年度重点建设计划，定期发布商业网点建设指导目录", .require⟩
theorem cases_0b16ab7dc0c1_13 : Cases norm_0b16ab7dc0c1_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　商务行政主管部门应当加强对商业网点的监督管理，建立商业面积监测预警制度，合理引导社会资金投向。 -/
def norm_0b16ab7dc0c1_20 : Norm := ⟨"商务行政主管部门", "加强对商业网点的监督管理，建立商业面积监测预警制度，合理引导社会资金投向", .require⟩
theorem cases_0b16ab7dc0c1_20 : Cases norm_0b16ab7dc0c1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　商务行政主管部门应当根据商业网点规划、建设和管理需要，建立商业网点公共服务信息平台，为社会公众提供商业网点规划展示、投资建设、网点查询、购物消费等信息服务。 -/
def norm_0b16ab7dc0c1_22 : Norm := ⟨"商务行政主管部门", "根据商业网点规划、建设和管理需要，建立商业网点公共服务信息平台，为社会公众提供商业网点规划展示、投资建设、网点查询、购物消费等信息服务", .require⟩
theorem cases_0b16ab7dc0c1_22 : Cases norm_0b16ab7dc0c1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　临街的商业网点经营者不得出店经营、作业或者展示商品。 -/
def norm_0b16ab7dc0c1_24 : Norm := ⟨"临街的商业网点经营者", "出店经营、作业或者展示商品", .forbid⟩
theorem cases_0b16ab7dc0c1_24 : Cases norm_0b16ab7dc0c1_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　商务行政主管部门应当根据辖区内商业网点管理需要，牵头组织规划、城乡建设、城市管理、公安、工商行政管理等部门开展联合执法。 -/
def norm_0b16ab7dc0c1_25 : Norm := ⟨"商务行政主管部门", "根据辖区内商业网点管理需要，牵头组织规划、城乡建设、城市管理、公安、工商行政管理等部门开展联合执法", .require⟩
theorem cases_0b16ab7dc0c1_25 : Cases norm_0b16ab7dc0c1_25 .aligned .opposed := obligation _ _

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
-/
/- 原文节选　第二十四条　城镇排水主管部门应当按照排水行为影响城镇排水设施安全运行的程度，制定实施办法，对排水户实行分级分类管理。 -/
def norm_81ad4ce469b3_24 : Norm := ⟨"城镇排水主管部门", "按照排水行为影响城镇排水设施安全运行的程度，制定实施办法，对排水户实行分级分类管理", .require⟩
theorem cases_81ad4ce469b3_24 : Cases norm_81ad4ce469b3_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城镇排水主管部门应当建立日常监督管理机制，全过程监督管理城镇排水设施的运营、维护。 -/
def norm_81ad4ce469b3_27 : Norm := ⟨"城镇排水主管部门", "建立日常监督管理机制，全过程监督管理城镇排水设施的运营、维护", .require⟩
theorem cases_81ad4ce469b3_27 : Cases norm_81ad4ce469b3_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　城镇污水处理设施运营维护单位应当按照国家、省相关规定，安装与城镇排水主管部门、生态环境主管部门联网的在线监测设备，检测进出水水质水量，保证出水水质符合国家和地方规定的排放标准。 -/
def norm_81ad4ce469b3_28 : Norm := ⟨"城镇污水处理设施运营维护单位", "按照国家、省相关规定，安装与城镇排水主管部门、生态环境主管部门联网的在线监测设备，检测进出水水质水量，保证出水水质符合国家和地方规定的排放标准", .require⟩
theorem cases_81ad4ce469b3_28 : Cases norm_81ad4ce469b3_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　城镇污水处理设施运营维护单位不得擅自停运或者部分停运污水处理设施。 -/
def norm_81ad4ce469b3_29 : Norm := ⟨"城镇污水处理设施运营维护单位", "擅自停运或者部分停运污水处理设施", .forbid⟩
theorem cases_81ad4ce469b3_29 : Cases norm_81ad4ce469b3_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　排水单位和个人应当按照国家有关规定缴纳污水处理费。 -/
def norm_81ad4ce469b3_33 : Norm := ⟨"排水单位和个人", "按照国家有关规定缴纳污水处理费", .require⟩
theorem cases_81ad4ce469b3_33 : Cases norm_81ad4ce469b3_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城镇排水主管部门应当会同生态环境、水利和湖泊、应急管理、气象等有关部门建立信息化管理系统，组织有关单位在城镇排水设施关键节点、易涝点布设智能化感知终端设备，实现远程监测、信息采集、智能调度、灾情预警等功能，提高排水与污水处理的智慧化水平。 -/
def norm_81ad4ce469b3_34 : Norm := ⟨"城镇排水主管部门", "会同生态环境、水利和湖泊、应急管理、气象等有关部门建立信息化管理系统，组织有关单位在城镇排水设施关键节点、易涝点布设智能化感知终端设备，实现远程监测、信息采集、智能调度、灾情预警等功能，提高排水与污水处理的智慧化水平", .require⟩
theorem cases_81ad4ce469b3_34 : Cases norm_81ad4ce469b3_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　城镇排水主管部门应当会同有关部门，按照国家有关规定划定城镇排水设施保护范围，并向社会公布。 -/
def norm_81ad4ce469b3_38 : Norm := ⟨"城镇排水主管部门", "会同有关部门，按照国家有关规定划定城镇排水设施保护范围，并向社会公布", .require⟩
theorem cases_81ad4ce469b3_38 : Cases norm_81ad4ce469b3_38 .aligned .opposed := obligation _ _

/- 《黄石市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a6d174bbe
-/
/- 原文节选　第八条　各级人民政府及其有关部门应当加强工业遗产保护的宣传教育，提高社会公众对工业遗产价值的认知以及欣赏水平，增强全社会保护工业遗产的自觉性。 -/
def norm_50efdab57984_8 : Norm := ⟨"各级人民政府及其有关部门", "加强工业遗产保护的宣传教育，提高社会公众对工业遗产价值的认知以及欣赏水平，增强全社会保护工业遗产的自觉性", .require⟩
theorem cases_50efdab57984_8 : Cases norm_50efdab57984_8 .aligned .opposed := obligation _ _

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
-/
/- 原文节选　第二十一条　任何单位和个人不得在临街建（构）筑物的阳台外、窗户外放置、悬挂有碍市容的物品。 -/
def norm_87aa5a181f3a_21 : Norm := ⟨"任何单位和个人", "在临街建（构）筑物的阳台外、窗户外放置、悬挂有碍市容的物品", .forbid⟩
theorem cases_87aa5a181f3a_21 : Cases norm_87aa5a181f3a_21 .opposed .aligned := prohibition _ _

/- 原文节选　第三十三条　任何单位和个人不得擅自在道路、公共场所摆摊设点，占道经营。 -/
def norm_87aa5a181f3a_33 : Norm := ⟨"任何单位和个人", "擅自在道路、公共场所摆摊设点，占道经营", .forbid⟩
theorem cases_87aa5a181f3a_33 : Cases norm_87aa5a181f3a_33 .opposed .aligned := prohibition _ _

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
-/
/- 原文节选　第四条　市人民政府应当加强对房屋安全管理工作的领导，建立健全房屋安全管理工作体系和机制，协调解决房屋安全管理工作中的重大问题。 -/
def norm_706422380809_4 : Norm := ⟨"市人民政府", "加强对房屋安全管理工作的领导，建立健全房屋安全管理工作体系和机制，协调解决房屋安全管理工作中的重大问题", .require⟩
theorem cases_706422380809_4 : Cases norm_706422380809_4 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当按照法律、法规等的规定以及合同约定，承担房屋质量保修责任。 -/
def norm_706422380809_12 : Norm := ⟨"建设单位", "按照法律、法规等的规定以及合同约定，承担房屋质量保修责任", .require⟩
theorem cases_706422380809_12 : Cases norm_706422380809_12 .aligned .opposed := obligation _ _

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
-/
/- 原文节选　第八条　公民应当热爱祖国，遵守宪法和法律法规，遵守社会主义道德、公序良俗及其他文明行为规范，传承传播包容、创新、唯实、自强的黄石精神，自觉抵制不文明行为。 -/
def norm_c5c7a528b6c9_8 : Norm := ⟨"公民", "热爱祖国，遵守宪法和法律法规，遵守社会主义道德、公序良俗及其他文明行为规范，传承传播包容、创新、唯实、自强的黄石精神，自觉抵制不文明行为", .require⟩
theorem cases_c5c7a528b6c9_8 : Cases norm_c5c7a528b6c9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公民应当文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，爱护自然遗迹、文化遗迹和旅游设施。 -/
def norm_c5c7a528b6c9_12 : Norm := ⟨"公民", "文明旅游，尊重当地风俗习惯、文化传统和宗教信仰，爱护自然遗迹、文化遗迹和旅游设施", .require⟩
theorem cases_c5c7a528b6c9_12 : Cases norm_c5c7a528b6c9_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公民应当文明用餐、适量点餐、合理消费。 -/
def norm_c5c7a528b6c9_13 : Norm := ⟨"公民", "文明用餐、适量点餐、合理消费", .require⟩
theorem cases_c5c7a528b6c9_13 : Cases norm_c5c7a528b6c9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　公民应当文明就医，配合开展诊疗活动，自觉维护正常的医疗秩序，不侮辱、谩骂、威胁、殴打医务人员，不在医疗场所聚众闹事。 -/
def norm_c5c7a528b6c9_14 : Norm := ⟨"公民", "文明就医，配合开展诊疗活动，自觉维护正常的医疗秩序，不侮辱、谩骂、威胁、殴打医务人员，不在医疗场所聚众闹事", .require⟩
theorem cases_c5c7a528b6c9_14 : Cases norm_c5c7a528b6c9_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公民应当文明上网，不编造、传播虚假、低俗信息，不发送骚扰信息，不以发帖、跟帖、转发、评论等方式侮辱、诽谤他人。 -/
def norm_c5c7a528b6c9_15 : Norm := ⟨"公民", "文明上网，不编造、传播虚假、低俗信息，不发送骚扰信息，不以发帖、跟帖、转发、评论等方式侮辱、诽谤他人", .require⟩
theorem cases_c5c7a528b6c9_15 : Cases norm_c5c7a528b6c9_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当文明饲养宠物，做好宠物日常管理，不干扰他人正常生活。 -/
def norm_c5c7a528b6c9_16 : Norm := ⟨"公民", "文明饲养宠物，做好宠物日常管理，不干扰他人正常生活", .require⟩
theorem cases_c5c7a528b6c9_16 : Cases norm_c5c7a528b6c9_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　公民应当遵守社区生活规范，不在公共走道、楼梯间、安全出口处等区域堆放物品、停放电动车或者给电动车充电，不从建筑物内向外抛洒物品，不在阳台、窗户外沿摆放或者悬挂物品。 -/
def norm_c5c7a528b6c9_17 : Norm := ⟨"公民", "遵守社区生活规范，不在公共走道、楼梯间、安全出口处等区域堆放物品、停放电动车或者给电动车充电，不从建筑物内向外抛洒物品，不在阳台、窗户外沿摆放或者悬挂物品", .require⟩
theorem cases_c5c7a528b6c9_17 : Cases norm_c5c7a528b6c9_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　教育主管部门应当推进文明校园建设，指导、督促学校开展文明行为教育和实践活动。 -/
def norm_c5c7a528b6c9_27 : Norm := ⟨"教育主管部门", "推进文明校园建设，指导、督促学校开展文明行为教育和实践活动", .require⟩
theorem cases_c5c7a528b6c9_27 : Cases norm_c5c7a528b6c9_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公安机关应当加强社会治安管理、交通安全管理、网络安全监管和公共秩序维护，依法制止扰乱公共场所秩序、破坏交通秩序的不文明行为。 -/
def norm_c5c7a528b6c9_28 : Norm := ⟨"公安机关", "加强社会治安管理、交通安全管理、网络安全监管和公共秩序维护，依法制止扰乱公共场所秩序、破坏交通秩序的不文明行为", .require⟩
theorem cases_c5c7a528b6c9_28 : Cases norm_c5c7a528b6c9_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　社会工作部门应当加强志愿者注册管理，推进志愿服务事业持续发展。 -/
def norm_c5c7a528b6c9_29 : Norm := ⟨"社会工作部门", "加强志愿者注册管理，推进志愿服务事业持续发展", .require⟩
theorem cases_c5c7a528b6c9_29 : Cases norm_c5c7a528b6c9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　卫生健康主管部门应当普及疾病预防和健康科学知识与技能，倡导文明健康的生活方式。 -/
def norm_c5c7a528b6c9_30 : Norm := ⟨"卫生健康主管部门", "普及疾病预防和健康科学知识与技能，倡导文明健康的生活方式", .require⟩
theorem cases_c5c7a528b6c9_30 : Cases norm_c5c7a528b6c9_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　城市管理主管部门应当加强市容和环境卫生管理，依法劝告、制止、查处与城市管理相关的不文明行为。 -/
def norm_c5c7a528b6c9_31 : Norm := ⟨"城市管理主管部门", "加强市容和环境卫生管理，依法劝告、制止、查处与城市管理相关的不文明行为", .require⟩
theorem cases_c5c7a528b6c9_31 : Cases norm_c5c7a528b6c9_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　互联网信息管理部门应当统筹推进网络信息内容生态治理和监督管理，制定互联网文明行为规范，完善网络不文明信息监管机制，及时制止和妥善处置网络不文明行为，培育健康向上向善的互联网文化。 -/
def norm_c5c7a528b6c9_32 : Norm := ⟨"互联网信息管理部门", "统筹推进网络信息内容生态治理和监督管理，制定互联网文明行为规范，完善网络不文明信息监管机制，及时制止和妥善处置网络不文明行为，培育健康向上向善的互联网文化", .require⟩
theorem cases_c5c7a528b6c9_32 : Cases norm_c5c7a528b6c9_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　窗口服务行业和单位应当根据服务对象、服务范围等制定文明服务规范，规范设置服务窗口，开展具有行业特色的文明行为促进活动，教育和督促工作人员做到文明用语、礼貌待人、规范服务。 -/
def norm_c5c7a528b6c9_34 : Norm := ⟨"窗口服务行业和单位", "根据服务对象、服务范围等制定文明服务规范，规范设置服务窗口，开展具有行业特色的文明行为促进活动，教育和督促工作人员做到文明用语、礼貌待人、规范服务", .require⟩
theorem cases_c5c7a528b6c9_34 : Cases norm_c5c7a528b6c9_34 .aligned .opposed := obligation _ _

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
-/
/- 原文节选　第十三条　市住房和城乡建设部门应当会同自然资源和规划、水利和湖泊、城市管理等部门，根据海绵城市建设技术标准要求，编制海绵城市建设工程标准图集和技术导则，服务指导海绵城市建设。 -/
def norm_1dc2b558c1ff_13 : Norm := ⟨"市住房和城乡建设部门", "会同自然资源和规划、水利和湖泊、城市管理等部门，根据海绵城市建设技术标准要求，编制海绵城市建设工程标准图集和技术导则，服务指导海绵城市建设", .require⟩
theorem cases_1dc2b558c1ff_13 : Cases norm_1dc2b558c1ff_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　建设单位应当在设计、施工、监理等招标文件和合同中载明海绵城市设施建设相关要求，并组织设计、施工、监理等相关单位落实。 -/
def norm_1dc2b558c1ff_17 : Norm := ⟨"建设单位", "在设计、施工、监理等招标文件和合同中载明海绵城市设施建设相关要求，并组织设计、施工、监理等相关单位落实", .require⟩
theorem cases_1dc2b558c1ff_17 : Cases norm_1dc2b558c1ff_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　设计单位应当按照海绵城市建设相关标准和技术规范，进行项目的海绵城市设计，编制海绵城市建设设计专篇，落实海绵城市建设管控要求。 -/
def norm_1dc2b558c1ff_18 : Norm := ⟨"设计单位", "按照海绵城市建设相关标准和技术规范，进行项目的海绵城市设计，编制海绵城市建设设计专篇，落实海绵城市建设管控要求", .require⟩
theorem cases_1dc2b558c1ff_18 : Cases norm_1dc2b558c1ff_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　施工图审查机构应当对施工图设计的海绵城市建设设计专篇进行审查。 -/
def norm_1dc2b558c1ff_19 : Norm := ⟨"施工图审查机构", "对施工图设计的海绵城市建设设计专篇进行审查", .require⟩
theorem cases_1dc2b558c1ff_19 : Cases norm_1dc2b558c1ff_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　施工单位应当按照工程设计图纸和施工技术标准施工，保证建筑材料、构配件和设备采购质量，并按照有关规定进行检验和抽样送检，对海绵城市设施施工质量负责。 -/
def norm_1dc2b558c1ff_20 : Norm := ⟨"施工单位", "按照工程设计图纸和施工技术标准施工，保证建筑材料、构配件和设备采购质量，并按照有关规定进行检验和抽样送检，对海绵城市设施施工质量负责", .require⟩
theorem cases_1dc2b558c1ff_20 : Cases norm_1dc2b558c1ff_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　监理单位应当按照法律、法规以及海绵城市建设相关标准和技术规范、设计文件等实施监理，对施工质量承担监理责任。 -/
def norm_1dc2b558c1ff_21 : Norm := ⟨"监理单位", "按照法律、法规以及海绵城市建设相关标准和技术规范、设计文件等实施监理，对施工质量承担监理责任", .require⟩
theorem cases_1dc2b558c1ff_21 : Cases norm_1dc2b558c1ff_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　住房和城乡建设部门应当将海绵城市建设内容纳入建设工程质量监管范围，会同有关部门对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督管理。 -/
def norm_1dc2b558c1ff_22 : Norm := ⟨"住房和城乡建设部门", "将海绵城市建设内容纳入建设工程质量监管范围，会同有关部门对建设项目中海绵城市设施的原材料、施工工艺、施工质量等进行监督管理", .require⟩
theorem cases_1dc2b558c1ff_22 : Cases norm_1dc2b558c1ff_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市住房和城乡建设部门应当会同自然资源和规划、水利和湖泊、城市管理等部门，结合本市实际，制定海绵城市建设豁免清单，报市人民政府批准后实施。 -/
def norm_1dc2b558c1ff_24 : Norm := ⟨"市住房和城乡建设部门", "会同自然资源和规划、水利和湖泊、城市管理等部门，结合本市实际，制定海绵城市建设豁免清单，报市人民政府批准后实施", .require⟩
theorem cases_1dc2b558c1ff_24 : Cases norm_1dc2b558c1ff_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当建立海绵城市建设数据库和信息管理系统，并与相关信息平台实现信息共享，提高海绵城市建设管理的信息化水平。 -/
def norm_1dc2b558c1ff_30 : Norm := ⟨"市人民政府", "建立海绵城市建设数据库和信息管理系统，并与相关信息平台实现信息共享，提高海绵城市建设管理的信息化水平", .require⟩
theorem cases_1dc2b558c1ff_30 : Cases norm_1dc2b558c1ff_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　市住房和城乡建设部门应当建立海绵城市建设专家库，提供海绵城市建设技术指导和意见咨询，对重大事项实施论证。 -/
def norm_1dc2b558c1ff_32 : Norm := ⟨"市住房和城乡建设部门", "建立海绵城市建设专家库，提供海绵城市建设技术指导和意见咨询，对重大事项实施论证", .require⟩
theorem cases_1dc2b558c1ff_32 : Cases norm_1dc2b558c1ff_32 .aligned .opposed := obligation _ _

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
-/
/- 原文节选　第九条　市场监督管理部门应当向社会公开电动自行车获得强制性产品认证相关信息的查询途径。 -/
def norm_0f57e5f208ac_9 : Norm := ⟨"市场监督管理部门", "向社会公开电动自行车获得强制性产品认证相关信息的查询途径", .require⟩
theorem cases_0f57e5f208ac_9 : Cases norm_0f57e5f208ac_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当组织市住房和城乡建设等相关部门制定本市住宅小区电动自行车等非机动车停车、充电设施设置规范。 -/
def norm_0f57e5f208ac_28 : Norm := ⟨"市人民政府", "组织市住房和城乡建设等相关部门制定本市住宅小区电动自行车等非机动车停车、充电设施设置规范", .require⟩
theorem cases_0f57e5f208ac_28 : Cases norm_0f57e5f208ac_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　消防救援机构应当组织开展电动自行车消防安全专题培训，指导和督促公共场所和住宅小区的管理单位开展防火安全巡查、消防宣传教育和应急疏散演练等工作。 -/
def norm_0f57e5f208ac_30 : Norm := ⟨"消防救援机构", "组织开展电动自行车消防安全专题培训，指导和督促公共场所和住宅小区的管理单位开展防火安全巡查、消防宣传教育和应急疏散演练等工作", .require⟩
theorem cases_0f57e5f208ac_30 : Cases norm_0f57e5f208ac_30 .aligned .opposed := obligation _ _

/- 《黄石市矿山生态修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bcc8df2953
-/
/- 原文节选　第十三条　采矿权人应当按照国家和省有关绿色矿山建设要求，依法设计、建设和运营管理矿山。 -/
def norm_8b5312fe23c7_13 : Norm := ⟨"采矿权人", "按照国家和省有关绿色矿山建设要求，依法设计、建设和运营管理矿山", .require⟩
theorem cases_8b5312fe23c7_13 : Cases norm_8b5312fe23c7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　采矿权人应当保护矿山地质环境，开展矿山生态修复与开采矿产资源同时设计、施工，实行边开采边修复。 -/
def norm_8b5312fe23c7_14 : Norm := ⟨"采矿权人", "保护矿山地质环境，开展矿山生态修复与开采矿产资源同时设计、施工，实行边开采边修复", .require⟩
theorem cases_8b5312fe23c7_14 : Cases norm_8b5312fe23c7_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　采矿权人应当依据国家有关规定，提取矿山生态修复费用，专门用于矿山生态修复。 -/
def norm_8b5312fe23c7_16 : Norm := ⟨"采矿权人", "依据国家有关规定，提取矿山生态修复费用，专门用于矿山生态修复", .require⟩
theorem cases_8b5312fe23c7_16 : Cases norm_8b5312fe23c7_16 .aligned .opposed := obligation _ _

/- 《黄石市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bd623f0b12
-/
/- 原文节选　第二十二条　林业主管部门应当加强饮用水水源地的水源涵养林、护岸林的管理，保护地被植物，并对林业生产的化肥农药使用加强监督管理。 -/
def norm_915e26d67ffc_22 : Norm := ⟨"林业主管部门", "加强饮用水水源地的水源涵养林、护岸林的管理，保护地被植物，并对林业生产的化肥农药使用加强监督管理", .require⟩
theorem cases_915e26d67ffc_22 : Cases norm_915e26d67ffc_22 .aligned .opposed := obligation _ _

end LocalLaw.Duty
