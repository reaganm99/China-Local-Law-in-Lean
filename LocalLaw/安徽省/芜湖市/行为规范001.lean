import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《芜湖市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410764ce123d
-/
/- 原文节选　第二十条　市人民政府医疗保障部门应当将符合条件的居家养老服务机构内设医疗卫生机构按照规定纳入城乡基本医疗保险定点范围。 -/
def norm_1904fff16654_20 : Norm := ⟨"市人民政府医疗保障部门", "将符合条件的居家养老服务机构内设医疗卫生机构按照规定纳入城乡基本医疗保险定点范围", .require⟩
theorem cases_1904fff16654_20 : Cases norm_1904fff16654_20 .aligned .opposed := obligation _ _

/- 《芜湖市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a3bb8071b14
-/
/- 原文节选　第八条　公民应当遵纪守法、明礼尚德，做到爱国、敬业、诚信、友善，遵守文明行为规范，践行社会公德、职业道德、家庭美德，提升个人品德。 -/
def norm_aa450d498e0e_8 : Norm := ⟨"公民", "遵纪守法、明礼尚德，做到爱国、敬业、诚信、友善，遵守文明行为规范，践行社会公德、职业道德、家庭美德，提升个人品德", .require⟩
theorem cases_aa450d498e0e_8 : Cases norm_aa450d498e0e_8 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　学校应当开展文明行为、文明礼仪教育，促进学生养成文明行为习惯，并治理校园内的不文明行为。 -/
def norm_aa450d498e0e_16 : Norm := ⟨"学校", "开展文明行为、文明礼仪教育，促进学生养成文明行为习惯，并治理校园内的不文明行为", .require⟩
theorem cases_aa450d498e0e_16 : Cases norm_aa450d498e0e_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　行政机关及其工作人员应当做到文明执法、文明办公、文明服务，并自觉接受监督。 -/
def norm_aa450d498e0e_25 : Norm := ⟨"行政机关及其工作人员", "做到文明执法、文明办公、文明服务，并自觉接受监督", .require⟩
theorem cases_aa450d498e0e_25 : Cases norm_aa450d498e0e_25 .aligned .opposed := obligation _ _

/- 《芜湖市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c79aa68a123c
-/
/- 原文节选　第四条　各级人民政府应当加强对优化营商环境工作的组织领导，完善优化营商环境的政策措施，建立健全统筹推进、督促落实优化营商环境工作的相关机制，及时协调、解决优化营商环境工作中的重大问题。 -/
def norm_8ab36ce845a7_4 : Norm := ⟨"各级人民政府", "加强对优化营商环境工作的组织领导，完善优化营商环境的政策措施，建立健全统筹推进、督促落实优化营商环境工作的相关机制，及时协调、解决优化营商环境工作中的重大问题", .require⟩
theorem cases_8ab36ce845a7_4 : Cases norm_8ab36ce845a7_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府公共资源交易监督管理部门应当完善公共资源交易制度，优化公共资源交易目录和公共资源交易平台。 -/
def norm_8ab36ce845a7_10 : Norm := ⟨"市人民政府公共资源交易监督管理部门", "完善公共资源交易制度，优化公共资源交易目录和公共资源交易平台", .require⟩
theorem cases_8ab36ce845a7_10 : Cases norm_8ab36ce845a7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　各级人民政府应当推动信息化基础设施集约建设和数据资源共享利用，实行政务数据资源统一目录管理。 -/
def norm_8ab36ce845a7_18 : Norm := ⟨"各级人民政府", "推动信息化基础设施集约建设和数据资源共享利用，实行政务数据资源统一目录管理", .require⟩
theorem cases_8ab36ce845a7_18 : Cases norm_8ab36ce845a7_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　市人民政府应当按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，推行并联审批、多图联审、联合竣工验收等方式，简化审批手续，提高审批效能。 -/
def norm_8ab36ce845a7_21 : Norm := ⟨"市人民政府", "按照国家有关规定，优化工程建设项目（不包括特殊工程和交通、水利、能源等领域的重大工程）审批流程，推行并联审批、多图联审、联合竣工验收等方式，简化审批手续，提高审批效能", .require⟩
theorem cases_8ab36ce845a7_21 : Cases norm_8ab36ce845a7_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　行政执法机关应当依法实行行政执法公示制度，及时准确向社会公开有关行政执法基本信息、结果信息。 -/
def norm_8ab36ce845a7_29 : Norm := ⟨"行政执法机关", "依法实行行政执法公示制度，及时准确向社会公开有关行政执法基本信息、结果信息", .require⟩
theorem cases_8ab36ce845a7_29 : Cases norm_8ab36ce845a7_29 .aligned .opposed := obligation _ _

/- 《芜湖市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5237d544ba
-/
/- 原文节选　第七条　市人民政府应当建立养犬信息管理平台和养犬信息公示制度。 -/
def norm_4442d830991b_7 : Norm := ⟨"市人民政府", "建立养犬信息管理平台和养犬信息公示制度", .require⟩
theorem cases_4442d830991b_7 : Cases norm_4442d830991b_7 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　城市管理部门应当通过自建、购买服务或者其他方式设立犬只收留所。 -/
def norm_4442d830991b_20 : Norm := ⟨"城市管理部门", "通过自建、购买服务或者其他方式设立犬只收留所", .require⟩
theorem cases_4442d830991b_20 : Cases norm_4442d830991b_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　市人民政府应当制定实施办法。 -/
def norm_4442d830991b_39 : Norm := ⟨"市人民政府", "制定实施办法", .require⟩
theorem cases_4442d830991b_39 : Cases norm_4442d830991b_39 .aligned .opposed := obligation _ _

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
-/
/- 原文节选　第十一条　市人民政府应当结合本市具体情况，制定严于国家规定的城市容貌标准和城市环境卫生标准。 -/
def norm_f4b7ae0af577_11 : Norm := ⟨"市人民政府", "结合本市具体情况，制定严于国家规定的城市容貌标准和城市环境卫生标准", .require⟩
theorem cases_f4b7ae0af577_11 : Cases norm_f4b7ae0af577_11 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　任何单位和个人不得损坏城市树木花草和绿化设施。 -/
def norm_f4b7ae0af577_14 : Norm := ⟨"任何单位和个人", "损坏城市树木花草和绿化设施", .forbid⟩
theorem cases_f4b7ae0af577_14 : Cases norm_f4b7ae0af577_14 .opposed .aligned := prohibition _ _

/- 原文节选　第二十一条　排放油烟的餐饮服务业经营者应当安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染。 -/
def norm_f4b7ae0af577_21 : Norm := ⟨"排放油烟的餐饮服务业经营者", "安装油烟净化设施并保持正常使用，或者采取其他油烟净化措施，使油烟达标排放，并防止对附近居民的正常生活环境造成污染", .require⟩
theorem cases_f4b7ae0af577_21 : Cases norm_f4b7ae0af577_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　互联网租赁共享单车运营企业应当加强本企业投入运营的共享单车管理，及时清理违法停放的共享单车。 -/
def norm_f4b7ae0af577_27 : Norm := ⟨"互联网租赁共享单车运营企业", "加强本企业投入运营的共享单车管理，及时清理违法停放的共享单车", .require⟩
theorem cases_f4b7ae0af577_27 : Cases norm_f4b7ae0af577_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　城市管理部门应当与相关行政管理部门建立行政执法信息互通共享机制，及时通报行政执法信息和相关行政管理信息。 -/
def norm_f4b7ae0af577_30 : Norm := ⟨"城市管理部门", "与相关行政管理部门建立行政执法信息互通共享机制，及时通报行政执法信息和相关行政管理信息", .require⟩
theorem cases_f4b7ae0af577_30 : Cases norm_f4b7ae0af577_30 .aligned .opposed := obligation _ _

/- 《芜湖市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a329e43364f
-/
/- 原文节选　第九条　工程施工单位应当编制建筑垃圾处理方案，采取污染防治措施，并报市、县（市）区人民政府城市管理部门备案。 -/
def norm_307eb7b3cb39_9 : Norm := ⟨"工程施工单位", "编制建筑垃圾处理方案，采取污染防治措施，并报市、县（市）区人民政府城市管理部门备案", .require⟩
theorem cases_307eb7b3cb39_9 : Cases norm_307eb7b3cb39_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　居民应当在业主委员会、物业服务企业或者居民委员会指定的地点临时堆放装修、修缮房屋过程中产生的建筑垃圾。 -/
def norm_307eb7b3cb39_10 : Norm := ⟨"居民", "在业主委员会、物业服务企业或者居民委员会指定的地点临时堆放装修、修缮房屋过程中产生的建筑垃圾", .require⟩
theorem cases_307eb7b3cb39_10 : Cases norm_307eb7b3cb39_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建筑垃圾运输单位应当按照市、县（市）区人民政府城市管理部门规定的路线、时间和要求运输建筑垃圾。 -/
def norm_307eb7b3cb39_12 : Norm := ⟨"建筑垃圾运输单位", "按照市、县（市）区人民政府城市管理部门规定的路线、时间和要求运输建筑垃圾", .require⟩
theorem cases_307eb7b3cb39_12 : Cases norm_307eb7b3cb39_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　建筑垃圾运输单位应当对建筑垃圾运输车辆采取密闭或者其他措施防止建筑垃圾遗撒。 -/
def norm_307eb7b3cb39_13 : Norm := ⟨"建筑垃圾运输单位", "对建筑垃圾运输车辆采取密闭或者其他措施防止建筑垃圾遗撒", .require⟩
theorem cases_307eb7b3cb39_13 : Cases norm_307eb7b3cb39_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　市人民政府城市管理部门应当建立全市统一的建筑垃圾智慧管理平台，收集、保存和运用建筑垃圾排放、运输、消纳、利用以及执法等信息。 -/
def norm_307eb7b3cb39_24 : Norm := ⟨"市人民政府城市管理部门", "建立全市统一的建筑垃圾智慧管理平台，收集、保存和运用建筑垃圾排放、运输、消纳、利用以及执法等信息", .require⟩
theorem cases_307eb7b3cb39_24 : Cases norm_307eb7b3cb39_24 .aligned .opposed := obligation _ _

/- 《芜湖市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c4559ca2a51a5
-/
/- 原文节选　第十五条　房屋安全鉴定机构应当向委托人出具房屋安全鉴定报告，并将房屋安全鉴定报告报送房屋使用安全主管部门。 -/
def norm_c2db54eb4bf2_15 : Norm := ⟨"房屋安全鉴定机构", "向委托人出具房屋安全鉴定报告，并将房屋安全鉴定报告报送房屋使用安全主管部门", .require⟩
theorem cases_c2db54eb4bf2_15 : Cases norm_c2db54eb4bf2_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　房屋安全鉴定机构不得出具虚假鉴定报告。 -/
def norm_c2db54eb4bf2_16 : Norm := ⟨"房屋安全鉴定机构", "出具虚假鉴定报告", .forbid⟩
theorem cases_c2db54eb4bf2_16 : Cases norm_c2db54eb4bf2_16 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　任何单位和个人不得出租危险房屋或者将危险房屋用于生产经营、公益事业及其他涉及公共安全的活动。 -/
def norm_c2db54eb4bf2_20 : Norm := ⟨"任何单位和个人", "出租危险房屋或者将危险房屋用于生产经营、公益事业及其他涉及公共安全的活动", .forbid⟩
theorem cases_c2db54eb4bf2_20 : Cases norm_c2db54eb4bf2_20 .opposed .aligned := prohibition _ _

/- 原文节选　第二十八条　市人民政府应当制定本条例的实施细则。 -/
def norm_c2db54eb4bf2_28 : Norm := ⟨"市人民政府", "制定本条例的实施细则", .require⟩
theorem cases_c2db54eb4bf2_28 : Cases norm_c2db54eb4bf2_28 .aligned .opposed := obligation _ _

/- 《芜湖市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b82dd11da0b60
-/
/- 原文节选　第十二条　县（市）区人民政府应当采取措施，加强本行政区域圩内水系治理工作。 -/
def norm_f9994dfa1545_12 : Norm := ⟨"县（市）区人民政府", "采取措施，加强本行政区域圩内水系治理工作", .require⟩
theorem cases_f9994dfa1545_12 : Cases norm_f9994dfa1545_12 .aligned .opposed := obligation _ _

/- 《芜湖市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019081aeae3a2acc
-/
/- 原文节选　第十一条　住房和城乡建设部门应当会同发展和改革、交通运输、水务、自然资源和规划、城市管理等部门，根据海绵城市专项规划，制定海绵城市年度建设计划，报本级人民政府批准后实施。 -/
def norm_20a3838f59d5_11 : Norm := ⟨"住房和城乡建设部门", "会同发展和改革、交通运输、水务、自然资源和规划、城市管理等部门，根据海绵城市专项规划，制定海绵城市年度建设计划，报本级人民政府批准后实施", .require⟩
theorem cases_20a3838f59d5_11 : Cases norm_20a3838f59d5_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　建设单位应当组织设计、施工、监理等有关参与单位，落实海绵城市建设相关标准和技术规范。 -/
def norm_20a3838f59d5_12 : Norm := ⟨"建设单位", "组织设计、施工、监理等有关参与单位，落实海绵城市建设相关标准和技术规范", .require⟩
theorem cases_20a3838f59d5_12 : Cases norm_20a3838f59d5_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市住房和城乡建设部门应当会同有关部门，对受特殊地质、特殊工程类型等因素约束，不能落实海绵城市管控指标的项目，拟定海绵城市建设豁免清单，报市人民政府批准并公布。 -/
def norm_20a3838f59d5_13 : Norm := ⟨"市住房和城乡建设部门", "会同有关部门，对受特殊地质、特殊工程类型等因素约束，不能落实海绵城市管控指标的项目，拟定海绵城市建设豁免清单，报市人民政府批准并公布", .require⟩
theorem cases_20a3838f59d5_13 : Cases norm_20a3838f59d5_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　设计单位应当按照海绵城市建设相关标准和技术规范开展海绵城市设计，并在建设过程中向施工单位、监理单位详细说明审查合格的施工图中海绵城市设计内容和技术要求。 -/
def norm_20a3838f59d5_15 : Norm := ⟨"设计单位", "按照海绵城市建设相关标准和技术规范开展海绵城市设计，并在建设过程中向施工单位、监理单位详细说明审查合格的施工图中海绵城市设计内容和技术要求", .require⟩
theorem cases_20a3838f59d5_15 : Cases norm_20a3838f59d5_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　施工单位应当按照工程设计图纸和海绵城市建设技术标准施工，确保海绵城市设施的质量和安全。 -/
def norm_20a3838f59d5_16 : Norm := ⟨"施工单位", "按照工程设计图纸和海绵城市建设技术标准施工，确保海绵城市设施的质量和安全", .require⟩
theorem cases_20a3838f59d5_16 : Cases norm_20a3838f59d5_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　任何单位和个人不得擅自挖掘、拆除、改动、占用海绵城市设施。 -/
def norm_20a3838f59d5_20 : Norm := ⟨"任何单位和个人", "擅自挖掘、拆除、改动、占用海绵城市设施", .forbid⟩
theorem cases_20a3838f59d5_20 : Cases norm_20a3838f59d5_20 .opposed .aligned := prohibition _ _

/- 《芜湖市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f61a6f3c12c1
-/
/- 原文节选　第四条　市人民政府应当加强全市烟花爆竹燃放管理工作，建立联席会议制度，强化联防联控长效工作机制，并将相关活动纳入社会信用体系建设。 -/
def norm_20cef27b6b12_4 : Norm := ⟨"市人民政府", "加强全市烟花爆竹燃放管理工作，建立联席会议制度，强化联防联控长效工作机制，并将相关活动纳入社会信用体系建设", .require⟩
theorem cases_20cef27b6b12_4 : Cases norm_20cef27b6b12_4 .aligned .opposed := obligation _ _

/- 《芜湖市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b19989c060d2
-/
/- 原文节选　第四条　各级人民政府应当加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，保障爱国卫生工作经费投入，使爱国卫生工作与经济发展和社会进步相适应。 -/
def norm_01d12d6e9bbe_4 : Norm := ⟨"各级人民政府", "加强对爱国卫生工作的领导，将爱国卫生工作纳入国民经济和社会发展规划，保障爱国卫生工作经费投入，使爱国卫生工作与经济发展和社会进步相适应", .require⟩
theorem cases_01d12d6e9bbe_4 : Cases norm_01d12d6e9bbe_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　各级人民政府应当按照国家卫生城市创建标准，全面提升公共卫生环境设施建设和管理水平，营造干净整洁舒适的宜居环境。 -/
def norm_01d12d6e9bbe_5 : Norm := ⟨"各级人民政府", "按照国家卫生城市创建标准，全面提升公共卫生环境设施建设和管理水平，营造干净整洁舒适的宜居环境", .require⟩
theorem cases_01d12d6e9bbe_5 : Cases norm_01d12d6e9bbe_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　各级人民政府应当按照有关标准，组织开展健康村镇、健康社区、健康单位、健康学校、健康家庭等健康细胞建设，依法落实“门前三包”责任制，构建健康社会。 -/
def norm_01d12d6e9bbe_6 : Norm := ⟨"各级人民政府", "按照有关标准，组织开展健康村镇、健康社区、健康单位、健康学校、健康家庭等健康细胞建设，依法落实“门前三包”责任制，构建健康社会", .require⟩
theorem cases_01d12d6e9bbe_6 : Cases norm_01d12d6e9bbe_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府应当推动爱国卫生与基层治理工作融合，形成行政动员与主动参与相结合的群众动员机制，提高社会健康综合治理能力。 -/
def norm_01d12d6e9bbe_7 : Norm := ⟨"各级人民政府", "推动爱国卫生与基层治理工作融合，形成行政动员与主动参与相结合的群众动员机制，提高社会健康综合治理能力", .require⟩
theorem cases_01d12d6e9bbe_7 : Cases norm_01d12d6e9bbe_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当引导公众主动学习掌握健康技能，养成戒烟限酒、适量运动、合理膳食、心理平衡的健康生活方式。 -/
def norm_01d12d6e9bbe_10 : Norm := ⟨"各级人民政府", "引导公众主动学习掌握健康技能，养成戒烟限酒、适量运动、合理膳食、心理平衡的健康生活方式", .require⟩
theorem cases_01d12d6e9bbe_10 : Cases norm_01d12d6e9bbe_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　各级人民政府应当完善健康促进工作体系，注重发挥中医药在疾病预防、养生保健、康复服务中的独特作用。 -/
def norm_01d12d6e9bbe_12 : Norm := ⟨"各级人民政府", "完善健康促进工作体系，注重发挥中医药在疾病预防、养生保健、康复服务中的独特作用", .require⟩
theorem cases_01d12d6e9bbe_12 : Cases norm_01d12d6e9bbe_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　各级人民政府应当加强公共体育设施建设，组织开展和支持全民健身活动，鼓励和引导公众参加体育锻炼。 -/
def norm_01d12d6e9bbe_13 : Norm := ⟨"各级人民政府", "加强公共体育设施建设，组织开展和支持全民健身活动，鼓励和引导公众参加体育锻炼", .require⟩
theorem cases_01d12d6e9bbe_13 : Cases norm_01d12d6e9bbe_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　各级人民政府应当全面推进城乡环境卫生综合整治，以老旧小区、城中村、城乡结合部、集贸市场、车站码头、背街小巷、建筑工地、小餐饮店、校园周边区域等为重点，提升环境卫生管理水平。 -/
def norm_01d12d6e9bbe_14 : Norm := ⟨"各级人民政府", "全面推进城乡环境卫生综合整治，以老旧小区、城中村、城乡结合部、集贸市场、车站码头、背街小巷、建筑工地、小餐饮店、校园周边区域等为重点，提升环境卫生管理水平", .require⟩
theorem cases_01d12d6e9bbe_14 : Cases norm_01d12d6e9bbe_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　各级人民政府应当建立以环境治理为主、药物控制为辅的病媒生物预防控制工作机制，根据老鼠、苍蝇、蚊子、蟑螂等病媒生物的孳生、消长规律，制定病媒生物预防控制工作计划。 -/
def norm_01d12d6e9bbe_19 : Norm := ⟨"各级人民政府", "建立以环境治理为主、药物控制为辅的病媒生物预防控制工作机制，根据老鼠、苍蝇、蚊子、蟑螂等病媒生物的孳生、消长规律，制定病媒生物预防控制工作计划", .require⟩
theorem cases_01d12d6e9bbe_19 : Cases norm_01d12d6e9bbe_19 .aligned .opposed := obligation _ _

/- 《芜湖市瓶装燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0fd017dc630da38090d
-/
/- 原文节选　第十一条　瓶装燃气气瓶检验机构应当按照特种设备安全技术规范和相关标准对瓶装燃气经营企业送检的气瓶进行检验。 -/
def norm_ad0bf28ba75d_11 : Norm := ⟨"瓶装燃气气瓶检验机构", "按照特种设备安全技术规范和相关标准对瓶装燃气经营企业送检的气瓶进行检验", .require⟩
theorem cases_ad0bf28ba75d_11 : Cases norm_ad0bf28ba75d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　瓶装燃气经营企业应当建立高效、便民的配送服务体系，配备与经营规模相适应的配送人员，加强对配送人员的管理。 -/
def norm_ad0bf28ba75d_13 : Norm := ⟨"瓶装燃气经营企业", "建立高效、便民的配送服务体系，配备与经营规模相适应的配送人员，加强对配送人员的管理", .require⟩
theorem cases_ad0bf28ba75d_13 : Cases norm_ad0bf28ba75d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　瓶装燃气经营企业应当对气瓶充装、检验、运输、储存、配送、使用等环节进行全过程管理，通过电子标签对气瓶进行识别和追溯。 -/
def norm_ad0bf28ba75d_16 : Norm := ⟨"瓶装燃气经营企业", "对气瓶充装、检验、运输、储存、配送、使用等环节进行全过程管理，通过电子标签对气瓶进行识别和追溯", .require⟩
theorem cases_ad0bf28ba75d_16 : Cases norm_ad0bf28ba75d_16 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　住房和城乡建设部门应当会同应急管理、城市管理、市场监管、公安、交通运输、商务等部门以及消防救援机构，制定瓶装燃气安全事故应急预案，建立瓶装燃气安全预警联动机制。 -/
def norm_ad0bf28ba75d_22 : Norm := ⟨"住房和城乡建设部门", "会同应急管理、城市管理、市场监管、公安、交通运输、商务等部门以及消防救援机构，制定瓶装燃气安全事故应急预案，建立瓶装燃气安全预警联动机制", .require⟩
theorem cases_ad0bf28ba75d_22 : Cases norm_ad0bf28ba75d_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市住房和城乡建设部门应当会同相关部门制定瓶装燃气供用气合同示范文本，并向社会公布。 -/
def norm_ad0bf28ba75d_25 : Norm := ⟨"市住房和城乡建设部门", "会同相关部门制定瓶装燃气供用气合同示范文本，并向社会公布", .require⟩
theorem cases_ad0bf28ba75d_25 : Cases norm_ad0bf28ba75d_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　住房和城乡建设部门以及其他有关部门和单位应当根据各自职责，对瓶装燃气充装、检验、运输、储存、配送、使用等行为进行安全监督检查和指导，督促瓶装燃气经营企业、瓶装燃气用户落实相关安全要求。 -/
def norm_ad0bf28ba75d_26 : Norm := ⟨"住房和城乡建设部门以及其他有关部门和单位", "根据各自职责，对瓶装燃气充装、检验、运输、储存、配送、使用等行为进行安全监督检查和指导，督促瓶装燃气经营企业、瓶装燃气用户落实相关安全要求", .require⟩
theorem cases_ad0bf28ba75d_26 : Cases norm_ad0bf28ba75d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　住房和城乡建设部门应当会同城市管理、市场监管、公安、交通运输、应急管理等部门建立健全瓶装燃气安全信息通报和执法协作机制，按照各自职责对涉及瓶装燃气的违法行为进行查处，并通过联合执法，加大对非法充装、运输、储存、销售瓶装燃气等行为的查处力度。 -/
def norm_ad0bf28ba75d_27 : Norm := ⟨"住房和城乡建设部门", "会同城市管理、市场监管、公安、交通运输、应急管理等部门建立健全瓶装燃气安全信息通报和执法协作机制，按照各自职责对涉及瓶装燃气的违法行为进行查处，并通过联合执法，加大对非法充装、运输、储存、销售瓶装燃气等行为的查处力度", .require⟩
theorem cases_ad0bf28ba75d_27 : Cases norm_ad0bf28ba75d_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　市人民政府应当制定本条例的实施细则。 -/
def norm_ad0bf28ba75d_35 : Norm := ⟨"市人民政府", "制定本条例的实施细则", .require⟩
theorem cases_ad0bf28ba75d_35 : Cases norm_ad0bf28ba75d_35 .aligned .opposed := obligation _ _

/- 《芜湖市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a31fe705a7c
-/
/- 原文节选　第十六条　可回收物回收经营者应当按照有关规定，将可回收物交由可回收物利用企业进行资源化利用。 -/
def norm_2488ea1ba969_16 : Norm := ⟨"可回收物回收经营者", "按照有关规定，将可回收物交由可回收物利用企业进行资源化利用", .require⟩
theorem cases_2488ea1ba969_16 : Cases norm_2488ea1ba969_16 .aligned .opposed := obligation _ _

/- 《芜湖市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
-/
/- 原文节选　第十条　电梯土建工程的施工单位应当按照工程设计图纸和施工技术标准施工，保证施工质量。 -/
def norm_6ff06faa899d_10 : Norm := ⟨"电梯土建工程的施工单位", "按照工程设计图纸和施工技术标准施工，保证施工质量", .require⟩
theorem cases_6ff06faa899d_10 : Cases norm_6ff06faa899d_10 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府负责特种设备安全监督管理的部门应当依托全市统一的“12345”电梯应急救援电话，建立电梯应急救援系统，整合电梯使用单位、维护保养单位和社会救援组织等力量，统一协调指挥电梯应急救援工作。 -/
def norm_6ff06faa899d_20 : Norm := ⟨"市人民政府负责特种设备安全监督管理的部门", "依托全市统一的“12345”电梯应急救援电话，建立电梯应急救援系统，整合电梯使用单位、维护保养单位和社会救援组织等力量，统一协调指挥电梯应急救援工作", .require⟩
theorem cases_6ff06faa899d_20 : Cases norm_6ff06faa899d_20 .aligned .opposed := obligation _ _

/- 《芜湖铁画保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfcb491ead
-/
/- 原文节选　第五条　市和有关县（区）人民政府应当将芜湖铁画保护和发展工作纳入本级国民经济和社会发展规划。 -/
def norm_6c5f913967a1_5 : Norm := ⟨"市和有关县（区）人民政府", "将芜湖铁画保护和发展工作纳入本级国民经济和社会发展规划", .require⟩
theorem cases_6c5f913967a1_5 : Cases norm_6c5f913967a1_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市人民政府文化主管部门应当做好芜湖铁画锻制技艺本级代表性传承人的认定工作。 -/
def norm_6c5f913967a1_10 : Norm := ⟨"市人民政府文化主管部门", "做好芜湖铁画锻制技艺本级代表性传承人的认定工作", .require⟩
theorem cases_6c5f913967a1_10 : Cases norm_6c5f913967a1_10 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府文化主管部门应当会同工业经济行政主管部门，将被命名为中国工艺美术珍品和被认定为安徽省工艺美术珍品的芜湖铁画作品以及其他具有代表性的芜湖铁画优秀作品认定为芜湖铁画珍品，并建立芜湖铁画珍品名录，向社会公布。 -/
def norm_6c5f913967a1_15 : Norm := ⟨"市人民政府文化主管部门", "会同工业经济行政主管部门，将被命名为中国工艺美术珍品和被认定为安徽省工艺美术珍品的芜湖铁画作品以及其他具有代表性的芜湖铁画优秀作品认定为芜湖铁画珍品，并建立芜湖铁画珍品名录，向社会公布", .require⟩
theorem cases_6c5f913967a1_15 : Cases norm_6c5f913967a1_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当支持设立芜湖铁画博物馆，收藏、展示芜湖铁画珍品及相关实物、资料，宣传芜湖铁画的历史。 -/
def norm_6c5f913967a1_16 : Norm := ⟨"市人民政府", "支持设立芜湖铁画博物馆，收藏、展示芜湖铁画珍品及相关实物、资料，宣传芜湖铁画的历史", .require⟩
theorem cases_6c5f913967a1_16 : Cases norm_6c5f913967a1_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　市和有关县（区）人民政府文化主管部门应当搜集、整理并保存与芜湖铁画相关的原始文献、资料，编辑、出版芜湖铁画名家名作、名人名画选集。 -/
def norm_6c5f913967a1_17 : Norm := ⟨"市和有关县（区）人民政府文化主管部门", "搜集、整理并保存与芜湖铁画相关的原始文献、资料，编辑、出版芜湖铁画名家名作、名人名画选集", .require⟩
theorem cases_6c5f913967a1_17 : Cases norm_6c5f913967a1_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市人民政府教育主管部门应当组织编写芜湖铁画知识读本，并纳入全市中小学的素质教育内容。 -/
def norm_6c5f913967a1_19 : Norm := ⟨"市人民政府教育主管部门", "组织编写芜湖铁画知识读本，并纳入全市中小学的素质教育内容", .require⟩
theorem cases_6c5f913967a1_19 : Cases norm_6c5f913967a1_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市和各县（区）人民政府应当结合节庆、民俗等文化活动，宣传或者展示芜湖铁画。 -/
def norm_6c5f913967a1_20 : Norm := ⟨"市和各县（区）人民政府", "结合节庆、民俗等文化活动，宣传或者展示芜湖铁画", .require⟩
theorem cases_6c5f913967a1_20 : Cases norm_6c5f913967a1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　芜湖铁画行业促进机构应当组织芜湖铁画企业和芜湖铁画制作人员参加国内外工艺美术、文化艺术博览会。 -/
def norm_6c5f913967a1_23 : Norm := ⟨"芜湖铁画行业促进机构", "组织芜湖铁画企业和芜湖铁画制作人员参加国内外工艺美术、文化艺术博览会", .require⟩
theorem cases_6c5f913967a1_23 : Cases norm_6c5f913967a1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　市和有关县（区）人民政府应当培育和发展芜湖铁画艺术品收藏和拍卖市场。 -/
def norm_6c5f913967a1_27 : Norm := ⟨"市和有关县（区）人民政府", "培育和发展芜湖铁画艺术品收藏和拍卖市场", .require⟩
theorem cases_6c5f913967a1_27 : Cases norm_6c5f913967a1_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　市人民政府旅游主管部门应当将具备参观条件的芜湖铁画生产、经营场所纳入工业旅游示范点。 -/
def norm_6c5f913967a1_28 : Norm := ⟨"市人民政府旅游主管部门", "将具备参观条件的芜湖铁画生产、经营场所纳入工业旅游示范点", .require⟩
theorem cases_6c5f913967a1_28 : Cases norm_6c5f913967a1_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　市人民政府工商行政管理部门应当指导有关组织申请注册芜湖铁画地理标志证明商标或者集体商标，并引导符合条件的企业使用芜湖铁画地理标志证明商标或者集体商标。 -/
def norm_6c5f913967a1_29 : Norm := ⟨"市人民政府工商行政管理部门", "指导有关组织申请注册芜湖铁画地理标志证明商标或者集体商标，并引导符合条件的企业使用芜湖铁画地理标志证明商标或者集体商标", .require⟩
theorem cases_6c5f913967a1_29 : Cases norm_6c5f913967a1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　市和有关县（区）人民政府管理专利工作的部门应当指导公民、法人或者其他组织申请与芜湖铁画相关的专利。 -/
def norm_6c5f913967a1_30 : Norm := ⟨"市和有关县（区）人民政府管理专利工作的部门", "指导公民、法人或者其他组织申请与芜湖铁画相关的专利", .require⟩
theorem cases_6c5f913967a1_30 : Cases norm_6c5f913967a1_30 .aligned .opposed := obligation _ _

end LocalLaw.Duty
