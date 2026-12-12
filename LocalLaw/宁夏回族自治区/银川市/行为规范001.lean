import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《银川市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02b100939be
-/
/- 原文节选　第十一条　各级绿化委员会应当建立义务植树登记卡制度。 -/
def norm_dee6175aa738_11 : Norm := ⟨"各级绿化委员会", "建立义务植树登记卡制度", .require⟩
theorem cases_dee6175aa738_11 : Cases norm_dee6175aa738_11 .aligned .opposed := obligation _ _

/- 《银川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3ed8300d084f
-/
/- 原文节选　第六条　公民应当爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献。 -/
def norm_c8cd96b0ebe2_6 : Norm := ⟨"公民", "爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献", .require⟩
theorem cases_c8cd96b0ebe2_6 : Cases norm_c8cd96b0ebe2_6 .aligned .opposed := obligation _ _

/- 《银川市青年志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825cb976839
-/
/- 原文节选　第九条　教育部门和有关社会团体应当将培养学生的志愿服务意识纳入思想品德教育范围，鼓励中学和大学学生利用课余时间从事志愿服务活动。 -/
def norm_c05034812ede_9 : Norm := ⟨"教育部门和有关社会团体", "将培养学生的志愿服务意识纳入思想品德教育范围，鼓励中学和大学学生利用课余时间从事志愿服务活动", .require⟩
theorem cases_c05034812ede_9 : Cases norm_c05034812ede_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　青年志愿者组织应当通过适当方式向社会公示其志愿服务范围和联系方式。 -/
def norm_c05034812ede_21 : Norm := ⟨"青年志愿者组织", "通过适当方式向社会公示其志愿服务范围和联系方式", .require⟩
theorem cases_c05034812ede_21 : Cases norm_c05034812ede_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　青年志愿者协会应当对有突出贡献的青年志愿者组织、青年志愿者和支持志愿服务活动的组织、个人进行表彰奖励。 -/
def norm_c05034812ede_24 : Norm := ⟨"青年志愿者协会", "对有突出贡献的青年志愿者组织、青年志愿者和支持志愿服务活动的组织、个人进行表彰奖励", .require⟩
theorem cases_c05034812ede_24 : Cases norm_c05034812ede_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市青年志愿者协会应当把服务时间和工作实绩，作为青年志愿者需要帮助时优先获得志愿服务或者向青年志愿者更高荣誉推荐的依据。 -/
def norm_c05034812ede_26 : Norm := ⟨"市青年志愿者协会", "把服务时间和工作实绩，作为青年志愿者需要帮助时优先获得志愿服务或者向青年志愿者更高荣誉推荐的依据", .require⟩
theorem cases_c05034812ede_26 : Cases norm_c05034812ede_26 .aligned .opposed := obligation _ _

/- 《银川市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820586761ed
-/
/- 原文节选　第四条　各级人民政府应当加强对预防和制止家庭暴力工作的领导，将预防和制止家庭暴力工作作为社会治安综合治理工作的重要内容。 -/
def norm_ca49136fdf95_4 : Norm := ⟨"各级人民政府", "加强对预防和制止家庭暴力工作的领导，将预防和制止家庭暴力工作作为社会治安综合治理工作的重要内容", .require⟩
theorem cases_ca49136fdf95_4 : Cases norm_ca49136fdf95_4 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关应当设立家庭暴力案件投诉点，将家庭暴力报警纳入“110”接处警工作范围。 -/
def norm_ca49136fdf95_15 : Norm := ⟨"公安机关", "设立家庭暴力案件投诉点，将家庭暴力报警纳入“110”接处警工作范围", .require⟩
theorem cases_ca49136fdf95_15 : Cases norm_ca49136fdf95_15 .aligned .opposed := obligation _ _

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
-/
/- 原文节选　第十九条　开发区内的用人单位应当依法保障劳动者的合法权益，依照法律、法规有关规定参加社会保险。 -/
def norm_d8d1d272783e_19 : Norm := ⟨"开发区内的用人单位", "依法保障劳动者的合法权益，依照法律、法规有关规定参加社会保险", .require⟩
theorem cases_d8d1d272783e_19 : Cases norm_d8d1d272783e_19 .aligned .opposed := obligation _ _

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
-/
/- 原文节选　第十四条　任何单位和个人不得侵占中小学校、幼儿园用地或擅自改变用地性质。 -/
def norm_913ff38b5243_14 : Norm := ⟨"任何单位和个人", "侵占中小学校、幼儿园用地或擅自改变用地性质", .forbid⟩
theorem cases_913ff38b5243_14 : Cases norm_913ff38b5243_14 .opposed .aligned := prohibition _ _

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
-/
/- 原文节选　第六条　教育行政部门应当制定学校安全工作和事故预防的管理制度和应急预案，并组织实施和检查。 -/
def norm_77ce52110c66_6 : Norm := ⟨"教育行政部门", "制定学校安全工作和事故预防的管理制度和应急预案，并组织实施和检查", .require⟩
theorem cases_77ce52110c66_6 : Cases norm_77ce52110c66_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　卫生行政部门应当对学校教育教学设施、教学用具、食品和饮用水的卫生状况进行监督和检查，指导学校制定卫生安全制度，改进学校卫生工作。 -/
def norm_77ce52110c66_7 : Norm := ⟨"卫生行政部门", "对学校教育教学设施、教学用具、食品和饮用水的卫生状况进行监督和检查，指导学校制定卫生安全制度，改进学校卫生工作", .require⟩
theorem cases_77ce52110c66_7 : Cases norm_77ce52110c66_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　公安部门应当维护学校治安秩序，打击危害校园安全的违法犯罪活动，指导和监督学校做好校内防火和安全保卫工作。 -/
def norm_77ce52110c66_8 : Norm := ⟨"公安部门", "维护学校治安秩序，打击危害校园安全的违法犯罪活动，指导和监督学校做好校内防火和安全保卫工作", .require⟩
theorem cases_77ce52110c66_8 : Cases norm_77ce52110c66_8 .aligned .opposed := obligation _ _

/- 《银川市人民防空警报通信管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638fdeb5c851ae
-/
/- 原文节选　第九条　市人民防空主管部门应当根据自治区人民防空通信警报规划和银川市城市总体规划、经济发展水平，按照城市防护要求，编制防空警报通信设施建设规划，报上级人民防空主管部门批准后组织实施。 -/
def norm_fd5faff8e381_9 : Norm := ⟨"市人民防空主管部门", "根据自治区人民防空通信警报规划和银川市城市总体规划、经济发展水平，按照城市防护要求，编制防空警报通信设施建设规划，报上级人民防空主管部门批准后组织实施", .require⟩
theorem cases_fd5faff8e381_9 : Cases norm_fd5faff8e381_9 .aligned .opposed := obligation _ _

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
-/
/- 原文节选　第四条　各级人民政府应当将非公有制经济纳入国民经济和社会发展规划，建立、完善非公有制经济保障体系和非公有制经济统计调查制度。 -/
def norm_00995239f6f3_4 : Norm := ⟨"各级人民政府", "将非公有制经济纳入国民经济和社会发展规划，建立、完善非公有制经济保障体系和非公有制经济统计调查制度", .require⟩
theorem cases_00995239f6f3_4 : Cases norm_00995239f6f3_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当鼓励、支持和引导非公有制经济的发展，创造公平有序的发展竞争环境。 -/
def norm_00995239f6f3_5 : Norm := ⟨"各级人民政府", "鼓励、支持和引导非公有制经济的发展，创造公平有序的发展竞争环境", .require⟩
theorem cases_00995239f6f3_5 : Cases norm_00995239f6f3_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　非公有制经济组织应当守法经营，依法纳税，文明经商，公平竞争，诚实守信。 -/
def norm_00995239f6f3_17 : Norm := ⟨"非公有制经济组织", "守法经营，依法纳税，文明经商，公平竞争，诚实守信", .require⟩
theorem cases_00995239f6f3_17 : Cases norm_00995239f6f3_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　非公有制经济组织应当依法与其从业人员签订劳动合同，确定用工期限和合理的劳动报酬。 -/
def norm_00995239f6f3_18 : Norm := ⟨"非公有制经济组织", "依法与其从业人员签订劳动合同，确定用工期限和合理的劳动报酬", .require⟩
theorem cases_00995239f6f3_18 : Cases norm_00995239f6f3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当组织建立中小企业信用担保机构为中小规模非公有制经济组织提供信用担保服务，并可根据需要设立发展专项资金为中小规模非公有制经济组织提供融资支持。 -/
def norm_00995239f6f3_25 : Norm := ⟨"县级以上人民政府", "组织建立中小企业信用担保机构为中小规模非公有制经济组织提供信用担保服务，并可根据需要设立发展专项资金为中小规模非公有制经济组织提供融资支持", .require⟩
theorem cases_00995239f6f3_25 : Cases norm_00995239f6f3_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　税务行政管理部门应当依照法律、行政法规向非公有制经济组织征收税款。 -/
def norm_00995239f6f3_34 : Norm := ⟨"税务行政管理部门", "依照法律、行政法规向非公有制经济组织征收税款", .require⟩
theorem cases_00995239f6f3_34 : Cases norm_00995239f6f3_34 .aligned .opposed := obligation _ _

/- 《银川市停车场规划建设和车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3b36f616b18
-/
/- 原文节选　第九条　市公安机关交通管理部门应当会同自然资源、发展改革、住房和城乡建设、城市管理等有关主管部门依据银川市国土空间总体规划，编制停车场专项规划，报市人民政府批准后实施。 -/
def norm_ed070bb04c60_9 : Norm := ⟨"市公安机关交通管理部门", "会同自然资源、发展改革、住房和城乡建设、城市管理等有关主管部门依据银川市国土空间总体规划，编制停车场专项规划，报市人民政府批准后实施", .require⟩
theorem cases_ed070bb04c60_9 : Cases norm_ed070bb04c60_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当组织建立、完善全市统一的智慧停车管理系统，整合停车场数据信息，实行实时动态管理，并向社会提供机动车停车信息服务。 -/
def norm_ed070bb04c60_19 : Norm := ⟨"市人民政府", "组织建立、完善全市统一的智慧停车管理系统，整合停车场数据信息，实行实时动态管理，并向社会提供机动车停车信息服务", .require⟩
theorem cases_ed070bb04c60_19 : Cases norm_ed070bb04c60_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市公安机关交通管理部门应当根据公共停车场、道路临时停车泊位需要具备的设施条件和车辆停放管理制度制定具体规范。 -/
def norm_ed070bb04c60_21 : Norm := ⟨"市公安机关交通管理部门", "根据公共停车场、道路临时停车泊位需要具备的设施条件和车辆停放管理制度制定具体规范", .require⟩
theorem cases_ed070bb04c60_21 : Cases norm_ed070bb04c60_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自占用道路或者利用其他公共场地收取机动车停车费。 -/
def norm_ed070bb04c60_24 : Norm := ⟨"任何单位和个人", "擅自占用道路或者利用其他公共场地收取机动车停车费", .forbid⟩
theorem cases_ed070bb04c60_24 : Cases norm_ed070bb04c60_24 .opposed .aligned := prohibition _ _

/- 原文节选　第二十五条　任何单位和个人不得擅自改变已建成的机动车停车场的功能或者将停车泊位挪作他用。 -/
def norm_ed070bb04c60_25 : Norm := ⟨"任何单位和个人", "擅自改变已建成的机动车停车场的功能或者将停车泊位挪作他用", .forbid⟩
theorem cases_ed070bb04c60_25 : Cases norm_ed070bb04c60_25 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　停车场经营管理者应当保持停车场照明、排水、通风、消防、防盗、电子收费系统等设施的正常运转，环境整洁。 -/
def norm_ed070bb04c60_26 : Norm := ⟨"停车场经营管理者", "保持停车场照明、排水、通风、消防、防盗、电子收费系统等设施的正常运转，环境整洁", .require⟩
theorem cases_ed070bb04c60_26 : Cases norm_ed070bb04c60_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市公安机关交通管理部门应当会同自然资源、住房和城乡建设、城市管理等主管部门根据国土空间总体规划和城市道路交通专业规划，编制机动车道路临时停放方案。 -/
def norm_ed070bb04c60_33 : Norm := ⟨"市公安机关交通管理部门", "会同自然资源、住房和城乡建设、城市管理等主管部门根据国土空间总体规划和城市道路交通专业规划，编制机动车道路临时停放方案", .require⟩
theorem cases_ed070bb04c60_33 : Cases norm_ed070bb04c60_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　公安机关交通管理部门应当根据机动车道路临时停放方案，设置道路临时停车泊位。 -/
def norm_ed070bb04c60_34 : Norm := ⟨"公安机关交通管理部门", "根据机动车道路临时停放方案，设置道路临时停车泊位", .require⟩
theorem cases_ed070bb04c60_34 : Cases norm_ed070bb04c60_34 .aligned .opposed := obligation _ _

/- 《银川市全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c746d70c408eb
-/
/- 原文节选　第十二条　县（市）区体育主管部门应当在传统节日和农闲季节，组织开展与农村生产劳动和文化生活相适应的全民健身活动、农民运动会。 -/
def norm_4e84499d2e10_12 : Norm := ⟨"县（市）区体育主管部门", "在传统节日和农闲季节，组织开展与农村生产劳动和文化生活相适应的全民健身活动、农民运动会", .require⟩
theorem cases_4e84499d2e10_12 : Cases norm_4e84499d2e10_12 .aligned .opposed := obligation _ _

/- 《银川市公共安全监控报警系统管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd0f56150
-/
/- 原文节选　第六条　市公安机关应当根据兴庆区、金凤区、西夏区公共安全的需要，编制监控报警系统的建设规划。 -/
def norm_e87cadd6622b_6 : Norm := ⟨"市公安机关", "根据兴庆区、金凤区、西夏区公共安全的需要，编制监控报警系统的建设规划", .require⟩
theorem cases_e87cadd6622b_6 : Cases norm_e87cadd6622b_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公安机关应当加强对监控报警系统的日常运行、维护和信息资料的安全管理的监督检查，发现问题及时督促整改。 -/
def norm_e87cadd6622b_25 : Norm := ⟨"公安机关", "加强对监控报警系统的日常运行、维护和信息资料的安全管理的监督检查，发现问题及时督促整改", .require⟩
theorem cases_e87cadd6622b_25 : Cases norm_e87cadd6622b_25 .aligned .opposed := obligation _ _

/- 《银川市公共消火栓建设维护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282033f161c4
-/
/- 原文节选　第四条　各级人民政府应当经常进行消防宣传教育，提高公民爱护消火栓的意识。 -/
def norm_4396f13557cf_4 : Norm := ⟨"各级人民政府", "经常进行消防宣传教育，提高公民爱护消火栓的意识", .require⟩
theorem cases_4396f13557cf_4 : Cases norm_4396f13557cf_4 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得擅自拆除、改变和停用公共消火栓、消防车取水设施。 -/
def norm_4396f13557cf_13 : Norm := ⟨"任何单位和个人", "擅自拆除、改变和停用公共消火栓、消防车取水设施", .forbid⟩
theorem cases_4396f13557cf_13 : Cases norm_4396f13557cf_13 .opposed .aligned := prohibition _ _

/- 《银川市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825de06684e
-/
/- 原文节选　第四条　各级人民政府应当将公园事业纳入国民经济和社会发展计划，保证公园建设和管理所必需的经费，保障公园事业发展的需要。 -/
def norm_136b1c01fea5_4 : Norm := ⟨"各级人民政府", "将公园事业纳入国民经济和社会发展计划，保证公园建设和管理所必需的经费，保障公园事业发展的需要", .require⟩
theorem cases_136b1c01fea5_4 : Cases norm_136b1c01fea5_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　林业主管部门应当会同规划、土地、水务等有关部门根据城市总体规划、土地利用总体规划和绿地系统规划编制本级公园发展规划以及实施计划，报同级人民政府批准后实施。 -/
def norm_136b1c01fea5_7 : Norm := ⟨"林业主管部门", "会同规划、土地、水务等有关部门根据城市总体规划、土地利用总体规划和绿地系统规划编制本级公园发展规划以及实施计划，报同级人民政府批准后实施", .require⟩
theorem cases_136b1c01fea5_7 : Cases norm_136b1c01fea5_7 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　公园管理机构应当按照公园设计规定的游人容量接待游人。 -/
def norm_136b1c01fea5_31 : Norm := ⟨"公园管理机构", "按照公园设计规定的游人容量接待游人", .require⟩
theorem cases_136b1c01fea5_31 : Cases norm_136b1c01fea5_31 .aligned .opposed := obligation _ _

/- 《银川市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885c91b3d89
-/
/- 原文节选　第七条　各级人力资源和社会保障主管部门应当公布举报电话，设置举报信箱，设立信访举报接待室，及时处理申诉、检举、投诉案件，并为举报人保密。 -/
def norm_c4e0bfa237bb_7 : Norm := ⟨"各级人力资源和社会保障主管部门", "公布举报电话，设置举报信箱，设立信访举报接待室，及时处理申诉、检举、投诉案件，并为举报人保密", .require⟩
theorem cases_c4e0bfa237bb_7 : Cases norm_c4e0bfa237bb_7 .aligned .opposed := obligation _ _

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
-/
/- 原文节选　第十一条　市自然资源主管部门应当会同市文物、住房和城乡建设、园林、水务、民政等有关主管部门根据历史文化名城保护对象名录，采取文字、录音、录像、测绘、多媒体、数字化等技术手段，全面系统整理历史文化名城的各类档案资料，建立历史文化名城档案数据库，实施数字化管理，并及时更新。 -/
def norm_c0619fd4103b_11 : Norm := ⟨"市自然资源主管部门", "会同市文物、住房和城乡建设、园林、水务、民政等有关主管部门根据历史文化名城保护对象名录，采取文字、录音、录像、测绘、多媒体、数字化等技术手段，全面系统整理历史文化名城的各类档案资料，建立历史文化名城档案数据库，实施数字化管理，并及时更新", .require⟩
theorem cases_c0619fd4103b_11 : Cases norm_c0619fd4103b_11 .aligned .opposed := obligation _ _

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
-/
/- 原文节选　第六条　古树名木的管理部门应当加强对古树名木保护的科学研究，推广应用科学研究成果，普及保护知识，提高保护和管理水平。 -/
def norm_43ae04c9d50b_6 : Norm := ⟨"古树名木的管理部门", "加强对古树名木保护的科学研究，推广应用科学研究成果，普及保护知识，提高保护和管理水平", .require⟩
theorem cases_43ae04c9d50b_6 : Cases norm_43ae04c9d50b_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　任何单位和个人不得擅自砍伐、移植古树名木。 -/
def norm_43ae04c9d50b_11 : Norm := ⟨"任何单位和个人", "擅自砍伐、移植古树名木", .forbid⟩
theorem cases_43ae04c9d50b_11 : Cases norm_43ae04c9d50b_11 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　古树名木管理部门应当对管护古树名木有突出贡献的单位和个人给予表彰和奖励。 -/
def norm_43ae04c9d50b_15 : Norm := ⟨"古树名木管理部门", "对管护古树名木有突出贡献的单位和个人给予表彰和奖励", .require⟩
theorem cases_43ae04c9d50b_15 : Cases norm_43ae04c9d50b_15 .aligned .opposed := obligation _ _

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
-/
/- 原文节选　第六条　基层群众性自治组织应当协助市、县（市、区）人民政府及其有关部门做好噪声污染防治工作。 -/
def norm_7ce56fcc2d7c_6 : Norm := ⟨"基层群众性自治组织", "协助市、县（市、区）人民政府及其有关部门做好噪声污染防治工作", .require⟩
theorem cases_7ce56fcc2d7c_6 : Cases norm_7ce56fcc2d7c_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　自然资源主管部门应当依据市、县（市）人民政府划定的声环境质量标准适用区域和民用建筑隔声设计规范，合理划定噪声敏感建筑物与可能产生噪声污染的企业事业单位和高速公路、城市道路、城市高架、轻轨等市政基础设施的防噪声距离，并提出相应的规划设计要求。 -/
def norm_7ce56fcc2d7c_10 : Norm := ⟨"自然资源主管部门", "依据市、县（市）人民政府划定的声环境质量标准适用区域和民用建筑隔声设计规范，合理划定噪声敏感建筑物与可能产生噪声污染的企业事业单位和高速公路、城市道路、城市高架、轻轨等市政基础设施的防噪声距离，并提出相应的规划设计要求", .require⟩
theorem cases_7ce56fcc2d7c_10 : Cases norm_7ce56fcc2d7c_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府生态环境主管部门应当按照国务院、自治区人民政府生态环境主管部门的规定，根据噪声排放、声环境质量改善要求等情况，制定本行政区域噪声重点排污单位名录，向社会公开并适时更新。 -/
def norm_7ce56fcc2d7c_22 : Norm := ⟨"市人民政府生态环境主管部门", "按照国务院、自治区人民政府生态环境主管部门的规定，根据噪声排放、声环境质量改善要求等情况，制定本行政区域噪声重点排污单位名录，向社会公开并适时更新", .require⟩
theorem cases_7ce56fcc2d7c_22 : Cases norm_7ce56fcc2d7c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账。 -/
def norm_7ce56fcc2d7c_23 : Norm := ⟨"实行排污许可管理的企业事业单位和其他生产经营者", "按照排污许可证的要求和有关标准规范，依法开展自行监测，建立管理台账，并保存原始监测记录和管理台账", .require⟩
theorem cases_7ce56fcc2d7c_23 : Cases norm_7ce56fcc2d7c_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设单位应当将噪声污染防治费用列入工程造价，在施工承包合同中明确施工单位的噪声污染防治责任，在工程监理合同中明确监理单位对施工单位落实施工噪声污染防治实施方案的监理责任。 -/
def norm_7ce56fcc2d7c_25 : Norm := ⟨"建设单位", "将噪声污染防治费用列入工程造价，在施工承包合同中明确施工单位的噪声污染防治责任，在工程监理合同中明确监理单位对施工单位落实施工噪声污染防治实施方案的监理责任", .require⟩
theorem cases_7ce56fcc2d7c_25 : Cases norm_7ce56fcc2d7c_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　交通管理部门应当把交通运输噪声污染防治纳入机动车驾驶人员安全文明教育内容。 -/
def norm_7ce56fcc2d7c_33 : Norm := ⟨"交通管理部门", "把交通运输噪声污染防治纳入机动车驾驶人员安全文明教育内容", .require⟩
theorem cases_7ce56fcc2d7c_33 : Cases norm_7ce56fcc2d7c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　家庭及其成员应当培养形成减少噪声产生的良好习惯，乘坐公共交通工具、饲养宠物和其他日常活动，避免产生噪声对他人造成干扰，互谅互让解决噪声纠纷，共同维护声环境质量。 -/
def norm_7ce56fcc2d7c_39 : Norm := ⟨"家庭及其成员", "培养形成减少噪声产生的良好习惯，乘坐公共交通工具、饲养宠物和其他日常活动，避免产生噪声对他人造成干扰，互谅互让解决噪声纠纷，共同维护声环境质量", .require⟩
theorem cases_7ce56fcc2d7c_39 : Cases norm_7ce56fcc2d7c_39 .aligned .opposed := obligation _ _

/- 《银川市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815eaf556b5
-/
/- 原文节选　第六条　地下管线产权和使用单位应当加强地下管线的维护管理，保障地下管线的安全运行。 -/
def norm_42b2fb308f78_6 : Norm := ⟨"地下管线产权和使用单位", "加强地下管线的维护管理，保障地下管线的安全运行", .require⟩
theorem cases_42b2fb308f78_6 : Cases norm_42b2fb308f78_6 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　建设单位应当在地下管线工程覆土前，获取有相应资质的测绘单位出具的竣工测量报告。 -/
def norm_42b2fb308f78_15 : Norm := ⟨"建设单位", "在地下管线工程覆土前，获取有相应资质的测绘单位出具的竣工测量报告", .require⟩
theorem cases_42b2fb308f78_15 : Cases norm_42b2fb308f78_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　地下管线产权和使用单位应当将更改、报废、漏测部分的地下管线工程档案，及时修改补充到本单位的地下管线专业图上，并将修改补充的地下管线专业图及有关资料向城市建设档案管理机构移交。 -/
def norm_42b2fb308f78_25 : Norm := ⟨"地下管线产权和使用单位", "将更改、报废、漏测部分的地下管线工程档案，及时修改补充到本单位的地下管线专业图上，并将修改补充的地下管线专业图及有关资料向城市建设档案管理机构移交", .require⟩
theorem cases_42b2fb308f78_25 : Cases norm_42b2fb308f78_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　规划主管部门和城市建设档案管理机构应当为公民、法人和其他组织查阅和利用地下管线信息提供便利。 -/
def norm_42b2fb308f78_26 : Norm := ⟨"规划主管部门和城市建设档案管理机构", "为公民、法人和其他组织查阅和利用地下管线信息提供便利", .require⟩
theorem cases_42b2fb308f78_26 : Cases norm_42b2fb308f78_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　规划主管部门应当完善地下管线的信息采集和资源共享机制，建立地下管线信息平台。 -/
def norm_42b2fb308f78_27 : Norm := ⟨"规划主管部门", "完善地下管线的信息采集和资源共享机制，建立地下管线信息平台", .require⟩
theorem cases_42b2fb308f78_27 : Cases norm_42b2fb308f78_27 .aligned .opposed := obligation _ _

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
-/
/- 原文节选　第七条　市自然资源主管部门应当根据国家标准和技术规范，结合实际，制定城乡规划管理技术规定，经市人民政府批准后作为具体实施城乡规划建设活动的依据。 -/
def norm_1b8f1ea5abd0_7 : Norm := ⟨"市自然资源主管部门", "根据国家标准和技术规范，结合实际，制定城乡规划管理技术规定，经市人民政府批准后作为具体实施城乡规划建设活动的依据", .require⟩
theorem cases_1b8f1ea5abd0_7 : Cases norm_1b8f1ea5abd0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当根据城市总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，以五年为规划期限，制定近期建设规划，报国务院、自治区人民政府、市人民代表大会常务委员会备案。 -/
def norm_1b8f1ea5abd0_11 : Norm := ⟨"市人民政府", "根据城市总体规划、土地利用总体规划和年度计划以及国民经济和社会发展规划，以五年为规划期限，制定近期建设规划，报国务院、自治区人民政府、市人民代表大会常务委员会备案", .require⟩
theorem cases_1b8f1ea5abd0_11 : Cases norm_1b8f1ea5abd0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　乡（镇）人民政府应当根据镇总体规划、村庄规划编制村庄建设规划。 -/
def norm_1b8f1ea5abd0_13 : Norm := ⟨"乡（镇）人民政府", "根据镇总体规划、村庄规划编制村庄建设规划", .require⟩
theorem cases_1b8f1ea5abd0_13 : Cases norm_1b8f1ea5abd0_13 .aligned .opposed := obligation _ _

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
-/
/- 原文节选　第四十一条　用水单位应当采用节约用水新技术、新工艺、新设备、新器具，加强节水、用水设施的管理和维修，保证节约用水设施正常运行。 -/
def norm_148f56f02fb0_41 : Norm := ⟨"用水单位", "采用节约用水新技术、新工艺、新设备、新器具，加强节水、用水设施的管理和维修，保证节约用水设施正常运行", .require⟩
theorem cases_148f56f02fb0_41 : Cases norm_148f56f02fb0_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　用水单位应当建立健全计划用水、节约用水管理制度。 -/
def norm_148f56f02fb0_44 : Norm := ⟨"用水单位", "建立健全计划用水、节约用水管理制度", .require⟩
theorem cases_148f56f02fb0_44 : Cases norm_148f56f02fb0_44 .aligned .opposed := obligation _ _

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
-/
/- 原文节选　第五条　供热行政主管部门应当会同规划、环保、发展改革、建设等部门根据城市总体规划，编制供热规划，报同级人民政府批准后组织实施。 -/
def norm_7643bc850a98_5 : Norm := ⟨"供热行政主管部门", "会同规划、环保、发展改革、建设等部门根据城市总体规划，编制供热规划，报同级人民政府批准后组织实施", .require⟩
theorem cases_7643bc850a98_5 : Cases norm_7643bc850a98_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　供热单位应当按照供热规划确定的供热范围向热用户供热。 -/
def norm_7643bc850a98_14 : Norm := ⟨"供热单位", "按照供热规划确定的供热范围向热用户供热", .require⟩
theorem cases_7643bc850a98_14 : Cases norm_7643bc850a98_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　供热单位应当与热用户签订书面的供用热合同。 -/
def norm_7643bc850a98_15 : Norm := ⟨"供热单位", "与热用户签订书面的供用热合同", .require⟩
theorem cases_7643bc850a98_15 : Cases norm_7643bc850a98_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　采暖期内供热单位应当保证居民用户起居室的温度不低于摄氏18度。 -/
def norm_7643bc850a98_17 : Norm := ⟨"采暖期内供热单位", "保证居民用户起居室的温度不低于摄氏18度", .require⟩
theorem cases_7643bc850a98_17 : Cases norm_7643bc850a98_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　供热单位应当制定供热运行、设施维护、检修、事故处理等操作规程和制度，建立健全供热保障体系，保证供热系统安全运行。 -/
def norm_7643bc850a98_20 : Norm := ⟨"供热单位", "制定供热运行、设施维护、检修、事故处理等操作规程和制度，建立健全供热保障体系，保证供热系统安全运行", .require⟩
theorem cases_7643bc850a98_20 : Cases norm_7643bc850a98_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供热单位应当直接或委托其它单位按照价格行政主管部门规定的收费标准向热用户收取采暖费。 -/
def norm_7643bc850a98_24 : Norm := ⟨"供热单位", "直接或委托其它单位按照价格行政主管部门规定的收费标准向热用户收取采暖费", .require⟩
theorem cases_7643bc850a98_24 : Cases norm_7643bc850a98_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府应当建立城市供热保障统筹金制度。 -/
def norm_7643bc850a98_28 : Norm := ⟨"市人民政府", "建立城市供热保障统筹金制度", .require⟩
theorem cases_7643bc850a98_28 : Cases norm_7643bc850a98_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市供热行政主管部门应当对供热单位收取的供热增容费的使用进行监管。 -/
def norm_7643bc850a98_29 : Norm := ⟨"市供热行政主管部门", "对供热单位收取的供热增容费的使用进行监管", .require⟩
theorem cases_7643bc850a98_29 : Cases norm_7643bc850a98_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　供热单位应当配备相应的专业维修人员及维修设施、设备，按照供热设施、设备维修管理的技术规程和质量标准，定期进行维修、养护，保证供热设施正常运转。 -/
def norm_7643bc850a98_31 : Norm := ⟨"供热单位", "配备相应的专业维修人员及维修设施、设备，按照供热设施、设备维修管理的技术规程和质量标准，定期进行维修、养护，保证供热设施正常运转", .require⟩
theorem cases_7643bc850a98_31 : Cases norm_7643bc850a98_31 .aligned .opposed := obligation _ _

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
-/
/- 原文节选　第十五条　任何单位和个人不得擅自在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施。 -/
def norm_0375b653bad7_15 : Norm := ⟨"任何单位和个人", "擅自在街道两侧和公共场地堆放物料，搭建建筑物、构筑物或者其他设施", .forbid⟩
theorem cases_0375b653bad7_15 : Cases norm_0375b653bad7_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　任何单位和个人不得在城市建筑物、设施以及树木上乱涂写、乱刻画。 -/
def norm_0375b653bad7_18 : Norm := ⟨"任何单位和个人", "在城市建筑物、设施以及树木上乱涂写、乱刻画", .forbid⟩
theorem cases_0375b653bad7_18 : Cases norm_0375b653bad7_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十九条　城市市容和环境卫生作业单位应当执行国家规定的城市容貌标准和环境卫生标准，遵守作业规范，履行合同约定的清扫、收集、运输和处理废弃物的事项。 -/
def norm_0375b653bad7_29 : Norm := ⟨"城市市容和环境卫生作业单位", "执行国家规定的城市容貌标准和环境卫生标准，遵守作业规范，履行合同约定的清扫、收集、运输和处理废弃物的事项", .require⟩
theorem cases_0375b653bad7_29 : Cases norm_0375b653bad7_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得损坏或者擅自拆除环境卫生设施。 -/
def norm_0375b653bad7_34 : Norm := ⟨"任何单位和个人", "损坏或者擅自拆除环境卫生设施", .forbid⟩
theorem cases_0375b653bad7_34 : Cases norm_0375b653bad7_34 .opposed .aligned := prohibition _ _

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
-/
/- 原文节选　第十六条　房地产开发企业应当将房地产开发项目建设过程中的主要事项和有关部门对房地产开发活动的审查处理意见，记录在房地产开发项目手册中，并按有关规定向市、县（市）房地产开发主管部门报送备案。 -/
def norm_1b968d79ad37_16 : Norm := ⟨"房地产开发企业", "将房地产开发项目建设过程中的主要事项和有关部门对房地产开发活动的审查处理意见，记录在房地产开发项目手册中，并按有关规定向市、县（市）房地产开发主管部门报送备案", .require⟩
theorem cases_1b968d79ad37_16 : Cases norm_1b968d79ad37_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　房地产开发企业应当在商品房交付使用前，委托具有房地产测绘资格的单位对商品房面积实施测绘，并将测绘结果及有关房屋权属登记的资料报送商品房所在地房地产开发主管部门备案，并向购买人出示测绘结果。 -/
def norm_1b968d79ad37_33 : Norm := ⟨"房地产开发企业", "在商品房交付使用前，委托具有房地产测绘资格的单位对商品房面积实施测绘，并将测绘结果及有关房屋权属登记的资料报送商品房所在地房地产开发主管部门备案，并向购买人出示测绘结果", .require⟩
theorem cases_1b968d79ad37_33 : Cases norm_1b968d79ad37_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　房地产开发企业应当按照住宅质量保证书的内容，对所销售的商品房承担质量保修责任。 -/
def norm_1b968d79ad37_35 : Norm := ⟨"房地产开发企业", "按照住宅质量保证书的内容，对所销售的商品房承担质量保修责任", .require⟩
theorem cases_1b968d79ad37_35 : Cases norm_1b968d79ad37_35 .aligned .opposed := obligation _ _

/- 《银川市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3af5b241062
-/
/- 原文节选　第七条　市人民政府应当设立城市更新专家委员会，对城市更新专项规划、年度实施计划和涉及公共安全、公共利益或者重大复杂的城市更新项目实施方案等进行评审、论证，提供咨询意见。 -/
def norm_919a965d6b6f_7 : Norm := ⟨"市人民政府", "设立城市更新专家委员会，对城市更新专项规划、年度实施计划和涉及公共安全、公共利益或者重大复杂的城市更新项目实施方案等进行评审、论证，提供咨询意见", .require⟩
theorem cases_919a965d6b6f_7 : Cases norm_919a965d6b6f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县（市）区城市更新主管部门应当根据城市更新专项规划，组织编制片区策划方案，报本级人民政府批准。 -/
def norm_919a965d6b6f_12 : Norm := ⟨"县（市）区城市更新主管部门", "根据城市更新专项规划，组织编制片区策划方案，报本级人民政府批准", .require⟩
theorem cases_919a965d6b6f_12 : Cases norm_919a965d6b6f_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市更新主管部门应当会同发展改革、财政、自然资源等有关部门对项目实施方案进行审查。 -/
def norm_919a965d6b6f_20 : Norm := ⟨"城市更新主管部门", "会同发展改革、财政、自然资源等有关部门对项目实施方案进行审查", .require⟩
theorem cases_919a965d6b6f_20 : Cases norm_919a965d6b6f_20 .aligned .opposed := obligation _ _

/- 《银川市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15da5891a7749
-/
/- 原文节选　第十条　市城市绿化行政主管部门应当制定城市绿地养护管理技术规范和标准，并加强指导、培训，对城市绿地养护管理工作进行监督检查。 -/
def norm_9a474c6cf8a8_10 : Norm := ⟨"市城市绿化行政主管部门", "制定城市绿地养护管理技术规范和标准，并加强指导、培训，对城市绿地养护管理工作进行监督检查", .require⟩
theorem cases_9a474c6cf8a8_10 : Cases norm_9a474c6cf8a8_10 .aligned .opposed := obligation _ _

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
-/
/- 原文节选　第十三条　市政设施主管部门应当加强对城市道路、桥涵的管理，保证城市道路、桥涵完好。 -/
def norm_bf4c1a855f11_13 : Norm := ⟨"市政设施主管部门", "加强对城市道路、桥涵的管理，保证城市道路、桥涵完好", .require⟩
theorem cases_bf4c1a855f11_13 : Cases norm_bf4c1a855f11_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市政设施主管部门应当加强对城市排水、防洪排涝设施的管理，保障城市排水、防洪排涝设施的畅通完好。 -/
def norm_bf4c1a855f11_21 : Norm := ⟨"市政设施主管部门", "加强对城市排水、防洪排涝设施的管理，保障城市排水、防洪排涝设施的畅通完好", .require⟩
theorem cases_bf4c1a855f11_21 : Cases norm_bf4c1a855f11_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市政设施主管部门应当按照市政设施运行状况，结合市政设施建设的发展规划、年度实施计划，制定市政设施养护和维修计划并组织实施。 -/
def norm_bf4c1a855f11_37 : Norm := ⟨"市政设施主管部门", "按照市政设施运行状况，结合市政设施建设的发展规划、年度实施计划，制定市政设施养护和维修计划并组织实施", .require⟩
theorem cases_bf4c1a855f11_37 : Cases norm_bf4c1a855f11_37 .aligned .opposed := obligation _ _

/- 《银川市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037e0822225a5
-/
/- 原文节选　第六条　市人民政府应当建立和完善建筑垃圾运输智能化管控系统和信息共享平台，加强建筑垃圾排放、运输、消纳等处置活动的监督管理。 -/
def norm_254ddd4837d0_6 : Norm := ⟨"市人民政府", "建立和完善建筑垃圾运输智能化管控系统和信息共享平台，加强建筑垃圾排放、运输、消纳等处置活动的监督管理", .require⟩
theorem cases_254ddd4837d0_6 : Cases norm_254ddd4837d0_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　建筑垃圾排放单位不得将建筑垃圾和生活垃圾、危险废物混合处置。 -/
def norm_254ddd4837d0_8 : Norm := ⟨"建筑垃圾排放单位", "将建筑垃圾和生活垃圾、危险废物混合处置", .forbid⟩
theorem cases_254ddd4837d0_8 : Cases norm_254ddd4837d0_8 .opposed .aligned := prohibition _ _

/- 原文节选　第九条　施工单位应当在施工工地配备建筑垃圾管理人员，设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。 -/
def norm_254ddd4837d0_9 : Norm := ⟨"施工单位", "在施工工地配备建筑垃圾管理人员，设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", .require⟩
theorem cases_254ddd4837d0_9 : Cases norm_254ddd4837d0_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市城市管理部门应当定期向社会公布从事建筑垃圾运输企业的名单。 -/
def norm_254ddd4837d0_11 : Norm := ⟨"市城市管理部门", "定期向社会公布从事建筑垃圾运输企业的名单", .require⟩
theorem cases_254ddd4837d0_11 : Cases norm_254ddd4837d0_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　运输建筑垃圾的单位应当与城市管理部门签订运输线路的环境卫生保洁责任书。 -/
def norm_254ddd4837d0_13 : Norm := ⟨"运输建筑垃圾的单位", "与城市管理部门签订运输线路的环境卫生保洁责任书", .require⟩
theorem cases_254ddd4837d0_13 : Cases norm_254ddd4837d0_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　建筑垃圾消纳场的管理单位应当向县（市、区）城市管理部门申请办理城市建筑垃圾消纳核准。 -/
def norm_254ddd4837d0_19 : Norm := ⟨"建筑垃圾消纳场的管理单位", "向县（市、区）城市管理部门申请办理城市建筑垃圾消纳核准", .require⟩
theorem cases_254ddd4837d0_19 : Cases norm_254ddd4837d0_19 .aligned .opposed := obligation _ _

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
-/
/- 原文节选　第十五条　设计单位应当按照建筑节能标准和技术规范进行设计。 -/
def norm_7a9044e63150_15 : Norm := ⟨"设计单位", "按照建筑节能标准和技术规范进行设计", .require⟩
theorem cases_7a9044e63150_15 : Cases norm_7a9044e63150_15 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　监理单位应当按照审查合格的施工图设计文件和建筑节能标准实施监理。 -/
def norm_7a9044e63150_18 : Norm := ⟨"监理单位", "按照审查合格的施工图设计文件和建筑节能标准实施监理", .require⟩
theorem cases_7a9044e63150_18 : Cases norm_7a9044e63150_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　供热单位应当保证供热系统的运行符合建筑节能标准。 -/
def norm_7a9044e63150_33 : Norm := ⟨"供热单位", "保证供热系统的运行符合建筑节能标准", .require⟩
theorem cases_7a9044e63150_33 : Cases norm_7a9044e63150_33 .aligned .opposed := obligation _ _

/- 《银川市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d9f14bf76bc
-/
/- 原文节选　第十七条　志愿服务组织应当为志愿者参与志愿服务活动提供安全、交通、食宿、卫生等必要条件，解决志愿者在志愿服务过程中遇到的困难，维护志愿者的合法权益。 -/
def norm_ce6b0e3ee5d8_17 : Norm := ⟨"志愿服务组织", "为志愿者参与志愿服务活动提供安全、交通、食宿、卫生等必要条件，解决志愿者在志愿服务过程中遇到的困难，维护志愿者的合法权益", .require⟩
theorem cases_ce6b0e3ee5d8_17 : Cases norm_ce6b0e3ee5d8_17 .aligned .opposed := obligation _ _

/- 《银川市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef416f6ce27be
-/
/- 原文节选　第十八条　任何单位和个人不得伪造、涂改、出租、出借、转让户外广告设施设置许可证。 -/
def norm_eb1a1ed4a351_18 : Norm := ⟨"任何单位和个人", "伪造、涂改、出租、出借、转让户外广告设施设置许可证", .forbid⟩
theorem cases_eb1a1ed4a351_18 : Cases norm_eb1a1ed4a351_18 .opposed .aligned := prohibition _ _

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
-/
/- 原文节选　第七条　房产行政主管部门应当建立统一的房地产经纪信息网络平台，推行网上房地产交易，发布房地产交易及经纪机构经营活动等信息。 -/
def norm_8ceb8cde86d1_7 : Norm := ⟨"房产行政主管部门", "建立统一的房地产经纪信息网络平台，推行网上房地产交易，发布房地产交易及经纪机构经营活动等信息", .require⟩
theorem cases_8ceb8cde86d1_7 : Cases norm_8ceb8cde86d1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　房地产经纪机构应当按照物价部门的规定办理经营性收费许可证，使用税务部门统一印制的发票，收取中介费用。 -/
def norm_8ceb8cde86d1_10 : Norm := ⟨"房地产经纪机构", "按照物价部门的规定办理经营性收费许可证，使用税务部门统一印制的发票，收取中介费用", .require⟩
theorem cases_8ceb8cde86d1_10 : Cases norm_8ceb8cde86d1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　任何单位和个人不得伪造、涂改、转让房地产经纪人资格证书。 -/
def norm_8ceb8cde86d1_18 : Norm := ⟨"任何单位和个人", "伪造、涂改、转让房地产经纪人资格证书", .forbid⟩
theorem cases_8ceb8cde86d1_18 : Cases norm_8ceb8cde86d1_18 .opposed .aligned := prohibition _ _

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
-/
/- 原文节选　第十九条　房产管理部门应当定期分区域公布不同类型房屋的市场租金水平等信息。 -/
def norm_a5bef903a226_19 : Norm := ⟨"房产管理部门", "定期分区域公布不同类型房屋的市场租金水平等信息", .require⟩
theorem cases_a5bef903a226_19 : Cases norm_a5bef903a226_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　房产管理部门应当与人口和计划生育、公安、工商等部门建立信息共享制度，互通房屋租赁信息。 -/
def norm_a5bef903a226_20 : Norm := ⟨"房产管理部门", "与人口和计划生育、公安、工商等部门建立信息共享制度，互通房屋租赁信息", .require⟩
theorem cases_a5bef903a226_20 : Cases norm_a5bef903a226_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　房产管理部门应当与公安、规划、消防、城市管理综合执法等部门及街道办事处互通掌握的危险房屋、违法建筑、消防安全隐患等信息，并依法及时查处。 -/
def norm_a5bef903a226_21 : Norm := ⟨"房产管理部门", "与公安、规划、消防、城市管理综合执法等部门及街道办事处互通掌握的危险房屋、违法建筑、消防安全隐患等信息，并依法及时查处", .require⟩
theorem cases_a5bef903a226_21 : Cases norm_a5bef903a226_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　房产管理部门应当在辖区范围内建立房屋租赁登记备案受理点，进行网上登记备案。 -/
def norm_a5bef903a226_23 : Norm := ⟨"房产管理部门", "在辖区范围内建立房屋租赁登记备案受理点，进行网上登记备案", .require⟩
theorem cases_a5bef903a226_23 : Cases norm_a5bef903a226_23 .aligned .opposed := obligation _ _

/- 《银川市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c6e37bd0d13f5
-/
/- 原文节选　第八条　市人民政府应当划定重点旅游景区保护范围和建筑控制区域并予以公布。 -/
def norm_1f28022bcdd8_8 : Norm := ⟨"市人民政府", "划定重点旅游景区保护范围和建筑控制区域并予以公布", .require⟩
theorem cases_1f28022bcdd8_8 : Cases norm_1f28022bcdd8_8 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市旅游主管部门应当建立旅游信息网络管理系统，定期向公众发布相关旅游信息，并利用机场、车站、城市广场、旅游景区（点）、旅游集散中心等旅游者相对集中场所的多媒体设施，为旅游者提供信息咨询服务。 -/
def norm_1f28022bcdd8_11 : Norm := ⟨"市旅游主管部门", "建立旅游信息网络管理系统，定期向公众发布相关旅游信息，并利用机场、车站、城市广场、旅游景区（点）、旅游集散中心等旅游者相对集中场所的多媒体设施，为旅游者提供信息咨询服务", .require⟩
theorem cases_1f28022bcdd8_11 : Cases norm_1f28022bcdd8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当加强与周边地区的合作，培育跨地区的旅游市场，开发旅游资源和旅游客源市场，实现旅游资源共享。 -/
def norm_1f28022bcdd8_14 : Norm := ⟨"市人民政府", "加强与周边地区的合作，培育跨地区的旅游市场，开发旅游资源和旅游客源市场，实现旅游资源共享", .require⟩
theorem cases_1f28022bcdd8_14 : Cases norm_1f28022bcdd8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当建立旅游业发展工作考核评估制度，对县（市）区人民政府和有关主管部门实行定期检查和专项督查。 -/
def norm_1f28022bcdd8_16 : Norm := ⟨"市人民政府", "建立旅游业发展工作考核评估制度，对县（市）区人民政府和有关主管部门实行定期检查和专项督查", .require⟩
theorem cases_1f28022bcdd8_16 : Cases norm_1f28022bcdd8_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　旅游经营者应当加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准实行规范化、标准化服务。 -/
def norm_1f28022bcdd8_18 : Norm := ⟨"旅游经营者", "加强对从业人员职业道德、业务素质的教育和培训，按照国家和旅游行业标准实行规范化、标准化服务", .require⟩
theorem cases_1f28022bcdd8_18 : Cases norm_1f28022bcdd8_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　旅游主管部门应当协助交通运输主管部门对旅游集散（客运站）经营和旅游客运进行日常监督。 -/
def norm_1f28022bcdd8_24 : Norm := ⟨"旅游主管部门", "协助交通运输主管部门对旅游集散（客运站）经营和旅游客运进行日常监督", .require⟩
theorem cases_1f28022bcdd8_24 : Cases norm_1f28022bcdd8_24 .aligned .opposed := obligation _ _

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
-/
/- 原文节选　第十九条　市智慧城市大数据主管部门应当组织有关部门、教学科研机构等开展大数据发展应用相关标准研究，建立大数据发展应用标准体系。 -/
def norm_92b08fe211a7_19 : Norm := ⟨"市智慧城市大数据主管部门", "组织有关部门、教学科研机构等开展大数据发展应用相关标准研究，建立大数据发展应用标准体系", .require⟩
theorem cases_92b08fe211a7_19 : Cases norm_92b08fe211a7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市智慧城市大数据主管部门应当建立公共数据开放清单制度。 -/
def norm_92b08fe211a7_20 : Norm := ⟨"市智慧城市大数据主管部门", "建立公共数据开放清单制度", .require⟩
theorem cases_92b08fe211a7_20 : Cases norm_92b08fe211a7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市智慧城市大数据主管部门应当根据智慧城市发展总体规划，确定智慧城市应用推广阶段性目标和重点领域，建立智慧城市应用推广体系，组织推广智慧城市应用项目。 -/
def norm_92b08fe211a7_24 : Norm := ⟨"市智慧城市大数据主管部门", "根据智慧城市发展总体规划，确定智慧城市应用推广阶段性目标和重点领域，建立智慧城市应用推广体系，组织推广智慧城市应用项目", .require⟩
theorem cases_92b08fe211a7_24 : Cases norm_92b08fe211a7_24 .aligned .opposed := obligation _ _

/- 《银川市机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037cb1c2a474b
-/
/- 原文节选　第五条　生态环境主管部门应当加强机动车排气污染防治的科学研究和宣传教育，提高公众的机动车排气污染防治意识。 -/
def norm_ea280a278b33_5 : Norm := ⟨"生态环境主管部门", "加强机动车排气污染防治的科学研究和宣传教育，提高公众的机动车排气污染防治意识", .require⟩
theorem cases_ea280a278b33_5 : Cases norm_ea280a278b33_5 .aligned .opposed := obligation _ _

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
-/
/- 原文节选　第十四条　市人民政府生态环境主管部门及其派出机构应当会同市、县（市）人民政府水行政主管部门，按照自治区水功能区划的规定拟定本行政区域水功能区划，报市、县（市）人民政府批准，并报上一级人民政府生态环境、水行政主管部门备案。 -/
def norm_7a952116babf_14 : Norm := ⟨"市人民政府生态环境主管部门及其派出机构", "会同市、县（市）人民政府水行政主管部门，按照自治区水功能区划的规定拟定本行政区域水功能区划，报市、县（市）人民政府批准，并报上一级人民政府生态环境、水行政主管部门备案", .require⟩
theorem cases_7a952116babf_14 : Cases norm_7a952116babf_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　工业企业应当采用节水新工艺、新技术和新设备，改进节约用水技术，推行清洁生产，采用循环用水、综合利用及再生水回用等设施，降低用水单耗，提高水的重复利用率。 -/
def norm_7a952116babf_29 : Norm := ⟨"工业企业", "采用节水新工艺、新技术和新设备，改进节约用水技术，推行清洁生产，采用循环用水、综合利用及再生水回用等设施，降低用水单耗，提高水的重复利用率", .require⟩
theorem cases_7a952116babf_29 : Cases norm_7a952116babf_29 .aligned .opposed := obligation _ _

/- 《银川市治理乱涂写乱刻画乱张贴办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152dc555dc
-/
/- 原文节选　第五条　任何单位和个人不得擅自在城市建筑物、构筑物、树木、市政设施上以及居民区等区域涂写、刻画、张贴。 -/
def norm_c15825dd3461_5 : Norm := ⟨"任何单位和个人", "擅自在城市建筑物、构筑物、树木、市政设施上以及居民区等区域涂写、刻画、张贴", .forbid⟩
theorem cases_c15825dd3461_5 : Cases norm_c15825dd3461_5 .opposed .aligned := prohibition _ _

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
-/
/- 原文节选　第十八条　任何单位和个人不得侵占、毁坏或者擅自挖掘、拆除、改动、占用海绵城市设施及其配套监测设施。 -/
def norm_3d73bede9706_18 : Norm := ⟨"任何单位和个人", "侵占、毁坏或者擅自挖掘、拆除、改动、占用海绵城市设施及其配套监测设施", .forbid⟩
theorem cases_3d73bede9706_18 : Cases norm_3d73bede9706_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　市人民政府应当对市相关部门以及县（市）区人民政府海绵城市建设实施情况进行年度实绩考评。 -/
def norm_3d73bede9706_22 : Norm := ⟨"市人民政府", "对市相关部门以及县（市）区人民政府海绵城市建设实施情况进行年度实绩考评", .require⟩
theorem cases_3d73bede9706_22 : Cases norm_3d73bede9706_22 .aligned .opposed := obligation _ _

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
-/
/- 原文节选　第六条　燃气经营企业应当落实安全生产主体责任，建立健全并严格执行安全管理制度，负责燃气供应安全、燃气设施安全管理，对燃气使用安全进行服务指导和技术保障。 -/
def norm_874ad26f884a_6 : Norm := ⟨"燃气经营企业", "落实安全生产主体责任，建立健全并严格执行安全管理制度，负责燃气供应安全、燃气设施安全管理，对燃气使用安全进行服务指导和技术保障", .require⟩
theorem cases_874ad26f884a_6 : Cases norm_874ad26f884a_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　燃气行业协会应当加强行业自律管理，促进燃气经营企业提高安全管理水平、应急处置能力和服务质量。 -/
def norm_874ad26f884a_7 : Norm := ⟨"燃气行业协会", "加强行业自律管理，促进燃气经营企业提高安全管理水平、应急处置能力和服务质量", .require⟩
theorem cases_874ad26f884a_7 : Cases norm_874ad26f884a_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得阻碍经批准的燃气工程项目施工建设。 -/
def norm_874ad26f884a_15 : Norm := ⟨"任何单位和个人", "阻碍经批准的燃气工程项目施工建设", .forbid⟩
theorem cases_874ad26f884a_15 : Cases norm_874ad26f884a_15 .opposed .aligned := prohibition _ _

/- 原文节选　第十八条　市人民政府审批服务部门应当公示燃气经营许可的依据、条件、数量、程序、期限以及需要提交的全部材料的目录和申请书示范文本等。 -/
def norm_874ad26f884a_18 : Norm := ⟨"市人民政府审批服务部门", "公示燃气经营许可的依据、条件、数量、程序、期限以及需要提交的全部材料的目录和申请书示范文本等", .require⟩
theorem cases_874ad26f884a_18 : Cases norm_874ad26f884a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　瓶装燃气经营企业应当对自有气瓶设置权属单位标识和服务电话，对气瓶充装、检验、运输、储存、配送、入户安全检查、使用、回收、报废等环节进行全过程跟踪管理，并通过电子标签等信息技术手段对气瓶进行识别和追溯。 -/
def norm_874ad26f884a_21 : Norm := ⟨"瓶装燃气经营企业", "对自有气瓶设置权属单位标识和服务电话，对气瓶充装、检验、运输、储存、配送、入户安全检查、使用、回收、报废等环节进行全过程跟踪管理，并通过电子标签等信息技术手段对气瓶进行识别和追溯", .require⟩
theorem cases_874ad26f884a_21 : Cases norm_874ad26f884a_21 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　燃气经营企业应当建立健全检查、维修维护、事故抢修等制度，配备必要的报警检漏设备和安全设施。 -/
def norm_874ad26f884a_35 : Norm := ⟨"燃气经营企业", "建立健全检查、维修维护、事故抢修等制度，配备必要的报警检漏设备和安全设施", .require⟩
theorem cases_874ad26f884a_35 : Cases norm_874ad26f884a_35 .aligned .opposed := obligation _ _

/- 《银川市牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820fa2d62a4
-/
/- 原文节选　第四条　市城市管理部门应当会同市城市规划、建设、住房保障等部门制定兴庆区、金凤区、西夏区范围内的牌匾标识设置规划，报市人民政府批准后，由三区城市管理部门负责实施。 -/
def norm_246ce45bf2fa_4 : Norm := ⟨"市城市管理部门", "会同市城市规划、建设、住房保障等部门制定兴庆区、金凤区、西夏区范围内的牌匾标识设置规划，报市人民政府批准后，由三区城市管理部门负责实施", .require⟩
theorem cases_246ce45bf2fa_4 : Cases norm_246ce45bf2fa_4 .aligned .opposed := obligation _ _

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
-/
/- 原文节选　第九条　住宅物业建设单位应当通过招投标的方式选聘物业服务企业进行前期物业管理。 -/
def norm_c722dd296872_9 : Norm := ⟨"住宅物业建设单位", "通过招投标的方式选聘物业服务企业进行前期物业管理", .require⟩
theorem cases_c722dd296872_9 : Cases norm_c722dd296872_9 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　业主委员会不得从事物业服务经营活动。 -/
def norm_c722dd296872_37 : Norm := ⟨"业主委员会", "从事物业服务经营活动", .forbid⟩
theorem cases_c722dd296872_37 : Cases norm_c722dd296872_37 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　市物业主管部门应当会同有关部门建立守信联合激励和失信联合惩戒机制，建立物业服务企业以及物业从业人员信用档案，加强行业诚信管理。 -/
def norm_c722dd296872_40 : Norm := ⟨"市物业主管部门", "会同有关部门建立守信联合激励和失信联合惩戒机制，建立物业服务企业以及物业从业人员信用档案，加强行业诚信管理", .require⟩
theorem cases_c722dd296872_40 : Cases norm_c722dd296872_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　物业服务企业应当在物业管理区域内公示物业服务合同约定的收费项目、标准，收取方式以及向业主提供特约服务的收费项目和标准。 -/
def norm_c722dd296872_46 : Norm := ⟨"物业服务企业", "在物业管理区域内公示物业服务合同约定的收费项目、标准，收取方式以及向业主提供特约服务的收费项目和标准", .require⟩
theorem cases_c722dd296872_46 : Cases norm_c722dd296872_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　业主应当按照物业服务合同约定支付物业服务费。 -/
def norm_c722dd296872_47 : Norm := ⟨"业主", "按照物业服务合同约定支付物业服务费", .require⟩
theorem cases_c722dd296872_47 : Cases norm_c722dd296872_47 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　物业服务企业应当协助做好物业管理区域的安全防范工作，制定物业管理区域内安全防范应急预案。 -/
def norm_c722dd296872_49 : Norm := ⟨"物业服务企业", "协助做好物业管理区域的安全防范工作，制定物业管理区域内安全防范应急预案", .require⟩
theorem cases_c722dd296872_49 : Cases norm_c722dd296872_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　物业主管部门应当及时处理业主、业主委员会、物业使用人和物业服务企业在物业服务活动中的投诉。 -/
def norm_c722dd296872_51 : Norm := ⟨"物业主管部门", "及时处理业主、业主委员会、物业使用人和物业服务企业在物业服务活动中的投诉", .require⟩
theorem cases_c722dd296872_51 : Cases norm_c722dd296872_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十四条　县（市）区人民政府应当制定老旧住宅区整治改造规划和年度实施计划，完善配套基础设施和公共服务设施，对物业管理相关费用给予适当补贴。 -/
def norm_c722dd296872_54 : Norm := ⟨"县（市）区人民政府", "制定老旧住宅区整治改造规划和年度实施计划，完善配套基础设施和公共服务设施，对物业管理相关费用给予适当补贴", .require⟩
theorem cases_c722dd296872_54 : Cases norm_c722dd296872_54 .aligned .opposed := obligation _ _

/- 原文节选　第七十五条　市物业主管部门应当制定临时管理规约、管理规约、业主大会议事规则、承接查验备案书等示范文本。 -/
def norm_c722dd296872_75 : Norm := ⟨"市物业主管部门", "制定临时管理规约、管理规约、业主大会议事规则、承接查验备案书等示范文本", .require⟩
theorem cases_c722dd296872_75 : Cases norm_c722dd296872_75 .aligned .opposed := obligation _ _

/- 《银川市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a037de5aef4984
-/
/- 原文节选　第十二条　市生活垃圾主管部门应当会同市自然资源、发展改革、住房和城乡建设等主管部门，组织编制本市生活垃圾管理专项规划，纳入本市国土空间利用规划，报市人民政府批准后实施。 -/
def norm_2ca310dfe2c6_12 : Norm := ⟨"市生活垃圾主管部门", "会同市自然资源、发展改革、住房和城乡建设等主管部门，组织编制本市生活垃圾管理专项规划，纳入本市国土空间利用规划，报市人民政府批准后实施", .require⟩
theorem cases_2ca310dfe2c6_12 : Cases norm_2ca310dfe2c6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市生活垃圾主管部门应当会同发展改革、自然资源、生态环境、农业农村、商务、卫生健康、市场监督管理等部门编制生活垃圾管理目标和生活垃圾源头总量控制计划，报市人民政府批准后，由县（市、区）人民政府组织实施。 -/
def norm_2ca310dfe2c6_16 : Norm := ⟨"市生活垃圾主管部门", "会同发展改革、自然资源、生态环境、农业农村、商务、卫生健康、市场监督管理等部门编制生活垃圾管理目标和生活垃圾源头总量控制计划，报市人民政府批准后，由县（市、区）人民政府组织实施", .require⟩
theorem cases_2ca310dfe2c6_16 : Cases norm_2ca310dfe2c6_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　单位和个人应当减少使用或者按照规定不使用一次性用品，优先采购可重复使用和再利用产品。 -/
def norm_2ca310dfe2c6_18 : Norm := ⟨"单位和个人", "减少使用或者按照规定不使用一次性用品，优先采购可重复使用和再利用产品", .require⟩
theorem cases_2ca310dfe2c6_18 : Cases norm_2ca310dfe2c6_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　餐饮服务经营者应当主动对消费者进行防止食品浪费提示提醒，在醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐。 -/
def norm_2ca310dfe2c6_20 : Norm := ⟨"餐饮服务经营者", "主动对消费者进行防止食品浪费提示提醒，在醒目位置张贴或者摆放反食品浪费标识，或者由服务人员提示说明，引导消费者按需适量点餐", .require⟩
theorem cases_2ca310dfe2c6_20 : Cases norm_2ca310dfe2c6_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市商务主管部门应当会同市生活垃圾主管部门，按照城乡统筹、合理布局的原则，推进再生资源回收网点、集中分拣中心和交易市场建设。 -/
def norm_2ca310dfe2c6_22 : Norm := ⟨"市商务主管部门", "会同市生活垃圾主管部门，按照城乡统筹、合理布局的原则，推进再生资源回收网点、集中分拣中心和交易市场建设", .require⟩
theorem cases_2ca310dfe2c6_22 : Cases norm_2ca310dfe2c6_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市生活垃圾主管部门应当制定本市生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，公布生活垃圾分类指导目录。 -/
def norm_2ca310dfe2c6_24 : Norm := ⟨"市生活垃圾主管部门", "制定本市生活垃圾清扫、收集、贮存、运输和处理设施、场所建设运行规范，公布生活垃圾分类指导目录", .require⟩
theorem cases_2ca310dfe2c6_24 : Cases norm_2ca310dfe2c6_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　产生生活垃圾的单位和个人应当按照生活垃圾分类投放管理责任人公告的时间、地点、方式等要求分类投放生活垃圾。 -/
def norm_2ca310dfe2c6_28 : Norm := ⟨"产生生活垃圾的单位和个人", "按照生活垃圾分类投放管理责任人公告的时间、地点、方式等要求分类投放生活垃圾", .require⟩
theorem cases_2ca310dfe2c6_28 : Cases norm_2ca310dfe2c6_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市生活垃圾主管部门应当会同市生态环境、商务等有关部门制定并公布可回收物目录，将回收统计数据纳入生活垃圾统计内容。 -/
def norm_2ca310dfe2c6_30 : Norm := ⟨"市生活垃圾主管部门", "会同市生态环境、商务等有关部门制定并公布可回收物目录，将回收统计数据纳入生活垃圾统计内容", .require⟩
theorem cases_2ca310dfe2c6_30 : Cases norm_2ca310dfe2c6_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　街道办事处和乡（镇）人民政府应当将生活垃圾管理纳入基层社会治理工作，加强组织协调和指导。 -/
def norm_2ca310dfe2c6_40 : Norm := ⟨"街道办事处和乡（镇）人民政府", "将生活垃圾管理纳入基层社会治理工作，加强组织协调和指导", .require⟩
theorem cases_2ca310dfe2c6_40 : Cases norm_2ca310dfe2c6_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　物业管理主管部门应当督促受委托的物业服务企业依法履行生活垃圾分类投放管理责任人义务，将生活垃圾分类和源头减量有关要求，纳入物业企业信用信息评价。 -/
def norm_2ca310dfe2c6_41 : Norm := ⟨"物业管理主管部门", "督促受委托的物业服务企业依法履行生活垃圾分类投放管理责任人义务，将生活垃圾分类和源头减量有关要求，纳入物业企业信用信息评价", .require⟩
theorem cases_2ca310dfe2c6_41 : Cases norm_2ca310dfe2c6_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　市生活垃圾主管部门应当会同市商务、生态环境、住房和城乡建设等主管部门建立全市生活垃圾管理信息系统，实行生活垃圾分类网格化、精细化、智能化管理。 -/
def norm_2ca310dfe2c6_43 : Norm := ⟨"市生活垃圾主管部门", "会同市商务、生态环境、住房和城乡建设等主管部门建立全市生活垃圾管理信息系统，实行生活垃圾分类网格化、精细化、智能化管理", .require⟩
theorem cases_2ca310dfe2c6_43 : Cases norm_2ca310dfe2c6_43 .aligned .opposed := obligation _ _

/- 《银川市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1
-/
/- 原文节选　第十条　电梯使用单位应当在电梯投入使用前或者使用后三十日内办理使用登记。 -/
def norm_5d1210f9f77a_10 : Norm := ⟨"电梯使用单位", "在电梯投入使用前或者使用后三十日内办理使用登记", .require⟩
theorem cases_5d1210f9f77a_10 : Cases norm_5d1210f9f77a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　电梯使用单位应当根据特种设备安全技术规范和产品安装使用维护说明的要求，以及电梯的实际使用状况，组织进行维护保养。 -/
def norm_5d1210f9f77a_12 : Norm := ⟨"电梯使用单位", "根据特种设备安全技术规范和产品安装使用维护说明的要求，以及电梯的实际使用状况，组织进行维护保养", .require⟩
theorem cases_5d1210f9f77a_12 : Cases norm_5d1210f9f77a_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　维护保养单位应当在维护保养中严格执行安全技术规范的要求，保证其维护保养的电梯的安全性能，并负责落实现场安全防护措施，保证作业安全。 -/
def norm_5d1210f9f77a_18 : Norm := ⟨"维护保养单位", "在维护保养中严格执行安全技术规范的要求，保证其维护保养的电梯的安全性能，并负责落实现场安全防护措施，保证作业安全", .require⟩
theorem cases_5d1210f9f77a_18 : Cases norm_5d1210f9f77a_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　银川市市场监督管理部门应当制定年度安全监督检查计划，按照有关规定实施监督检查。 -/
def norm_5d1210f9f77a_20 : Norm := ⟨"银川市市场监督管理部门", "制定年度安全监督检查计划，按照有关规定实施监督检查", .require⟩
theorem cases_5d1210f9f77a_20 : Cases norm_5d1210f9f77a_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市人民政府及市场监督管理部门应当将电梯维护保养、使用单位纳入相应的应急处置与救援体系。 -/
def norm_5d1210f9f77a_31 : Norm := ⟨"市人民政府及市场监督管理部门", "将电梯维护保养、使用单位纳入相应的应急处置与救援体系", .require⟩
theorem cases_5d1210f9f77a_31 : Cases norm_5d1210f9f77a_31 .aligned .opposed := obligation _ _

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
-/
/- 原文节选　第三条　本市各级人民政府应当实行行政执法责任制。 -/
def norm_2ce60144cea6_3 : Norm := ⟨"本市各级人民政府", "实行行政执法责任制", .require⟩
theorem cases_2ce60144cea6_3 : Cases norm_2ce60144cea6_3 .aligned .opposed := obligation _ _

/- 《银川市西夏陵世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9f62ac3533f
-/
/- 原文节选　第四条　市人民政府应当加强对西夏陵保护工作的组织领导，将西夏陵的保护纳入国民经济和社会发展规划，所需经费列入本级财政预算，建立健全西夏陵保护责任制和工作协调机制，统筹解决保护和利用中的重大问题。 -/
def norm_0214f6837fd9_4 : Norm := ⟨"市人民政府", "加强对西夏陵保护工作的组织领导，将西夏陵的保护纳入国民经济和社会发展规划，所需经费列入本级财政预算，建立健全西夏陵保护责任制和工作协调机制，统筹解决保护和利用中的重大问题", .require⟩
theorem cases_0214f6837fd9_4 : Cases norm_0214f6837fd9_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当建立西夏陵保护专家咨询制度，遴选文物保护、考古、历史、规划、建筑、环境、法律、文化旅游、产业经济等相关领域专家学者组成西夏陵保护专家库。 -/
def norm_0214f6837fd9_6 : Norm := ⟨"市人民政府", "建立西夏陵保护专家咨询制度，遴选文物保护、考古、历史、规划、建筑、环境、法律、文化旅游、产业经济等相关领域专家学者组成西夏陵保护专家库", .require⟩
theorem cases_0214f6837fd9_6 : Cases norm_0214f6837fd9_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当加大考古、保护、修复、展示等西夏陵保护专业人才培养力度，健全人才培养、引进、使用、评价和激励机制。 -/
def norm_0214f6837fd9_7 : Norm := ⟨"市人民政府", "加大考古、保护、修复、展示等西夏陵保护专业人才培养力度，健全人才培养、引进、使用、评价和激励机制", .require⟩
theorem cases_0214f6837fd9_7 : Cases norm_0214f6837fd9_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市人民政府及有关部门应当加强西夏陵保护的宣传教育，在每年国家“文化和自然遗产日”所在周内，集中开展西夏陵展示和宣传活动，增强社会公众的保护和参与意识，提升西夏陵的传播力和影响力。 -/
def norm_0214f6837fd9_8 : Norm := ⟨"市人民政府及有关部门", "加强西夏陵保护的宣传教育，在每年国家“文化和自然遗产日”所在周内，集中开展西夏陵展示和宣传活动，增强社会公众的保护和参与意识，提升西夏陵的传播力和影响力", .require⟩
theorem cases_0214f6837fd9_8 : Cases norm_0214f6837fd9_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　西夏陵保护管理机构应当设置西夏陵的遗产区和缓冲区保护标志和界桩。 -/
def norm_0214f6837fd9_13 : Norm := ⟨"西夏陵保护管理机构", "设置西夏陵的遗产区和缓冲区保护标志和界桩", .require⟩
theorem cases_0214f6837fd9_13 : Cases norm_0214f6837fd9_13 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　西夏陵保护管理机构应当做好西夏陵预防性保护工作，建立健全监测制度，建立监测预警平台，完善监测档案，并按照规定报送监测报告。 -/
def norm_0214f6837fd9_19 : Norm := ⟨"西夏陵保护管理机构", "做好西夏陵预防性保护工作，建立健全监测制度，建立监测预警平台，完善监测档案，并按照规定报送监测报告", .require⟩
theorem cases_0214f6837fd9_19 : Cases norm_0214f6837fd9_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　西夏陵保护管理机构应当会同有关部门完善西夏陵旅游基础设施和公共服务设施，提升旅游接待能力和服务水平，科学核定西夏陵的游客最大承载量，制定游客流量控制预案，合理确定开放区域和参观路线。 -/
def norm_0214f6837fd9_25 : Norm := ⟨"西夏陵保护管理机构", "会同有关部门完善西夏陵旅游基础设施和公共服务设施，提升旅游接待能力和服务水平，科学核定西夏陵的游客最大承载量，制定游客流量控制预案，合理确定开放区域和参观路线", .require⟩
theorem cases_0214f6837fd9_25 : Cases norm_0214f6837fd9_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　西夏陵保护管理机构应当建设智慧博物馆和数字化展示平台，对遗产进行数字化保护和展示，丰富沉浸式、互动式、体验式展示方式。 -/
def norm_0214f6837fd9_26 : Norm := ⟨"西夏陵保护管理机构", "建设智慧博物馆和数字化展示平台，对遗产进行数字化保护和展示，丰富沉浸式、互动式、体验式展示方式", .require⟩
theorem cases_0214f6837fd9_26 : Cases norm_0214f6837fd9_26 .aligned .opposed := obligation _ _

/- 《银川市贺兰山岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288395e23c02
-/
/- 原文节选　第四条　市人民政府应当将贺兰山岩画保护管理经费列入本级财政预算。 -/
def norm_00cc04e32c86_4 : Norm := ⟨"市人民政府", "将贺兰山岩画保护管理经费列入本级财政预算", .require⟩
theorem cases_00cc04e32c86_4 : Cases norm_00cc04e32c86_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市文物行政部门和岩画管理机构应当根据贺兰山岩画保护范围会同有关单位编制贺兰山岩画总体保护规划和分区保护规划。 -/
def norm_00cc04e32c86_7 : Norm := ⟨"市文物行政部门和岩画管理机构", "根据贺兰山岩画保护范围会同有关单位编制贺兰山岩画总体保护规划和分区保护规划", .require⟩
theorem cases_00cc04e32c86_7 : Cases norm_00cc04e32c86_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　岩画管理机构应当在贺兰山岩画保护范围内，树立保护标志、界桩及其他保护设施，并建立贺兰山岩画档案。 -/
def norm_00cc04e32c86_8 : Norm := ⟨"岩画管理机构", "在贺兰山岩画保护范围内，树立保护标志、界桩及其他保护设施，并建立贺兰山岩画档案", .require⟩
theorem cases_00cc04e32c86_8 : Cases norm_00cc04e32c86_8 .aligned .opposed := obligation _ _

/- 《银川市防空地下室建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd02dc0153a36
-/
/- 原文节选　第十八条　防空地下室的管理单位应当确定专职或者兼职管理人员，建立健全防空地下室维护管理的各项制度，发现安全隐患及时处理并向市人防主管部门报告。 -/
def norm_2057fc132fb9_18 : Norm := ⟨"防空地下室的管理单位", "确定专职或者兼职管理人员，建立健全防空地下室维护管理的各项制度，发现安全隐患及时处理并向市人防主管部门报告", .require⟩
theorem cases_2057fc132fb9_18 : Cases norm_2057fc132fb9_18 .aligned .opposed := obligation _ _

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
-/
/- 原文节选　第六条　市人民政府应当建立由银川市紧急救援中心、急救网络医院及其设置的急救站（点）等共同组成的院前医疗急救体系。 -/
def norm_ce036b029e1f_6 : Norm := ⟨"市人民政府", "建立由银川市紧急救援中心、急救网络医院及其设置的急救站（点）等共同组成的院前医疗急救体系", .require⟩
theorem cases_ce036b029e1f_6 : Cases norm_ce036b029e1f_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市卫生健康主管部门应当综合考虑城乡布局、人口数量、服务半径、交通状况和医疗资源分布情况等因素，科学合理设置急救站（点）。 -/
def norm_ce036b029e1f_7 : Norm := ⟨"市卫生健康主管部门", "综合考虑城乡布局、人口数量、服务半径、交通状况和医疗资源分布情况等因素，科学合理设置急救站（点）", .require⟩
theorem cases_ce036b029e1f_7 : Cases norm_ce036b029e1f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　卫生健康主管部门应当定期组织开展社会急救技能培训和急救知识的宣传普及活动，提高公众自救、互救的能力。 -/
def norm_ce036b029e1f_11 : Norm := ⟨"卫生健康主管部门", "定期组织开展社会急救技能培训和急救知识的宣传普及活动，提高公众自救、互救的能力", .require⟩
theorem cases_ce036b029e1f_11 : Cases norm_ce036b029e1f_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　院前医疗急救人员应当在接到调度指令后及时到达急救现场。 -/
def norm_ce036b029e1f_17 : Norm := ⟨"院前医疗急救人员", "在接到调度指令后及时到达急救现场", .require⟩
theorem cases_ce036b029e1f_17 : Cases norm_ce036b029e1f_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　医疗保障主管部门应当将符合规定的院前医疗急救费用，纳入医保基金支付范围，并及时动态调整。 -/
def norm_ce036b029e1f_27 : Norm := ⟨"医疗保障主管部门", "将符合规定的院前医疗急救费用，纳入医保基金支付范围，并及时动态调整", .require⟩
theorem cases_ce036b029e1f_27 : Cases norm_ce036b029e1f_27 .aligned .opposed := obligation _ _

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
-/
/- 原文节选　第十二条　市餐厨垃圾主管部门应当通过招投标等公平竞争方式作出餐厨垃圾经营性收集、运输、处置许可的决定，向中标企业颁发城市生活垃圾经营性收集、运输、处置服务许可证。 -/
def norm_9ae426393193_12 : Norm := ⟨"市餐厨垃圾主管部门", "通过招投标等公平竞争方式作出餐厨垃圾经营性收集、运输、处置许可的决定，向中标企业颁发城市生活垃圾经营性收集、运输、处置服务许可证", .require⟩
theorem cases_9ae426393193_12 : Cases norm_9ae426393193_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市餐厨垃圾主管部门应当对餐厨垃圾产生单位和从事餐厨垃圾经营性收集、运输、处置服务的企业执行本条例的情况进行监督检查。 -/
def norm_9ae426393193_21 : Norm := ⟨"市餐厨垃圾主管部门", "对餐厨垃圾产生单位和从事餐厨垃圾经营性收集、运输、处置服务的企业执行本条例的情况进行监督检查", .require⟩
theorem cases_9ae426393193_21 : Cases norm_9ae426393193_21 .aligned .opposed := obligation _ _

end LocalLaw.Duty
