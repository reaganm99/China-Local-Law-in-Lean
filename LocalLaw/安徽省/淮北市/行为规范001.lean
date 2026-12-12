import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
-/
/- 原文节选　第三条　各级人民政府应当加强对优化营商环境工作的组织领导，完善政策措施，健全工作机制，及时协调、解决优化营商环境工作中的重大问题。 -/
def norm_10063d1d9c6d_3 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，完善政策措施，健全工作机制，及时协调、解决优化营商环境工作中的重大问题", .require⟩
theorem cases_10063d1d9c6d_3 : Cases norm_10063d1d9c6d_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府和县级以上人民政府有关部门应当构建亲清新型政商关系，通过企业家接待日、开展访企解难活动等多种方式，倾听市场主体的反映和诉求，帮助解决生产经营中遇到的难题。 -/
def norm_10063d1d9c6d_5 : Norm := ⟨"各级人民政府和县级以上人民政府有关部门", "构建亲清新型政商关系，通过企业家接待日、开展访企解难活动等多种方式，倾听市场主体的反映和诉求，帮助解决生产经营中遇到的难题", .require⟩
theorem cases_10063d1d9c6d_5 : Cases norm_10063d1d9c6d_5 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　有关部门应当在政府门户网站公布依法确需保留的证明事项清单，列明设定依据、索要单位、开具单位、办理指南等。 -/
def norm_10063d1d9c6d_21 : Norm := ⟨"有关部门", "在政府门户网站公布依法确需保留的证明事项清单，列明设定依据、索要单位、开具单位、办理指南等", .require⟩
theorem cases_10063d1d9c6d_21 : Cases norm_10063d1d9c6d_21 .aligned .opposed := obligation _ _

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
-/
/- 原文节选　第四条　市人民代表大会及其常务委员会应当对立法工作统筹安排，加强组织协调，充分发挥在立法工作中的主导作用。 -/
def norm_fd452a2f425b_4 : Norm := ⟨"市人民代表大会及其常务委员会", "对立法工作统筹安排，加强组织协调，充分发挥在立法工作中的主导作用", .require⟩
theorem cases_fd452a2f425b_4 : Cases norm_fd452a2f425b_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市人民代表大会常务委员会法制工作委员会应当在每届任期第一年编制立法规划草案，在每年第三季度拟订下一年度立法计划草案，经常务委员会主任会议研究通过后，印发常务委员会组成人员，向社会公布，并报省人民代表大会常务委员会。 -/
def norm_fd452a2f425b_5 : Norm := ⟨"市人民代表大会常务委员会法制工作委员会", "在每届任期第一年编制立法规划草案，在每年第三季度拟订下一年度立法计划草案，经常务委员会主任会议研究通过后，印发常务委员会组成人员，向社会公布，并报省人民代表大会常务委员会", .require⟩
theorem cases_fd452a2f425b_5 : Cases norm_fd452a2f425b_5 .aligned .opposed := obligation _ _

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
-/
/- 原文节选　第九条　市住房和城乡建设主管部门应当建立智慧物业管理公共服务平台，推广用于业主决策电子投票、物业管理相关信息公开和物业管理纠纷投诉处理等，提升物业管理服务水平。 -/
def norm_edf1389b5a53_9 : Norm := ⟨"市住房和城乡建设主管部门", "建立智慧物业管理公共服务平台，推广用于业主决策电子投票、物业管理相关信息公开和物业管理纠纷投诉处理等，提升物业管理服务水平", .require⟩
theorem cases_edf1389b5a53_9 : Cases norm_edf1389b5a53_9 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　业主应当按照约定向物业服务人支付物业费。 -/
def norm_edf1389b5a53_27 : Norm := ⟨"业主", "按照约定向物业服务人支付物业费", .require⟩
theorem cases_edf1389b5a53_27 : Cases norm_edf1389b5a53_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　业主应当按照国家、省有关规定交纳专项维修资金。 -/
def norm_edf1389b5a53_37 : Norm := ⟨"业主", "按照国家、省有关规定交纳专项维修资金", .require⟩
theorem cases_edf1389b5a53_37 : Cases norm_edf1389b5a53_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　县（区）人民政府应当建立由住房和城乡建设、城市管理、公安、市场监督管理、消防救援等部门和机构为主体的综合执法服务进小区工作机制和违法行为投诉登记制度，加强物业管理区域内的日常监管和执法联动，依法查处物业管理区域内的违法行为。 -/
def norm_edf1389b5a53_38 : Norm := ⟨"县（区）人民政府", "建立由住房和城乡建设、城市管理、公安、市场监督管理、消防救援等部门和机构为主体的综合执法服务进小区工作机制和违法行为投诉登记制度，加强物业管理区域内的日常监管和执法联动，依法查处物业管理区域内的违法行为", .require⟩
theorem cases_edf1389b5a53_38 : Cases norm_edf1389b5a53_38 .aligned .opposed := obligation _ _

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
-/
/- 原文节选　第十八条　市人民政府应当组织编制相山、龙脊山、南湖、中湖、东湖等风景区和湿地的保护规划，并报市人民代表大会常务委员会备案。 -/
def norm_8f1c9dab5d9a_18 : Norm := ⟨"市人民政府", "组织编制相山、龙脊山、南湖、中湖、东湖等风景区和湿地的保护规划，并报市人民代表大会常务委员会备案", .require⟩
theorem cases_8f1c9dab5d9a_18 : Cases norm_8f1c9dab5d9a_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府应当组织编制濉河、岱河、龙河、龙岱河、闸河等城市水系（水体）及周边景观的整体规划，划定河道管理范围和保护范围，严格控制河流周边的开发建设。 -/
def norm_8f1c9dab5d9a_19 : Norm := ⟨"市人民政府", "组织编制濉河、岱河、龙河、龙岱河、闸河等城市水系（水体）及周边景观的整体规划，划定河道管理范围和保护范围，严格控制河流周边的开发建设", .require⟩
theorem cases_8f1c9dab5d9a_19 : Cases norm_8f1c9dab5d9a_19 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　各级人民政府应当定期对城市、镇、经济开发区（工业园区）的总体规划和控制性详细规划实施情况进行评估，并将实施情况向本级人民代表大会常务委员会或者镇人民代表大会报告，接受监督。 -/
def norm_8f1c9dab5d9a_44 : Norm := ⟨"各级人民政府", "定期对城市、镇、经济开发区（工业园区）的总体规划和控制性详细规划实施情况进行评估，并将实施情况向本级人民代表大会常务委员会或者镇人民代表大会报告，接受监督", .require⟩
theorem cases_8f1c9dab5d9a_44 : Cases norm_8f1c9dab5d9a_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十五条　市人民政府应当建立城乡规划督察员制度，向县人民政府派驻城乡规划督察员。 -/
def norm_8f1c9dab5d9a_45 : Norm := ⟨"市人民政府", "建立城乡规划督察员制度，向县人民政府派驻城乡规划督察员", .require⟩
theorem cases_8f1c9dab5d9a_45 : Cases norm_8f1c9dab5d9a_45 .aligned .opposed := obligation _ _

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
-/
/- 原文节选　第十四条　建设单位应当在排水管道覆土前或者非开挖排水管道投入使用前，委托测绘单位按照全市统一的排水管线（含附属设施）数据入库标准进行竣工测量，并将测量成果提交给城镇排水主管部门。 -/
def norm_2a9b5e9f7e0f_14 : Norm := ⟨"建设单位", "在排水管道覆土前或者非开挖排水管道投入使用前，委托测绘单位按照全市统一的排水管线（含附属设施）数据入库标准进行竣工测量，并将测量成果提交给城镇排水主管部门", .require⟩
theorem cases_2a9b5e9f7e0f_14 : Cases norm_2a9b5e9f7e0f_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　城镇排水主管部门应当加强排水管理工作的数字化建设，建立健全信息动态更新和共享机制，纳入智慧城市建设，实现排水管理评估分析、预测预警、指挥调度的一体化、信息化和智能化。 -/
def norm_2a9b5e9f7e0f_21 : Norm := ⟨"城镇排水主管部门", "加强排水管理工作的数字化建设，建立健全信息动态更新和共享机制，纳入智慧城市建设，实现排水管理评估分析、预测预警、指挥调度的一体化、信息化和智能化", .require⟩
theorem cases_2a9b5e9f7e0f_21 : Cases norm_2a9b5e9f7e0f_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城镇排水主管部门应当建立城镇排水排涝巡查检查制度。 -/
def norm_2a9b5e9f7e0f_25 : Norm := ⟨"城镇排水主管部门", "建立城镇排水排涝巡查检查制度", .require⟩
theorem cases_2a9b5e9f7e0f_25 : Cases norm_2a9b5e9f7e0f_25 .aligned .opposed := obligation _ _

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
-/
/- 原文节选　第二十二条　市人民政府应当依托省养老服务综合信息平台，建立全市统一的智慧养老服务平台，对接餐饮、家政、健康等服务机构，提供养老政策咨询、养老服务供需对接、在线预约支付、服务质量评价等。 -/
def norm_3ac151d1dd43_22 : Norm := ⟨"市人民政府", "依托省养老服务综合信息平台，建立全市统一的智慧养老服务平台，对接餐饮、家政、健康等服务机构，提供养老政策咨询、养老服务供需对接、在线预约支付、服务质量评价等", .require⟩
theorem cases_3ac151d1dd43_22 : Cases norm_3ac151d1dd43_22 .aligned .opposed := obligation _ _

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
-/
/- 原文节选　第六条　市住房和城乡建设行政主管部门应当加强本行政区域内建筑市场各方主体的信用管理工作,实行守信激励和失信惩戒机制。 -/
def norm_0ce9a52758d8_6 : Norm := ⟨"市住房和城乡建设行政主管部门", "加强本行政区域内建筑市场各方主体的信用管理工作,实行守信激励和失信惩戒机制", .require⟩
theorem cases_0ce9a52758d8_6 : Cases norm_0ce9a52758d8_6 .aligned .opposed := obligation _ _

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
-/
/- 原文节选　第六条　广告协会应当加强行业自律，引导会员依法从事广告经营活动，提高户外广告和牌匾标识设计和设置水平。 -/
def norm_5ccb4ed885ae_6 : Norm := ⟨"广告协会", "加强行业自律，引导会员依法从事广告经营活动，提高户外广告和牌匾标识设计和设置水平", .require⟩
theorem cases_5ccb4ed885ae_6 : Cases norm_5ccb4ed885ae_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　城市管理部门应当建立户外广告和牌匾标识信息管理平台，纳入智慧城市管理，方便设置人、利害关系人、社会公众和有关管理部门查询和监督，提高管理效率。 -/
def norm_5ccb4ed885ae_7 : Norm := ⟨"城市管理部门", "建立户外广告和牌匾标识信息管理平台，纳入智慧城市管理，方便设置人、利害关系人、社会公众和有关管理部门查询和监督，提高管理效率", .require⟩
theorem cases_5ccb4ed885ae_7 : Cases norm_5ccb4ed885ae_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县（区）城市管理部门应当会同自然资源和规划部门，根据户外广告和牌匾标识设置规划编制详细规划，经县（区）人民政府批准后公布实施。 -/
def norm_5ccb4ed885ae_9 : Norm := ⟨"县（区）城市管理部门", "会同自然资源和规划部门，根据户外广告和牌匾标识设置规划编制详细规划，经县（区）人民政府批准后公布实施", .require⟩
theorem cases_5ccb4ed885ae_9 : Cases norm_5ccb4ed885ae_9 .aligned .opposed := obligation _ _

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
-/
/- 原文节选　第三十条　党校（行政学院）等干部教育培训机构应当将淮海战役红色主题教育纳入教育必修课程，利用淮海战役红色资源开展现场教学，组织学员到淮海战役旧址、遗址、代表性建筑、纪念设施或者场所开展培训活动。 -/
def norm_d47625cdd606_30 : Norm := ⟨"党校（行政学院）等干部教育培训机构", "将淮海战役红色主题教育纳入教育必修课程，利用淮海战役红色资源开展现场教学，组织学员到淮海战役旧址、遗址、代表性建筑、纪念设施或者场所开展培训活动", .require⟩
theorem cases_d47625cdd606_30 : Cases norm_d47625cdd606_30 .aligned .opposed := obligation _ _

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
-/
/- 原文节选　第六条　各级人民政府和有关部门应当组织开展依法、文明、安全燃放烟花爆竹的宣传教育活动。 -/
def norm_ce0cca7b8e26_6 : Norm := ⟨"各级人民政府和有关部门", "组织开展依法、文明、安全燃放烟花爆竹的宣传教育活动", .require⟩
theorem cases_ce0cca7b8e26_6 : Cases norm_ce0cca7b8e26_6 .aligned .opposed := obligation _ _

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
-/
/- 原文节选　第三条　各级人民政府应当加强对爱国卫生工作的领导，将爱国卫生工作纳入本级国民经济和社会发展规划及目标管理绩效考核体系，工作经费列入同级财政预算，促进爱国卫生工作与经济发展和社会进步相适应。 -/
def norm_3c05686791a6_3 : Norm := ⟨"各级人民政府", "加强对爱国卫生工作的领导，将爱国卫生工作纳入本级国民经济和社会发展规划及目标管理绩效考核体系，工作经费列入同级财政预算，促进爱国卫生工作与经济发展和社会进步相适应", .require⟩
theorem cases_3c05686791a6_3 : Cases norm_3c05686791a6_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当按照城乡统筹的要求，推进农村人居环境整治，建立健全环境卫生管理长效机制。 -/
def norm_3c05686791a6_6 : Norm := ⟨"各级人民政府", "按照城乡统筹的要求，推进农村人居环境整治，建立健全环境卫生管理长效机制", .require⟩
theorem cases_3c05686791a6_6 : Cases norm_3c05686791a6_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市卫生健康主管部门应当制定公共场所自动体外除颤器配置规划，分阶段推广自动体外除颤器的配置及使用，组织自动体外除颤器使用及相关急救技能培训。 -/
def norm_3c05686791a6_10 : Norm := ⟨"市卫生健康主管部门", "制定公共场所自动体外除颤器配置规划，分阶段推广自动体外除颤器的配置及使用，组织自动体外除颤器使用及相关急救技能培训", .require⟩
theorem cases_3c05686791a6_10 : Cases norm_3c05686791a6_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　各级人民政府应当制定老鼠、苍蝇、蚊子、蟑螂等病媒生物预防控制工作计划，适时组织开展病媒生物监测、消杀、治理孳生地等活动。 -/
def norm_3c05686791a6_11 : Norm := ⟨"各级人民政府", "制定老鼠、苍蝇、蚊子、蟑螂等病媒生物预防控制工作计划，适时组织开展病媒生物监测、消杀、治理孳生地等活动", .require⟩
theorem cases_3c05686791a6_11 : Cases norm_3c05686791a6_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　爱卫会成员单位应当组织开展多种形式的控烟宣传教育，依法履行相关监督管理职责，增强全社会营造无烟环境的意识。 -/
def norm_3c05686791a6_13 : Norm := ⟨"爱卫会成员单位", "组织开展多种形式的控烟宣传教育，依法履行相关监督管理职责，增强全社会营造无烟环境的意识", .require⟩
theorem cases_3c05686791a6_13 : Cases norm_3c05686791a6_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当组织开展健康教育和健康促进活动，建立健全健康教育工作网络。 -/
def norm_3c05686791a6_14 : Norm := ⟨"各级人民政府", "组织开展健康教育和健康促进活动，建立健全健康教育工作网络", .require⟩
theorem cases_3c05686791a6_14 : Cases norm_3c05686791a6_14 .aligned .opposed := obligation _ _

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
-/
/- 原文节选　第五条　特种设备安全监督管理部门应当加强电梯安全知识宣传教育，增强公众安全意识和自我保护能力。 -/
def norm_daae9d32e122_5 : Norm := ⟨"特种设备安全监督管理部门", "加强电梯安全知识宣传教育，增强公众安全意识和自我保护能力", .require⟩
theorem cases_daae9d32e122_5 : Cases norm_daae9d32e122_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　电梯生产单位应当保证电梯生产符合电梯安全技术规范及相关标准的要求。 -/
def norm_daae9d32e122_6 : Norm := ⟨"电梯生产单位", "保证电梯生产符合电梯安全技术规范及相关标准的要求", .require⟩
theorem cases_daae9d32e122_6 : Cases norm_daae9d32e122_6 .aligned .opposed := obligation _ _

/- 原文节选　第八条　建设工程设计单位应当按照相关技术规范和标准对电梯安装、运行所涉及的井道、底坑、机房和层站等建筑结构进行合理设计。 -/
def norm_daae9d32e122_8 : Norm := ⟨"建设工程设计单位", "按照相关技术规范和标准对电梯安装、运行所涉及的井道、底坑、机房和层站等建筑结构进行合理设计", .require⟩
theorem cases_daae9d32e122_8 : Cases norm_daae9d32e122_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　电梯维护保养单位应当采用二维码、电子标签等信息化管理手段，加强对维护保养人员和工作过程的管理，对电梯维护保养质量和维护保养行为实施监控，并将监控信息与特种设备安全监督管理部门联网。 -/
def norm_daae9d32e122_29 : Norm := ⟨"电梯维护保养单位", "采用二维码、电子标签等信息化管理手段，加强对维护保养人员和工作过程的管理，对电梯维护保养质量和维护保养行为实施监控，并将监控信息与特种设备安全监督管理部门联网", .require⟩
theorem cases_daae9d32e122_29 : Cases norm_daae9d32e122_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　电梯维护保养单位不得将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包。 -/
def norm_daae9d32e122_30 : Norm := ⟨"电梯维护保养单位", "将业务转包、分包或者以授权、委托、挂靠等方式变相转包、分包", .forbid⟩
theorem cases_daae9d32e122_30 : Cases norm_daae9d32e122_30 .opposed .aligned := prohibition _ _

/- 原文节选　第三十六条　特种设备安全监督管理部门应当按照法律、法规规定，对电梯的生产、经营、使用、维护保养单位和检验检测机构实施监督检查。 -/
def norm_daae9d32e122_36 : Norm := ⟨"特种设备安全监督管理部门", "按照法律、法规规定，对电梯的生产、经营、使用、维护保养单位和检验检测机构实施监督检查", .require⟩
theorem cases_daae9d32e122_36 : Cases norm_daae9d32e122_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市特种设备安全监督管理部门应当每年制定计划，委托第三方对电梯生产、维护保养、检验检测的质量实施监督抽查，并及时向社会通报。 -/
def norm_daae9d32e122_37 : Norm := ⟨"市特种设备安全监督管理部门", "每年制定计划，委托第三方对电梯生产、维护保养、检验检测的质量实施监督抽查，并及时向社会通报", .require⟩
theorem cases_daae9d32e122_37 : Cases norm_daae9d32e122_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　特种设备安全监督管理部门应当建立信用评价制度，定期对电梯生产单位、维护保养单位和检验检测机构进行评价并建立信用档案。 -/
def norm_daae9d32e122_39 : Norm := ⟨"特种设备安全监督管理部门", "建立信用评价制度，定期对电梯生产单位、维护保养单位和检验检测机构进行评价并建立信用档案", .require⟩
theorem cases_daae9d32e122_39 : Cases norm_daae9d32e122_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　市人民政府应当设立电梯安全应急救援专项资金，建立电梯安全应急救援公共服务平台，整合电梯制造单位、维护保养单位、行政救助力量与社会救援力量，统一协调指挥电梯应急救援工作。 -/
def norm_daae9d32e122_41 : Norm := ⟨"市人民政府", "设立电梯安全应急救援专项资金，建立电梯安全应急救援公共服务平台，整合电梯制造单位、维护保养单位、行政救助力量与社会救援力量，统一协调指挥电梯应急救援工作", .require⟩
theorem cases_daae9d32e122_41 : Cases norm_daae9d32e122_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　特种设备安全监督管理部门应当制定电梯事故应急预案。 -/
def norm_daae9d32e122_42 : Norm := ⟨"特种设备安全监督管理部门", "制定电梯事故应急预案", .require⟩
theorem cases_daae9d32e122_42 : Cases norm_daae9d32e122_42 .aligned .opposed := obligation _ _

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
-/
/- 原文节选　第八条　市人民政府应当深化市校合作，根据本市重点产业发展需要与高等院校建立合作关系，建立跨部门联动机制，整合全市科技资源，完善政策支持和要素保障。 -/
def norm_d14acd4ec34f_8 : Norm := ⟨"市人民政府", "深化市校合作，根据本市重点产业发展需要与高等院校建立合作关系，建立跨部门联动机制，整合全市科技资源，完善政策支持和要素保障", .require⟩
theorem cases_d14acd4ec34f_8 : Cases norm_d14acd4ec34f_8 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　国有企业应当建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制。 -/
def norm_d14acd4ec34f_13 : Norm := ⟨"国有企业", "建立健全有利于技术创新的研究开发投入制度、分配制度和考核评价制度，完善激励约束机制", .require⟩
theorem cases_d14acd4ec34f_13 : Cases norm_d14acd4ec34f_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市人民政府应当完善人才政策体系，优化人才发展环境，健全市场化引才机制。 -/
def norm_d14acd4ec34f_14 : Norm := ⟨"市人民政府", "完善人才政策体系，优化人才发展环境，健全市场化引才机制", .require⟩
theorem cases_d14acd4ec34f_14 : Cases norm_d14acd4ec34f_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　利用财政性资金设立的科研机构应当为本市重大发展战略和社会公共利益服务。 -/
def norm_d14acd4ec34f_19 : Norm := ⟨"利用财政性资金设立的科研机构", "为本市重大发展战略和社会公共利益服务", .require⟩
theorem cases_d14acd4ec34f_19 : Cases norm_d14acd4ec34f_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　市人民政府应当积极参与长三角科技创新共同体建设，促进人才、技术、资金等要素自由流动，提高科技成果区域转化效率，推动政策衔接联动、科技创新平台共建、科学技术资源开放共享、科技成果普惠共享。 -/
def norm_d14acd4ec34f_22 : Norm := ⟨"市人民政府", "积极参与长三角科技创新共同体建设，促进人才、技术、资金等要素自由流动，提高科技成果区域转化效率，推动政策衔接联动、科技创新平台共建、科学技术资源开放共享、科技成果普惠共享", .require⟩
theorem cases_d14acd4ec34f_22 : Cases norm_d14acd4ec34f_22 .aligned .opposed := obligation _ _

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
-/
/- 原文节选　第十三条　市人民政府应当将相山森林公园、南湖公园等重要生态区域划定为永久保护绿地，向社会公布，并在显著位置设置告示牌。 -/
def norm_846c0842bf23_13 : Norm := ⟨"市人民政府", "将相山森林公园、南湖公园等重要生态区域划定为永久保护绿地，向社会公布，并在显著位置设置告示牌", .require⟩
theorem cases_846c0842bf23_13 : Cases norm_846c0842bf23_13 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　任何单位和个人不得擅自占用绿地、林地，确需占用或者临时占用绿地、林地的，按照规定程序办理审批手续。 -/
def norm_846c0842bf23_31 : Norm := ⟨"任何单位和个人", "擅自占用绿地、林地，确需占用或者临时占用绿地、林地的，按照规定程序办理审批手续", .forbid⟩
theorem cases_846c0842bf23_31 : Cases norm_846c0842bf23_31 .opposed .aligned := prohibition _ _

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
-/
/- 原文节选　第四条　非机动车相关行业协会应当加强行业自律管理，引导、协调、监督会员单位依法从事生产、销售、维修、回收等经营活动。 -/
def norm_b6fb4ffae0f5_4 : Norm := ⟨"非机动车相关行业协会", "加强行业自律管理，引导、协调、监督会员单位依法从事生产、销售、维修、回收等经营活动", .require⟩
theorem cases_b6fb4ffae0f5_4 : Cases norm_b6fb4ffae0f5_4 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　公安机关交通管理部门应当对申请登记的电动自行车、残疾人机动轮椅车进行查验。 -/
def norm_b6fb4ffae0f5_11 : Norm := ⟨"公安机关交通管理部门", "对申请登记的电动自行车、残疾人机动轮椅车进行查验", .require⟩
theorem cases_b6fb4ffae0f5_11 : Cases norm_b6fb4ffae0f5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　公安机关交通管理部门应当根据道路交通情况，在非机动车道设置相关标志、标线。 -/
def norm_b6fb4ffae0f5_15 : Norm := ⟨"公安机关交通管理部门", "根据道路交通情况，在非机动车道设置相关标志、标线", .require⟩
theorem cases_b6fb4ffae0f5_15 : Cases norm_b6fb4ffae0f5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　城市管理（行政执法）部门应当在公共场所合理设置非机动车停放区域，加强非机动车停放的日常管理。 -/
def norm_b6fb4ffae0f5_19 : Norm := ⟨"城市管理（行政执法）部门", "在公共场所合理设置非机动车停放区域，加强非机动车停放的日常管理", .require⟩
theorem cases_b6fb4ffae0f5_19 : Cases norm_b6fb4ffae0f5_19 .aligned .opposed := obligation _ _

end LocalLaw.Duty
