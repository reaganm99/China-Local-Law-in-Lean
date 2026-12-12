import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当完善立法机制，加强对地方立法工作的组织协调和统筹安排，发挥在地方立法工作中的主导作用。 -/
def norm_a97c2fdcdf8b_6 : Norm := ⟨"市人民代表大会及其常务委员会", "完善立法机制，加强对地方立法工作的组织协调和统筹安排，发挥在地方立法工作中的主导作用", .require⟩
theorem cases_a97c2fdcdf8b_6 : Cases norm_a97c2fdcdf8b_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　常务委员会应当通过编制立法规划、年度立法计划等形式，加强对立法工作的统筹安排。 -/
def norm_a97c2fdcdf8b_7 : Norm := ⟨"常务委员会", "通过编制立法规划、年度立法计划等形式，加强对立法工作的统筹安排", .require⟩
theorem cases_a97c2fdcdf8b_7 : Cases norm_a97c2fdcdf8b_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　常务委员会有关工作机构应当根据年度立法计划向起草单位发送立项通知书，明确法规需要重点解决的问题和拟提请常务委员会会议第一次审议的时间，督促落实年度立法计划。 -/
def norm_a97c2fdcdf8b_11 : Norm := ⟨"常务委员会有关工作机构", "根据年度立法计划向起草单位发送立项通知书，明确法规需要重点解决的问题和拟提请常务委员会会议第一次审议的时间，督促落实年度立法计划", .require⟩
theorem cases_a97c2fdcdf8b_11 : Cases norm_a97c2fdcdf8b_11 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　市人民代表大会及其常务委员会应当根据需要适时修改或者废止有关法规。 -/
def norm_a97c2fdcdf8b_55 : Norm := ⟨"市人民代表大会及其常务委员会", "根据需要适时修改或者废止有关法规", .require⟩
theorem cases_a97c2fdcdf8b_55 : Cases norm_a97c2fdcdf8b_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十七条　常务委员会法制工作委员会应当将审查情况向提出审查要求、审查建议的国家机关、社会团体、企业事业组织或者公民反馈。 -/
def norm_a97c2fdcdf8b_67 : Norm := ⟨"常务委员会法制工作委员会", "将审查情况向提出审查要求、审查建议的国家机关、社会团体、企业事业组织或者公民反馈", .require⟩
theorem cases_a97c2fdcdf8b_67 : Cases norm_a97c2fdcdf8b_67 .aligned .opposed := obligation _ _

/- 《漳州市农用地土壤污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d5a1490f58
-/
/- 原文节选　第十条　农业农村主管部门应当开展农药、兽药、肥料、农用薄膜等农业投入品调查核算，按照年度公开种类及使用量等信息，推广测土配方施肥，持续推进农药化肥减量增效、绿色防控，预防农用地土壤污染。 -/
def norm_14f6752e9731_10 : Norm := ⟨"农业农村主管部门", "开展农药、兽药、肥料、农用薄膜等农业投入品调查核算，按照年度公开种类及使用量等信息，推广测土配方施肥，持续推进农药化肥减量增效、绿色防控，预防农用地土壤污染", .require⟩
theorem cases_14f6752e9731_10 : Cases norm_14f6752e9731_10 .aligned .opposed := obligation _ _

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
-/
/- 原文节选　第十条　市人民政府应当组织和支持生态环境主管部门及其他有关部门建立健全环境空气质量、重点大气污染源监控、应急管理等一体化的大数据管理平台，推进部门之间数据交换与共享。 -/
def norm_63f46cd41419_10 : Norm := ⟨"市人民政府", "组织和支持生态环境主管部门及其他有关部门建立健全环境空气质量、重点大气污染源监控、应急管理等一体化的大数据管理平台，推进部门之间数据交换与共享", .require⟩
theorem cases_63f46cd41419_10 : Cases norm_63f46cd41419_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　垃圾等废弃物焚烧企业应当安装和使用自动监测二氧化硫、氮氧化物、氯化氢排放以及焚烧设施运行的设备，并保持与生态环境主管部门监控系统联网。 -/
def norm_63f46cd41419_18 : Norm := ⟨"垃圾等废弃物焚烧企业", "安装和使用自动监测二氧化硫、氮氧化物、氯化氢排放以及焚烧设施运行的设备，并保持与生态环境主管部门监控系统联网", .require⟩
theorem cases_63f46cd41419_18 : Cases norm_63f46cd41419_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　建设工程施工单位应当按照施工技术规范制定实施扬尘污染防治方案，控制扬尘污染。 -/
def norm_63f46cd41419_27 : Norm := ⟨"建设工程施工单位", "按照施工技术规范制定实施扬尘污染防治方案，控制扬尘污染", .require⟩
theorem cases_63f46cd41419_27 : Cases norm_63f46cd41419_27 .aligned .opposed := obligation _ _

/- 《漳州市市区内河管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047ce0a150f22
-/
/- 原文节选　第五条　市人民政府应当加强对市区内河管理工作的领导，将市区内河建设、维修养护、管理运行等所需经费纳入年度财政预算。 -/
def norm_f69eb893d04a_5 : Norm := ⟨"市人民政府", "加强对市区内河管理工作的领导，将市区内河建设、维修养护、管理运行等所需经费纳入年度财政预算", .require⟩
theorem cases_f69eb893d04a_5 : Cases norm_f69eb893d04a_5 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市区内河行政主管部门应当加强市区内河保护的宣传教育，增强市民维护市区内河生态环境意识。 -/
def norm_f69eb893d04a_10 : Norm := ⟨"市区内河行政主管部门", "加强市区内河保护的宣传教育，增强市民维护市区内河生态环境意识", .require⟩
theorem cases_f69eb893d04a_10 : Cases norm_f69eb893d04a_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市区内河行政主管部门应当会同市自然资源、水利、生态环境等主管部门和市区内河管理责任单位，依法编制市区内河专项规划，报市人民政府批准后实施。 -/
def norm_f69eb893d04a_11 : Norm := ⟨"市区内河行政主管部门", "会同市自然资源、水利、生态环境等主管部门和市区内河管理责任单位，依法编制市区内河专项规划，报市人民政府批准后实施", .require⟩
theorem cases_f69eb893d04a_11 : Cases norm_f69eb893d04a_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　市区内河行政主管部门应当会同市水利、自然资源、生态环境等主管部门建立市区内河日常水体调控机制，加强市区内河水环境监管和水质监测分析，确保市区内河水体符合水功能区水质要求。 -/
def norm_f69eb893d04a_19 : Norm := ⟨"市区内河行政主管部门", "会同市水利、自然资源、生态环境等主管部门建立市区内河日常水体调控机制，加强市区内河水环境监管和水质监测分析，确保市区内河水体符合水功能区水质要求", .require⟩
theorem cases_f69eb893d04a_19 : Cases norm_f69eb893d04a_19 .aligned .opposed := obligation _ _

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
-/
/- 原文节选　第四条　本市各级人民政府应当加强对本辖区内市容和环境卫生“门前三包”责任区管理工作的领导，建立工作协调机制，保障所需经费投入，完善相关设施建设，提高市容和环境卫生公共服务水平。 -/
def norm_9f76b7a09ac8_4 : Norm := ⟨"本市各级人民政府", "加强对本辖区内市容和环境卫生“门前三包”责任区管理工作的领导，建立工作协调机制，保障所需经费投入，完善相关设施建设，提高市容和环境卫生公共服务水平", .require⟩
theorem cases_9f76b7a09ac8_4 : Cases norm_9f76b7a09ac8_4 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　市城市管理行政执法部门和县（区）人民政府确定的城市管理主管部门应当通过广播、电视、报刊、网络等公众媒体，加强市容和环境卫生“门前三包”责任区管理的宣传教育工作，提高公民参与市容和环境卫生管理的意识。 -/
def norm_9f76b7a09ac8_14 : Norm := ⟨"市城市管理行政执法部门和县（区）人民政府确定的城市管理主管部门", "通过广播、电视、报刊、网络等公众媒体，加强市容和环境卫生“门前三包”责任区管理的宣传教育工作，提高公民参与市容和环境卫生管理的意识", .require⟩
theorem cases_9f76b7a09ac8_14 : Cases norm_9f76b7a09ac8_14 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　市人民政府应当根据本规定制定实施细则。 -/
def norm_9f76b7a09ac8_23 : Norm := ⟨"市人民政府", "根据本规定制定实施细则", .require⟩
theorem cases_9f76b7a09ac8_23 : Cases norm_9f76b7a09ac8_23 .aligned .opposed := obligation _ _

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
-/
/- 原文节选　第十六条　市人民政府城市管理主管部门应当将施工单位建筑垃圾管理情况，纳入建筑业企业信用考核评价体系。 -/
def norm_06ea1a0f2454_16 : Norm := ⟨"市人民政府城市管理主管部门", "将施工单位建筑垃圾管理情况，纳入建筑业企业信用考核评价体系", .require⟩
theorem cases_06ea1a0f2454_16 : Cases norm_06ea1a0f2454_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　施工单位不得将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输。 -/
def norm_06ea1a0f2454_18 : Norm := ⟨"施工单位", "将建筑垃圾交给个人或者未经核准从事建筑垃圾运输的单位运输", .forbid⟩
theorem cases_06ea1a0f2454_18 : Cases norm_06ea1a0f2454_18 .opposed .aligned := prohibition _ _

/- 原文节选　第二十条　市人民政府城市管理主管部门应当会同交通运输、公安机关交通管理等部门，建立建筑垃圾运输单位年度信用考核评价体系和市场退出机制。 -/
def norm_06ea1a0f2454_20 : Norm := ⟨"市人民政府城市管理主管部门", "会同交通运输、公安机关交通管理等部门，建立建筑垃圾运输单位年度信用考核评价体系和市场退出机制", .require⟩
theorem cases_06ea1a0f2454_20 : Cases norm_06ea1a0f2454_20 .aligned .opposed := obligation _ _

/- 《漳州市户外广告和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d1f3330236
-/
/- 原文节选　第二十三条　城市管理部门应当建立定期巡查制度，督促设置人履行维护管理责任。 -/
def norm_5385b59c8073_23 : Norm := ⟨"城市管理部门", "建立定期巡查制度，督促设置人履行维护管理责任", .require⟩
theorem cases_5385b59c8073_23 : Cases norm_5385b59c8073_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市管理部门应当将户外广告设置许可或者备案、招牌设置备案、监督检查以及行政处罚等有关信息纳入政务信息系统，方便公众查询和监督。 -/
def norm_5385b59c8073_25 : Norm := ⟨"城市管理部门", "将户外广告设置许可或者备案、招牌设置备案、监督检查以及行政处罚等有关信息纳入政务信息系统，方便公众查询和监督", .require⟩
theorem cases_5385b59c8073_25 : Cases norm_5385b59c8073_25 .aligned .opposed := obligation _ _

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
-/
/- 原文节选　第六条　政务服务机构应当按照各自职责，确保进驻的政务服务事项在政务服务中心实质运行。 -/
def norm_04c9c217521d_6 : Norm := ⟨"政务服务机构", "按照各自职责，确保进驻的政务服务事项在政务服务中心实质运行", .require⟩
theorem cases_04c9c217521d_6 : Cases norm_04c9c217521d_6 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　政务服务机构应当编制可容缺受理的政务服务事项清单，明确政务服务事项的主要申请材料、可容缺受理的材料和补件管理要求，并向社会公布。 -/
def norm_04c9c217521d_11 : Norm := ⟨"政务服务机构", "编制可容缺受理的政务服务事项清单，明确政务服务事项的主要申请材料、可容缺受理的材料和补件管理要求，并向社会公布", .require⟩
theorem cases_04c9c217521d_11 : Cases norm_04c9c217521d_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　政务服务机构应当主动精准推送惠企政策，实现符合条件的企业免予申报直接享受政策。 -/
def norm_04c9c217521d_12 : Norm := ⟨"政务服务机构", "主动精准推送惠企政策，实现符合条件的企业免予申报直接享受政策", .require⟩
theorem cases_04c9c217521d_12 : Cases norm_04c9c217521d_12 .aligned .opposed := obligation _ _

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
-/
/- 原文节选　第七条　市人民政府应当协同相邻设区的市人民政府做好相邻海域养殖污染防治工作重大事项，组织有关部门开展海域养殖污染防治联合执法。 -/
def norm_d9b4be4ef8e4_7 : Norm := ⟨"市人民政府", "协同相邻设区的市人民政府做好相邻海域养殖污染防治工作重大事项，组织有关部门开展海域养殖污染防治联合执法", .require⟩
theorem cases_d9b4be4ef8e4_7 : Cases norm_d9b4be4ef8e4_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　海洋渔业主管部门应当会同有关部门依据国土空间规划，依法编制养殖水域滩涂规划，科学划定海域养殖限养区和养殖区，报同级人民政府批准后公布实施。 -/
def norm_d9b4be4ef8e4_10 : Norm := ⟨"海洋渔业主管部门", "会同有关部门依据国土空间规划，依法编制养殖水域滩涂规划，科学划定海域养殖限养区和养殖区，报同级人民政府批准后公布实施", .require⟩
theorem cases_d9b4be4ef8e4_10 : Cases norm_d9b4be4ef8e4_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　沿海县级人民政府应当建立禁养区内海域养殖的清理和退出机制。 -/
def norm_d9b4be4ef8e4_12 : Norm := ⟨"沿海县级人民政府", "建立禁养区内海域养殖的清理和退出机制", .require⟩
theorem cases_d9b4be4ef8e4_12 : Cases norm_d9b4be4ef8e4_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市海洋渔业主管部门和县级人民政府海域养殖监督管理部门应当加强对海域养殖中使用的渔药、饵料、饲料、添加剂等投入品的监督检查，鼓励和推广使用低含磷饲料。 -/
def norm_d9b4be4ef8e4_16 : Norm := ⟨"市海洋渔业主管部门和县级人民政府海域养殖监督管理部门", "加强对海域养殖中使用的渔药、饵料、饲料、添加剂等投入品的监督检查，鼓励和推广使用低含磷饲料", .require⟩
theorem cases_d9b4be4ef8e4_16 : Cases norm_d9b4be4ef8e4_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　沿海县级人民政府应当指导养殖单位和个人对木质渔排、泡沫浮球等传统养殖设施进行升级改造，对符合条件的单位和个人提供政策扶持。 -/
def norm_d9b4be4ef8e4_17 : Norm := ⟨"沿海县级人民政府", "指导养殖单位和个人对木质渔排、泡沫浮球等传统养殖设施进行升级改造，对符合条件的单位和个人提供政策扶持", .require⟩
theorem cases_d9b4be4ef8e4_17 : Cases norm_d9b4be4ef8e4_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　沿海县级人民政府应当建立健全长效监督管理机制，负责对本辖区内海域养殖生产生活垃圾、废弃养殖设施和清塘淤泥的相关监督管理处置工作。 -/
def norm_d9b4be4ef8e4_18 : Norm := ⟨"沿海县级人民政府", "建立健全长效监督管理机制，负责对本辖区内海域养殖生产生活垃圾、废弃养殖设施和清塘淤泥的相关监督管理处置工作", .require⟩
theorem cases_d9b4be4ef8e4_18 : Cases norm_d9b4be4ef8e4_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　自然资源主管部门应当会同生态环境、海洋渔业等有关部门编制海洋生态修复规划，并实施因海域养殖遭到破坏的海洋生态系统的生态修复重大工程。 -/
def norm_d9b4be4ef8e4_22 : Norm := ⟨"自然资源主管部门", "会同生态环境、海洋渔业等有关部门编制海洋生态修复规划，并实施因海域养殖遭到破坏的海洋生态系统的生态修复重大工程", .require⟩
theorem cases_d9b4be4ef8e4_22 : Cases norm_d9b4be4ef8e4_22 .aligned .opposed := obligation _ _

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
-/
/- 原文节选　第十四条　建设单位应当按照海绵城市建设专项规划、建设要求和技术标准，将海绵城市相关建设内容纳入项目建议书、可行性研究报告、规划方案设计、初步设计、施工图设计。 -/
def norm_643663e2c9d1_14 : Norm := ⟨"建设单位", "按照海绵城市建设专项规划、建设要求和技术标准，将海绵城市相关建设内容纳入项目建议书、可行性研究报告、规划方案设计、初步设计、施工图设计", .require⟩
theorem cases_643663e2c9d1_14 : Cases norm_643663e2c9d1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　市人民政府应当结合气候地质条件、建设项目特点等实际情况，依法制定有关海绵城市建设豁免清单，并向社会公布。 -/
def norm_643663e2c9d1_16 : Norm := ⟨"市人民政府", "结合气候地质条件、建设项目特点等实际情况，依法制定有关海绵城市建设豁免清单，并向社会公布", .require⟩
theorem cases_643663e2c9d1_16 : Cases norm_643663e2c9d1_16 .aligned .opposed := obligation _ _

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
-/
/- 原文节选　第十六条　市人民政府应当制定生活垃圾分类投放指南并向社会公布，指导生活垃圾分类投放。 -/
def norm_cbaa54626751_16 : Norm := ⟨"市人民政府", "制定生活垃圾分类投放指南并向社会公布，指导生活垃圾分类投放", .require⟩
theorem cases_cbaa54626751_16 : Cases norm_cbaa54626751_16 .aligned .opposed := obligation _ _

/- 《漳州水仙花保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
-/
/- 原文节选　第二条　市人民政府和漳州水仙花传统种植区所在地县（区）人民政府应当将漳州水仙花保护管理工作纳入国民经济和社会发展规划，建立漳州水仙花保护发展激励机制，安排资金用于漳州水仙花标准的推广实施、传统种植区建设、品牌文化宣传等产业发展举措。 -/
def norm_711183634ab7_2 : Norm := ⟨"市人民政府和漳州水仙花传统种植区所在地县（区）人民政府", "将漳州水仙花保护管理工作纳入国民经济和社会发展规划，建立漳州水仙花保护发展激励机制，安排资金用于漳州水仙花标准的推广实施、传统种植区建设、品牌文化宣传等产业发展举措", .require⟩
theorem cases_711183634ab7_2 : Cases norm_711183634ab7_2 .aligned .opposed := obligation _ _

/- 原文节选　第五条　市林业主管部门应当会同漳州水仙花传统种植区所在地县（区）人民政府以及市自然资源、农业农村、水利等有关部门组织编制漳州水仙花保护专项规划，报市人民政府批准后公布实施。 -/
def norm_711183634ab7_5 : Norm := ⟨"市林业主管部门", "会同漳州水仙花传统种植区所在地县（区）人民政府以及市自然资源、农业农村、水利等有关部门组织编制漳州水仙花保护专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_711183634ab7_5 : Cases norm_711183634ab7_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　市人民政府应当将漳州水仙花技术标准、产销信息、奖补政策等有关信息纳入政务信息系统，方便公众查询和监督。 -/
def norm_711183634ab7_6 : Norm := ⟨"市人民政府", "将漳州水仙花技术标准、产销信息、奖补政策等有关信息纳入政务信息系统，方便公众查询和监督", .require⟩
theorem cases_711183634ab7_6 : Cases norm_711183634ab7_6 .aligned .opposed := obligation _ _

/- 原文节选　第十条　漳州水仙花传统种植区所在地县（区）人民政府应当依法加强漳州水仙花传统种植区的道路交通、水利设施、电力设施、种苗基地、园艺设施、科研、储藏晾晒场所、生产技术服务体系等建设。 -/
def norm_711183634ab7_10 : Norm := ⟨"漳州水仙花传统种植区所在地县（区）人民政府", "依法加强漳州水仙花传统种植区的道路交通、水利设施、电力设施、种苗基地、园艺设施、科研、储藏晾晒场所、生产技术服务体系等建设", .require⟩
theorem cases_711183634ab7_10 : Cases norm_711183634ab7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　市人民政府应当构建漳州水仙花文化传播平台，建设漳州水仙花文化主题公园、文化展示馆、传习体验馆等载体，推动发展漳州水仙花文艺创作、演出展览、旅游节事等产业。 -/
def norm_711183634ab7_11 : Norm := ⟨"市人民政府", "构建漳州水仙花文化传播平台，建设漳州水仙花文化主题公园、文化展示馆、传习体验馆等载体，推动发展漳州水仙花文艺创作、演出展览、旅游节事等产业", .require⟩
theorem cases_711183634ab7_11 : Cases norm_711183634ab7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　市人民政府应当推动漳州水仙花非物质文化遗产代表性项目和传承人的评审、认定、培训以及专项职业能力考核，建立漳州水仙花科研、种植和雕刻人才库，促进漳州水仙花传统技艺永续传承。 -/
def norm_711183634ab7_12 : Norm := ⟨"市人民政府", "推动漳州水仙花非物质文化遗产代表性项目和传承人的评审、认定、培训以及专项职业能力考核，建立漳州水仙花科研、种植和雕刻人才库，促进漳州水仙花传统技艺永续传承", .require⟩
theorem cases_711183634ab7_12 : Cases norm_711183634ab7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　市人民政府应当加强漳州水仙花原种保护、新品种研发繁育工作，建立水仙花种源基地和种质资源库，做好种质资源的收集、鉴定、登记、保存和推荐使用工作，对获得国家业务主管部门授予的植物新品种所有权人给予奖励。 -/
def norm_711183634ab7_15 : Norm := ⟨"市人民政府", "加强漳州水仙花原种保护、新品种研发繁育工作，建立水仙花种源基地和种质资源库，做好种质资源的收集、鉴定、登记、保存和推荐使用工作，对获得国家业务主管部门授予的植物新品种所有权人给予奖励", .require⟩
theorem cases_711183634ab7_15 : Cases norm_711183634ab7_15 .aligned .opposed := obligation _ _

end LocalLaw.Duty
