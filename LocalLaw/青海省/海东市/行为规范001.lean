import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
-/
/- 原文节选　第二十七条　乡村旅游经营者应当保持环境整洁卫生，依法处理污水、油烟等污染物，倡导垃圾分类，推广使用节能环保设施和清洁能源，减少一次性用品使用。 -/
def norm_63da0db82e1a_27 : Norm := ⟨"乡村旅游经营者", "保持环境整洁卫生，依法处理污水、油烟等污染物，倡导垃圾分类，推广使用节能环保设施和清洁能源，减少一次性用品使用", .require⟩
theorem cases_63da0db82e1a_27 : Cases norm_63da0db82e1a_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　乡村旅游者和经营者应当坚持铸牢中华民族共同体意识，遵守文明旅游规范，尊重当地风俗习惯和宗教信仰。 -/
def norm_63da0db82e1a_33 : Norm := ⟨"乡村旅游者和经营者", "坚持铸牢中华民族共同体意识，遵守文明旅游规范，尊重当地风俗习惯和宗教信仰", .require⟩
theorem cases_63da0db82e1a_33 : Cases norm_63da0db82e1a_33 .aligned .opposed := obligation _ _

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
-/
/- 原文节选　第八条　市人民政府应当将立法所需经费列入本级财政预算并予以保障。 -/
def norm_64a97f9c26ef_8 : Norm := ⟨"市人民政府", "将立法所需经费列入本级财政预算并予以保障", .require⟩
theorem cases_64a97f9c26ef_8 : Cases norm_64a97f9c26ef_8 .aligned .opposed := obligation _ _

/- 《海东市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31a49bc615db
-/
/- 原文节选　第六条　本市行政区域内的单位应当按照所在市、县(区)林草行政主管部门的安排，组织开展义务植树活动，完成本单位及其工作人员的义务植树任务。 -/
def norm_6ff530eceab7_6 : Norm := ⟨"本市行政区域内的单位", "按照所在市、县(区)林草行政主管部门的安排，组织开展义务植树活动，完成本单位及其工作人员的义务植树任务", .require⟩
theorem cases_6ff530eceab7_6 : Cases norm_6ff530eceab7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各单位应当每年按时向市、县（区）林草行政主管部门报送本单位及其工作人员完成义务植树情况，并接受检查验收，确认植树任务完成情况。 -/
def norm_6ff530eceab7_16 : Norm := ⟨"各单位", "每年按时向市、县（区）林草行政主管部门报送本单位及其工作人员完成义务植树情况，并接受检查验收，确认植树任务完成情况", .require⟩
theorem cases_6ff530eceab7_16 : Cases norm_6ff530eceab7_16 .aligned .opposed := obligation _ _

/- 《海东市地质灾害预防和治理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efb686555ab4
-/
/- 原文节选　第六条　村（居）民委员会应当协助有关部门开展地质灾害预防和治理以及地质灾害预防宣传教育等工作。 -/
def norm_90613f378254_6 : Norm := ⟨"村（居）民委员会", "协助有关部门开展地质灾害预防和治理以及地质灾害预防宣传教育等工作", .require⟩
theorem cases_90613f378254_6 : Cases norm_90613f378254_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县（区）人民政府自然资源和规划主管部门应当对地质灾害形成原因进行勘察界定，认定治理责任。 -/
def norm_90613f378254_22 : Norm := ⟨"县（区）人民政府自然资源和规划主管部门", "对地质灾害形成原因进行勘察界定，认定治理责任", .require⟩
theorem cases_90613f378254_22 : Cases norm_90613f378254_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府自然资源和规划主管部门应当会同发展和改革、住房和城乡建设、水务、交通运输、生态环境、农业农村等部门制定本市地质资料信息汇交共享目录，建立地质信息数据库和地质信息管理与服务系统，健全完善地质资料信息汇交共享机制。 -/
def norm_90613f378254_23 : Norm := ⟨"市人民政府自然资源和规划主管部门", "会同发展和改革、住房和城乡建设、水务、交通运输、生态环境、农业农村等部门制定本市地质资料信息汇交共享目录，建立地质信息数据库和地质信息管理与服务系统，健全完善地质资料信息汇交共享机制", .require⟩
theorem cases_90613f378254_23 : Cases norm_90613f378254_23 .aligned .opposed := obligation _ _

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
-/
/- 原文节选　第九条　市住房和城乡建设行政主管部门应当会同发展和改革、自然资源和规划等行政主管部门，根据国土空间规划的要求，编制管廊专项规划，报市人民政府批准后公布实施。 -/
def norm_b49acdd4bc7e_9 : Norm := ⟨"市住房和城乡建设行政主管部门", "会同发展和改革、自然资源和规划等行政主管部门，根据国土空间规划的要求，编制管廊专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_b49acdd4bc7e_9 : Cases norm_b49acdd4bc7e_9 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　管廊运营单位与管线单位应当签订协议，明确入廊管线种类、时间、费用、安全管理职责、日常维护及维护质量等内容。 -/
def norm_b49acdd4bc7e_19 : Norm := ⟨"管廊运营单位与管线单位", "签订协议，明确入廊管线种类、时间、费用、安全管理职责、日常维护及维护质量等内容", .require⟩
theorem cases_b49acdd4bc7e_19 : Cases norm_b49acdd4bc7e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市住房和城乡建设行政主管部门应当指导管廊运营单位建立安全运行监测系统，实行管廊安全运行监测平台互联互通，加强对重点区域、重点部位、重点设备的监测，做好事故防范、灾害防治和应急处置。 -/
def norm_b49acdd4bc7e_25 : Norm := ⟨"市住房和城乡建设行政主管部门", "指导管廊运营单位建立安全运行监测系统，实行管廊安全运行监测平台互联互通，加强对重点区域、重点部位、重点设备的监测，做好事故防范、灾害防治和应急处置", .require⟩
theorem cases_b49acdd4bc7e_25 : Cases norm_b49acdd4bc7e_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市住房和城乡建设行政主管部门应当根据实际，在管廊及其周边区域依法依规划定安全保护区范围，报经市人民政府批准后向社会公布，并设置安全警示标识。 -/
def norm_b49acdd4bc7e_28 : Norm := ⟨"市住房和城乡建设行政主管部门", "根据实际，在管廊及其周边区域依法依规划定安全保护区范围，报经市人民政府批准后向社会公布，并设置安全警示标识", .require⟩
theorem cases_b49acdd4bc7e_28 : Cases norm_b49acdd4bc7e_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市住房和城乡建设行政主管部门应当建立管廊综合管理信息系统，统一收集信息数据。 -/
def norm_b49acdd4bc7e_31 : Norm := ⟨"市住房和城乡建设行政主管部门", "建立管廊综合管理信息系统，统一收集信息数据", .require⟩
theorem cases_b49acdd4bc7e_31 : Cases norm_b49acdd4bc7e_31 .aligned .opposed := obligation _ _

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
-/
/- 原文节选　第八条　县（区）级以上人民政府应当建立智慧城市管理平台，实行公共数据资源的互联互通，推行网格化城市管理，提高城市管理水平。 -/
def norm_acc75c4018f7_8 : Norm := ⟨"县（区）级以上人民政府", "建立智慧城市管理平台，实行公共数据资源的互联互通，推行网格化城市管理，提高城市管理水平", .require⟩
theorem cases_acc75c4018f7_8 : Cases norm_acc75c4018f7_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城市管理主管部门应当会同公安交通管理部门，在城市道路范围内科学设定清晰明确的道路交通标志线，合理设置机动车停车泊位，单独划定电动自行车、电动摩托车、共享单车等的停放点。 -/
def norm_acc75c4018f7_21 : Norm := ⟨"城市管理主管部门", "会同公安交通管理部门，在城市道路范围内科学设定清晰明确的道路交通标志线，合理设置机动车停车泊位，单独划定电动自行车、电动摩托车、共享单车等的停放点", .require⟩
theorem cases_acc75c4018f7_21 : Cases norm_acc75c4018f7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　施工单位应当在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施。 -/
def norm_acc75c4018f7_27 : Norm := ⟨"施工单位", "在施工工地设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等有效防尘降尘措施", .require⟩
theorem cases_acc75c4018f7_27 : Cases norm_acc75c4018f7_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理主管部门应当会同住房和城乡建设主管部门，在社区居委会、居民住宅小区物业服务企业的协助下，建设宁静小区，对在小区内驾驶机动车、举行婚丧嫁娶、饲养宠物、家庭装修和搬家等活动加强管理，减少噪音影响。 -/
def norm_acc75c4018f7_30 : Norm := ⟨"城市管理主管部门", "会同住房和城乡建设主管部门，在社区居委会、居民住宅小区物业服务企业的协助下，建设宁静小区，对在小区内驾驶机动车、举行婚丧嫁娶、饲养宠物、家庭装修和搬家等活动加强管理，减少噪音影响", .require⟩
theorem cases_acc75c4018f7_30 : Cases norm_acc75c4018f7_30 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　临街店铺经营者应当按照规定的经营范围和区域经营。 -/
def norm_acc75c4018f7_41 : Norm := ⟨"临街店铺经营者", "按照规定的经营范围和区域经营", .require⟩
theorem cases_acc75c4018f7_41 : Cases norm_acc75c4018f7_41 .aligned .opposed := obligation _ _

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
-/
/- 原文节选　第二十三条　县（区）人民政府应当组织制定社区工作事项清单和协助政府工作事项清单，明晰基层社会治理权责。 -/
def norm_f0e6ee2ddbb1_23 : Norm := ⟨"县（区）人民政府", "组织制定社区工作事项清单和协助政府工作事项清单，明晰基层社会治理权责", .require⟩
theorem cases_f0e6ee2ddbb1_23 : Cases norm_f0e6ee2ddbb1_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县（区）司法行政部门应当组织村（居）民委员会、社区与律师事务所、基层法律服务所签订合同。 -/
def norm_f0e6ee2ddbb1_32 : Norm := ⟨"县（区）司法行政部门", "组织村（居）民委员会、社区与律师事务所、基层法律服务所签订合同", .require⟩
theorem cases_f0e6ee2ddbb1_32 : Cases norm_f0e6ee2ddbb1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县（区）人民政府应当持续优化社区服务配置。 -/
def norm_f0e6ee2ddbb1_38 : Norm := ⟨"县（区）人民政府", "持续优化社区服务配置", .require⟩
theorem cases_f0e6ee2ddbb1_38 : Cases norm_f0e6ee2ddbb1_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县（区）人民政府及其卫生健康等相关部门应当健全社区医疗卫生健康服务体系，建立专兼职结合的社区卫生人力资源库，整合区域内卫生人力资源，开展县（区）内公立医院、预防保障机构和乡镇卫生院定期下沉社区巡诊、坐诊等服务，为村（居）民提供便捷的医疗、心理健康等服务。 -/
def norm_f0e6ee2ddbb1_41 : Norm := ⟨"县（区）人民政府及其卫生健康等相关部门", "健全社区医疗卫生健康服务体系，建立专兼职结合的社区卫生人力资源库，整合区域内卫生人力资源，开展县（区）内公立医院、预防保障机构和乡镇卫生院定期下沉社区巡诊、坐诊等服务，为村（居）民提供便捷的医疗、心理健康等服务", .require⟩
theorem cases_f0e6ee2ddbb1_41 : Cases norm_f0e6ee2ddbb1_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县（区）人民政府及其相关部门应当按照社区规模、人口密度、服务半径、村（居）民结构等实际配备工作人员，并加强培训，健全长效培训机制。 -/
def norm_f0e6ee2ddbb1_44 : Norm := ⟨"县（区）人民政府及其相关部门", "按照社区规模、人口密度、服务半径、村（居）民结构等实际配备工作人员，并加强培训，健全长效培训机制", .require⟩
theorem cases_f0e6ee2ddbb1_44 : Cases norm_f0e6ee2ddbb1_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县（区）人民政府及其相关部门应当健全村（居）民委员会、社区工作人员薪资报酬保障体系，依法为工作人员办理基本养老、医疗、工伤等社会保险，给予体检、休假、应急工作补助等待遇。 -/
def norm_f0e6ee2ddbb1_46 : Norm := ⟨"县（区）人民政府及其相关部门", "健全村（居）民委员会、社区工作人员薪资报酬保障体系，依法为工作人员办理基本养老、医疗、工伤等社会保险，给予体检、休假、应急工作补助等待遇", .require⟩
theorem cases_f0e6ee2ddbb1_46 : Cases norm_f0e6ee2ddbb1_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　县（区）人民政府及其有关部门应当对基层社会治理工作进行考核评价。 -/
def norm_f0e6ee2ddbb1_48 : Norm := ⟨"县（区）人民政府及其有关部门", "对基层社会治理工作进行考核评价", .require⟩
theorem cases_f0e6ee2ddbb1_48 : Cases norm_f0e6ee2ddbb1_48 .aligned .opposed := obligation _ _

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
-/
/- 原文节选　第十四条　信访部门应当建立信访与调解、仲裁、行政裁决、行政复议等相衔接的工作机制，畅通信访渠道，引导公众依法合理表达利益诉求，协调和督促信访事项的办理。 -/
def norm_f044ec505346_14 : Norm := ⟨"信访部门", "建立信访与调解、仲裁、行政裁决、行政复议等相衔接的工作机制，畅通信访渠道，引导公众依法合理表达利益诉求，协调和督促信访事项的办理", .require⟩
theorem cases_f044ec505346_14 : Cases norm_f044ec505346_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　文化旅游部门应当加强旅游设施、旅游场所和旅游从业人员的管理，会同有关部门依法惩处旅游行业危害公共安全、破坏治安秩序以及强制消费、乱收费等行为，及时受理旅游投诉并妥善处置旅游负面舆情。 -/
def norm_f044ec505346_24 : Norm := ⟨"文化旅游部门", "加强旅游设施、旅游场所和旅游从业人员的管理，会同有关部门依法惩处旅游行业危害公共安全、破坏治安秩序以及强制消费、乱收费等行为，及时受理旅游投诉并妥善处置旅游负面舆情", .require⟩
theorem cases_f044ec505346_24 : Cases norm_f044ec505346_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　教育行政部门应当会同公安、城市管理、市场监管、应急管理等部门建立健全学生安全区域制度，做好安全防范工作。 -/
def norm_f044ec505346_26 : Norm := ⟨"教育行政部门", "会同公安、城市管理、市场监管、应急管理等部门建立健全学生安全区域制度，做好安全防范工作", .require⟩
theorem cases_f044ec505346_26 : Cases norm_f044ec505346_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　教育部门应当与家庭、社会相互配合，加强对青少年识毒防毒拒毒、防性侵等宣传教育，提升青少年自我防范、自我保护能力。 -/
def norm_f044ec505346_27 : Norm := ⟨"教育部门", "与家庭、社会相互配合，加强对青少年识毒防毒拒毒、防性侵等宣传教育，提升青少年自我防范、自我保护能力", .require⟩
theorem cases_f044ec505346_27 : Cases norm_f044ec505346_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　司法行政部门应当采取社区公益活动、技能培训、心理矫治等方式，帮助社区矫正对象融入社会。 -/
def norm_f044ec505346_31 : Norm := ⟨"司法行政部门", "采取社区公益活动、技能培训、心理矫治等方式，帮助社区矫正对象融入社会", .require⟩
theorem cases_f044ec505346_31 : Cases norm_f044ec505346_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　本市行政区域内国家机关应当把平安建设成效和年度考评结果，以及市、县（区）平安建设组织协调机构通报、约谈、挂牌督办等情况纳入领导班子和领导干部考核指标。 -/
def norm_f044ec505346_47 : Norm := ⟨"本市行政区域内国家机关", "把平安建设成效和年度考评结果，以及市、县（区）平安建设组织协调机构通报、约谈、挂牌督办等情况纳入领导班子和领导干部考核指标", .require⟩
theorem cases_f044ec505346_47 : Cases norm_f044ec505346_47 .aligned .opposed := obligation _ _

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
-/
/- 原文节选　第二十四条　市人民政府应当根据河湟文化生态保护的实际需要，将河湟文化特色鲜明、形式和内涵保持完整的特定区域，创建为河湟文化生态保护区。 -/
def norm_1d37096abfea_24 : Norm := ⟨"市人民政府", "根据河湟文化生态保护的实际需要，将河湟文化特色鲜明、形式和内涵保持完整的特定区域，创建为河湟文化生态保护区", .require⟩
theorem cases_1d37096abfea_24 : Cases norm_1d37096abfea_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府文化旅游主管部门应当建立对河湟文化传承人的评估制度。 -/
def norm_1d37096abfea_33 : Norm := ⟨"市人民政府文化旅游主管部门", "建立对河湟文化传承人的评估制度", .require⟩
theorem cases_1d37096abfea_33 : Cases norm_1d37096abfea_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　市人民政府文化旅游主管部门应当将河湟文化旅游纳入全域旅游专项规划。 -/
def norm_1d37096abfea_44 : Norm := ⟨"市人民政府文化旅游主管部门", "将河湟文化旅游纳入全域旅游专项规划", .require⟩
theorem cases_1d37096abfea_44 : Cases norm_1d37096abfea_44 .aligned .opposed := obligation _ _

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
-/
/- 原文节选　第二十七条　任何组织和个人应当遵守传染病疫情防控相关法律、法规，服从人民政府发布的决定、命令和应急处置相关规定。 -/
def norm_872408d1a3ee_27 : Norm := ⟨"任何组织和个人", "遵守传染病疫情防控相关法律、法规，服从人民政府发布的决定、命令和应急处置相关规定", .require⟩
theorem cases_872408d1a3ee_27 : Cases norm_872408d1a3ee_27 .aligned .opposed := obligation _ _

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
-/
/- 原文节选　第十二条　各级人民政府应当加强对移风易俗促进工作创新经验、典型人物事迹、社会示范效果等的总结宣传。 -/
def norm_80f7b6d93112_12 : Norm := ⟨"各级人民政府", "加强对移风易俗促进工作创新经验、典型人物事迹、社会示范效果等的总结宣传", .require⟩
theorem cases_80f7b6d93112_12 : Cases norm_80f7b6d93112_12 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府相关部门应当加强与群众性团体组织协作，教育引导市民树立正确的恋爱观、婚姻观、家庭观。 -/
def norm_80f7b6d93112_18 : Norm := ⟨"各级人民政府相关部门", "加强与群众性团体组织协作，教育引导市民树立正确的恋爱观、婚姻观、家庭观", .require⟩
theorem cases_80f7b6d93112_18 : Cases norm_80f7b6d93112_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当利用各民族传统节日、道德讲堂、新时代文明实践所(站)、讲师团、读书会、文化长廊等，广泛开展移风易俗宣传教育活动，引导村（居）民践行社会主义核心价值观。 -/
def norm_80f7b6d93112_28 : Norm := ⟨"各级人民政府", "利用各民族传统节日、道德讲堂、新时代文明实践所(站)、讲师团、读书会、文化长廊等，广泛开展移风易俗宣传教育活动，引导村（居）民践行社会主义核心价值观", .require⟩
theorem cases_80f7b6d93112_28 : Cases norm_80f7b6d93112_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　宗教教职人员应当遵守移风易俗的有关规定，对信教群众进行移风易俗的宣传、教育和引导。 -/
def norm_80f7b6d93112_29 : Norm := ⟨"宗教教职人员", "遵守移风易俗的有关规定，对信教群众进行移风易俗的宣传、教育和引导", .require⟩
theorem cases_80f7b6d93112_29 : Cases norm_80f7b6d93112_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府应当将移风易俗促进工作纳入年度岗位目标责任制考核评价指标。 -/
def norm_80f7b6d93112_33 : Norm := ⟨"各级人民政府", "将移风易俗促进工作纳入年度岗位目标责任制考核评价指标", .require⟩
theorem cases_80f7b6d93112_33 : Cases norm_80f7b6d93112_33 .aligned .opposed := obligation _ _

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
-/
/- 原文节选　第三十一条　村民委员会应当定期对村庄基础设施和公共设施进行巡查和养护。 -/
def norm_8935f8495fab_31 : Norm := ⟨"村民委员会", "定期对村庄基础设施和公共设施进行巡查和养护", .require⟩
theorem cases_8935f8495fab_31 : Cases norm_8935f8495fab_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　乡（镇）人民政府及相关部门应当完善乡村法治文化广场等宣传平台与设施，开展乡村法治宣传教育，定期组织村民委员会成员学习法律知识。 -/
def norm_8935f8495fab_42 : Norm := ⟨"乡（镇）人民政府及相关部门", "完善乡村法治文化广场等宣传平台与设施，开展乡村法治宣传教育，定期组织村民委员会成员学习法律知识", .require⟩
theorem cases_8935f8495fab_42 : Cases norm_8935f8495fab_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　村民委员会应当完善民主管理体制，健全村人民调解、治安保卫、公共卫生等委员会，依法开展乡村治理。 -/
def norm_8935f8495fab_43 : Norm := ⟨"村民委员会", "完善民主管理体制，健全村人民调解、治安保卫、公共卫生等委员会，依法开展乡村治理", .require⟩
theorem cases_8935f8495fab_43 : Cases norm_8935f8495fab_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　乡村旅游服务经营者应当自觉维护乡村形象，做到文明规范，热情服务。 -/
def norm_8935f8495fab_44 : Norm := ⟨"乡村旅游服务经营者", "自觉维护乡村形象，做到文明规范，热情服务", .require⟩
theorem cases_8935f8495fab_44 : Cases norm_8935f8495fab_44 .aligned .opposed := obligation _ _

end LocalLaw.Duty
