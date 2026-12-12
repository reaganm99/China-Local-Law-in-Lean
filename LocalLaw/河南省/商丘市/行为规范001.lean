import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《商丘古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807f20c372e5
-/
/- 原文节选　第十五条　睢阳区人民政府应当对归德府古城内的文物保护单位、历史建筑、古树名木设置保护标志，建立保护档案。 -/
def norm_a385226236e7_15 : Norm := ⟨"睢阳区人民政府", "对归德府古城内的文物保护单位、历史建筑、古树名木设置保护标志，建立保护档案", .require⟩
theorem cases_a385226236e7_15 : Cases norm_a385226236e7_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　商丘市人民政府应当完善归德府古城内的排污管网，收集污水，建设集中处理设施，达标排放。 -/
def norm_a385226236e7_16 : Norm := ⟨"商丘市人民政府", "完善归德府古城内的排污管网，收集污水，建设集中处理设施，达标排放", .require⟩
theorem cases_a385226236e7_16 : Cases norm_a385226236e7_16 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　睢阳区人民政府应当对建设控制地带内的周代宋国故城遗址、阏伯台、八关斋等加强保护。 -/
def norm_a385226236e7_19 : Norm := ⟨"睢阳区人民政府", "对建设控制地带内的周代宋国故城遗址、阏伯台、八关斋等加强保护", .require⟩
theorem cases_a385226236e7_19 : Cases norm_a385226236e7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　商丘市人民政府和睢阳区人民政府应当对商丘古城传统文化、艺术、历史故事、历史人物、民俗、地方风情和传统产品加强保护和宣传。 -/
def norm_a385226236e7_20 : Norm := ⟨"商丘市人民政府和睢阳区人民政府", "对商丘古城传统文化、艺术、历史故事、历史人物、民俗、地方风情和传统产品加强保护和宣传", .require⟩
theorem cases_a385226236e7_20 : Cases norm_a385226236e7_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　商丘市人民政府应当在商丘历史文化名城保护规划中编制商丘古城保护详细规划。 -/
def norm_a385226236e7_22 : Norm := ⟨"商丘市人民政府", "在商丘历史文化名城保护规划中编制商丘古城保护详细规划", .require⟩
theorem cases_a385226236e7_22 : Cases norm_a385226236e7_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　睢阳区人民政府应当加强归德府古城内垃圾网点的标准化建设，推行生活垃圾分类制度。 -/
def norm_a385226236e7_30 : Norm := ⟨"睢阳区人民政府", "加强归德府古城内垃圾网点的标准化建设，推行生活垃圾分类制度", .require⟩
theorem cases_a385226236e7_30 : Cases norm_a385226236e7_30 .aligned .opposed := obligation _ _

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
-/
/- 原文节选　第二十四条　任何单位和个人不得在中小学校、幼儿园规划用地范围内、校园围墙上建造或者倚建与教育无关的永久性建筑物、构筑物和其他设施。 -/
def norm_66a9bb86ca12_24 : Norm := ⟨"任何单位和个人", "在中小学校、幼儿园规划用地范围内、校园围墙上建造或者倚建与教育无关的永久性建筑物、构筑物和其他设施", .forbid⟩
theorem cases_66a9bb86ca12_24 : Cases norm_66a9bb86ca12_24 .opposed .aligned := prohibition _ _

/- 原文节选　第三十一条　开发建设单位应当按照建设工程规划许可证的规定配建中小学校、幼儿园，并在施工现场和房屋销售现场公示配建中小学校、幼儿园的产权归属、办学性质、规模和标准、计划开工和计划竣工日期等信息。 -/
def norm_66a9bb86ca12_31 : Norm := ⟨"开发建设单位", "按照建设工程规划许可证的规定配建中小学校、幼儿园，并在施工现场和房屋销售现场公示配建中小学校、幼儿园的产权归属、办学性质、规模和标准、计划开工和计划竣工日期等信息", .require⟩
theorem cases_66a9bb86ca12_31 : Cases norm_66a9bb86ca12_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　自然资源和规划部门应当对开发建设单位配套建设的中小学校、幼儿园是否符合规划条件、规划许可、建设时序等内容进行核实。 -/
def norm_66a9bb86ca12_32 : Norm := ⟨"自然资源和规划部门", "对开发建设单位配套建设的中小学校、幼儿园是否符合规划条件、规划许可、建设时序等内容进行核实", .require⟩
theorem cases_66a9bb86ca12_32 : Cases norm_66a9bb86ca12_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　开发建设单位应当在竣工验收合格后三个月内，按照协议移交配套建设的中小学校、幼儿园和相关资料，并协助办理不动产登记。 -/
def norm_66a9bb86ca12_33 : Norm := ⟨"开发建设单位", "在竣工验收合格后三个月内，按照协议移交配套建设的中小学校、幼儿园和相关资料，并协助办理不动产登记", .require⟩
theorem cases_66a9bb86ca12_33 : Cases norm_66a9bb86ca12_33 .aligned .opposed := obligation _ _

/- 《商丘市中心城区河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018991bbaac43df3
-/
/- 原文节选　第六条　市水行政主管部门应当会同发展改革、自然资源和规划、生态环境等部门根据市级国土空间总体规划和防洪规划，按照城区河道防洪排涝、蓄水调水、生态景观等基本功能的标准，编制城区河道综合治理专项规划。 -/
def norm_dc52aa856450_6 : Norm := ⟨"市水行政主管部门", "会同发展改革、自然资源和规划、生态环境等部门根据市级国土空间总体规划和防洪规划，按照城区河道防洪排涝、蓄水调水、生态景观等基本功能的标准，编制城区河道综合治理专项规划", .require⟩
theorem cases_dc52aa856450_6 : Cases norm_dc52aa856450_6 .aligned .opposed := obligation _ _

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
-/
/- 原文节选　第十九条　任何单位和个人不得擅自占用农田机井沟渠。 -/
def norm_436f31576348_19 : Norm := ⟨"任何单位和个人", "擅自占用农田机井沟渠", .forbid⟩
theorem cases_436f31576348_19 : Cases norm_436f31576348_19 .opposed .aligned := prohibition _ _

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
-/
/- 原文节选　第十八条　城市公共供水企业应当根据城市供水行政主管部门规定的城市公共供水管道及其附属设施的安全保护范围和保护要求，设置明显警示标志、采取防护措施。 -/
def norm_ec39fe8976c3_18 : Norm := ⟨"城市公共供水企业", "根据城市供水行政主管部门规定的城市公共供水管道及其附属设施的安全保护范围和保护要求，设置明显警示标志、采取防护措施", .require⟩
theorem cases_ec39fe8976c3_18 : Cases norm_ec39fe8976c3_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　市人民政府应当加强城市供水水质的监测能力建设，使水质检测机构在检测设备、技术等方面具备达到国家标准要求的检测能力。 -/
def norm_ec39fe8976c3_20 : Norm := ⟨"市人民政府", "加强城市供水水质的监测能力建设，使水质检测机构在检测设备、技术等方面具备达到国家标准要求的检测能力", .require⟩
theorem cases_ec39fe8976c3_20 : Cases norm_ec39fe8976c3_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　城市公共供水企业和自建设施供水单位应当按照国家或者地方规定的水压标准，向用户不间断供水。 -/
def norm_ec39fe8976c3_24 : Norm := ⟨"城市公共供水企业和自建设施供水单位", "按照国家或者地方规定的水压标准，向用户不间断供水", .require⟩
theorem cases_ec39fe8976c3_24 : Cases norm_ec39fe8976c3_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　二次供水设施管理单位应当配备专（兼）职管理人员，并建立卫生管理制度。 -/
def norm_ec39fe8976c3_39 : Norm := ⟨"二次供水设施管理单位", "配备专（兼）职管理人员，并建立卫生管理制度", .require⟩
theorem cases_ec39fe8976c3_39 : Cases norm_ec39fe8976c3_39 .aligned .opposed := obligation _ _

/- 《商丘市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807e3a611090
-/
/- 原文节选　第十一条　市容环境卫生行政主管部门应当会同城乡规划、住房和城乡建设、卫生计生、工商、市场发展等有关部门，根据国家、省城市容貌标准，制定本行政区域的城市容貌标准，经本级人民政府批准后公布实施。 -/
def norm_a6c9aa1e22f1_11 : Norm := ⟨"市容环境卫生行政主管部门", "会同城乡规划、住房和城乡建设、卫生计生、工商、市场发展等有关部门，根据国家、省城市容貌标准，制定本行政区域的城市容貌标准，经本级人民政府批准后公布实施", .require⟩
theorem cases_a6c9aa1e22f1_11 : Cases norm_a6c9aa1e22f1_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　任何单位和个人不得依附于建（构）筑物违法搭建附属设施。 -/
def norm_a6c9aa1e22f1_13 : Norm := ⟨"任何单位和个人", "依附于建（构）筑物违法搭建附属设施", .forbid⟩
theorem cases_a6c9aa1e22f1_13 : Cases norm_a6c9aa1e22f1_13 .opposed .aligned := prohibition _ _

/- 原文节选　第十五条　任何单位和个人不得在城市道路两侧或者公共场所堆放物料或者商品、设置气模、搭建临时建（构）筑物及其他设施。 -/
def norm_a6c9aa1e22f1_15 : Norm := ⟨"任何单位和个人", "在城市道路两侧或者公共场所堆放物料或者商品、设置气模、搭建临时建（构）筑物及其他设施", .forbid⟩
theorem cases_a6c9aa1e22f1_15 : Cases norm_a6c9aa1e22f1_15 .opposed .aligned := prohibition _ _

/- 原文节选　第四十条　城市环境卫生专业单位应当根据季节变化按照作业规范和环境卫生标准要求，对道路及其他公共场所定时清扫，及时保洁。 -/
def norm_a6c9aa1e22f1_40 : Norm := ⟨"城市环境卫生专业单位", "根据季节变化按照作业规范和环境卫生标准要求，对道路及其他公共场所定时清扫，及时保洁", .require⟩
theorem cases_a6c9aa1e22f1_40 : Cases norm_a6c9aa1e22f1_40 .aligned .opposed := obligation _ _

/- 《商丘市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807c52af1d28
-/
/- 原文节选　第六条　负有扬尘污染防治监督管理职责的部门应当公开投诉举报方式，依法受理、处理投诉举报，并为举报人保密。 -/
def norm_331a29eef70e_6 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "公开投诉举报方式，依法受理、处理投诉举报，并为举报人保密", .require⟩
theorem cases_331a29eef70e_6 : Cases norm_331a29eef70e_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　负有扬尘污染防治监督管理职责的部门应当依法对扬尘污染防治工作实施监督管理和现场检查。 -/
def norm_331a29eef70e_7 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "依法对扬尘污染防治工作实施监督管理和现场检查", .require⟩
theorem cases_331a29eef70e_7 : Cases norm_331a29eef70e_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　建设单位应当将防治扬尘污染的费用列入工程造价，作为不可竞争费用纳入工程建设成本，并在施工承包合同中明确施工单位扬尘污染防治责任。 -/
def norm_331a29eef70e_8 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，作为不可竞争费用纳入工程建设成本，并在施工承包合同中明确施工单位扬尘污染防治责任", .require⟩
theorem cases_331a29eef70e_8 : Cases norm_331a29eef70e_8 .aligned .opposed := obligation _ _

/- 《商丘市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183833e0faa5943
-/
/- 原文节选　第六条　居民应当学习必要的消防知识，掌握安全用火、用电、用气和防火、灭火常识及逃生技能，增强自防自救能力。 -/
def norm_a8c97fc4fc55_6 : Norm := ⟨"居民", "学习必要的消防知识，掌握安全用火、用电、用气和防火、灭火常识及逃生技能，增强自防自救能力", .require⟩
theorem cases_a8c97fc4fc55_6 : Cases norm_a8c97fc4fc55_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　供水单位应当定期维护市政公共消火栓以及其他消防供水设施，保证居民住宅区消防用水。 -/
def norm_a8c97fc4fc55_12 : Norm := ⟨"供水单位", "定期维护市政公共消火栓以及其他消防供水设施，保证居民住宅区消防用水", .require⟩
theorem cases_a8c97fc4fc55_12 : Cases norm_a8c97fc4fc55_12 .aligned .opposed := obligation _ _

/- 《商丘市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807d179f1087
-/
/- 原文节选　第六条　任何单位和个人应当遵守有关法律、法规的规定，依法保护市区饮用水水源安全，并有权对污染损害市区饮用水水源的行为进行劝阻、制止和举报。 -/
def norm_da10778a139f_6 : Norm := ⟨"任何单位和个人", "遵守有关法律、法规的规定，依法保护市区饮用水水源安全，并有权对污染损害市区饮用水水源的行为进行劝阻、制止和举报", .require⟩
theorem cases_da10778a139f_6 : Cases norm_da10778a139f_6 .aligned .opposed := obligation _ _

/- 原文节选　第九条　市人民政府应当在市区饮用水水源保护区的边界设立明确的地理界标和明显的警示标志。 -/
def norm_da10778a139f_9 : Norm := ⟨"市人民政府", "在市区饮用水水源保护区的边界设立明确的地理界标和明显的警示标志", .require⟩
theorem cases_da10778a139f_9 : Cases norm_da10778a139f_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　市区饮用水地表水源所在地公安机关应当在市区饮用水地表水源保护区划定危险化学品运输车辆限制通行的区域，并设置限行标志。 -/
def norm_da10778a139f_10 : Norm := ⟨"市区饮用水地表水源所在地公安机关", "在市区饮用水地表水源保护区划定危险化学品运输车辆限制通行的区域，并设置限行标志", .require⟩
theorem cases_da10778a139f_10 : Cases norm_da10778a139f_10 .aligned .opposed := obligation _ _

/- 《商丘市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018581779c6b0d15
-/
/- 原文节选　第二十一条　公民应当文明用餐，适度消费，合理点餐，避免浪费，提倡分餐制，使用公筷公勺，鼓励餐后带走剩余食物。 -/
def norm_441ce5c388cc_21 : Norm := ⟨"公民", "文明用餐，适度消费，合理点餐，避免浪费，提倡分餐制，使用公筷公勺，鼓励餐后带走剩余食物", .require⟩
theorem cases_441ce5c388cc_21 : Cases norm_441ce5c388cc_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　公民应当文明上网，遵守互联网传播秩序，理性表达，传播正能量，自觉抵制网络谣言和不良信息。 -/
def norm_441ce5c388cc_23 : Norm := ⟨"公民", "文明上网，遵守互联网传播秩序，理性表达，传播正能量，自觉抵制网络谣言和不良信息", .require⟩
theorem cases_441ce5c388cc_23 : Cases norm_441ce5c388cc_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　教育行政部门和学校应当推进文明校园建设，开展文明素质教育，提升学生和教师的文明素养。 -/
def norm_441ce5c388cc_29 : Norm := ⟨"教育行政部门和学校", "推进文明校园建设，开展文明素质教育，提升学生和教师的文明素养", .require⟩
theorem cases_441ce5c388cc_29 : Cases norm_441ce5c388cc_29 .aligned .opposed := obligation _ _

/- 《商丘市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a0acc8926102
-/
/- 原文节选　第二十一条　农业农村部门应当根据气象灾害预报预警信息和气候预测情况，引导气象灾害影响区域的种植户、养殖户采取有效措施，避免、减轻气象灾害造成的损失。 -/
def norm_ee5e55183f5b_21 : Norm := ⟨"农业农村部门", "根据气象灾害预报预警信息和气候预测情况，引导气象灾害影响区域的种植户、养殖户采取有效措施，避免、减轻气象灾害造成的损失", .require⟩
theorem cases_ee5e55183f5b_21 : Cases norm_ee5e55183f5b_21 .aligned .opposed := obligation _ _

/- 《商丘市黄河故道湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807d96381d52
-/
/- 原文节选　第十条　市人民政府自然资源主管部门应当根据市国土空间规划和省湿地保护规划，在黄河故道湿地资源调查的基础上会同有关部门组织编制黄河故道湿地保护专项规划，报市人民政府批准后组织实施，并报省人民政府湿地主管部门备案。 -/
def norm_7594c013bc0d_10 : Norm := ⟨"市人民政府自然资源主管部门", "根据市国土空间规划和省湿地保护规划，在黄河故道湿地资源调查的基础上会同有关部门组织编制黄河故道湿地保护专项规划，报市人民政府批准后组织实施，并报省人民政府湿地主管部门备案", .require⟩
theorem cases_7594c013bc0d_10 : Cases norm_7594c013bc0d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　市人民政府自然资源主管部门应当会同有关部门和县（区）人民政府编制黄河故道湿地名录，并向社会公布。 -/
def norm_7594c013bc0d_13 : Norm := ⟨"市人民政府自然资源主管部门", "会同有关部门和县（区）人民政府编制黄河故道湿地名录，并向社会公布", .require⟩
theorem cases_7594c013bc0d_13 : Cases norm_7594c013bc0d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县（区）人民政府应当在黄河故道湿地保护范围埋设界桩、界碑，设立保护标志，标明湿地的名称、类型、保护级别、保护范围、管理机构或者责任单位、保护管理部门。 -/
def norm_7594c013bc0d_15 : Norm := ⟨"县（区）人民政府", "在黄河故道湿地保护范围埋设界桩、界碑，设立保护标志，标明湿地的名称、类型、保护级别、保护范围、管理机构或者责任单位、保护管理部门", .require⟩
theorem cases_7594c013bc0d_15 : Cases norm_7594c013bc0d_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县（区）黄河故道湿地管理机构应当加强对黄河故道湿地的日常监督管理工作，建立黄河故道湿地保护工作的巡查、检查制度，发现破坏黄河故道湿地的行为，及时制止并报告有关主管部门。 -/
def norm_7594c013bc0d_26 : Norm := ⟨"县（区）黄河故道湿地管理机构", "加强对黄河故道湿地的日常监督管理工作，建立黄河故道湿地保护工作的巡查、检查制度，发现破坏黄河故道湿地的行为，及时制止并报告有关主管部门", .require⟩
theorem cases_7594c013bc0d_26 : Cases norm_7594c013bc0d_26 .aligned .opposed := obligation _ _

/- 《商丘市黄河故道生态林保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08046e8a01a53
-/
/- 原文节选　第六条　市人民政府林业主管部门应当依据国土空间规划，编制黄河故道生态林保护专项规划，报市人民政府批准后实施。 -/
def norm_aba14773c211_6 : Norm := ⟨"市人民政府林业主管部门", "依据国土空间规划，编制黄河故道生态林保护专项规划，报市人民政府批准后实施", .require⟩
theorem cases_aba14773c211_6 : Cases norm_aba14773c211_6 .aligned .opposed := obligation _ _

end LocalLaw.Duty
