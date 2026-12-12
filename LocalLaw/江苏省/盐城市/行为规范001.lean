import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《盐城市淮剧保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc627795a3fc5
-/
/- 原文节选　第七条　市人民政府应当按照“一带一路”建设、长江经济带发展、长三角区域一体化发展、淮河生态经济带发展等国家重大战略要求，结合大运河文化带建设，推动建立淮剧保护区域协同机制，开展跨区域多层次交流合作。 -/
def norm_d3e36e1a80fc_7 : Norm := ⟨"市人民政府", "按照“一带一路”建设、长江经济带发展、长三角区域一体化发展、淮河生态经济带发展等国家重大战略要求，结合大运河文化带建设，推动建立淮剧保护区域协同机制，开展跨区域多层次交流合作", .require⟩
theorem cases_d3e36e1a80fc_7 : Cases norm_d3e36e1a80fc_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府文化主管部门应当编制淮剧保护专项规划，报市人民政府批准后实施。 -/
def norm_d3e36e1a80fc_10 : Norm := ⟨"市人民政府文化主管部门", "编制淮剧保护专项规划，报市人民政府批准后实施", .require⟩
theorem cases_d3e36e1a80fc_10 : Cases norm_d3e36e1a80fc_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　任何单位和个人不得侵占、破坏与淮剧保护相关的场所和设施。 -/
def norm_d3e36e1a80fc_25 : Norm := ⟨"任何单位和个人", "侵占、破坏与淮剧保护相关的场所和设施", .forbid⟩
theorem cases_d3e36e1a80fc_25 : Cases norm_d3e36e1a80fc_25 .opposed .aligned := prohibition _ _

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
-/
/- 原文节选　第二十二条　数据主管部门应当会同有关部门完善中介服务网上超市平台，编制行政审批中介服务事项清单并实行动态管理。 -/
def norm_6933ba02e798_22 : Norm := ⟨"数据主管部门", "会同有关部门完善中介服务网上超市平台，编制行政审批中介服务事项清单并实行动态管理", .require⟩
theorem cases_6933ba02e798_22 : Cases norm_6933ba02e798_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　税务部门应当按照国家和省有关规定推行相关税费合并申报以及缴纳，精简办税资料和流程，压减缴纳税费次数和时间。 -/
def norm_6933ba02e798_39 : Norm := ⟨"税务部门", "按照国家和省有关规定推行相关税费合并申报以及缴纳，精简办税资料和流程，压减缴纳税费次数和时间", .require⟩
theorem cases_6933ba02e798_39 : Cases norm_6933ba02e798_39 .aligned .opposed := obligation _ _

/- 原文节选　第五十二条　有关部门应当按照国家和省有关规定以及权责清单，编制监管事项清单，明确监管的主体、对象、内容、范围和监管责任等。 -/
def norm_6933ba02e798_52 : Norm := ⟨"有关部门", "按照国家和省有关规定以及权责清单，编制监管事项清单，明确监管的主体、对象、内容、范围和监管责任等", .require⟩
theorem cases_6933ba02e798_52 : Cases norm_6933ba02e798_52 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　监察机关应当加强对公职人员履行优化营商环境工作职责情况的监督，依法查处损害营商环境的职务违法、职务犯罪行为，定期通报典型案例。 -/
def norm_6933ba02e798_68 : Norm := ⟨"监察机关", "加强对公职人员履行优化营商环境工作职责情况的监督，依法查处损害营商环境的职务违法、职务犯罪行为，定期通报典型案例", .require⟩
theorem cases_6933ba02e798_68 : Cases norm_6933ba02e798_68 .aligned .opposed := obligation _ _

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
-/
/- 原文节选　第九条　市自然资源和规划部门应当会同公安机关交通管理部门和城市管理部门，结合本市实际制定机动车和非机动车建设项目停车位配建标准，经本级人民政府批准后实施。 -/
def norm_03b784ddc9c4_9 : Norm := ⟨"市自然资源和规划部门", "会同公安机关交通管理部门和城市管理部门，结合本市实际制定机动车和非机动车建设项目停车位配建标准，经本级人民政府批准后实施", .require⟩
theorem cases_03b784ddc9c4_9 : Cases norm_03b784ddc9c4_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　自然资源和规划部门应当对停车场的规划设计方案进行审核并征求公安机关交通管理部门意见。 -/
def norm_03b784ddc9c4_18 : Norm := ⟨"自然资源和规划部门", "对停车场的规划设计方案进行审核并征求公安机关交通管理部门意见", .require⟩
theorem cases_03b784ddc9c4_18 : Cases norm_03b784ddc9c4_18 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　任何单位和个人不得将废弃的机动车停入公共停车设施以及其他公共场地。 -/
def norm_03b784ddc9c4_33 : Norm := ⟨"任何单位和个人", "将废弃的机动车停入公共停车设施以及其他公共场地", .forbid⟩
theorem cases_03b784ddc9c4_33 : Cases norm_03b784ddc9c4_33 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　城市管理部门应当加强互联网租赁非机动车、公共自行车的停车管理。 -/
def norm_03b784ddc9c4_36 : Norm := ⟨"城市管理部门", "加强互联网租赁非机动车、公共自行车的停车管理", .require⟩
theorem cases_03b784ddc9c4_36 : Cases norm_03b784ddc9c4_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市公安机关交通管理部门应当会同社会信用综合管理等部门加强停车领域信用管理，依法记录、归集、共享和公开公共信用信息，对信用主体实行分级分类监督管理，实施守信激励和失信惩戒。 -/
def norm_03b784ddc9c4_37 : Norm := ⟨"市公安机关交通管理部门", "会同社会信用综合管理等部门加强停车领域信用管理，依法记录、归集、共享和公开公共信用信息，对信用主体实行分级分类监督管理，实施守信激励和失信惩戒", .require⟩
theorem cases_03b784ddc9c4_37 : Cases norm_03b784ddc9c4_37 .aligned .opposed := obligation _ _

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
-/
/- 原文节选　第二十条　公安机关应当建立全市统一的养犬管理服务信息系统，为养犬人办理养犬登记和延续、变更、注销登记等提供便利。 -/
def norm_4fa7f10b09c5_20 : Norm := ⟨"公安机关", "建立全市统一的养犬管理服务信息系统，为养犬人办理养犬登记和延续、变更、注销登记等提供便利", .require⟩
theorem cases_4fa7f10b09c5_20 : Cases norm_4fa7f10b09c5_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　犬只留检机构应当建立犬只领养制度。 -/
def norm_4fa7f10b09c5_32 : Norm := ⟨"犬只留检机构", "建立犬只领养制度", .require⟩
theorem cases_4fa7f10b09c5_32 : Cases norm_4fa7f10b09c5_32 .aligned .opposed := obligation _ _

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
-/
/- 原文节选　第二十九条　养老机构应当建立入院评估制度，并参照国家统一的养老机构服务合同示范文本与收住老年人或者其监护人、代理人签订服务合同，明确各方的权利和义务。 -/
def norm_b2f8fe3a0bd9_29 : Norm := ⟨"养老机构", "建立入院评估制度，并参照国家统一的养老机构服务合同示范文本与收住老年人或者其监护人、代理人签订服务合同，明确各方的权利和义务", .require⟩
theorem cases_b2f8fe3a0bd9_29 : Cases norm_b2f8fe3a0bd9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　养老机构应当配备与运营规模相适应的管理人员和专业技术人员，按照照料护理等级配备相应的护理人员，并逐步提高护理型床位比例。 -/
def norm_b2f8fe3a0bd9_31 : Norm := ⟨"养老机构", "配备与运营规模相适应的管理人员和专业技术人员，按照照料护理等级配备相应的护理人员，并逐步提高护理型床位比例", .require⟩
theorem cases_b2f8fe3a0bd9_31 : Cases norm_b2f8fe3a0bd9_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　政府投资举办的养老机构应当公开床位资源信息，优先收住最低生活保障家庭、最低生活保障边缘家庭中的失能、高龄、独居、重度残疾老年人和计划生育特殊家庭、优抚对象、劳动模范等老年人。 -/
def norm_b2f8fe3a0bd9_32 : Norm := ⟨"政府投资举办的养老机构", "公开床位资源信息，优先收住最低生活保障家庭、最低生活保障边缘家庭中的失能、高龄、独居、重度残疾老年人和计划生育特殊家庭、优抚对象、劳动模范等老年人", .require⟩
theorem cases_b2f8fe3a0bd9_32 : Cases norm_b2f8fe3a0bd9_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　养老机构应当按照国家、省有关规定，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防控等安全管理制度，制定突发事件应急预案，定期开展安全检查和应急演练，及时消除安全隐患。 -/
def norm_b2f8fe3a0bd9_34 : Norm := ⟨"养老机构", "按照国家、省有关规定，建立健全消防、安全值守、设施设备、食品药品、卫生消毒、传染病防控等安全管理制度，制定突发事件应急预案，定期开展安全检查和应急演练，及时消除安全隐患", .require⟩
theorem cases_b2f8fe3a0bd9_34 : Cases norm_b2f8fe3a0bd9_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　医疗保障部门应当按照规定，将符合条件的医养结合机构纳入基本医疗保险结算范围。 -/
def norm_b2f8fe3a0bd9_46 : Norm := ⟨"医疗保障部门", "按照规定，将符合条件的医养结合机构纳入基本医疗保险结算范围", .require⟩
theorem cases_b2f8fe3a0bd9_46 : Cases norm_b2f8fe3a0bd9_46 .aligned .opposed := obligation _ _

/- 原文节选　第七十一条　民政部门应当会同相关行政主管部门建立联合执法机制。 -/
def norm_b2f8fe3a0bd9_71 : Norm := ⟨"民政部门", "会同相关行政主管部门建立联合执法机制", .require⟩
theorem cases_b2f8fe3a0bd9_71 : Cases norm_b2f8fe3a0bd9_71 .aligned .opposed := obligation _ _

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
-/
/- 原文节选　第六十六条　常务委员会应当健全公众意见采纳情况反馈机制，在地方性法规通过后，根据需要向有关方面或者向社会公开通报意见采纳情况。 -/
def norm_3cc0e546483a_66 : Norm := ⟨"常务委员会", "健全公众意见采纳情况反馈机制，在地方性法规通过后，根据需要向有关方面或者向社会公开通报意见采纳情况", .require⟩
theorem cases_3cc0e546483a_66 : Cases norm_3cc0e546483a_66 .aligned .opposed := obligation _ _

/- 《盐城市反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93d288da2ed4
-/
/- 原文节选　第六条　餐饮服务经营者应当严格执行法律、法规和强制标准，制定、实施防止食品浪费措施，提供规范性服务，防止食品浪费。 -/
def norm_fed31ad9f2e7_6 : Norm := ⟨"餐饮服务经营者", "严格执行法律、法规和强制标准，制定、实施防止食品浪费措施，提供规范性服务，防止食品浪费", .require⟩
theorem cases_fed31ad9f2e7_6 : Cases norm_fed31ad9f2e7_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　设有食堂的单位应当建立健全食堂用餐管理制度，加强精细化管理和反食品浪费宣传教育。 -/
def norm_fed31ad9f2e7_7 : Norm := ⟨"设有食堂的单位", "建立健全食堂用餐管理制度，加强精细化管理和反食品浪费宣传教育", .require⟩
theorem cases_fed31ad9f2e7_7 : Cases norm_fed31ad9f2e7_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　旅游经营者应当加强反食品浪费和文明用餐宣传。 -/
def norm_fed31ad9f2e7_9 : Norm := ⟨"旅游经营者", "加强反食品浪费和文明用餐宣传", .require⟩
theorem cases_fed31ad9f2e7_9 : Cases norm_fed31ad9f2e7_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　食品生产经营者应当加强食品生产质量管理，改进储存、运输、加工条件，提高食品加工利用率。 -/
def norm_fed31ad9f2e7_10 : Norm := ⟨"食品生产经营者", "加强食品生产质量管理，改进储存、运输、加工条件，提高食品加工利用率", .require⟩
theorem cases_fed31ad9f2e7_10 : Cases norm_fed31ad9f2e7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　教育部门应当指导、督促学校加强反食品浪费教育和管理。 -/
def norm_fed31ad9f2e7_13 : Norm := ⟨"教育部门", "指导、督促学校加强反食品浪费教育和管理", .require⟩
theorem cases_fed31ad9f2e7_13 : Cases norm_fed31ad9f2e7_13 .aligned .opposed := obligation _ _

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
-/
/- 原文节选　第十七条　生产经营单位应当按照规定对从业人员、被派遣劳动者、实习学生，以及离岗时间超过六个月重新上岗或者换岗的人员，从事采用新工艺、新技术、新材料或者使用新设备的人员进行安全生产教育和培训。 -/
def norm_0919c8706069_17 : Norm := ⟨"生产经营单位", "按照规定对从业人员、被派遣劳动者、实习学生，以及离岗时间超过六个月重新上岗或者换岗的人员，从事采用新工艺、新技术、新材料或者使用新设备的人员进行安全生产教育和培训", .require⟩
theorem cases_0919c8706069_17 : Cases norm_0919c8706069_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　生产经营单位应当针对本单位可能发生的生产安全事故的特点和危害，进行安全风险因素辨识和分级，按照重大风险、较大风险、一般风险和低风险四个等级绘制安全风险红、橙、黄、蓝分布图，建立安全风险责任清单和管控措施清单。 -/
def norm_0919c8706069_18 : Norm := ⟨"生产经营单位", "针对本单位可能发生的生产安全事故的特点和危害，进行安全风险因素辨识和分级，按照重大风险、较大风险、一般风险和低风险四个等级绘制安全风险红、橙、黄、蓝分布图，建立安全风险责任清单和管控措施清单", .require⟩
theorem cases_0919c8706069_18 : Cases norm_0919c8706069_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生产经营单位应当建立健全生产安全事故隐患排查治理制度，定期组织排查生产安全事故隐患，对排查出的事故隐患按照危险等级进行分类管理，制定事故隐患治理方案，并及时治理到位。 -/
def norm_0919c8706069_19 : Norm := ⟨"生产经营单位", "建立健全生产安全事故隐患排查治理制度，定期组织排查生产安全事故隐患，对排查出的事故隐患按照危险等级进行分类管理，制定事故隐患治理方案，并及时治理到位", .require⟩
theorem cases_0919c8706069_19 : Cases norm_0919c8706069_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　生产经营单位应当依法开展安全生产标准化建设。 -/
def norm_0919c8706069_21 : Norm := ⟨"生产经营单位", "依法开展安全生产标准化建设", .require⟩
theorem cases_0919c8706069_21 : Cases norm_0919c8706069_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　生产经营单位应当支持工会依法参与安全生产工作，维护从业人员安全生产权利。 -/
def norm_0919c8706069_24 : Norm := ⟨"生产经营单位", "支持工会依法参与安全生产工作，维护从业人员安全生产权利", .require⟩
theorem cases_0919c8706069_24 : Cases norm_0919c8706069_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　危险化学品生产经营单位应当在作业场所设置报警装置，建立报警联网系统，并保证运行正常。 -/
def norm_0919c8706069_26 : Norm := ⟨"危险化学品生产经营单位", "在作业场所设置报警装置，建立报警联网系统，并保证运行正常", .require⟩
theorem cases_0919c8706069_26 : Cases norm_0919c8706069_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　危险化学品生产经营单位应当根据危险化学品的特性，将化学性质不同、应急处置方式不同的物料隔开储存或者分离储存，并制定相应的应急处置方案，配备充足的应急救援物资和专用灭火器材。 -/
def norm_0919c8706069_27 : Norm := ⟨"危险化学品生产经营单位", "根据危险化学品的特性，将化学性质不同、应急处置方式不同的物料隔开储存或者分离储存，并制定相应的应急处置方案，配备充足的应急救援物资和专用灭火器材", .require⟩
theorem cases_0919c8706069_27 : Cases norm_0919c8706069_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　海上风电企业应当履行建设和运营海上风电的安全生产主体责任，建立健全安全生产规章制度，执行安全生产技术标准，落实安全生产保障措施。 -/
def norm_0919c8706069_35 : Norm := ⟨"海上风电企业", "履行建设和运营海上风电的安全生产主体责任，建立健全安全生产规章制度，执行安全生产技术标准，落实安全生产保障措施", .require⟩
theorem cases_0919c8706069_35 : Cases norm_0919c8706069_35 .aligned .opposed := obligation _ _

/- 原文节选　第五十七条　生产经营单位应当在发生生产安全事故后，立即启动生产安全事故应急救援预案。 -/
def norm_0919c8706069_57 : Norm := ⟨"生产经营单位", "在发生生产安全事故后，立即启动生产安全事故应急救援预案", .require⟩
theorem cases_0919c8706069_57 : Cases norm_0919c8706069_57 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　发生事故的单位和有关主管部门应当自接到事故调查报告及其批复的三个月内，将有关责任单位和人员处理情况、事故暴露问题整改情况书面报（抄）送组织事故调查的人民政府或者有关部门。 -/
def norm_0919c8706069_60 : Norm := ⟨"发生事故的单位和有关主管部门", "自接到事故调查报告及其批复的三个月内，将有关责任单位和人员处理情况、事故暴露问题整改情况书面报（抄）送组织事故调查的人民政府或者有关部门", .require⟩
theorem cases_0919c8706069_60 : Cases norm_0919c8706069_60 .aligned .opposed := obligation _ _

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
-/
/- 原文节选　第二十六条　负有扬尘污染防治监督管理职责的部门应当依法对扬尘污染防治工作进行现场检查。 -/
def norm_7cea6337b33b_26 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "依法对扬尘污染防治工作进行现场检查", .require⟩
theorem cases_7cea6337b33b_26 : Cases norm_7cea6337b33b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　负有扬尘污染防治监督管理职责的部门应当依法公开扬尘污染防治信息，完善公众参与程序，为公众参与和监督扬尘污染防治提供便利。 -/
def norm_7cea6337b33b_28 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "依法公开扬尘污染防治信息，完善公众参与程序，为公众参与和监督扬尘污染防治提供便利", .require⟩
theorem cases_7cea6337b33b_28 : Cases norm_7cea6337b33b_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　负有扬尘污染防治监督管理职责的部门应当建立扬尘污染以及监管工作举报制度，公布受理方式。 -/
def norm_7cea6337b33b_29 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立扬尘污染以及监管工作举报制度，公布受理方式", .require⟩
theorem cases_7cea6337b33b_29 : Cases norm_7cea6337b33b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　负有扬尘污染防治监督管理职责的部门应当按照国家和省有关规定，依法将产生扬尘污染的企业事业单位和其他生产经营者的相关违法情况纳入公共信用信息系统。 -/
def norm_7cea6337b33b_30 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "按照国家和省有关规定，依法将产生扬尘污染的企业事业单位和其他生产经营者的相关违法情况纳入公共信用信息系统", .require⟩
theorem cases_7cea6337b33b_30 : Cases norm_7cea6337b33b_30 .aligned .opposed := obligation _ _

/- 《盐城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
-/
/- 原文节选　第二十条　排水主管部门应当建立排水设施信息系统，健全排水设施信息动态更新机制，实现智慧管理。 -/
def norm_3f62efd9da1e_20 : Norm := ⟨"排水主管部门", "建立排水设施信息系统，健全排水设施信息动态更新机制，实现智慧管理", .require⟩
theorem cases_3f62efd9da1e_20 : Cases norm_3f62efd9da1e_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　排水主管等部门应当推动从事餐饮、洗浴、美容美发、汽车修理、洗车、建材冲洗、工程施工等经营活动的经营主体按照国家技术规范设置相应的隔油池、沉砂池、毛发收集池等污水预处理设施，并定期清疏，保证正常使用。 -/
def norm_3f62efd9da1e_22 : Norm := ⟨"排水主管等部门", "推动从事餐饮、洗浴、美容美发、汽车修理、洗车、建材冲洗、工程施工等经营活动的经营主体按照国家技术规范设置相应的隔油池、沉砂池、毛发收集池等污水预处理设施，并定期清疏，保证正常使用", .require⟩
theorem cases_3f62efd9da1e_22 : Cases norm_3f62efd9da1e_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　排水主管部门应当建立内涝风险评估制度和灾害后评估制度，在汛前对排水设施进行全面检查，治理易涝点，完善监测和预警设施，对发现的问题，责令有关单位限期处理。 -/
def norm_3f62efd9da1e_28 : Norm := ⟨"排水主管部门", "建立内涝风险评估制度和灾害后评估制度，在汛前对排水设施进行全面检查，治理易涝点，完善监测和预警设施，对发现的问题，责令有关单位限期处理", .require⟩
theorem cases_3f62efd9da1e_28 : Cases norm_3f62efd9da1e_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　发展改革部门应当会同排水主管部门加强统筹指导，推进污水处理绿色低碳标杆厂建设，宣传推广相关管理经验做法，推动污水处理行业绿色低碳水平持续提升。 -/
def norm_3f62efd9da1e_29 : Norm := ⟨"发展改革部门", "会同排水主管部门加强统筹指导，推进污水处理绿色低碳标杆厂建设，宣传推广相关管理经验做法，推动污水处理行业绿色低碳水平持续提升", .require⟩
theorem cases_3f62efd9da1e_29 : Cases norm_3f62efd9da1e_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　污水处理设施维护运营单位应当建立水质检测化验制度，按照有关规定检测化验水质，并向排水主管部门、生态环境部门及时准确报送污水处理水质和水量、主要污染物削减等信息。 -/
def norm_3f62efd9da1e_30 : Norm := ⟨"污水处理设施维护运营单位", "建立水质检测化验制度，按照有关规定检测化验水质，并向排水主管部门、生态环境部门及时准确报送污水处理水质和水量、主要污染物削减等信息", .require⟩
theorem cases_3f62efd9da1e_30 : Cases norm_3f62efd9da1e_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　排水主管部门应当会同有关部门，加强对公共排水设施运营维护和保护情况的日常监督检查，并将检查情况以及结果向社会公开。 -/
def norm_3f62efd9da1e_39 : Norm := ⟨"排水主管部门", "会同有关部门，加强对公共排水设施运营维护和保护情况的日常监督检查，并将检查情况以及结果向社会公开", .require⟩
theorem cases_3f62efd9da1e_39 : Cases norm_3f62efd9da1e_39 .aligned .opposed := obligation _ _

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
-/
/- 原文节选　第七条　单位和个人应当积极参与文明行为促进工作。 -/
def norm_cee220edd7db_7 : Norm := ⟨"单位和个人", "积极参与文明行为促进工作", .require⟩
theorem cases_cee220edd7db_7 : Cases norm_cee220edd7db_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各类学校应当落实立德树人根本任务，深化未成年人思想道德建设和大学生思想政治教育，加强青少年学生礼仪教育，培育社会主义核心价值观。 -/
def norm_cee220edd7db_8 : Norm := ⟨"各类学校", "落实立德树人根本任务，深化未成年人思想道德建设和大学生思想政治教育，加强青少年学生礼仪教育，培育社会主义核心价值观", .require⟩
theorem cases_cee220edd7db_8 : Cases norm_cee220edd7db_8 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市精神文明建设指导委员会应当建立文明行为评估体系和标准，积极培育和打造地方特色文明品牌。 -/
def norm_cee220edd7db_31 : Norm := ⟨"市精神文明建设指导委员会", "建立文明行为评估体系和标准，积极培育和打造地方特色文明品牌", .require⟩
theorem cases_cee220edd7db_31 : Cases norm_cee220edd7db_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　互联网信息管理部门应当完善网络信息管理和监督机制，引导文明上网，加强对网络不文明行为的监测。 -/
def norm_cee220edd7db_33 : Norm := ⟨"互联网信息管理部门", "完善网络信息管理和监督机制，引导文明上网，加强对网络不文明行为的监测", .require⟩
theorem cases_cee220edd7db_33 : Cases norm_cee220edd7db_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　卫生健康行政主管部门应当加强医务人员的医德医风建设，推进医疗行业提高服务质量，加强医患沟通，营造良好医疗环境。 -/
def norm_cee220edd7db_37 : Norm := ⟨"卫生健康行政主管部门", "加强医务人员的医德医风建设，推进医疗行业提高服务质量，加强医患沟通，营造良好医疗环境", .require⟩
theorem cases_cee220edd7db_37 : Cases norm_cee220edd7db_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　旅游行政主管部门应当加强宣传，倡导文明旅游。 -/
def norm_cee220edd7db_38 : Norm := ⟨"旅游行政主管部门", "加强宣传，倡导文明旅游", .require⟩
theorem cases_cee220edd7db_38 : Cases norm_cee220edd7db_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　市场监管行政主管部门应当会同有关部门推进市场主体信用体系建设，引导市场主体文明诚信经营，依法查处违法经营行为。 -/
def norm_cee220edd7db_40 : Norm := ⟨"市场监管行政主管部门", "会同有关部门推进市场主体信用体系建设，引导市场主体文明诚信经营，依法查处违法经营行为", .require⟩
theorem cases_cee220edd7db_40 : Cases norm_cee220edd7db_40 .aligned .opposed := obligation _ _

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
-/
/- 原文节选　第二十七条　教育部门应当完善重度听力、视力和肢体残疾等特殊考生的招生和考试办法，健全残疾学生升学机制。 -/
def norm_2b8fd40a3316_27 : Norm := ⟨"教育部门", "完善重度听力、视力和肢体残疾等特殊考生的招生和考试办法，健全残疾学生升学机制", .require⟩
theorem cases_2b8fd40a3316_27 : Cases norm_2b8fd40a3316_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　人力资源和社会保障部门应当会同残疾人联合会加强残疾人就业创业公共服务信息化和数字化建设，完善智慧助残服务体系，共享就业创业公共信息资源。 -/
def norm_2b8fd40a3316_34 : Norm := ⟨"人力资源和社会保障部门", "会同残疾人联合会加强残疾人就业创业公共服务信息化和数字化建设，完善智慧助残服务体系，共享就业创业公共信息资源", .require⟩
theorem cases_2b8fd40a3316_34 : Cases norm_2b8fd40a3316_34 .aligned .opposed := obligation _ _

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
-/
/- 原文节选　第十条　市人民政府应当统筹沿海、近海、远海、深海各类产业发展，优化产业链分工，推进跨区域协作，培育新产业、新业态、新模式，促进一二三产业融合发展，构建陆海资源统筹开发、产业协同发展的海洋经济总体布局。 -/
def norm_a50627bafb6b_10 : Norm := ⟨"市人民政府", "统筹沿海、近海、远海、深海各类产业发展，优化产业链分工，推进跨区域协作，培育新产业、新业态、新模式，促进一二三产业融合发展，构建陆海资源统筹开发、产业协同发展的海洋经济总体布局", .require⟩
theorem cases_a50627bafb6b_10 : Cases norm_a50627bafb6b_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当建立海洋生态产品价值实现机制，编制海洋生态产品目录清单，完善海洋生态产品交易规则，探索海洋碳汇交易实现路径，推进蓝色碳汇生态功能区建设。 -/
def norm_a50627bafb6b_29 : Norm := ⟨"市人民政府", "建立海洋生态产品价值实现机制，编制海洋生态产品目录清单，完善海洋生态产品交易规则，探索海洋碳汇交易实现路径，推进蓝色碳汇生态功能区建设", .require⟩
theorem cases_a50627bafb6b_29 : Cases norm_a50627bafb6b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当加强国土空间用途管制，严格执行生态保护红线制度，依法规范海域、滩涂、湿地等自然资源的开发时序和强度，推动海洋资源节约集约利用。 -/
def norm_a50627bafb6b_30 : Norm := ⟨"市人民政府", "加强国土空间用途管制，严格执行生态保护红线制度，依法规范海域、滩涂、湿地等自然资源的开发时序和强度，推动海洋资源节约集约利用", .require⟩
theorem cases_a50627bafb6b_30 : Cases norm_a50627bafb6b_30 .aligned .opposed := obligation _ _

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
-/
/- 原文节选　第八条　居（村）民委员会应当对设立业主大会和选举业主委员会给予指导和协助，协助和配合街道办事处（镇人民政府）开展物业管理工作，协调、处理本辖区内的物业纠纷。 -/
def norm_f185a5f37f86_8 : Norm := ⟨"居（村）民委员会", "对设立业主大会和选举业主委员会给予指导和协助，协助和配合街道办事处（镇人民政府）开展物业管理工作，协调、处理本辖区内的物业纠纷", .require⟩
theorem cases_f185a5f37f86_8 : Cases norm_f185a5f37f86_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　物业服务行业协会应当加强行业自律管理，规范从业行为，促进诚信经营，加强物业服务从业人员培训，提高物业服务水平，维护业主和物业服务人的合法权益。 -/
def norm_f185a5f37f86_9 : Norm := ⟨"物业服务行业协会", "加强行业自律管理，规范从业行为，促进诚信经营，加强物业服务从业人员培训，提高物业服务水平，维护业主和物业服务人的合法权益", .require⟩
theorem cases_f185a5f37f86_9 : Cases norm_f185a5f37f86_9 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　业主应当按照物业服务合同的约定支付物业费。 -/
def norm_f185a5f37f86_40 : Norm := ⟨"业主", "按照物业服务合同的约定支付物业费", .require⟩
theorem cases_f185a5f37f86_40 : Cases norm_f185a5f37f86_40 .aligned .opposed := obligation _ _

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
-/
/- 原文节选　第六条　特种设备安全监督管理部门应当加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的安全意识和自我保护能力。 -/
def norm_47ce0af61449_6 : Norm := ⟨"特种设备安全监督管理部门", "加强电梯安全宣传教育，普及电梯安全知识，增强社会公众的安全意识和自我保护能力", .require⟩
theorem cases_47ce0af61449_6 : Cases norm_47ce0af61449_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　电梯行业协会应当建立行业自律机制，推进行业诚信经营，维护公平竞争，提高行业服务水平。 -/
def norm_47ce0af61449_7 : Norm := ⟨"电梯行业协会", "建立行业自律机制，推进行业诚信经营，维护公平竞争，提高行业服务水平", .require⟩
theorem cases_47ce0af61449_7 : Cases norm_47ce0af61449_7 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市特种设备安全监督管理部门应当制定电梯救援应急预案，保持专用应急救助电话号码96333二十四小时畅通，建立全市统一的电梯安全应急处置服务平台，组织、指挥、协调本市电梯应急救援工作。 -/
def norm_47ce0af61449_41 : Norm := ⟨"市特种设备安全监督管理部门", "制定电梯救援应急预案，保持专用应急救助电话号码96333二十四小时畅通，建立全市统一的电梯安全应急处置服务平台，组织、指挥、协调本市电梯应急救援工作", .require⟩
theorem cases_47ce0af61449_41 : Cases norm_47ce0af61449_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　电梯维护保养单位应当制定应急措施和救援预案，设立二十四小时值班电话。 -/
def norm_47ce0af61449_43 : Norm := ⟨"电梯维护保养单位", "制定应急措施和救援预案，设立二十四小时值班电话", .require⟩
theorem cases_47ce0af61449_43 : Cases norm_47ce0af61449_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　特种设备安全监督管理部门应当每年制定安全监督检查计划，按照有关规定对电梯生产、使用、维护保养单位和检验、检测机构实施监督检查。 -/
def norm_47ce0af61449_44 : Norm := ⟨"特种设备安全监督管理部门", "每年制定安全监督检查计划，按照有关规定对电梯生产、使用、维护保养单位和检验、检测机构实施监督检查", .require⟩
theorem cases_47ce0af61449_44 : Cases norm_47ce0af61449_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　住房和城乡建设部门应当负责电梯的选型配置、土建以及防水、供配电、噪声防治等配套设施的设计审查，做好电梯井道、底坑、机房等电梯土建工程建筑质量的监督工作，督促建设单位在电梯移交前履行使用单位管理职责，监督物业服务企业依法履行电梯安全管理义务，监督、指导依法使用住宅专项维修资金。 -/
def norm_47ce0af61449_48 : Norm := ⟨"住房和城乡建设部门", "负责电梯的选型配置、土建以及防水、供配电、噪声防治等配套设施的设计审查，做好电梯井道、底坑、机房等电梯土建工程建筑质量的监督工作，督促建设单位在电梯移交前履行使用单位管理职责，监督物业服务企业依法履行电梯安全管理义务，监督、指导依法使用住宅专项维修资金", .require⟩
theorem cases_47ce0af61449_48 : Cases norm_47ce0af61449_48 .aligned .opposed := obligation _ _

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
-/
/- 原文节选　第二十五条　生态环境部门应当依据职责对畜禽养殖污染防治情况进行监督检查，并加强对畜禽养殖污染的监测。 -/
def norm_7429da386683_25 : Norm := ⟨"生态环境部门", "依据职责对畜禽养殖污染防治情况进行监督检查，并加强对畜禽养殖污染的监测", .require⟩
theorem cases_7429da386683_25 : Cases norm_7429da386683_25 .aligned .opposed := obligation _ _

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
-/
/- 原文节选　第八条　市人民政府应当设立革命遗址和纪念设施保护专家委员会。 -/
def norm_5af94f86c7f5_8 : Norm := ⟨"市人民政府", "设立革命遗址和纪念设施保护专家委员会", .require⟩
theorem cases_5af94f86c7f5_8 : Cases norm_5af94f86c7f5_8 .aligned .opposed := obligation _ _

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
-/
/- 原文节选　第十五条　供水主管部门和供水单位应当建立和完善供水管网信息系统。 -/
def norm_10e8fa9cbdc0_15 : Norm := ⟨"供水主管部门和供水单位", "建立和完善供水管网信息系统", .require⟩
theorem cases_10e8fa9cbdc0_15 : Cases norm_10e8fa9cbdc0_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　供水单位应当加强饮用水水质管理，保证饮用水水质符合国家生活饮用水卫生标准。 -/
def norm_10e8fa9cbdc0_21 : Norm := ⟨"供水单位", "加强饮用水水质管理，保证饮用水水质符合国家生活饮用水卫生标准", .require⟩
theorem cases_10e8fa9cbdc0_21 : Cases norm_10e8fa9cbdc0_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　供水单位应当按照规定的供水水压标准向用户不间断供水。 -/
def norm_10e8fa9cbdc0_26 : Norm := ⟨"供水单位", "按照规定的供水水压标准向用户不间断供水", .require⟩
theorem cases_10e8fa9cbdc0_26 : Cases norm_10e8fa9cbdc0_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　任何单位和个人不得擅自改装、迁移、拆除公共饮用水供水设施。 -/
def norm_10e8fa9cbdc0_34 : Norm := ⟨"任何单位和个人", "擅自改装、迁移、拆除公共饮用水供水设施", .forbid⟩
theorem cases_10e8fa9cbdc0_34 : Cases norm_10e8fa9cbdc0_34 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　供水单位应当建立供水信息查询系统和供水问题投诉处理机制，及时答复、处理用户提出的问题。 -/
def norm_10e8fa9cbdc0_38 : Norm := ⟨"供水单位", "建立供水信息查询系统和供水问题投诉处理机制，及时答复、处理用户提出的问题", .require⟩
theorem cases_10e8fa9cbdc0_38 : Cases norm_10e8fa9cbdc0_38 .aligned .opposed := obligation _ _

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
-/
/- 原文节选　第十一条　市人民政府林业主管部门应当会同有关部门和县（市、区）人民政府，组织编制黄海湿地保护规划，保护规划报市人民政府批准后公布、实施。 -/
def norm_621d53efe274_11 : Norm := ⟨"市人民政府林业主管部门", "会同有关部门和县（市、区）人民政府，组织编制黄海湿地保护规划，保护规划报市人民政府批准后公布、实施", .require⟩
theorem cases_621d53efe274_11 : Cases norm_621d53efe274_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府林业主管部门应当成立黄海湿地保护专家委员会。 -/
def norm_621d53efe274_28 : Norm := ⟨"市人民政府林业主管部门", "成立黄海湿地保护专家委员会", .require⟩
theorem cases_621d53efe274_28 : Cases norm_621d53efe274_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府应当建立黄海湿地建设项目准入制度，严格控制黄海湿地新增建设项目。 -/
def norm_621d53efe274_29 : Norm := ⟨"市人民政府", "建立黄海湿地建设项目准入制度，严格控制黄海湿地新增建设项目", .require⟩
theorem cases_621d53efe274_29 : Cases norm_621d53efe274_29 .aligned .opposed := obligation _ _

end LocalLaw.Duty
