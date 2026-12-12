import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
-/
/- 原文节选　第十八条　公安机关交通管理部门应当按照有关规定，指导本辖区行政村交通安全劝导站、交通安全劝导员开展农村交通管理工作。 -/
def norm_909a72c6ec99_18 : Norm := ⟨"公安机关交通管理部门", "按照有关规定，指导本辖区行政村交通安全劝导站、交通安全劝导员开展农村交通管理工作", .require⟩
theorem cases_909a72c6ec99_18 : Cases norm_909a72c6ec99_18 .aligned .opposed := obligation _ _

/- 《白城市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a8145511b78
-/
/- 原文节选　第五条　市人民政府应当加强对农贸市场建设和管理的组织领导，促进农贸市场高质量发展。 -/
def norm_52ca4ea54e95_5 : Norm := ⟨"市人民政府", "加强对农贸市场建设和管理的组织领导，促进农贸市场高质量发展", .require⟩
theorem cases_52ca4ea54e95_5 : Cases norm_52ca4ea54e95_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　农贸市场相关监督管理部门应当建立常态化监督管理机制，开展联合检查，受理举报投诉，加强信息共享，会商研判处置。 -/
def norm_52ca4ea54e95_7 : Norm := ⟨"农贸市场相关监督管理部门", "建立常态化监督管理机制，开展联合检查，受理举报投诉，加强信息共享，会商研判处置", .require⟩
theorem cases_52ca4ea54e95_7 : Cases norm_52ca4ea54e95_7 .aligned .opposed := obligation _ _

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
-/
/- 原文节选　第五条　商务部门应当加强对餐饮行业的管理，在餐饮业推广普及相关国家标准、行业标准、地方标准及服务规范、反餐饮浪费制度规范。 -/
def norm_771c1fab33d0_5 : Norm := ⟨"商务部门", "加强对餐饮行业的管理，在餐饮业推广普及相关国家标准、行业标准、地方标准及服务规范、反餐饮浪费制度规范", .require⟩
theorem cases_771c1fab33d0_5 : Cases norm_771c1fab33d0_5 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　设有食堂的单位应当建立健全食堂用餐管理制度，制定、实施防止餐饮浪费措施，加强精细化管理和反餐饮浪费宣传教育，对餐饮浪费行为进行监督检查并及时纠正。 -/
def norm_771c1fab33d0_12 : Norm := ⟨"设有食堂的单位", "建立健全食堂用餐管理制度，制定、实施防止餐饮浪费措施，加强精细化管理和反餐饮浪费宣传教育，对餐饮浪费行为进行监督检查并及时纠正", .require⟩
theorem cases_771c1fab33d0_12 : Cases norm_771c1fab33d0_12 .aligned .opposed := obligation _ _

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
-/
/- 原文节选　第二十二条　市人民政府应当设立犬只收容留检场所。 -/
def norm_811d9e33df94_22 : Norm := ⟨"市人民政府", "设立犬只收容留检场所", .require⟩
theorem cases_811d9e33df94_22 : Cases norm_811d9e33df94_22 .aligned .opposed := obligation _ _

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
-/
/- 原文节选　第五条　市人民政府应当加强对城址保护工作的领导，协调解决规划编制、土地征收征用、移民搬迁以及其他与城址保护相关的重大问题。 -/
def norm_ad708deb756c_5 : Norm := ⟨"市人民政府", "加强对城址保护工作的领导，协调解决规划编制、土地征收征用、移民搬迁以及其他与城址保护相关的重大问题", .require⟩
theorem cases_ad708deb756c_5 : Cases norm_ad708deb756c_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　区人民政府文物主管部门应当设置城址保护机构或者配备专职人员，负责城址的日常保护工作。 -/
def norm_ad708deb756c_7 : Norm := ⟨"区人民政府文物主管部门", "设置城址保护机构或者配备专职人员，负责城址的日常保护工作", .require⟩
theorem cases_ad708deb756c_7 : Cases norm_ad708deb756c_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得损毁或者擅自移动城址的标志说明和界桩以及其他保护设施。 -/
def norm_ad708deb756c_14 : Norm := ⟨"任何单位和个人", "损毁或者擅自移动城址的标志说明和界桩以及其他保护设施", .forbid⟩
theorem cases_ad708deb756c_14 : Cases norm_ad708deb756c_14 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　区人民政府应当依托古城遗址资源，建立辽、金历史文化教育基地，促进辽、金历史文化的保护和传承。 -/
def norm_ad708deb756c_23 : Norm := ⟨"区人民政府", "依托古城遗址资源，建立辽、金历史文化教育基地，促进辽、金历史文化的保护和传承", .require⟩
theorem cases_ad708deb756c_23 : Cases norm_ad708deb756c_23 .aligned .opposed := obligation _ _

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
-/
/- 原文节选　第五条　市人民政府应当加强对城市公园管理工作的领导，理顺城市公园管理事权，建立统筹协调、考核评价、经费保障、责任追究等机制。 -/
def norm_44e3bef40776_5 : Norm := ⟨"市人民政府", "加强对城市公园管理工作的领导，理顺城市公园管理事权，建立统筹协调、考核评价、经费保障、责任追究等机制", .require⟩
theorem cases_44e3bef40776_5 : Cases norm_44e3bef40776_5 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　城市公园管理单位应当按照相关技术标准要求，加强对园林植物的养护和管理，提升精细化养护水平，维护园林植物生长良好、公园绿地设施完好。 -/
def norm_44e3bef40776_18 : Norm := ⟨"城市公园管理单位", "按照相关技术标准要求，加强对园林植物的养护和管理，提升精细化养护水平，维护园林植物生长良好、公园绿地设施完好", .require⟩
theorem cases_44e3bef40776_18 : Cases norm_44e3bef40776_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市公园管理单位应当加强公园设施的维护和管理，保持其安全、完好、整洁，色彩、外形与园容相协调。 -/
def norm_44e3bef40776_19 : Norm := ⟨"城市公园管理单位", "加强公园设施的维护和管理，保持其安全、完好、整洁，色彩、外形与园容相协调", .require⟩
theorem cases_44e3bef40776_19 : Cases norm_44e3bef40776_19 .aligned .opposed := obligation _ _

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
-/
/- 原文节选　第九条　市人民政府应当加强对辖区内城市管理工作的领导，理顺城市管理事权，建立统筹协调、考核评价、经费保障、责任追究等机制。 -/
def norm_3bc1c66bd82d_9 : Norm := ⟨"市人民政府", "加强对辖区内城市管理工作的领导，理顺城市管理事权，建立统筹协调、考核评价、经费保障、责任追究等机制", .require⟩
theorem cases_3bc1c66bd82d_9 : Cases norm_3bc1c66bd82d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当建设综合性城市管理数据库，将市政设施、交通秩序、市容环境、地下管网、应急处置等城市管理服务事项纳入综合管理业务平台，实现公共数据资源互联互通，依法开放共享。 -/
def norm_3bc1c66bd82d_24 : Norm := ⟨"市人民政府", "建设综合性城市管理数据库，将市政设施、交通秩序、市容环境、地下管网、应急处置等城市管理服务事项纳入综合管理业务平台，实现公共数据资源互联互通，依法开放共享", .require⟩
theorem cases_3bc1c66bd82d_24 : Cases norm_3bc1c66bd82d_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　城市管理委员会应当组织城市管理有关部门建立健全信息共享机制,互相通报行政许可、行政处罚等有关行政管理信息。 -/
def norm_3bc1c66bd82d_26 : Norm := ⟨"城市管理委员会", "组织城市管理有关部门建立健全信息共享机制,互相通报行政许可、行政处罚等有关行政管理信息", .require⟩
theorem cases_3bc1c66bd82d_26 : Cases norm_3bc1c66bd82d_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理有关执法部门应当建立投诉举报制度，向社会公布投诉举报的电话、信箱或电子邮箱。 -/
def norm_3bc1c66bd82d_30 : Norm := ⟨"城市管理有关执法部门", "建立投诉举报制度，向社会公布投诉举报的电话、信箱或电子邮箱", .require⟩
theorem cases_3bc1c66bd82d_30 : Cases norm_3bc1c66bd82d_30 .aligned .opposed := obligation _ _

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
-/
/- 原文节选　第十八条　城市绿化行政主管部门应当对绿地、树木的管护给予技术指导。 -/
def norm_4759872cec30_18 : Norm := ⟨"城市绿化行政主管部门", "对绿地、树木的管护给予技术指导", .require⟩
theorem cases_4759872cec30_18 : Cases norm_4759872cec30_18 .aligned .opposed := obligation _ _

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
-/
/- 原文节选　第八条　大安市人民政府应当对在旅游区保护和管理工作中做出突出贡献的单位和个人按照国家和省有关规定给予表彰和奖励。 -/
def norm_84e558ed9ea2_8 : Norm := ⟨"大安市人民政府", "对在旅游区保护和管理工作中做出突出贡献的单位和个人按照国家和省有关规定给予表彰和奖励", .require⟩
theorem cases_84e558ed9ea2_8 : Cases norm_84e558ed9ea2_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　旅游区管理机构应当依法建立健全旅游区资源保护的各项管理制度，对旅游区的文化历史、资源状况、基础设施、接待游览等情况进行调查统计，形成完整的档案资料，并妥善保管。 -/
def norm_84e558ed9ea2_12 : Norm := ⟨"旅游区管理机构", "依法建立健全旅游区资源保护的各项管理制度，对旅游区的文化历史、资源状况、基础设施、接待游览等情况进行调查统计，形成完整的档案资料，并妥善保管", .require⟩
theorem cases_84e558ed9ea2_12 : Cases norm_84e558ed9ea2_12 .aligned .opposed := obligation _ _

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
-/
/- 原文节选　第十条　民政部门应当会同自然资源等部门，根据国土空间总体规划、老年人口分布和养老服务需求等情况，编制养老服务设施专项规划，经本级人民政府批准后组织实施。 -/
def norm_9cdedb8abc3d_10 : Norm := ⟨"民政部门", "会同自然资源等部门，根据国土空间总体规划、老年人口分布和养老服务需求等情况，编制养老服务设施专项规划，经本级人民政府批准后组织实施", .require⟩
theorem cases_9cdedb8abc3d_10 : Cases norm_9cdedb8abc3d_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　居家养老服务机构应当按照居家养老服务相关规范开展活动，并在机构场地显著位置公示服务项目的收费标准、投诉举报电话等信息，接受监督。 -/
def norm_9cdedb8abc3d_29 : Norm := ⟨"居家养老服务机构", "按照居家养老服务相关规范开展活动，并在机构场地显著位置公示服务项目的收费标准、投诉举报电话等信息，接受监督", .require⟩
theorem cases_9cdedb8abc3d_29 : Cases norm_9cdedb8abc3d_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　民政部门应当按照国家、省、市有关规定对居家养老服务机构开展信用评价，监督、引导企业合法经营。 -/
def norm_9cdedb8abc3d_30 : Norm := ⟨"民政部门", "按照国家、省、市有关规定对居家养老服务机构开展信用评价，监督、引导企业合法经营", .require⟩
theorem cases_9cdedb8abc3d_30 : Cases norm_9cdedb8abc3d_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　民政部门应当加强对居家养老服务机构服务质量和运营情况的监督检查，发现问题，及时督促整改，并会同自然资源、住房和城乡建设等部门，对政府所有的居家养老服务用房的配置、建设和使用情况进行监督检查。 -/
def norm_9cdedb8abc3d_31 : Norm := ⟨"民政部门", "加强对居家养老服务机构服务质量和运营情况的监督检查，发现问题，及时督促整改，并会同自然资源、住房和城乡建设等部门，对政府所有的居家养老服务用房的配置、建设和使用情况进行监督检查", .require⟩
theorem cases_9cdedb8abc3d_31 : Cases norm_9cdedb8abc3d_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老服务行业组织应当依法加强行业自律和诚信建设，推动实施行业标准，深化行业交流与合作，促进行业规范有序发展。 -/
def norm_9cdedb8abc3d_32 : Norm := ⟨"养老服务行业组织", "依法加强行业自律和诚信建设，推动实施行业标准，深化行业交流与合作，促进行业规范有序发展", .require⟩
theorem cases_9cdedb8abc3d_32 : Cases norm_9cdedb8abc3d_32 .aligned .opposed := obligation _ _

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
-/
/- 原文节选　第二十八条　市容和环境卫生主管部门应当建立健全网格化管理、常态化巡查机制。 -/
def norm_0a0afbdea6a5_28 : Norm := ⟨"市容和环境卫生主管部门", "建立健全网格化管理、常态化巡查机制", .require⟩
theorem cases_0a0afbdea6a5_28 : Cases norm_0a0afbdea6a5_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市容和环境卫生行政执法人员应当依法文明履行监督管理职责。 -/
def norm_0a0afbdea6a5_29 : Norm := ⟨"市容和环境卫生行政执法人员", "依法文明履行监督管理职责", .require⟩
theorem cases_0a0afbdea6a5_29 : Cases norm_0a0afbdea6a5_29 .aligned .opposed := obligation _ _

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
-/
/- 原文节选　第五条　市政设施维护单位应当按照相关技术标准和规范进行日常巡查，定期养护、维修，保证所属市政设施处于正常的使用状态。 -/
def norm_6e6f0c4a01d3_5 : Norm := ⟨"市政设施维护单位", "按照相关技术标准和规范进行日常巡查，定期养护、维修，保证所属市政设施处于正常的使用状态", .require⟩
theorem cases_6e6f0c4a01d3_5 : Cases norm_6e6f0c4a01d3_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市政设施行政主管部门应当会同有关部门建立完善市政设施管理信息系统，并纳入智慧城市服务平台，实施信息化管理，实现信息资源共享。 -/
def norm_6e6f0c4a01d3_6 : Norm := ⟨"市政设施行政主管部门", "会同有关部门建立完善市政设施管理信息系统，并纳入智慧城市服务平台，实施信息化管理，实现信息资源共享", .require⟩
theorem cases_6e6f0c4a01d3_6 : Cases norm_6e6f0c4a01d3_6 .aligned .opposed := obligation _ _

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
-/
/- 原文节选　第十五条　公民应当自觉维护国家利益和尊严，尊重、爱护国旗、国徽，尊重国歌，维护国歌尊严。 -/
def norm_54c40e0d3ebe_15 : Norm := ⟨"公民", "自觉维护国家利益和尊严，尊重、爱护国旗、国徽，尊重国歌，维护国歌尊严", .require⟩
theorem cases_54c40e0d3ebe_15 : Cases norm_54c40e0d3ebe_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　公民应当遵守市民文明公约、村规民约、学生守则、行业规范以及其他行为准则,弘扬社会公德、职业道德、家庭美德，提升个人品德。 -/
def norm_54c40e0d3ebe_16 : Norm := ⟨"公民", "遵守市民文明公约、村规民约、学生守则、行业规范以及其他行为准则,弘扬社会公德、职业道德、家庭美德，提升个人品德", .require⟩
theorem cases_54c40e0d3ebe_16 : Cases norm_54c40e0d3ebe_16 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　文明行为促进工作有关单位应当在主次干道、商业街区、宾馆、广场、公园、景区、车站等公共场所，及建筑工地围挡、景观灯杆等构筑物上，宣传社会主义核心价值观、讲文明促新风、文明城市创建等内容。 -/
def norm_54c40e0d3ebe_35 : Norm := ⟨"文明行为促进工作有关单位", "在主次干道、商业街区、宾馆、广场、公园、景区、车站等公共场所，及建筑工地围挡、景观灯杆等构筑物上，宣传社会主义核心价值观、讲文明促新风、文明城市创建等内容", .require⟩
theorem cases_54c40e0d3ebe_35 : Cases norm_54c40e0d3ebe_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　教育行政主管部门和教育机构应当加强文明校园建设，开展文明行为、文明礼仪教育，培养师生的文明习惯和文明风气。 -/
def norm_54c40e0d3ebe_40 : Norm := ⟨"教育行政主管部门和教育机构", "加强文明校园建设，开展文明行为、文明礼仪教育，培养师生的文明习惯和文明风气", .require⟩
theorem cases_54c40e0d3ebe_40 : Cases norm_54c40e0d3ebe_40 .aligned .opposed := obligation _ _

end LocalLaw.Duty
