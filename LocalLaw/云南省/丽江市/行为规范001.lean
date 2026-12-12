import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
-/
/- 原文节选　第七条　村（居）民委员会应当通过村规民约（居民公约）制定乡村清洁管理制度，协助乡（镇）人民政府、街道办事处做好本区域内的乡村清洁工作。 -/
def norm_7f8750089561_7 : Norm := ⟨"村（居）民委员会", "通过村规民约（居民公约）制定乡村清洁管理制度，协助乡（镇）人民政府、街道办事处做好本区域内的乡村清洁工作", .require⟩
theorem cases_7f8750089561_7 : Cases norm_7f8750089561_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　各级人民政府应当因地制宜推行生活垃圾分类工作，逐步实现乡村生活垃圾处理减量化、资源化和无害化。 -/
def norm_7f8750089561_10 : Norm := ⟨"各级人民政府", "因地制宜推行生活垃圾分类工作，逐步实现乡村生活垃圾处理减量化、资源化和无害化", .require⟩
theorem cases_7f8750089561_10 : Cases norm_7f8750089561_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府农业农村部门应当推广生态农业、绿色植保和农业废弃物综合利用等农业清洁生产技术，提高农作物秸秆综合利用水平，促进农业环境改善。 -/
def norm_7f8750089561_12 : Norm := ⟨"县级以上人民政府农业农村部门", "推广生态农业、绿色植保和农业废弃物综合利用等农业清洁生产技术，提高农作物秸秆综合利用水平，促进农业环境改善", .require⟩
theorem cases_7f8750089561_12 : Cases norm_7f8750089561_12 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　各级人民政府及其有关部门应当把培育文明健康、绿色环保生活方式作为践行社会主义核心价值观的重要内容，开展多种形式的乡村清洁宣传教育。 -/
def norm_7f8750089561_16 : Norm := ⟨"各级人民政府及其有关部门", "把培育文明健康、绿色环保生活方式作为践行社会主义核心价值观的重要内容，开展多种形式的乡村清洁宣传教育", .require⟩
theorem cases_7f8750089561_16 : Cases norm_7f8750089561_16 .aligned .opposed := obligation _ _

/- 《丽江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196604083d133da
-/
/- 原文节选　第六条　市人民代表大会及其常务委员会应当加强对立法工作的组织协调，发挥在立法工作中的主导作用。 -/
def norm_ce7feb9a3e25_6 : Norm := ⟨"市人民代表大会及其常务委员会", "加强对立法工作的组织协调，发挥在立法工作中的主导作用", .require⟩
theorem cases_ce7feb9a3e25_6 : Cases norm_ce7feb9a3e25_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　有关委员会应当提前参与有关方面的地方性法规草案起草工作。 -/
def norm_ce7feb9a3e25_12 : Norm := ⟨"有关委员会", "提前参与有关方面的地方性法规草案起草工作", .require⟩
theorem cases_ce7feb9a3e25_12 : Cases norm_ce7feb9a3e25_12 .aligned .opposed := obligation _ _

/- 原文节选　第六十一条　常务委员会应当加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切。 -/
def norm_ce7feb9a3e25_61 : Norm := ⟨"常务委员会", "加强地方立法宣传工作，通过多种形式发布立法信息、介绍情况、回应关切", .require⟩
theorem cases_ce7feb9a3e25_61 : Cases norm_ce7feb9a3e25_61 .aligned .opposed := obligation _ _

/- 原文节选　第六十二条　常务委员会应当加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力。 -/
def norm_ce7feb9a3e25_62 : Norm := ⟨"常务委员会", "加强立法工作队伍建设，配备专业人员，加强人员培训，着力提高立法能力", .require⟩
theorem cases_ce7feb9a3e25_62 : Cases norm_ce7feb9a3e25_62 .aligned .opposed := obligation _ _

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
-/
/- 原文节选　第十一条　市市容环境卫生行政主管部门应当会同有关部门依据国民经济和社会发展规划、国土空间规划，编制生活垃圾分类管理专项规划，报市人民政府批准后公布实施。 -/
def norm_8aaffd0a314c_11 : Norm := ⟨"市市容环境卫生行政主管部门", "会同有关部门依据国民经济和社会发展规划、国土空间规划，编制生活垃圾分类管理专项规划，报市人民政府批准后公布实施", .require⟩
theorem cases_8aaffd0a314c_11 : Cases norm_8aaffd0a314c_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县（区）人民政府应当根据生活垃圾分类管理专项规划，制定生活垃圾分类投放、分类收集、分类运输、分类处置设施建设计划，并组织实施。 -/
def norm_8aaffd0a314c_12 : Norm := ⟨"县（区）人民政府", "根据生活垃圾分类管理专项规划，制定生活垃圾分类投放、分类收集、分类运输、分类处置设施建设计划，并组织实施", .require⟩
theorem cases_8aaffd0a314c_12 : Cases norm_8aaffd0a314c_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市容环境卫生行政主管部门应当会同有关部门，组织制定生活垃圾分类设施建设规范，并向社会公布。 -/
def norm_8aaffd0a314c_13 : Norm := ⟨"市容环境卫生行政主管部门", "会同有关部门，组织制定生活垃圾分类设施建设规范，并向社会公布", .require⟩
theorem cases_8aaffd0a314c_13 : Cases norm_8aaffd0a314c_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市容环境卫生行政主管部门应当会同有关部门制定城市生活垃圾具体分类目录以及生活垃圾分类操作指南，并向社会公布。 -/
def norm_8aaffd0a314c_20 : Norm := ⟨"市容环境卫生行政主管部门", "会同有关部门制定城市生活垃圾具体分类目录以及生活垃圾分类操作指南，并向社会公布", .require⟩
theorem cases_8aaffd0a314c_20 : Cases norm_8aaffd0a314c_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　市容环境卫生行政主管部门应当会同有关部门协商确定分类收集、运输作业时间和路线，并向社会公布。 -/
def norm_8aaffd0a314c_25 : Norm := ⟨"市容环境卫生行政主管部门", "会同有关部门协商确定分类收集、运输作业时间和路线，并向社会公布", .require⟩
theorem cases_8aaffd0a314c_25 : Cases norm_8aaffd0a314c_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　市容环境卫生行政主管部门应当建立生活垃圾分类管理的监督检查制度，对生活垃圾分类投放、收集、运输、处置情况进行监督检查，逐步建立全市统一的生活垃圾分类监管信息系统，实现全流程监管信息共享，并及时向社会公开检查情况和查处结果。 -/
def norm_8aaffd0a314c_36 : Norm := ⟨"市容环境卫生行政主管部门", "建立生活垃圾分类管理的监督检查制度，对生活垃圾分类投放、收集、运输、处置情况进行监督检查，逐步建立全市统一的生活垃圾分类监管信息系统，实现全流程监管信息共享，并及时向社会公开检查情况和查处结果", .require⟩
theorem cases_8aaffd0a314c_36 : Cases norm_8aaffd0a314c_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　市容环境卫生行政主管部门应当制定本行政区域生活垃圾收集、运输、处置应急预案，建立和完善应急机制，确保紧急或者特殊情况下生活垃圾管理的正常秩序。 -/
def norm_8aaffd0a314c_37 : Norm := ⟨"市容环境卫生行政主管部门", "制定本行政区域生活垃圾收集、运输、处置应急预案，建立和完善应急机制，确保紧急或者特殊情况下生活垃圾管理的正常秩序", .require⟩
theorem cases_8aaffd0a314c_37 : Cases norm_8aaffd0a314c_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　市容环境卫生行政主管部门应当畅通举报和投诉渠道，并向社会公布投诉举报的方式、处理流程、时限和反馈机制等。 -/
def norm_8aaffd0a314c_38 : Norm := ⟨"市容环境卫生行政主管部门", "畅通举报和投诉渠道，并向社会公布投诉举报的方式、处理流程、时限和反馈机制等", .require⟩
theorem cases_8aaffd0a314c_38 : Cases norm_8aaffd0a314c_38 .aligned .opposed := obligation _ _

/- 《丽江市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e865c71ea
-/
/- 原文节选　第十五条　任何单位和个人不得擅自占用或者挖掘城市道路、桥涵、隧道、广场、公园、公共绿地。 -/
def norm_66e083786c55_15 : Norm := ⟨"任何单位和个人", "擅自占用或者挖掘城市道路、桥涵、隧道、广场、公园、公共绿地", .forbid⟩
theorem cases_66e083786c55_15 : Cases norm_66e083786c55_15 .opposed .aligned := prohibition _ _

/- 原文节选　第三十五条　交通运输行政部门应当适时调整城市公交运力总量，科学设计公交运营线路，增加站点覆盖率，提高公交汽车的准点率。 -/
def norm_66e083786c55_35 : Norm := ⟨"交通运输行政部门", "适时调整城市公交运力总量，科学设计公交运营线路，增加站点覆盖率，提高公交汽车的准点率", .require⟩
theorem cases_66e083786c55_35 : Cases norm_66e083786c55_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　公安机关交通管理部门应当保障城市道路交通顺畅。 -/
def norm_66e083786c55_37 : Norm := ⟨"公安机关交通管理部门", "保障城市道路交通顺畅", .require⟩
theorem cases_66e083786c55_37 : Cases norm_66e083786c55_37 .aligned .opposed := obligation _ _

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
-/
/- 原文节选　第七条　公民应当践行社会主义核心价值观，弘扬中华民族传统美德，尊重公序良俗，遵守市民公约、村规民约、居民公约、行业准则以及其他文明规范，自觉养成良好文明习惯。 -/
def norm_7e89b130f6b0_7 : Norm := ⟨"公民", "践行社会主义核心价值观，弘扬中华民族传统美德，尊重公序良俗，遵守市民公约、村规民约、居民公约、行业准则以及其他文明规范，自觉养成良好文明习惯", .require⟩
theorem cases_7e89b130f6b0_7 : Cases norm_7e89b130f6b0_7 .aligned .opposed := obligation _ _

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
-/
/- 原文节选　第六条　旅游行业组织应当健全完善行业自律制度，引导会员诚信经营、公平竞争，推动行业信用建设，依法维护会员和旅游者的合法权益。 -/
def norm_d62a4ddcdbe3_6 : Norm := ⟨"旅游行业组织", "健全完善行业自律制度，引导会员诚信经营、公平竞争，推动行业信用建设，依法维护会员和旅游者的合法权益", .require⟩
theorem cases_d62a4ddcdbe3_6 : Cases norm_d62a4ddcdbe3_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　旅游经营者应当承担旅游安全的主体责任，建立健全安全管理制度和应急预案，引导旅游者购买旅游保险产品，妥善处置旅游突发事件。 -/
def norm_d62a4ddcdbe3_20 : Norm := ⟨"旅游经营者", "承担旅游安全的主体责任，建立健全安全管理制度和应急预案，引导旅游者购买旅游保险产品，妥善处置旅游突发事件", .require⟩
theorem cases_d62a4ddcdbe3_20 : Cases norm_d62a4ddcdbe3_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市旅游行政主管部门应当加强对旅游服务和旅游设施的标准化等级管理，提高旅游服务质量。 -/
def norm_d62a4ddcdbe3_33 : Norm := ⟨"市旅游行政主管部门", "加强对旅游服务和旅游设施的标准化等级管理，提高旅游服务质量", .require⟩
theorem cases_d62a4ddcdbe3_33 : Cases norm_d62a4ddcdbe3_33 .aligned .opposed := obligation _ _

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
-/
/- 原文节选　第六条　市人民政府应当建立健全相应的工作机制，统筹协调漾弓江流域水生态环境保护的重大事项。 -/
def norm_05e1837b6982_6 : Norm := ⟨"市人民政府", "建立健全相应的工作机制，统筹协调漾弓江流域水生态环境保护的重大事项", .require⟩
theorem cases_05e1837b6982_6 : Cases norm_05e1837b6982_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府生态环境主管部门应当会同有关部门将漾弓江流域水污染防治纳入全市重点流域水污染防治规划。 -/
def norm_05e1837b6982_9 : Norm := ⟨"市人民政府生态环境主管部门", "会同有关部门将漾弓江流域水污染防治纳入全市重点流域水污染防治规划", .require⟩
theorem cases_05e1837b6982_9 : Cases norm_05e1837b6982_9 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县（区）人民政府应当对未纳入城乡污水管网的农村生活污水，采用污染治理与资源利用相结合、工程措施与生态措施相结合、集中与分散相结合等方式进行就近净化处理。 -/
def norm_05e1837b6982_18 : Norm := ⟨"县（区）人民政府", "对未纳入城乡污水管网的农村生活污水，采用污染治理与资源利用相结合、工程措施与生态措施相结合、集中与分散相结合等方式进行就近净化处理", .require⟩
theorem cases_05e1837b6982_18 : Cases norm_05e1837b6982_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县（区）人民政府应当加强对漾弓江流域旅游景区、景点、乡村旅游集中区域、农贸市场、城中村、城乡结合部、车辆维修清洗、再生资源回收站（点）等区域和场所的公共卫生管理，督促相关责任人及时清扫、分类收集、妥善处理产生的生活垃圾。 -/
def norm_05e1837b6982_20 : Norm := ⟨"县（区）人民政府", "加强对漾弓江流域旅游景区、景点、乡村旅游集中区域、农贸市场、城中村、城乡结合部、车辆维修清洗、再生资源回收站（点）等区域和场所的公共卫生管理，督促相关责任人及时清扫、分类收集、妥善处理产生的生活垃圾", .require⟩
theorem cases_05e1837b6982_20 : Cases norm_05e1837b6982_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县（区）人民政府应当组织有关部门采取控源截污、清淤疏浚、湿地修复、生态保护带建设等措施，统筹推进山水林田湖草沙一体化保护和系统治理，保护和修复水生态系统，提升水体自净能力。 -/
def norm_05e1837b6982_22 : Norm := ⟨"县（区）人民政府", "组织有关部门采取控源截污、清淤疏浚、湿地修复、生态保护带建设等措施，统筹推进山水林田湖草沙一体化保护和系统治理，保护和修复水生态系统，提升水体自净能力", .require⟩
theorem cases_05e1837b6982_22 : Cases norm_05e1837b6982_22 .aligned .opposed := obligation _ _

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
-/
/- 原文节选　第六条　各级人民政府和有关部门应当加强饮用水水源保护和节约用水的宣传教育，弘扬各民族保护水源优秀传统文化，提高公众参与饮用水水源保护的意识和能力。 -/
def norm_c3ea6ddcb00c_6 : Norm := ⟨"各级人民政府和有关部门", "加强饮用水水源保护和节约用水的宣传教育，弘扬各民族保护水源优秀传统文化，提高公众参与饮用水水源保护的意识和能力", .require⟩
theorem cases_c3ea6ddcb00c_6 : Cases norm_c3ea6ddcb00c_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　各级人民政府应当加强保护区以及周边城乡环境综合整治，完善城乡生活污水、生活垃圾处理设施建设，推广沼气池，改造化粪池以及农村厕所，防止生活污水、生活垃圾污染饮用水水源。 -/
def norm_c3ea6ddcb00c_25 : Norm := ⟨"各级人民政府", "加强保护区以及周边城乡环境综合整治，完善城乡生活污水、生活垃圾处理设施建设，推广沼气池，改造化粪池以及农村厕所，防止生活污水、生活垃圾污染饮用水水源", .require⟩
theorem cases_c3ea6ddcb00c_25 : Cases norm_c3ea6ddcb00c_25 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　市人民政府应当建立跨县（区）的饮用水水源保护联防联控和执法协作机制，提高跨县（区）饮用水水污染防治监督管理水平。 -/
def norm_c3ea6ddcb00c_33 : Norm := ⟨"市人民政府", "建立跨县（区）的饮用水水源保护联防联控和执法协作机制，提高跨县（区）饮用水水污染防治监督管理水平", .require⟩
theorem cases_c3ea6ddcb00c_33 : Cases norm_c3ea6ddcb00c_33 .aligned .opposed := obligation _ _

end LocalLaw.Duty
