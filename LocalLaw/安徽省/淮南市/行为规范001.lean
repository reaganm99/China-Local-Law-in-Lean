import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
-/
/- 原文节选　第六条　乡镇人民政府应当按照国家有关规定和标准建立专职消防队，所需经费依法列入财政预算。 -/
def norm_27fbc8545fb0_6 : Norm := ⟨"乡镇人民政府", "按照国家有关规定和标准建立专职消防队，所需经费依法列入财政预算", .require⟩
theorem cases_27fbc8545fb0_6 : Cases norm_27fbc8545fb0_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　村（居）民委员会应当依法履行消防安全责任，协助各级人民政府和有关部门做好消防安全管理、火灾隐患排查整治、应急疏散演练等工作，督促监护人或者其他责任人加强对孤儿、留守儿童、独居老人、重度残疾人、智力残疾人和精神残疾人等人员的用火用电安全监管。 -/
def norm_27fbc8545fb0_7 : Norm := ⟨"村（居）民委员会", "依法履行消防安全责任，协助各级人民政府和有关部门做好消防安全管理、火灾隐患排查整治、应急疏散演练等工作，督促监护人或者其他责任人加强对孤儿、留守儿童、独居老人、重度残疾人、智力残疾人和精神残疾人等人员的用火用电安全监管", .require⟩
theorem cases_27fbc8545fb0_7 : Cases norm_27fbc8545fb0_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　城市供水单位应当对市政消防供水设施定期检测、维护，保证市政供水主管道供水能力。 -/
def norm_27fbc8545fb0_8 : Norm := ⟨"城市供水单位", "对市政消防供水设施定期检测、维护，保证市政供水主管道供水能力", .require⟩
theorem cases_27fbc8545fb0_8 : Cases norm_27fbc8545fb0_8 .aligned .opposed := obligation _ _

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
-/
/- 原文节选　第七条　市人民政府应当围绕新型煤化工、现代装备制造、新一代信息技术等主导产业和高成长性产业，支持大学科技园、战略性新兴产业基地、高新技术产业化基地建设，提高基础设施配套水平和管理水平，发挥集聚效应，推动产业转型升级。 -/
def norm_f6f7d46389e4_7 : Norm := ⟨"市人民政府", "围绕新型煤化工、现代装备制造、新一代信息技术等主导产业和高成长性产业，支持大学科技园、战略性新兴产业基地、高新技术产业化基地建设，提高基础设施配套水平和管理水平，发挥集聚效应，推动产业转型升级", .require⟩
theorem cases_f6f7d46389e4_7 : Cases norm_f6f7d46389e4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当制定科技创新人才培养、引进、使用、激励的相关政策，建立健全引进高层次科技创新人才的工作机制，加大培养、引进科技创新人才的财政投入。 -/
def norm_f6f7d46389e4_15 : Norm := ⟨"市人民政府", "制定科技创新人才培养、引进、使用、激励的相关政策，建立健全引进高层次科技创新人才的工作机制，加大培养、引进科技创新人才的财政投入", .require⟩
theorem cases_f6f7d46389e4_15 : Cases norm_f6f7d46389e4_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市人民政府应当建立科技创新人才住房保障制度，为符合条件的科技创新人才提供人才公寓、公共租赁住房或者适当的住房补贴。 -/
def norm_f6f7d46389e4_17 : Norm := ⟨"市人民政府", "建立科技创新人才住房保障制度，为符合条件的科技创新人才提供人才公寓、公共租赁住房或者适当的住房补贴", .require⟩
theorem cases_f6f7d46389e4_17 : Cases norm_f6f7d46389e4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当采取措施，推动产学研单位互设人才流动岗位，实现人才双向交流，培养、锻炼科技创新人才。 -/
def norm_f6f7d46389e4_19 : Norm := ⟨"市人民政府", "采取措施，推动产学研单位互设人才流动岗位，实现人才双向交流，培养、锻炼科技创新人才", .require⟩
theorem cases_f6f7d46389e4_19 : Cases norm_f6f7d46389e4_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当鼓励大型科技仪器设备资源共享共用，对租用大型科技仪器设备的单位给予补助。 -/
def norm_f6f7d46389e4_21 : Norm := ⟨"市人民政府", "鼓励大型科技仪器设备资源共享共用，对租用大型科技仪器设备的单位给予补助", .require⟩
theorem cases_f6f7d46389e4_21 : Cases norm_f6f7d46389e4_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市人民政府应当根据有关法律、法规和本条例的规定，制定促进科技创新的优惠政策以及具体的奖励、补助办法，向社会公布，并对所属部门和下级人民政府落实情况进行监督。 -/
def norm_f6f7d46389e4_27 : Norm := ⟨"市人民政府", "根据有关法律、法规和本条例的规定，制定促进科技创新的优惠政策以及具体的奖励、补助办法，向社会公布，并对所属部门和下级人民政府落实情况进行监督", .require⟩
theorem cases_f6f7d46389e4_27 : Cases norm_f6f7d46389e4_27 .aligned .opposed := obligation _ _

/- 《淮南市中小学校不动产保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d73586162c
-/
/- 原文节选　第四条　各级人民政府应当加强对中小学校不动产保护和管理工作的领导。 -/
def norm_e1c557807f48_4 : Norm := ⟨"各级人民政府", "加强对中小学校不动产保护和管理工作的领导", .require⟩
theorem cases_e1c557807f48_4 : Cases norm_e1c557807f48_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当把中小学校的规划和建设纳入国民经济和社会发展计划以及城乡建设规划、土地利用总体规划。 -/
def norm_e1c557807f48_5 : Norm := ⟨"各级人民政府", "把中小学校的规划和建设纳入国民经济和社会发展计划以及城乡建设规划、土地利用总体规划", .require⟩
theorem cases_e1c557807f48_5 : Cases norm_e1c557807f48_5 .aligned .opposed := obligation _ _

/- 原文节选　第七条　中小学校应当依法办理不动产产权登记，建立健全管理制度，合理利用不动产，并确保其安全。 -/
def norm_e1c557807f48_7 : Norm := ⟨"中小学校", "依法办理不动产产权登记，建立健全管理制度，合理利用不动产，并确保其安全", .require⟩
theorem cases_e1c557807f48_7 : Cases norm_e1c557807f48_7 .aligned .opposed := obligation _ _

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
-/
/- 原文节选　第三十二条　学校应当投保校方责任保险。 -/
def norm_328fb01f80c8_32 : Norm := ⟨"学校", "投保校方责任保险", .require⟩
theorem cases_328fb01f80c8_32 : Cases norm_328fb01f80c8_32 .aligned .opposed := obligation _ _

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
-/
/- 原文节选　第八条　行政审批机关应当将行政审批的事项、依据、条件、数量、程序、期限、需提交的全部申请材料、申请书示范文本，在政务服务窗口和网上公示。 -/
def norm_0e9bc235eedd_8 : Norm := ⟨"行政审批机关", "将行政审批的事项、依据、条件、数量、程序、期限、需提交的全部申请材料、申请书示范文本，在政务服务窗口和网上公示", .require⟩
theorem cases_0e9bc235eedd_8 : Cases norm_0e9bc235eedd_8 .aligned .opposed := obligation _ _

/- 原文节选　第九条　政务服务机构应当建立行政审批网上服务平台，实行行政审批标准化服务。 -/
def norm_0e9bc235eedd_9 : Norm := ⟨"政务服务机构", "建立行政审批网上服务平台，实行行政审批标准化服务", .require⟩
theorem cases_0e9bc235eedd_9 : Cases norm_0e9bc235eedd_9 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　政务服务机构应当加强对行政审批中介服务的监督，建立项目单位自主委托、中介机构公平竞争、政府项目择优推荐的管理模式，推动中介服务机构规范、公开、高效服务。 -/
def norm_0e9bc235eedd_13 : Norm := ⟨"政务服务机构", "加强对行政审批中介服务的监督，建立项目单位自主委托、中介机构公平竞争、政府项目择优推荐的管理模式，推动中介服务机构规范、公开、高效服务", .require⟩
theorem cases_0e9bc235eedd_13 : Cases norm_0e9bc235eedd_13 .aligned .opposed := obligation _ _

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
-/
/- 原文节选　第二十一条　市住房和城乡建设管理部门应当建立统一的物业管理电子投票系统，无偿提供业主使用。 -/
def norm_07db8bafcc31_21 : Norm := ⟨"市住房和城乡建设管理部门", "建立统一的物业管理电子投票系统，无偿提供业主使用", .require⟩
theorem cases_07db8bafcc31_21 : Cases norm_07db8bafcc31_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　建设单位应当按照国家规定的保修期限和保修范围，承担物业的保修责任。 -/
def norm_07db8bafcc31_25 : Norm := ⟨"建设单位", "按照国家规定的保修期限和保修范围，承担物业的保修责任", .require⟩
theorem cases_07db8bafcc31_25 : Cases norm_07db8bafcc31_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　物业服务企业应当具备独立法人资格，拥有相应的专业技术人员，具备为业主提供物业管理专业服务的能力。 -/
def norm_07db8bafcc31_26 : Norm := ⟨"物业服务企业", "具备独立法人资格，拥有相应的专业技术人员，具备为业主提供物业管理专业服务的能力", .require⟩
theorem cases_07db8bafcc31_26 : Cases norm_07db8bafcc31_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　业主应当按照约定向物业服务企业支付物业服务费。 -/
def norm_07db8bafcc31_31 : Norm := ⟨"业主", "按照约定向物业服务企业支付物业服务费", .require⟩
theorem cases_07db8bafcc31_31 : Cases norm_07db8bafcc31_31 .aligned .opposed := obligation _ _

/- 原文节选　第四十七条　市人民政府应当根据本条例制定具体实施办法。 -/
def norm_07db8bafcc31_47 : Norm := ⟨"市人民政府", "根据本条例制定具体实施办法", .require⟩
theorem cases_07db8bafcc31_47 : Cases norm_07db8bafcc31_47 .aligned .opposed := obligation _ _

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
-/
/- 原文节选　第二十一条　市见义勇为工作机构应当根据见义勇为人员的事迹、贡献和影响，提出奖励报告，报市人民政府批准后，授予荣誉称号、颁发荣誉证书和奖金。 -/
def norm_9043f43d9c55_21 : Norm := ⟨"市见义勇为工作机构", "根据见义勇为人员的事迹、贡献和影响，提出奖励报告，报市人民政府批准后，授予荣誉称号、颁发荣誉证书和奖金", .require⟩
theorem cases_9043f43d9c55_21 : Cases norm_9043f43d9c55_21 .aligned .opposed := obligation _ _

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
-/
/- 原文节选　第十八条　公安机关交通管理部门应当会同城市管理部门，根据道路交通状况和区域停车需求，在城市道路范围内设置道路停车泊位，实行分时段停车和限时停车。 -/
def norm_6c355f97f29f_18 : Norm := ⟨"公安机关交通管理部门", "会同城市管理部门，根据道路交通状况和区域停车需求，在城市道路范围内设置道路停车泊位，实行分时段停车和限时停车", .require⟩
theorem cases_6c355f97f29f_18 : Cases norm_6c355f97f29f_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市管理部门应当会同公安机关交通管理部门设置非机动车停放点，加强对公共自行车、电动自行车等非机动车的停放管理。 -/
def norm_6c355f97f29f_22 : Norm := ⟨"城市管理部门", "会同公安机关交通管理部门设置非机动车停放点，加强对公共自行车、电动自行车等非机动车的停放管理", .require⟩
theorem cases_6c355f97f29f_22 : Cases norm_6c355f97f29f_22 .aligned .opposed := obligation _ _

/- 《淮南市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da288cd84850
-/
/- 原文节选　第二十九条　公共资源交易监督管理机构应当建立公共资源交易监管平台，加强监管能力建设，会同有关部门做好公共资源交易履约行为的监督检查。 -/
def norm_ce3e65f7da7d_29 : Norm := ⟨"公共资源交易监督管理机构", "建立公共资源交易监管平台，加强监管能力建设，会同有关部门做好公共资源交易履约行为的监督检查", .require⟩
theorem cases_ce3e65f7da7d_29 : Cases norm_ce3e65f7da7d_29 .aligned .opposed := obligation _ _

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
-/
/- 原文节选　第十三条　市人民政府应当结合城乡统筹建设、环境整治等，在道路红线以外建设以绿化为主的街旁游园，并配备相应设施。 -/
def norm_418d09fd4e43_13 : Norm := ⟨"市人民政府", "结合城乡统筹建设、环境整治等，在道路红线以外建设以绿化为主的街旁游园，并配备相应设施", .require⟩
theorem cases_418d09fd4e43_13 : Cases norm_418d09fd4e43_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　任何单位和个人不得擅自占用、挖掘公园绿地，或者擅自砍伐、移植和非正常修剪公园树木。 -/
def norm_418d09fd4e43_15 : Norm := ⟨"任何单位和个人", "擅自占用、挖掘公园绿地，或者擅自砍伐、移植和非正常修剪公园树木", .forbid⟩
theorem cases_418d09fd4e43_15 : Cases norm_418d09fd4e43_15 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　公园管理单位应当加强环境卫生管理。 -/
def norm_418d09fd4e43_20 : Norm := ⟨"公园管理单位", "加强环境卫生管理", .require⟩
theorem cases_418d09fd4e43_20 : Cases norm_418d09fd4e43_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　公园管理单位应当制定安全应急预案，遇有紧急情况或者突发事件，采取相应措施疏散游人、救护伤员，并及时向主管部门和有关部门报告。 -/
def norm_418d09fd4e43_25 : Norm := ⟨"公园管理单位", "制定安全应急预案，遇有紧急情况或者突发事件，采取相应措施疏散游人、救护伤员，并及时向主管部门和有关部门报告", .require⟩
theorem cases_418d09fd4e43_25 : Cases norm_418d09fd4e43_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公园管理单位应当按照有关规定做好防风、防汛、防火、安全用电以及各类设备、设施的日常维修、保养、检修等安全管理工作。 -/
def norm_418d09fd4e43_26 : Norm := ⟨"公园管理单位", "按照有关规定做好防风、防汛、防火、安全用电以及各类设备、设施的日常维修、保养、检修等安全管理工作", .require⟩
theorem cases_418d09fd4e43_26 : Cases norm_418d09fd4e43_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　公园管理单位应当加强公园的日常管理工作，建立健全公园管理投诉制度，公布服务监督电话。 -/
def norm_418d09fd4e43_27 : Norm := ⟨"公园管理单位", "加强公园的日常管理工作，建立健全公园管理投诉制度，公布服务监督电话", .require⟩
theorem cases_418d09fd4e43_27 : Cases norm_418d09fd4e43_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　公园管理单位应当限制机动车辆进入公园。 -/
def norm_418d09fd4e43_28 : Norm := ⟨"公园管理单位", "限制机动车辆进入公园", .require⟩
theorem cases_418d09fd4e43_28 : Cases norm_418d09fd4e43_28 .aligned .opposed := obligation _ _

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
-/
/- 原文节选　第十八条　公安机关应当建立养犬管理信息系统，与城市管理行政执法、农业农村（畜牧兽医）、卫生健康等部门实行信息共享，提供相关服务信息。 -/
def norm_78121957ff9c_18 : Norm := ⟨"公安机关", "建立养犬管理信息系统，与城市管理行政执法、农业农村（畜牧兽医）、卫生健康等部门实行信息共享，提供相关服务信息", .require⟩
theorem cases_78121957ff9c_18 : Cases norm_78121957ff9c_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　公安机关应当通过组织建设、购买服务或者其他方式提供犬只收留场所，收留弃养犬、流浪犬和有关管理部门没收的犬只。 -/
def norm_78121957ff9c_26 : Norm := ⟨"公安机关", "通过组织建设、购买服务或者其他方式提供犬只收留场所，收留弃养犬、流浪犬和有关管理部门没收的犬只", .require⟩
theorem cases_78121957ff9c_26 : Cases norm_78121957ff9c_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　任何单位和个人不得占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只经营活动。 -/
def norm_78121957ff9c_32 : Norm := ⟨"任何单位和个人", "占用道路、桥梁、人行天桥、地下通道等公共场所从事犬只经营活动", .forbid⟩
theorem cases_78121957ff9c_32 : Cases norm_78121957ff9c_32 .opposed .aligned := prohibition _ _

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
-/
/- 原文节选　第四条　商务部门应当推广普及反餐饮浪费相关标准，指导餐饮行业协会做好反餐饮浪费工作，会同市场监督管理等部门建立健全餐饮行业反餐饮浪费制度规范。 -/
def norm_6d7eafdbf981_4 : Norm := ⟨"商务部门", "推广普及反餐饮浪费相关标准，指导餐饮行业协会做好反餐饮浪费工作，会同市场监督管理等部门建立健全餐饮行业反餐饮浪费制度规范", .require⟩
theorem cases_6d7eafdbf981_4 : Cases norm_6d7eafdbf981_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　餐饮行业协会应当加强行业自律，依法制定厉行节约、反对浪费的行业自律公约，开展反餐饮浪费的行业培训和指导，引导、督促餐饮服务经营者转变经营理念。 -/
def norm_6d7eafdbf981_6 : Norm := ⟨"餐饮行业协会", "加强行业自律，依法制定厉行节约、反对浪费的行业自律公约，开展反餐饮浪费的行业培训和指导，引导、督促餐饮服务经营者转变经营理念", .require⟩
theorem cases_6d7eafdbf981_6 : Cases norm_6d7eafdbf981_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　设有食堂的单位应当建立健全节约用餐管理制度，加强反餐饮浪费的日常监督检查和宣传教育。 -/
def norm_6d7eafdbf981_12 : Norm := ⟨"设有食堂的单位", "建立健全节约用餐管理制度，加强反餐饮浪费的日常监督检查和宣传教育", .require⟩
theorem cases_6d7eafdbf981_12 : Cases norm_6d7eafdbf981_12 .aligned .opposed := obligation _ _

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
-/
/- 原文节选　第二十九条　地名主管部门应当建立地名档案，加强对地名档案的管理。 -/
def norm_d817c29c4d9b_29 : Norm := ⟨"地名主管部门", "建立地名档案，加强对地名档案的管理", .require⟩
theorem cases_d817c29c4d9b_29 : Cases norm_d817c29c4d9b_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　地名主管部门应当加强地名信息化建设，建立地名数据库，并及时更新地名数据库信息。 -/
def norm_d817c29c4d9b_30 : Norm := ⟨"地名主管部门", "加强地名信息化建设，建立地名数据库，并及时更新地名数据库信息", .require⟩
theorem cases_d817c29c4d9b_30 : Cases norm_d817c29c4d9b_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　地名主管部门应当根据经济社会发展需要组织开发地名图书、地名查询系统、地名网站等地名公共服务产品，并向社会无偿提供地名信息查询服务。 -/
def norm_d817c29c4d9b_31 : Norm := ⟨"地名主管部门", "根据经济社会发展需要组织开发地名图书、地名查询系统、地名网站等地名公共服务产品，并向社会无偿提供地名信息查询服务", .require⟩
theorem cases_d817c29c4d9b_31 : Cases norm_d817c29c4d9b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　地名委员会成员单位应当及时互通与地名有关的基础信息，实现资源共享，共同做好地名公共服务基础建设。 -/
def norm_d817c29c4d9b_32 : Norm := ⟨"地名委员会成员单位", "及时互通与地名有关的基础信息，实现资源共享，共同做好地名公共服务基础建设", .require⟩
theorem cases_d817c29c4d9b_32 : Cases norm_d817c29c4d9b_32 .aligned .opposed := obligation _ _

/- 《淮南市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7adbf26dd
-/
/- 原文节选　第十条　有关部门和单位应当根据编制城乡规划的需要，向城乡规划组织编制单位提供勘察、测绘、气象、地震、水文、环境以及地下设施等基础资料。 -/
def norm_52f23aa4c87d_10 : Norm := ⟨"有关部门和单位", "根据编制城乡规划的需要，向城乡规划组织编制单位提供勘察、测绘、气象、地震、水文、环境以及地下设施等基础资料", .require⟩
theorem cases_52f23aa4c87d_10 : Cases norm_52f23aa4c87d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当组织编制八公山、舜耕山、上窑山等风景区的保护规划。 -/
def norm_52f23aa4c87d_12 : Norm := ⟨"市人民政府", "组织编制八公山、舜耕山、上窑山等风景区的保护规划", .require⟩
theorem cases_52f23aa4c87d_12 : Cases norm_52f23aa4c87d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府应当编制淮河、高塘湖、瓦埠湖、焦岗湖等水系及周边景观的整体规划，划定保护蓝线，严格控制河流、湖泊周边建设的开发密度和高度。 -/
def norm_52f23aa4c87d_13 : Norm := ⟨"市人民政府", "编制淮河、高塘湖、瓦埠湖、焦岗湖等水系及周边景观的整体规划，划定保护蓝线，严格控制河流、湖泊周边建设的开发密度和高度", .require⟩
theorem cases_52f23aa4c87d_13 : Cases norm_52f23aa4c87d_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　建设单位应当按照有关规定办理建设用地规划许可证。 -/
def norm_52f23aa4c87d_23 : Norm := ⟨"建设单位", "按照有关规定办理建设用地规划许可证", .require⟩
theorem cases_52f23aa4c87d_23 : Cases norm_52f23aa4c87d_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　各级人民政府应当向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督。 -/
def norm_52f23aa4c87d_35 : Norm := ⟨"各级人民政府", "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况，并接受监督", .require⟩
theorem cases_52f23aa4c87d_35 : Cases norm_52f23aa4c87d_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市人民政府应当向县人民政府派驻城乡规划督察员。 -/
def norm_52f23aa4c87d_37 : Norm := ⟨"市人民政府", "向县人民政府派驻城乡规划督察员", .require⟩
theorem cases_52f23aa4c87d_37 : Cases norm_52f23aa4c87d_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　城乡规划主管部门应当建立健全行政审批和技术审查相分离的制度。 -/
def norm_52f23aa4c87d_40 : Norm := ⟨"城乡规划主管部门", "建立健全行政审批和技术审查相分离的制度", .require⟩
theorem cases_52f23aa4c87d_40 : Cases norm_52f23aa4c87d_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市城乡规划主管部门应当会同相关行业主管部门建立城乡规划制定和实施诚信档案制度。 -/
def norm_52f23aa4c87d_41 : Norm := ⟨"市城乡规划主管部门", "会同相关行业主管部门建立城乡规划制定和实施诚信档案制度", .require⟩
theorem cases_52f23aa4c87d_41 : Cases norm_52f23aa4c87d_41 .aligned .opposed := obligation _ _

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
-/
/- 原文节选　第十九条　供水企业应当与用户依法订立供用水合同，约定双方的权利、义务和违约责任。 -/
def norm_62594e7cd1ca_19 : Norm := ⟨"供水企业", "与用户依法订立供用水合同，约定双方的权利、义务和违约责任", .require⟩
theorem cases_62594e7cd1ca_19 : Cases norm_62594e7cd1ca_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　供水企业应当安装使用经法定检测机构检测合格的计量水表，并按照规定维护、检测、更换及承担相关费用。 -/
def norm_62594e7cd1ca_24 : Norm := ⟨"供水企业", "安装使用经法定检测机构检测合格的计量水表，并按照规定维护、检测、更换及承担相关费用", .require⟩
theorem cases_62594e7cd1ca_24 : Cases norm_62594e7cd1ca_24 .aligned .opposed := obligation _ _

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
-/
/- 原文节选　第七条　市房地产行政主管部门应当会同有关部门编制保障性住房发展规划、年度计划，报市人民政府批准后，向社会公布，并纳入国民经济和社会发展规划以及年度计划。 -/
def norm_9e2aeb89dcff_7 : Norm := ⟨"市房地产行政主管部门", "会同有关部门编制保障性住房发展规划、年度计划，报市人民政府批准后，向社会公布，并纳入国民经济和社会发展规划以及年度计划", .require⟩
theorem cases_9e2aeb89dcff_7 : Cases norm_9e2aeb89dcff_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府应当每年向市人民代表大会常务委员会报告保障性住房年度计划的执行情况。 -/
def norm_9e2aeb89dcff_10 : Norm := ⟨"市人民政府", "每年向市人民代表大会常务委员会报告保障性住房年度计划的执行情况", .require⟩
theorem cases_9e2aeb89dcff_10 : Cases norm_9e2aeb89dcff_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市房地产行政主管部门应当建立保障性住房轮候册，将经审查符合规定条件的申请家庭列入轮候册，按照轮候号先后顺序配租或者配售。 -/
def norm_9e2aeb89dcff_24 : Norm := ⟨"市房地产行政主管部门", "建立保障性住房轮候册，将经审查符合规定条件的申请家庭列入轮候册，按照轮候号先后顺序配租或者配售", .require⟩
theorem cases_9e2aeb89dcff_24 : Cases norm_9e2aeb89dcff_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市房地产行政主管部门应当建立保障性住房管理制度。 -/
def norm_9e2aeb89dcff_30 : Norm := ⟨"市房地产行政主管部门", "建立保障性住房管理制度", .require⟩
theorem cases_9e2aeb89dcff_30 : Cases norm_9e2aeb89dcff_30 .aligned .opposed := obligation _ _

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
-/
/- 原文节选　第五条　各级人民政府应当加强城市市容和环境卫生法律、法规和科学知识的宣传，教育公民提高城市市容和环境卫生意识，养成良好的公共卫生习惯。 -/
def norm_8c9f6a70c9f2_5 : Norm := ⟨"各级人民政府", "加强城市市容和环境卫生法律、法规和科学知识的宣传，教育公民提高城市市容和环境卫生意识，养成良好的公共卫生习惯", .require⟩
theorem cases_8c9f6a70c9f2_5 : Cases norm_8c9f6a70c9f2_5 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市容行政主管部门应当建立市容环境卫生责任的考评制度，加强对责任区市容环境卫生的监督，并定期组织巡视检查。 -/
def norm_8c9f6a70c9f2_14 : Norm := ⟨"市容行政主管部门", "建立市容环境卫生责任的考评制度，加强对责任区市容环境卫生的监督，并定期组织巡视检查", .require⟩
theorem cases_8c9f6a70c9f2_14 : Cases norm_8c9f6a70c9f2_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当根据国家城市容貌标准，结合实际情况，制定本市城市容貌标准。 -/
def norm_8c9f6a70c9f2_15 : Norm := ⟨"市人民政府", "根据国家城市容貌标准，结合实际情况，制定本市城市容貌标准", .require⟩
theorem cases_8c9f6a70c9f2_15 : Cases norm_8c9f6a70c9f2_15 .aligned .opposed := obligation _ _

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
-/
/- 原文节选　第三条　市人民政府应当加强对城市建设档案工作的领导，将城市建设档案事业纳入国民经济和社会发展规划，健全城市建设档案管理机构，将城市建设档案事业经费列入财政预算。 -/
def norm_55060b2510ec_3 : Norm := ⟨"市人民政府", "加强对城市建设档案工作的领导，将城市建设档案事业纳入国民经济和社会发展规划，健全城市建设档案管理机构，将城市建设档案事业经费列入财政预算", .require⟩
theorem cases_55060b2510ec_3 : Cases norm_55060b2510ec_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　建设单位应当在办理建设工程规划许可证、建筑工程施工许可证时，与市城市建设档案管理机构签订工程档案移交责任书。 -/
def norm_55060b2510ec_6 : Norm := ⟨"建设单位", "在办理建设工程规划许可证、建筑工程施工许可证时，与市城市建设档案管理机构签订工程档案移交责任书", .require⟩
theorem cases_55060b2510ec_6 : Cases norm_55060b2510ec_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　建设单位应当按照有关规定向市城市建设档案管理机构移交纸质档案、声像档案、电子档案。 -/
def norm_55060b2510ec_8 : Norm := ⟨"建设单位", "按照有关规定向市城市建设档案管理机构移交纸质档案、声像档案、电子档案", .require⟩
theorem cases_55060b2510ec_8 : Cases norm_55060b2510ec_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市城市建设档案管理机构应当以数字信息资源建设为基础，建立健全各类城市建设档案数据库，推进城市建设档案数字化建设。 -/
def norm_55060b2510ec_22 : Norm := ⟨"市城市建设档案管理机构", "以数字信息资源建设为基础，建立健全各类城市建设档案数据库，推进城市建设档案数字化建设", .require⟩
theorem cases_55060b2510ec_22 : Cases norm_55060b2510ec_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　地下管网（线）产权及管理单位应当按照统一标准将各自建立和维护的地下管网（线）信息数据纳入市地下管网（线）信息综合管理平台，动态管理，实现信息共享。 -/
def norm_55060b2510ec_23 : Norm := ⟨"地下管网（线）产权及管理单位", "按照统一标准将各自建立和维护的地下管网（线）信息数据纳入市地下管网（线）信息综合管理平台，动态管理，实现信息共享", .require⟩
theorem cases_55060b2510ec_23 : Cases norm_55060b2510ec_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　市城市建设档案管理机构应当定期开展鉴定工作，优化馆藏档案质量和馆藏结构，确定公开和提供利用的城市建设档案范围，向社会公开馆藏档案结构、目录信息，编制必要的参考资料。 -/
def norm_55060b2510ec_26 : Norm := ⟨"市城市建设档案管理机构", "定期开展鉴定工作，优化馆藏档案质量和馆藏结构，确定公开和提供利用的城市建设档案范围，向社会公开馆藏档案结构、目录信息，编制必要的参考资料", .require⟩
theorem cases_55060b2510ec_26 : Cases norm_55060b2510ec_26 .aligned .opposed := obligation _ _

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
-/
/- 原文节选　第六条　各级人民政府应当创新城市管理的运行服务机制，引导和支持社会力量参与城市管理，实行环境卫生作业、园林绿化养护、市政设施建设和维护等事项的市场化运作，推动政府公共服务社会化和市场化。 -/
def norm_46977e581c83_6 : Norm := ⟨"各级人民政府", "创新城市管理的运行服务机制，引导和支持社会力量参与城市管理，实行环境卫生作业、园林绿化养护、市政设施建设和维护等事项的市场化运作，推动政府公共服务社会化和市场化", .require⟩
theorem cases_46977e581c83_6 : Cases norm_46977e581c83_6 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当广泛宣传城市管理有关的法律、法规，引导、鼓励和支持公众参与城市管理志愿服务，促进城市管理志愿服务事业的发展。 -/
def norm_46977e581c83_13 : Norm := ⟨"各级人民政府", "广泛宣传城市管理有关的法律、法规，引导、鼓励和支持公众参与城市管理志愿服务，促进城市管理志愿服务事业的发展", .require⟩
theorem cases_46977e581c83_13 : Cases norm_46977e581c83_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市城市管理行政执法部门和城市管理相关部门应当根据本部门管理职责和实际，明确具体管理规范和标准，细化管理工作流程，明晰管理责任，并报市城市管理委员会备案，作为监督考核的依据。 -/
def norm_46977e581c83_37 : Norm := ⟨"市城市管理行政执法部门和城市管理相关部门", "根据本部门管理职责和实际，明确具体管理规范和标准，细化管理工作流程，明晰管理责任，并报市城市管理委员会备案，作为监督考核的依据", .require⟩
theorem cases_46977e581c83_37 : Cases norm_46977e581c83_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　公安机关与城市管理行政执法部门应当建立协调配合机制。 -/
def norm_46977e581c83_45 : Norm := ⟨"公安机关与城市管理行政执法部门", "建立协调配合机制", .require⟩
theorem cases_46977e581c83_45 : Cases norm_46977e581c83_45 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　城市管理行政执法部门应当加强与人民法院的协调沟通，建立城市管理申请强制执行案件工作协调机制。 -/
def norm_46977e581c83_46 : Norm := ⟨"城市管理行政执法部门", "加强与人民法院的协调沟通，建立城市管理申请强制执行案件工作协调机制", .require⟩
theorem cases_46977e581c83_46 : Cases norm_46977e581c83_46 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　区和乡镇人民政府应当建立健全违法建设巡查制度，及时发现、制止和拆除违法建设。 -/
def norm_46977e581c83_48 : Norm := ⟨"区和乡镇人民政府", "建立健全违法建设巡查制度，及时发现、制止和拆除违法建设", .require⟩
theorem cases_46977e581c83_48 : Cases norm_46977e581c83_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　城市管理行政执法部门和城市管理相关部门应当公开其职责范围、执法依据、执法程序、执法标准和监督方式等，接受社会监督。 -/
def norm_46977e581c83_49 : Norm := ⟨"城市管理行政执法部门和城市管理相关部门", "公开其职责范围、执法依据、执法程序、执法标准和监督方式等，接受社会监督", .require⟩
theorem cases_46977e581c83_49 : Cases norm_46977e581c83_49 .aligned .opposed := obligation _ _

/- 原文节选　第五十六条　各级人民政府及其有关部门应当对在城市管理中作出显著成绩的部门、单位和个人给予表彰和奖励。 -/
def norm_46977e581c83_56 : Norm := ⟨"各级人民政府及其有关部门", "对在城市管理中作出显著成绩的部门、单位和个人给予表彰和奖励", .require⟩
theorem cases_46977e581c83_56 : Cases norm_46977e581c83_56 .aligned .opposed := obligation _ _

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
-/
/- 原文节选　第九条　城市管理行政执法部门和有关行政管理部门应当建立信息互通共享机制，及时通报行政管理信息和行政执法信息。 -/
def norm_d5683fd7101c_9 : Norm := ⟨"城市管理行政执法部门和有关行政管理部门", "建立信息互通共享机制，及时通报行政管理信息和行政执法信息", .require⟩
theorem cases_d5683fd7101c_9 : Cases norm_d5683fd7101c_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　公安机关应当配合和保障城市管理行政执法部门的执法工作。 -/
def norm_d5683fd7101c_12 : Norm := ⟨"公安机关", "配合和保障城市管理行政执法部门的执法工作", .require⟩
theorem cases_d5683fd7101c_12 : Cases norm_d5683fd7101c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市管理行政执法人员应当取得行政执法证件。 -/
def norm_d5683fd7101c_14 : Norm := ⟨"城市管理行政执法人员", "取得行政执法证件", .require⟩
theorem cases_d5683fd7101c_14 : Cases norm_d5683fd7101c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理行政执法人员应当依法进行调查取证，建立行政执法档案并予以完整保存。 -/
def norm_d5683fd7101c_19 : Norm := ⟨"城市管理行政执法人员", "依法进行调查取证，建立行政执法档案并予以完整保存", .require⟩
theorem cases_d5683fd7101c_19 : Cases norm_d5683fd7101c_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　市城市管理行政执法部门应当完善数字化城市管理平台，建设综合性城市管理以及行政执法数据库，实现公共数据资源互联互通，依法开放共享。 -/
def norm_d5683fd7101c_31 : Norm := ⟨"市城市管理行政执法部门", "完善数字化城市管理平台，建设综合性城市管理以及行政执法数据库，实现公共数据资源互联互通，依法开放共享", .require⟩
theorem cases_d5683fd7101c_31 : Cases norm_d5683fd7101c_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　城市管理行政执法部门应当建立健全法律顾问制度和公职律师制度，推行“律师驻队”制度，提高依法行政、依法办事水平。 -/
def norm_d5683fd7101c_32 : Norm := ⟨"城市管理行政执法部门", "建立健全法律顾问制度和公职律师制度，推行“律师驻队”制度，提高依法行政、依法办事水平", .require⟩
theorem cases_d5683fd7101c_32 : Cases norm_d5683fd7101c_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　城市管理行政执法部门应当依法公开职责范围、执法主体、执法依据、执法程序、处罚标准、监督途径等事项，接受社会监督。 -/
def norm_d5683fd7101c_33 : Norm := ⟨"城市管理行政执法部门", "依法公开职责范围、执法主体、执法依据、执法程序、处罚标准、监督途径等事项，接受社会监督", .require⟩
theorem cases_d5683fd7101c_33 : Cases norm_d5683fd7101c_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　城市管理行政执法部门应当建立健全执法监督机制，实行执法检查、评议考核、督办督察、责任追究等监督制度，监督城市管理行政执法人员依法履行职责。 -/
def norm_d5683fd7101c_34 : Norm := ⟨"城市管理行政执法部门", "建立健全执法监督机制，实行执法检查、评议考核、督办督察、责任追究等监督制度，监督城市管理行政执法人员依法履行职责", .require⟩
theorem cases_d5683fd7101c_34 : Cases norm_d5683fd7101c_34 .aligned .opposed := obligation _ _

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
-/
/- 原文节选　第六条　城市中的单位和具有劳动能力的适龄公民应当积极参加全民义务植树活动或者履行其他绿化义务。 -/
def norm_108a9d5d5014_6 : Norm := ⟨"城市中的单位和具有劳动能力的适龄公民", "积极参加全民义务植树活动或者履行其他绿化义务", .require⟩
theorem cases_108a9d5d5014_6 : Cases norm_108a9d5d5014_6 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　城市绿化行政主管部门应当根据本地气候、土壤等自然条件，编制符合地域特色的城市绿化植物名录。 -/
def norm_108a9d5d5014_14 : Norm := ⟨"城市绿化行政主管部门", "根据本地气候、土壤等自然条件，编制符合地域特色的城市绿化植物名录", .require⟩
theorem cases_108a9d5d5014_14 : Cases norm_108a9d5d5014_14 .aligned .opposed := obligation _ _

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
-/
/- 原文节选　第六条　供热行政主管部门应当会同有关部门编制城市供热专项规划，经市人民政府批准后组织实施。 -/
def norm_3915041743a0_6 : Norm := ⟨"供热行政主管部门", "会同有关部门编制城市供热专项规划，经市人民政府批准后组织实施", .require⟩
theorem cases_3915041743a0_6 : Cases norm_3915041743a0_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　市人民政府应当根据城市供热发展的需要和城市供热专项规划，适时组织城市供热热源建设。 -/
def norm_3915041743a0_7 : Norm := ⟨"市人民政府", "根据城市供热发展的需要和城市供热专项规划，适时组织城市供热热源建设", .require⟩
theorem cases_3915041743a0_7 : Cases norm_3915041743a0_7 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　供热企业应当与热用户签订供用热合同。 -/
def norm_3915041743a0_16 : Norm := ⟨"供热企业", "与热用户签订供用热合同", .require⟩
theorem cases_3915041743a0_16 : Cases norm_3915041743a0_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　供热企业应当按照供用热合同按时、连续、保质供热。 -/
def norm_3915041743a0_17 : Norm := ⟨"供热企业", "按照供用热合同按时、连续、保质供热", .require⟩
theorem cases_3915041743a0_17 : Cases norm_3915041743a0_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　供热企业应当实行规范化服务，将服务的内容、标准、时间向社会公开，接受公众监督。 -/
def norm_3915041743a0_18 : Norm := ⟨"供热企业", "实行规范化服务，将服务的内容、标准、时间向社会公开，接受公众监督", .require⟩
theorem cases_3915041743a0_18 : Cases norm_3915041743a0_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　供热企业应当按照规定在城市供热设施及其安全距离范围内设置明显的安全警示标志。 -/
def norm_3915041743a0_25 : Norm := ⟨"供热企业", "按照规定在城市供热设施及其安全距离范围内设置明显的安全警示标志", .require⟩
theorem cases_3915041743a0_25 : Cases norm_3915041743a0_25 .aligned .opposed := obligation _ _

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
-/
/- 原文节选　第十二条　学前教育机构应当按照规定的年龄段招生。 -/
def norm_ce006ee71984_12 : Norm := ⟨"学前教育机构", "按照规定的年龄段招生", .require⟩
theorem cases_ce006ee71984_12 : Cases norm_ce006ee71984_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　学前教育机构应当按照幼儿教育指导纲要，为学龄前儿童提供安全、健康、丰富的生活和活动环境，科学选择教育内容与方法，以儿童生活为基础，以游戏为基本形式，开展丰富多样、富有创意的学前教育活动。 -/
def norm_ce006ee71984_13 : Norm := ⟨"学前教育机构", "按照幼儿教育指导纲要，为学龄前儿童提供安全、健康、丰富的生活和活动环境，科学选择教育内容与方法，以儿童生活为基础，以游戏为基本形式，开展丰富多样、富有创意的学前教育活动", .require⟩
theorem cases_ce006ee71984_13 : Cases norm_ce006ee71984_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　学前教育机构工作人员应当取得健康合格证明，每年进行健康检查。 -/
def norm_ce006ee71984_15 : Norm := ⟨"学前教育机构工作人员", "取得健康合格证明，每年进行健康检查", .require⟩
theorem cases_ce006ee71984_15 : Cases norm_ce006ee71984_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学前教育机构应当严格执行学前教育机构安全防范和治安保卫工作的规定，制定校园安全、食品安全、车辆安全、卫生防疫等制度和突发事件应急预案，保障学龄前儿童的人身安全。 -/
def norm_ce006ee71984_16 : Norm := ⟨"学前教育机构", "严格执行学前教育机构安全防范和治安保卫工作的规定，制定校园安全、食品安全、车辆安全、卫生防疫等制度和突发事件应急预案，保障学龄前儿童的人身安全", .require⟩
theorem cases_ce006ee71984_16 : Cases norm_ce006ee71984_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　学前教育机构应当建立儿童健康档案，按照规定对在学儿童组织体检。 -/
def norm_ce006ee71984_17 : Norm := ⟨"学前教育机构", "建立儿童健康档案，按照规定对在学儿童组织体检", .require⟩
theorem cases_ce006ee71984_17 : Cases norm_ce006ee71984_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　任何单位和个人不得侵占、损坏学前教育设施或者擅自改变其用途。 -/
def norm_ce006ee71984_22 : Norm := ⟨"任何单位和个人", "侵占、损坏学前教育设施或者擅自改变其用途", .forbid⟩
theorem cases_ce006ee71984_22 : Cases norm_ce006ee71984_22 .opposed .aligned := prohibition _ _

/- 原文节选　第二十三条　县（区）人事和编制机关应当根据公办学前教育机构办学规模，按照省规定标准核定编制，配齐配足保育教育人员。 -/
def norm_ce006ee71984_23 : Norm := ⟨"县（区）人事和编制机关", "根据公办学前教育机构办学规模，按照省规定标准核定编制，配齐配足保育教育人员", .require⟩
theorem cases_ce006ee71984_23 : Cases norm_ce006ee71984_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县（区）人民政府应当通过购买服务、补助租金、以奖代补、派驻公办教师等优惠政策，支持民办学前教育机构提供普惠性服务。 -/
def norm_ce006ee71984_30 : Norm := ⟨"县（区）人民政府", "通过购买服务、补助租金、以奖代补、派驻公办教师等优惠政策，支持民办学前教育机构提供普惠性服务", .require⟩
theorem cases_ce006ee71984_30 : Cases norm_ce006ee71984_30 .aligned .opposed := obligation _ _

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
-/
/- 原文节选　第四条　市人民政府应当加强寿州古城保护工作的领导。 -/
def norm_946d9b13395d_4 : Norm := ⟨"市人民政府", "加强寿州古城保护工作的领导", .require⟩
theorem cases_946d9b13395d_4 : Cases norm_946d9b13395d_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　寿县人民政府应当对在寿州古城保护工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰奖励。 -/
def norm_946d9b13395d_6 : Norm := ⟨"寿县人民政府", "对在寿州古城保护工作中做出显著成绩的单位和个人，按照国家和省有关规定给予表彰奖励", .require⟩
theorem cases_946d9b13395d_6 : Cases norm_946d9b13395d_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　寿县人民政府应当依法编制和完善《寿县历史文化名城保护规划》《寿县历史城区控制性详细规划》，并向社会公布。 -/
def norm_946d9b13395d_9 : Norm := ⟨"寿县人民政府", "依法编制和完善《寿县历史文化名城保护规划》《寿县历史城区控制性详细规划》，并向社会公布", .require⟩
theorem cases_946d9b13395d_9 : Cases norm_946d9b13395d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　寿县人民政府应当统筹寿州古城保护范围内的经营业态，发布鼓励和限制经营的项目目录，合理安排市场布局，重点发展具有地域文化特色的产业。 -/
def norm_946d9b13395d_22 : Norm := ⟨"寿县人民政府", "统筹寿州古城保护范围内的经营业态，发布鼓励和限制经营的项目目录，合理安排市场布局，重点发展具有地域文化特色的产业", .require⟩
theorem cases_946d9b13395d_22 : Cases norm_946d9b13395d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　寿县人民政府应当制定优惠政策，鼓励社会组织和个人按照《寿县历史城区控制性详细规划》规定，参与历史文化街区的修缮。 -/
def norm_946d9b13395d_24 : Norm := ⟨"寿县人民政府", "制定优惠政策，鼓励社会组织和个人按照《寿县历史城区控制性详细规划》规定，参与历史文化街区的修缮", .require⟩
theorem cases_946d9b13395d_24 : Cases norm_946d9b13395d_24 .aligned .opposed := obligation _ _

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
-/
/- 原文节选　第九条　市城乡建设行政主管部门应当根据经济社会发展需要和城市总体规划，会同城乡规划等部门拟订市政设施专业规划，经依法批准后执行。 -/
def norm_060a05c4725d_9 : Norm := ⟨"市城乡建设行政主管部门", "根据经济社会发展需要和城市总体规划，会同城乡规划等部门拟订市政设施专业规划，经依法批准后执行", .require⟩
theorem cases_060a05c4725d_9 : Cases norm_060a05c4725d_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　任何单位和个人不得擅自占用城市道路、桥涵。 -/
def norm_060a05c4725d_24 : Norm := ⟨"任何单位和个人", "擅自占用城市道路、桥涵", .forbid⟩
theorem cases_060a05c4725d_24 : Cases norm_060a05c4725d_24 .opposed .aligned := prohibition _ _

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
-/
/- 原文节选　第七条　市生态环境主管部门应当会同有关部门确定并公布本年度重点扬尘污染源，对被列为重点扬尘污染源的单位实行重点监管。 -/
def norm_a2f3a4273e43_7 : Norm := ⟨"市生态环境主管部门", "会同有关部门确定并公布本年度重点扬尘污染源，对被列为重点扬尘污染源的单位实行重点监管", .require⟩
theorem cases_a2f3a4273e43_7 : Cases norm_a2f3a4273e43_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　市生态环境主管部门应当建立扬尘污染环境监测网络，科学设置监测点，定期向社会发布扬尘污染信息。 -/
def norm_a2f3a4273e43_8 : Norm := ⟨"市生态环境主管部门", "建立扬尘污染环境监测网络，科学设置监测点，定期向社会发布扬尘污染信息", .require⟩
theorem cases_a2f3a4273e43_8 : Cases norm_a2f3a4273e43_8 .aligned .opposed := obligation _ _

/- 原文节选　第十条　企业事业单位和其他生产经营者应当自觉履行扬尘污染防治义务，采取有效措施防止、减少扬尘污染，对污染所造成的损害依法承担责任。 -/
def norm_a2f3a4273e43_10 : Norm := ⟨"企业事业单位和其他生产经营者", "自觉履行扬尘污染防治义务，采取有效措施防止、减少扬尘污染，对污染所造成的损害依法承担责任", .require⟩
theorem cases_a2f3a4273e43_10 : Cases norm_a2f3a4273e43_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　施工单位应当制定并落实具体的施工扬尘污染防治实施方案，在施工现场出入口公示扬尘污染防治措施、责任主体及责任人、环保监督员、扬尘监管主管部门等有关信息，接受社会和公众监督。 -/
def norm_a2f3a4273e43_12 : Norm := ⟨"施工单位", "制定并落实具体的施工扬尘污染防治实施方案，在施工现场出入口公示扬尘污染防治措施、责任主体及责任人、环保监督员、扬尘监管主管部门等有关信息，接受社会和公众监督", .require⟩
theorem cases_a2f3a4273e43_12 : Cases norm_a2f3a4273e43_12 .aligned .opposed := obligation _ _

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
-/
/- 原文节选　第四条　各级人民政府应当加强拥军优属工作，保持与驻淮部队的密切联系，建立军地联席会议、联络员等制度。 -/
def norm_1733519e77a0_4 : Norm := ⟨"各级人民政府", "加强拥军优属工作，保持与驻淮部队的密切联系，建立军地联席会议、联络员等制度", .require⟩
theorem cases_1733519e77a0_4 : Cases norm_1733519e77a0_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当将支持国防和部队建设纳入国民经济和社会发展规划，配合部队完成训练演习、战备执勤、科学试验和抢险救灾等多样化军事任务。 -/
def norm_1733519e77a0_7 : Norm := ⟨"各级人民政府", "将支持国防和部队建设纳入国民经济和社会发展规划，配合部队完成训练演习、战备执勤、科学试验和抢险救灾等多样化军事任务", .require⟩
theorem cases_1733519e77a0_7 : Cases norm_1733519e77a0_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府应当采取有效措施保护军事设施，维护军人的合法权益。 -/
def norm_1733519e77a0_8 : Norm := ⟨"各级人民政府", "采取有效措施保护军事设施，维护军人的合法权益", .require⟩
theorem cases_1733519e77a0_8 : Cases norm_1733519e77a0_8 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　有关部门和机构应当为现役军人免费提供法律咨询服务。 -/
def norm_1733519e77a0_19 : Norm := ⟨"有关部门和机构", "为现役军人免费提供法律咨询服务", .require⟩
theorem cases_1733519e77a0_19 : Cases norm_1733519e77a0_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当做好部队离退休干部接收工作，落实其相关政治、生活待遇。 -/
def norm_1733519e77a0_28 : Norm := ⟨"各级人民政府", "做好部队离退休干部接收工作，落实其相关政治、生活待遇", .require⟩
theorem cases_1733519e77a0_28 : Cases norm_1733519e77a0_28 .aligned .opposed := obligation _ _

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
-/
/- 原文节选　第六条　公民应当自觉遵守市民文明公约、村规民约、业主公约、学生守则及其他有关行为规范，尊重公序良俗，积极参与文明行为促进工作。 -/
def norm_8331c10064b1_6 : Norm := ⟨"公民", "自觉遵守市民文明公约、村规民约、业主公约、学生守则及其他有关行为规范，尊重公序良俗，积极参与文明行为促进工作", .require⟩
theorem cases_8331c10064b1_6 : Cases norm_8331c10064b1_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　公民应当做到爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献。 -/
def norm_8331c10064b1_7 : Norm := ⟨"公民", "做到爱国守法、明礼诚信、团结友善、勤俭自强、敬业奉献", .require⟩
theorem cases_8331c10064b1_7 : Cases norm_8331c10064b1_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　教育行政部门和教育机构应当开展文明行为、文明礼仪教育，将文明行为教育纳入学生德育系列教育，培养文明习惯。 -/
def norm_8331c10064b1_20 : Norm := ⟨"教育行政部门和教育机构", "开展文明行为、文明礼仪教育，将文明行为教育纳入学生德育系列教育，培养文明习惯", .require⟩
theorem cases_8331c10064b1_20 : Cases norm_8331c10064b1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　公安机关交通管理部门应当加强交通出行文明行为宣传，建设实时、全覆盖的道路监控系统，实现城市道路交通管理执法的常态化，及时依法查处交通违法行为。 -/
def norm_8331c10064b1_21 : Norm := ⟨"公安机关交通管理部门", "加强交通出行文明行为宣传，建设实时、全覆盖的道路监控系统，实现城市道路交通管理执法的常态化，及时依法查处交通违法行为", .require⟩
theorem cases_8331c10064b1_21 : Cases norm_8331c10064b1_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　城市管理部门应当加强对城市管理中带有普遍性、经常性的不文明行为的监督管理，及时依法查处破坏市容环境、损坏公共设施、损毁绿地等违法行为。 -/
def norm_8331c10064b1_22 : Norm := ⟨"城市管理部门", "加强对城市管理中带有普遍性、经常性的不文明行为的监督管理，及时依法查处破坏市容环境、损坏公共设施、损毁绿地等违法行为", .require⟩
theorem cases_8331c10064b1_22 : Cases norm_8331c10064b1_22 .aligned .opposed := obligation _ _

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
-/
/- 原文节选　第二十条　交通运输管理部门应当将机动车排放污染防治纳入对车辆营运、机动车维修的监督管理内容，对运输企业超标排放车辆监督维修，加强对机动车维修单位排放污染控制装置维修活动的监督管理。 -/
def norm_f7d4b1485ddf_20 : Norm := ⟨"交通运输管理部门", "将机动车排放污染防治纳入对车辆营运、机动车维修的监督管理内容，对运输企业超标排放车辆监督维修，加强对机动车维修单位排放污染控制装置维修活动的监督管理", .require⟩
theorem cases_f7d4b1485ddf_20 : Cases norm_f7d4b1485ddf_20 .aligned .opposed := obligation _ _

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
-/
/- 原文节选　第十四条　取水单位和个人应当依照国家技术标准安装计量设施，保证计量设施正常运行，并按照规定填报取水统计报表。 -/
def norm_7faa80535d7c_14 : Norm := ⟨"取水单位和个人", "依照国家技术标准安装计量设施，保证计量设施正常运行，并按照规定填报取水统计报表", .require⟩
theorem cases_7faa80535d7c_14 : Cases norm_7faa80535d7c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　取水单位和个人应当按照经批准的年度取水计划取水。 -/
def norm_7faa80535d7c_15 : Norm := ⟨"取水单位和个人", "按照经批准的年度取水计划取水", .require⟩
theorem cases_7faa80535d7c_15 : Cases norm_7faa80535d7c_15 .aligned .opposed := obligation _ _

/- 《淮南市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dca3b71b6d
-/
/- 原文节选　第五条　各级人民政府应当将法治宣传教育工作纳入国民经济和社会发展规划，制定法治宣传教育规划，健全法治宣传教育工作机构，加强对法治宣传教育工作的组织领导。 -/
def norm_ab71613475ed_5 : Norm := ⟨"各级人民政府", "将法治宣传教育工作纳入国民经济和社会发展规划，制定法治宣传教育规划，健全法治宣传教育工作机构，加强对法治宣传教育工作的组织领导", .require⟩
theorem cases_ab71613475ed_5 : Cases norm_ab71613475ed_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各类国家工作人员培训机构应当将法治教育纳入培训考核内容。 -/
def norm_ab71613475ed_10 : Norm := ⟨"各类国家工作人员培训机构", "将法治教育纳入培训考核内容", .require⟩
theorem cases_ab71613475ed_10 : Cases norm_ab71613475ed_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　教育行政部门应当按照国家有关规定将法治宣传教育列入学校教学计划和学期测试内容，保证学校法治教育课时、教材、师资、经费的落实。 -/
def norm_ab71613475ed_12 : Norm := ⟨"教育行政部门", "按照国家有关规定将法治宣传教育列入学校教学计划和学期测试内容，保证学校法治教育课时、教材、师资、经费的落实", .require⟩
theorem cases_ab71613475ed_12 : Cases norm_ab71613475ed_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　各级人民政府应当加强法律服务体系建设，发挥司法行政服务中心、司法行政服务站、司法行政工作室等公共法律服务平台的法治宣传功能。 -/
def norm_ab71613475ed_15 : Norm := ⟨"各级人民政府", "加强法律服务体系建设，发挥司法行政服务中心、司法行政服务站、司法行政工作室等公共法律服务平台的法治宣传功能", .require⟩
theorem cases_ab71613475ed_15 : Cases norm_ab71613475ed_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县（区）人民政府应当加强法治文化广场建设，完善管理制度，定期更新法治宣传教育内容，广泛开展直观、形象的法治宣传教育。 -/
def norm_ab71613475ed_22 : Norm := ⟨"县（区）人民政府", "加强法治文化广场建设，完善管理制度，定期更新法治宣传教育内容，广泛开展直观、形象的法治宣传教育", .require⟩
theorem cases_ab71613475ed_22 : Cases norm_ab71613475ed_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　司法行政部门应当指导有关单位在校外活动中心、强制隔离戒毒所、看守所等场所建立法治宣传教育基地或者站点，健全运转机制，经常性开展针对青少年等重点普法对象的法治宣传教育活动。 -/
def norm_ab71613475ed_23 : Norm := ⟨"司法行政部门", "指导有关单位在校外活动中心、强制隔离戒毒所、看守所等场所建立法治宣传教育基地或者站点，健全运转机制，经常性开展针对青少年等重点普法对象的法治宣传教育活动", .require⟩
theorem cases_ab71613475ed_23 : Cases norm_ab71613475ed_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　司法行政部门应当会同有关部门研究、宣传《淮南子》等法治文化思想，以少儿文艺、动漫、卡通形象和其他人民群众喜闻乐见的形式传播现代法治精神，塑造具有地方特色的法治文化品牌。 -/
def norm_ab71613475ed_25 : Norm := ⟨"司法行政部门", "会同有关部门研究、宣传《淮南子》等法治文化思想，以少儿文艺、动漫、卡通形象和其他人民群众喜闻乐见的形式传播现代法治精神，塑造具有地方特色的法治文化品牌", .require⟩
theorem cases_ab71613475ed_25 : Cases norm_ab71613475ed_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　司法行政部门应当会同有关部门运用现代信息技术构建立体化的法治宣传、法治文化传播体系，运用互联网、手机报等新媒体发布法治宣传教育信息，开展法治宣传教育。 -/
def norm_ab71613475ed_26 : Norm := ⟨"司法行政部门", "会同有关部门运用现代信息技术构建立体化的法治宣传、法治文化传播体系，运用互联网、手机报等新媒体发布法治宣传教育信息，开展法治宣传教育", .require⟩
theorem cases_ab71613475ed_26 : Cases norm_ab71613475ed_26 .aligned .opposed := obligation _ _

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
-/
/- 原文节选　第六条　淮南牛肉汤行业社会组织应当加强行业自律，建立健全行业规范，引导和督促淮南牛肉汤生产经营主体合规经营、公平竞争，推动行业诚信建设，建立技术交流平台，提高行业技术水平。 -/
def norm_ee3e9f77467a_6 : Norm := ⟨"淮南牛肉汤行业社会组织", "加强行业自律，建立健全行业规范，引导和督促淮南牛肉汤生产经营主体合规经营、公平竞争，推动行业诚信建设，建立技术交流平台，提高行业技术水平", .require⟩
theorem cases_ee3e9f77467a_6 : Cases norm_ee3e9f77467a_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市场监督管理部门应当加强对淮南牛肉汤预包装产品包装和标识标签的监督管理。 -/
def norm_ee3e9f77467a_12 : Norm := ⟨"市场监督管理部门", "加强对淮南牛肉汤预包装产品包装和标识标签的监督管理", .require⟩
theorem cases_ee3e9f77467a_12 : Cases norm_ee3e9f77467a_12 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　商务部门应当组织淮南牛肉汤生产经营主体参与老字号认定，同时做好已认定老字号的品牌保护工作。 -/
def norm_ee3e9f77467a_26 : Norm := ⟨"商务部门", "组织淮南牛肉汤生产经营主体参与老字号认定，同时做好已认定老字号的品牌保护工作", .require⟩
theorem cases_ee3e9f77467a_26 : Cases norm_ee3e9f77467a_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市场监督管理部门应当会同有关部门加强对淮南牛肉汤品牌的保护，依法查处生产、销售假冒伪劣产品等损害淮南牛肉汤品牌的行为，推动开展跨区域执法协作，保护淮南牛肉汤的品牌权益。 -/
def norm_ee3e9f77467a_28 : Norm := ⟨"市场监督管理部门", "会同有关部门加强对淮南牛肉汤品牌的保护，依法查处生产、销售假冒伪劣产品等损害淮南牛肉汤品牌的行为，推动开展跨区域执法协作，保护淮南牛肉汤的品牌权益", .require⟩
theorem cases_ee3e9f77467a_28 : Cases norm_ee3e9f77467a_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市人民政府应当推动淮南牛肉汤产业标准化建设，建立健全淮南牛肉汤全产业链标准体系。 -/
def norm_ee3e9f77467a_30 : Norm := ⟨"市人民政府", "推动淮南牛肉汤产业标准化建设，建立健全淮南牛肉汤全产业链标准体系", .require⟩
theorem cases_ee3e9f77467a_30 : Cases norm_ee3e9f77467a_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　科学技术部门应当支持淮南牛肉汤产业科技创新和技术研发，加强产业关键技术攻关与资金投入，通过科技项目支持，推进淮南牛肉汤产业技术升级。 -/
def norm_ee3e9f77467a_35 : Norm := ⟨"科学技术部门", "支持淮南牛肉汤产业科技创新和技术研发，加强产业关键技术攻关与资金投入，通过科技项目支持，推进淮南牛肉汤产业技术升级", .require⟩
theorem cases_ee3e9f77467a_35 : Cases norm_ee3e9f77467a_35 .aligned .opposed := obligation _ _

/- 《淮南市燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f610b6a612bc
-/
/- 原文节选　第三条　市人民政府应当加强烟花爆竹安全管理工作，建立燃放烟花爆竹安全管理联席会议制度，强化联防联控长效工作机制，完善燃放烟花爆竹安全管理工作责任制以及考核问责机制，并将燃放烟花爆竹安全管理作为创建文明城市、文明单位和社会治安综合治理的内容，纳入政府目标管理绩效考核。 -/
def norm_6401aaf6b1db_3 : Norm := ⟨"市人民政府", "加强烟花爆竹安全管理工作，建立燃放烟花爆竹安全管理联席会议制度，强化联防联控长效工作机制，完善燃放烟花爆竹安全管理工作责任制以及考核问责机制，并将燃放烟花爆竹安全管理作为创建文明城市、文明单位和社会治安综合治理的内容，纳入政府目标管理绩效考核", .require⟩
theorem cases_6401aaf6b1db_3 : Cases norm_6401aaf6b1db_3 .aligned .opposed := obligation _ _

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
-/
/- 原文节选　第四条　各级人民政府应当加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划及目标考核，并将爱国卫生工作经费依法列入财政预算，促进爱国卫生工作与经济发展和社会进步相适应。 -/
def norm_0af7a851c4f7_4 : Norm := ⟨"各级人民政府", "加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划及目标考核，并将爱国卫生工作经费依法列入财政预算，促进爱国卫生工作与经济发展和社会进步相适应", .require⟩
theorem cases_0af7a851c4f7_4 : Cases norm_0af7a851c4f7_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当大力宣传倡导文明健康、绿色环保生活方式，结合爱国卫生月和卫生主题日等活动，推动健康文化进镇村、社区、机关、企业、学校、家庭等。 -/
def norm_0af7a851c4f7_11 : Norm := ⟨"各级人民政府", "大力宣传倡导文明健康、绿色环保生活方式，结合爱国卫生月和卫生主题日等活动，推动健康文化进镇村、社区、机关、企业、学校、家庭等", .require⟩
theorem cases_0af7a851c4f7_11 : Cases norm_0af7a851c4f7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　卫生健康主管部门应当加强对传染病、慢性非传染性疾病、意外伤害预防知识的宣传和技能的培训，注重发挥中医药在疾病预防、养生保健、康复服务中的独特作用。 -/
def norm_0af7a851c4f7_12 : Norm := ⟨"卫生健康主管部门", "加强对传染病、慢性非传染性疾病、意外伤害预防知识的宣传和技能的培训，注重发挥中医药在疾病预防、养生保健、康复服务中的独特作用", .require⟩
theorem cases_0af7a851c4f7_12 : Cases norm_0af7a851c4f7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　心理健康服务机构和精神卫生医疗机构应当加强心理健康科普宣传和精神卫生教育，传播自尊自信、理性平和、乐观积极的理念。 -/
def norm_0af7a851c4f7_13 : Norm := ⟨"心理健康服务机构和精神卫生医疗机构", "加强心理健康科普宣传和精神卫生教育，传播自尊自信、理性平和、乐观积极的理念", .require⟩
theorem cases_0af7a851c4f7_13 : Cases norm_0af7a851c4f7_13 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　各级人民政府应当全面推进城乡环境卫生综合整治，建立健全环境卫生管理长效机制，以老旧小区、城中村、城乡结合部、集贸市场、车站码头、背街小巷、建设工地等为重点，提升环境卫生网格化、精细化、规范化管理水平。 -/
def norm_0af7a851c4f7_17 : Norm := ⟨"各级人民政府", "全面推进城乡环境卫生综合整治，建立健全环境卫生管理长效机制，以老旧小区、城中村、城乡结合部、集贸市场、车站码头、背街小巷、建设工地等为重点，提升环境卫生网格化、精细化、规范化管理水平", .require⟩
theorem cases_0af7a851c4f7_17 : Cases norm_0af7a851c4f7_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当完善城乡生活垃圾处理、医疗废物处理和污水处置等设施规划建设，实行生活垃圾分类投放、分类收集、分类运输、分类处理，实施资源化利用和无害化处理。 -/
def norm_0af7a851c4f7_18 : Norm := ⟨"各级人民政府", "完善城乡生活垃圾处理、医疗废物处理和污水处置等设施规划建设，实行生活垃圾分类投放、分类收集、分类运输、分类处理，实施资源化利用和无害化处理", .require⟩
theorem cases_0af7a851c4f7_18 : Cases norm_0af7a851c4f7_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当加强饮用水质量监督以及饮用水卫生设施的建设、维护和管理，推进城市供水管网向农村延伸，保障饮用水安全。 -/
def norm_0af7a851c4f7_19 : Norm := ⟨"各级人民政府", "加强饮用水质量监督以及饮用水卫生设施的建设、维护和管理，推进城市供水管网向农村延伸，保障饮用水安全", .require⟩
theorem cases_0af7a851c4f7_19 : Cases norm_0af7a851c4f7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　各级人民政府应当在人员密集的场所和农村居住集中的区域配套建设公共卫生厕所并加强管理维护，推进农村户用厕所建设和改造，逐步扩大农村厕所粪污无害化处理和资源化利用覆盖面。 -/
def norm_0af7a851c4f7_20 : Norm := ⟨"各级人民政府", "在人员密集的场所和农村居住集中的区域配套建设公共卫生厕所并加强管理维护，推进农村户用厕所建设和改造，逐步扩大农村厕所粪污无害化处理和资源化利用覆盖面", .require⟩
theorem cases_0af7a851c4f7_20 : Cases norm_0af7a851c4f7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　各级人民政府应当开展以环境治理为主、药物控制为辅的病媒生物预防控制工作，根据老鼠、苍蝇、蚊子、蟑螂等病媒生物的孳生、消长规律，制定病媒生物预防控制工作计划，定期统一开展环境卫生整治、病媒生物消杀和孳生地治理等活动，加强病媒生物监测和预防控制效果评估。 -/
def norm_0af7a851c4f7_21 : Norm := ⟨"各级人民政府", "开展以环境治理为主、药物控制为辅的病媒生物预防控制工作，根据老鼠、苍蝇、蚊子、蟑螂等病媒生物的孳生、消长规律，制定病媒生物预防控制工作计划，定期统一开展环境卫生整治、病媒生物消杀和孳生地治理等活动，加强病媒生物监测和预防控制效果评估", .require⟩
theorem cases_0af7a851c4f7_21 : Cases norm_0af7a851c4f7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当开展多种形式的吸烟危害和公共场所控烟宣传教育，依法履行相关监督管理职责。 -/
def norm_0af7a851c4f7_23 : Norm := ⟨"各级人民政府", "开展多种形式的吸烟危害和公共场所控烟宣传教育，依法履行相关监督管理职责", .require⟩
theorem cases_0af7a851c4f7_23 : Cases norm_0af7a851c4f7_23 .aligned .opposed := obligation _ _

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
-/
/- 原文节选　第五条　市场监督管理部门应当加强电梯安全知识的宣传教育，增强公众安全意识和自我保护能力。 -/
def norm_36bb9d6bc32e_5 : Norm := ⟨"市场监督管理部门", "加强电梯安全知识的宣传教育，增强公众安全意识和自我保护能力", .require⟩
theorem cases_36bb9d6bc32e_5 : Cases norm_36bb9d6bc32e_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　电梯行业协会应当建立行业自律机制，组织开展电梯安全培训和咨询，协助市场监督管理部门推进行业诚信体系建设，提高行业服务和安全管理水平。 -/
def norm_36bb9d6bc32e_6 : Norm := ⟨"电梯行业协会", "建立行业自律机制，组织开展电梯安全培训和咨询，协助市场监督管理部门推进行业诚信体系建设，提高行业服务和安全管理水平", .require⟩
theorem cases_36bb9d6bc32e_6 : Cases norm_36bb9d6bc32e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　建设工程设计单位应当根据建筑物的使用功能，按照规定和标准设计电梯井道、底坑、机房和层站等建筑结构，并提出电梯选型配置的意见。 -/
def norm_36bb9d6bc32e_7 : Norm := ⟨"建设工程设计单位", "根据建筑物的使用功能，按照规定和标准设计电梯井道、底坑、机房和层站等建筑结构，并提出电梯选型配置的意见", .require⟩
theorem cases_36bb9d6bc32e_7 : Cases norm_36bb9d6bc32e_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市场监督管理部门应当建立电梯安全监督管理档案，记录监督检查、行政处罚等情况，并向相关部门通报。 -/
def norm_36bb9d6bc32e_22 : Norm := ⟨"市场监督管理部门", "建立电梯安全监督管理档案，记录监督检查、行政处罚等情况，并向相关部门通报", .require⟩
theorem cases_36bb9d6bc32e_22 : Cases norm_36bb9d6bc32e_22 .aligned .opposed := obligation _ _

/- 《淮南市舜耕山风景区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1f5fcbdf1dd1
-/
/- 原文节选　第七条　林业行政主管部门应当会同公安、民政、自然资源和规划、生态环境、城市管理等部门建立联合执法机制，定期开展联合执法。 -/
def norm_3b54be59c4c1_7 : Norm := ⟨"林业行政主管部门", "会同公安、民政、自然资源和规划、生态环境、城市管理等部门建立联合执法机制，定期开展联合执法", .require⟩
theorem cases_3b54be59c4c1_7 : Cases norm_3b54be59c4c1_7 .aligned .opposed := obligation _ _

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
-/
/- 原文节选　第三条　各级人民政府应当实行道路交通安全防范责任制和道路交通事故责任追究制，建立道路交通安全协调机制，履行道路交通安全社会化管理职责。 -/
def norm_1310f342a142_3 : Norm := ⟨"各级人民政府", "实行道路交通安全防范责任制和道路交通事故责任追究制，建立道路交通安全协调机制，履行道路交通安全社会化管理职责", .require⟩
theorem cases_1310f342a142_3 : Cases norm_1310f342a142_3 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　农业机械主管部门应当和公安机关交通管理部门建立拖拉机以及驾驶人的登记、检验、考试、发证、交通违法和交通事故处理等信息互通机制。 -/
def norm_1310f342a142_18 : Norm := ⟨"农业机械主管部门", "和公安机关交通管理部门建立拖拉机以及驾驶人的登记、检验、考试、发证、交通违法和交通事故处理等信息互通机制", .require⟩
theorem cases_1310f342a142_18 : Cases norm_1310f342a142_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府应当优先发展公共交通。 -/
def norm_1310f342a142_24 : Norm := ⟨"市人民政府", "优先发展公共交通", .require⟩
theorem cases_1310f342a142_24 : Cases norm_1310f342a142_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　任何单位和个人不得在道路上实施打谷晒场、晾晒物品、堆物作业、商品贸易、商业宣传和其他妨碍道路交通安全的行为。 -/
def norm_1310f342a142_27 : Norm := ⟨"任何单位和个人", "在道路上实施打谷晒场、晾晒物品、堆物作业、商品贸易、商业宣传和其他妨碍道路交通安全的行为", .forbid⟩
theorem cases_1310f342a142_27 : Cases norm_1310f342a142_27 .opposed .aligned := prohibition _ _

/- 原文节选　第三十八条　公安机关交通管理部门应当会同城乡建设行政主管部门和市容行政主管部门在城市道路范围内施划停车泊位，设置交通标志、标线，明示停车泊位的使用时间。 -/
def norm_1310f342a142_38 : Norm := ⟨"公安机关交通管理部门", "会同城乡建设行政主管部门和市容行政主管部门在城市道路范围内施划停车泊位，设置交通标志、标线，明示停车泊位的使用时间", .require⟩
theorem cases_1310f342a142_38 : Cases norm_1310f342a142_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　公安机关交通管理部门应当会同交通运输行政主管部门在主要道路两侧、车站、码头、旅游景点等公共场所设置免费的出租汽车停车候客或者上下站点。 -/
def norm_1310f342a142_41 : Norm := ⟨"公安机关交通管理部门", "会同交通运输行政主管部门在主要道路两侧、车站、码头、旅游景点等公共场所设置免费的出租汽车停车候客或者上下站点", .require⟩
theorem cases_1310f342a142_41 : Cases norm_1310f342a142_41 .aligned .opposed := obligation _ _

end LocalLaw.Duty
