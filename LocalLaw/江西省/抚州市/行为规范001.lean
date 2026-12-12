import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
-/
/- 原文节选　第九条　物业服务行业协会应当加强行业建设，依法制定和组织实施自律性规范，组织业务培训，宣传物业管理法律法规，协助调解处理物业管理纠纷。 -/
def norm_2b54dc849111_9 : Norm := ⟨"物业服务行业协会", "加强行业建设，依法制定和组织实施自律性规范，组织业务培训，宣传物业管理法律法规，协助调解处理物业管理纠纷", .require⟩
theorem cases_2b54dc849111_9 : Cases norm_2b54dc849111_9 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　住宅区的建设单位应当按照规定配建停放汽车的车位、车库，集中停放摩托车、自行车、电动自行车的停车场，以及电动自行车充电场所。 -/
def norm_2b54dc849111_11 : Norm := ⟨"住宅区的建设单位", "按照规定配建停放汽车的车位、车库，集中停放摩托车、自行车、电动自行车的停车场，以及电动自行车充电场所", .require⟩
theorem cases_2b54dc849111_11 : Cases norm_2b54dc849111_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建设单位应当将住宅区内验收合格的供水、供电、供气、有线电视等公用事业经营设施设备及其施工图纸，移交给相关经营单位维护管理。 -/
def norm_2b54dc849111_13 : Norm := ⟨"建设单位", "将住宅区内验收合格的供水、供电、供气、有线电视等公用事业经营设施设备及其施工图纸，移交给相关经营单位维护管理", .require⟩
theorem cases_2b54dc849111_13 : Cases norm_2b54dc849111_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当在申请不动产权属首次登记前，筹集首次业主大会会议的筹备经费，并存入县（区）物业管理主管部门设立的专门账户。 -/
def norm_2b54dc849111_16 : Norm := ⟨"建设单位", "在申请不动产权属首次登记前，筹集首次业主大会会议的筹备经费，并存入县（区）物业管理主管部门设立的专门账户", .require⟩
theorem cases_2b54dc849111_16 : Cases norm_2b54dc849111_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　建设单位应当在商品房买卖合同中，明示其所交付物业的共用部位场所、共用设施设备的配置和建设标准。 -/
def norm_2b54dc849111_23 : Norm := ⟨"建设单位", "在商品房买卖合同中，明示其所交付物业的共用部位场所、共用设施设备的配置和建设标准", .require⟩
theorem cases_2b54dc849111_23 : Cases norm_2b54dc849111_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　物业服务企业应当履行物业管理区域的消防安全责任，提供消防安全防范服务，配备消防安全管理人员，开展消防安全宣传教育，开展消防安全巡查，消除火灾隐患，负责共用消防设施的日常维护保养，保障疏散通道、安全出口、消防车通道和消防登高场地畅通。 -/
def norm_2b54dc849111_39 : Norm := ⟨"物业服务企业", "履行物业管理区域的消防安全责任，提供消防安全防范服务，配备消防安全管理人员，开展消防安全宣传教育，开展消防安全巡查，消除火灾隐患，负责共用消防设施的日常维护保养，保障疏散通道、安全出口、消防车通道和消防登高场地畅通", .require⟩
theorem cases_2b54dc849111_39 : Cases norm_2b54dc849111_39 .aligned .opposed := obligation _ _

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
-/
/- 原文节选　第八条　建设单位应当按照法律、法规、国家安全技术规范要求组织开展电梯机房、井道、底坑等土建工程施工，保证施工质量。 -/
def norm_7de882cb0b8e_8 : Norm := ⟨"建设单位", "按照法律、法规、国家安全技术规范要求组织开展电梯机房、井道、底坑等土建工程施工，保证施工质量", .require⟩
theorem cases_7de882cb0b8e_8 : Cases norm_7de882cb0b8e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　电梯制造单位不得采用任何技术手段，限制电梯正常的维护保养，影响电梯正常使用。 -/
def norm_7de882cb0b8e_10 : Norm := ⟨"电梯制造单位", "采用任何技术手段，限制电梯正常的维护保养，影响电梯正常使用", .forbid⟩
theorem cases_7de882cb0b8e_10 : Cases norm_7de882cb0b8e_10 .opposed .aligned := prohibition _ _

/- 原文节选　第十六条　电梯使用管理人应当落实电梯维护保养、检验、检测、安全评估等日常运行维护费用。 -/
def norm_7de882cb0b8e_16 : Norm := ⟨"电梯使用管理人", "落实电梯维护保养、检验、检测、安全评估等日常运行维护费用", .require⟩
theorem cases_7de882cb0b8e_16 : Cases norm_7de882cb0b8e_16 .aligned .opposed := obligation _ _

/- 《抚州市促进科技创新若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207519c720cc
-/
/- 原文节选　第十三条　市人民政府管理专利工作的部门应当加强开放许可专利指导服务，鼓励辖区内专利权人开放许可其专利，对辖区内专利权人依法声明的开放许可专利提供信息查询等服务，并指导辖区内单位和个人实施开放许可专利。 -/
def norm_7ff552eea3f1_13 : Norm := ⟨"市人民政府管理专利工作的部门", "加强开放许可专利指导服务，鼓励辖区内专利权人开放许可其专利，对辖区内专利权人依法声明的开放许可专利提供信息查询等服务，并指导辖区内单位和个人实施开放许可专利", .require⟩
theorem cases_7ff552eea3f1_13 : Cases norm_7ff552eea3f1_13 .aligned .opposed := obligation _ _

/- 《抚州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653ecc0654ede
-/
/- 原文节选　第五条　市人民政府公安机关应当建立全市统一的养犬管理服务信息系统，为公众提供养犬信息服务。 -/
def norm_ed088fda0b03_5 : Norm := ⟨"市人民政府公安机关", "建立全市统一的养犬管理服务信息系统，为公众提供养犬信息服务", .require⟩
theorem cases_ed088fda0b03_5 : Cases norm_ed088fda0b03_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　村（居）民委员会应当依法调解养犬纠纷，引导、监督养犬人依法养犬、文明养犬。 -/
def norm_ed088fda0b03_6 : Norm := ⟨"村（居）民委员会", "依法调解养犬纠纷，引导、监督养犬人依法养犬、文明养犬", .require⟩
theorem cases_ed088fda0b03_6 : Cases norm_ed088fda0b03_6 .aligned .opposed := obligation _ _

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
-/
/- 原文节选　第六条　城市管理部门应当根据国土空间规划，会同相关行业主管部门组织编制地下管线综合规划，书面征求同级自然资源主管部门和有关军事机关意见，报本级人民政府批准后公布实施。 -/
def norm_d8dcdb765c55_6 : Norm := ⟨"城市管理部门", "根据国土空间规划，会同相关行业主管部门组织编制地下管线综合规划，书面征求同级自然资源主管部门和有关军事机关意见，报本级人民政府批准后公布实施", .require⟩
theorem cases_d8dcdb765c55_6 : Cases norm_d8dcdb765c55_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　地下管线建设单位应当委托具备相应资质的测绘单位，在地下管线工程覆土前进行竣工测量，形成竣工测量数据文件和地下管线工程测量图等测量资料。 -/
def norm_d8dcdb765c55_20 : Norm := ⟨"地下管线建设单位", "委托具备相应资质的测绘单位，在地下管线工程覆土前进行竣工测量，形成竣工测量数据文件和地下管线工程测量图等测量资料", .require⟩
theorem cases_d8dcdb765c55_20 : Cases norm_d8dcdb765c55_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　城市管理部门应当会同住房和城乡建设、自然资源、国防动员以及相关行业主管部门组织编制地下管线综合管廊专项规划，报本级人民政府批准后公布实施。 -/
def norm_d8dcdb765c55_27 : Norm := ⟨"城市管理部门", "会同住房和城乡建设、自然资源、国防动员以及相关行业主管部门组织编制地下管线综合管廊专项规划，报本级人民政府批准后公布实施", .require⟩
theorem cases_d8dcdb765c55_27 : Cases norm_d8dcdb765c55_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　住房和城乡建设主管部门应当建立地下管线综合档案信息系统并更新维护，接收、整理地下管线普查、竣工验收、补测补绘、迁移废弃等档案信息资料并及时录入信息系统。 -/
def norm_d8dcdb765c55_33 : Norm := ⟨"住房和城乡建设主管部门", "建立地下管线综合档案信息系统并更新维护，接收、整理地下管线普查、竣工验收、补测补绘、迁移废弃等档案信息资料并及时录入信息系统", .require⟩
theorem cases_d8dcdb765c55_33 : Cases norm_d8dcdb765c55_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　地下管线建设单位应当在地下管线工程竣工验收后三个月内，向住房和城乡建设主管部门移交地下管线工程档案，并向城市管理部门报送相关档案信息资料。 -/
def norm_d8dcdb765c55_34 : Norm := ⟨"地下管线建设单位", "在地下管线工程竣工验收后三个月内，向住房和城乡建设主管部门移交地下管线工程档案，并向城市管理部门报送相关档案信息资料", .require⟩
theorem cases_d8dcdb765c55_34 : Cases norm_d8dcdb765c55_34 .aligned .opposed := obligation _ _

/- 《抚州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630baa5c4e2970
-/
/- 原文节选　第六条　单位和个人应当参与文明行为促进活动。 -/
def norm_fa826f46ec5b_6 : Norm := ⟨"单位和个人", "参与文明行为促进活动", .require⟩
theorem cases_fa826f46ec5b_6 : Cases norm_fa826f46ec5b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公民应当遵纪守法，明礼诚信，自觉遵守市民公约、公序良俗等文明行为规范。 -/
def norm_fa826f46ec5b_7 : Norm := ⟨"公民", "遵纪守法，明礼诚信，自觉遵守市民公约、公序良俗等文明行为规范", .require⟩
theorem cases_fa826f46ec5b_7 : Cases norm_fa826f46ec5b_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　教育机构应当推进文明校园建设，健全校园文明行为规范，加强师德师风建设，开展文明行为教育，培养师生文明习惯。 -/
def norm_fa826f46ec5b_21 : Norm := ⟨"教育机构", "推进文明校园建设，健全校园文明行为规范，加强师德师风建设，开展文明行为教育，培养师生文明习惯", .require⟩
theorem cases_fa826f46ec5b_21 : Cases norm_fa826f46ec5b_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　医疗机构应当加强医务人员职业道德教育，优化医疗服务流程，改善医疗服务质量，加强医患沟通，维护公平和谐就医环境。 -/
def norm_fa826f46ec5b_22 : Norm := ⟨"医疗机构", "加强医务人员职业道德教育，优化医疗服务流程，改善医疗服务质量，加强医患沟通，维护公平和谐就医环境", .require⟩
theorem cases_fa826f46ec5b_22 : Cases norm_fa826f46ec5b_22 .aligned .opposed := obligation _ _

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当健全立法工作沟通协调、立法计划督促落实、人大代表和社会公众参与立法等工作机制，加强对立法工作的组织协调和统筹安排，发挥在立法工作中的主导作用。 -/
def norm_69034bfeb53f_4 : Norm := ⟨"市人民代表大会及其常务委员会", "健全立法工作沟通协调、立法计划督促落实、人大代表和社会公众参与立法等工作机制，加强对立法工作的组织协调和统筹安排，发挥在立法工作中的主导作用", .require⟩
theorem cases_69034bfeb53f_4 : Cases norm_69034bfeb53f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　市人民代表大会常务委员会法制工作机构应当定期将已公布施行的本市法规汇编成册。 -/
def norm_69034bfeb53f_60 : Norm := ⟨"市人民代表大会常务委员会法制工作机构", "定期将已公布施行的本市法规汇编成册", .require⟩
theorem cases_69034bfeb53f_60 : Cases norm_69034bfeb53f_60 .aligned .opposed := obligation _ _

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
-/
/- 原文节选　第七条　各级人民政府应当加强门前三包宣传教育工作，通过报刊、广播、电视、网络等公共媒体宣传报道门前三包，播放和刊登门前三包公益广告，增强公众参与维护市容秩序、环境卫生和绿化的意识。 -/
def norm_8a5e562fd23f_7 : Norm := ⟨"各级人民政府", "加强门前三包宣传教育工作，通过报刊、广播、电视、网络等公共媒体宣传报道门前三包，播放和刊登门前三包公益广告，增强公众参与维护市容秩序、环境卫生和绿化的意识", .require⟩
theorem cases_8a5e562fd23f_7 : Cases norm_8a5e562fd23f_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得损害门前三包责任区内的市容秩序、环境卫生和绿化。 -/
def norm_8a5e562fd23f_14 : Norm := ⟨"任何单位和个人", "损害门前三包责任区内的市容秩序、环境卫生和绿化", .forbid⟩
theorem cases_8a5e562fd23f_14 : Cases norm_8a5e562fd23f_14 .opposed .aligned := prohibition _ _

end LocalLaw.Duty
