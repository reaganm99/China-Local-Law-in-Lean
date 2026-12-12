import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
-/
/- 原文节选　第三条　各级人民政府应当对本行政区域的大气环境质量负责。 -/
def norm_224eedd27f0b_3 : Norm := ⟨"各级人民政府", "对本行政区域的大气环境质量负责", .require⟩
theorem cases_224eedd27f0b_3 : Cases norm_224eedd27f0b_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　企业事业单位和其他生产经营者应当采取有效措施，防止和减少大气污染，并对造成的损害依法承担责任。 -/
def norm_224eedd27f0b_5 : Norm := ⟨"企业事业单位和其他生产经营者", "采取有效措施，防止和减少大气污染，并对造成的损害依法承担责任", .require⟩
theorem cases_224eedd27f0b_5 : Cases norm_224eedd27f0b_5 .aligned .opposed := obligation _ _

/- 原文节选　第九条　县级以上人民政府应当根据本行政区域大气环境质量状况、大气环境承载力和重点大气污染物排放总量控制指标的要求，编制本行政区域大气污染防治规划并组织实施。 -/
def norm_224eedd27f0b_9 : Norm := ⟨"县级以上人民政府", "根据本行政区域大气环境质量状况、大气环境承载力和重点大气污染物排放总量控制指标的要求，编制本行政区域大气污染防治规划并组织实施", .require⟩
theorem cases_224eedd27f0b_9 : Cases norm_224eedd27f0b_9 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　省人民政府生态环境主管部门应当建立大气环境监测制度，完善大气环境质量和大气污染源监测体系。 -/
def norm_224eedd27f0b_15 : Norm := ⟨"省人民政府生态环境主管部门", "建立大气环境监测制度，完善大气环境质量和大气污染源监测体系", .require⟩
theorem cases_224eedd27f0b_15 : Cases norm_224eedd27f0b_15 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　排污单位应当建立大气环境保护责任制度，明确单位负责人和相关人员的责任，制定大气污染防治设施操作规程，建立环境保护管理台账。 -/
def norm_224eedd27f0b_20 : Norm := ⟨"排污单位", "建立大气环境保护责任制度，明确单位负责人和相关人员的责任，制定大气污染防治设施操作规程，建立环境保护管理台账", .require⟩
theorem cases_224eedd27f0b_20 : Cases norm_224eedd27f0b_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当限制高硫分、高灰分煤炭开采。 -/
def norm_224eedd27f0b_23 : Norm := ⟨"各级人民政府", "限制高硫分、高灰分煤炭开采", .require⟩
theorem cases_224eedd27f0b_23 : Cases norm_224eedd27f0b_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　城市人民政府应当在燃煤供热地区推进热电联产和集中供热。 -/
def norm_224eedd27f0b_25 : Norm := ⟨"城市人民政府", "在燃煤供热地区推进热电联产和集中供热", .require⟩
theorem cases_224eedd27f0b_25 : Cases norm_224eedd27f0b_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　设区的市人民政府应当根据大气环境质量改善要求，将城市建成区划定为禁煤区，并逐渐扩展。 -/
def norm_224eedd27f0b_26 : Norm := ⟨"设区的市人民政府", "根据大气环境质量改善要求，将城市建成区划定为禁煤区，并逐渐扩展", .require⟩
theorem cases_224eedd27f0b_26 : Cases norm_224eedd27f0b_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当加强民用散煤管理。 -/
def norm_224eedd27f0b_27 : Norm := ⟨"各级人民政府", "加强民用散煤管理", .require⟩
theorem cases_224eedd27f0b_27 : Cases norm_224eedd27f0b_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　排污单位应当严格控制生产过程中产生的粉尘和气态污染物的排放。 -/
def norm_224eedd27f0b_31 : Norm := ⟨"排污单位", "严格控制生产过程中产生的粉尘和气态污染物的排放", .require⟩
theorem cases_224eedd27f0b_31 : Cases norm_224eedd27f0b_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当根据本地实际，改善道路交通状况，优化交通运输结构，减少交通运输产生的大气污染物。 -/
def norm_224eedd27f0b_32 : Norm := ⟨"县级以上人民政府", "根据本地实际，改善道路交通状况，优化交通运输结构，减少交通运输产生的大气污染物", .require⟩
theorem cases_224eedd27f0b_32 : Cases norm_224eedd27f0b_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当推广符合国家标准的节能环保型和新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公交、出租、市容环境卫生、邮政、物流配送、机场铁路通勤等用车和公务用车使用节能环保型和新能源汽车。 -/
def norm_224eedd27f0b_33 : Norm := ⟨"县级以上人民政府", "推广符合国家标准的节能环保型和新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公交、出租、市容环境卫生、邮政、物流配送、机场铁路通勤等用车和公务用车使用节能环保型和新能源汽车", .require⟩
theorem cases_224eedd27f0b_33 : Cases norm_224eedd27f0b_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　机动车维修单位应当按照防治大气污染的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准。 -/
def norm_224eedd27f0b_36 : Norm := ⟨"机动车维修单位", "按照防治大气污染的要求和国家有关技术规范对在用机动车进行维修，使其达到规定的排放标准", .require⟩
theorem cases_224eedd27f0b_36 : Cases norm_224eedd27f0b_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　公安机关交通管理部门应当依法对维修或者改造后大气污染物排放仍不符合规定标准的机动车予以强制报废。 -/
def norm_224eedd27f0b_38 : Norm := ⟨"公安机关交通管理部门", "依法对维修或者改造后大气污染物排放仍不符合规定标准的机动车予以强制报废", .require⟩
theorem cases_224eedd27f0b_38 : Cases norm_224eedd27f0b_38 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当支持和推广使用严于国家标准的车用燃油和清洁车用能源。 -/
def norm_224eedd27f0b_40 : Norm := ⟨"县级以上人民政府", "支持和推广使用严于国家标准的车用燃油和清洁车用能源", .require⟩
theorem cases_224eedd27f0b_40 : Cases norm_224eedd27f0b_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当建立机动车排放污染防治联动执法机制。 -/
def norm_224eedd27f0b_41 : Norm := ⟨"县级以上人民政府", "建立机动车排放污染防治联动执法机制", .require⟩
theorem cases_224eedd27f0b_41 : Cases norm_224eedd27f0b_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十三条　建设单位应当将防治扬尘污染的费用列入工程造价，并在工程承包合同中明确扬尘污染防治责任。 -/
def norm_224eedd27f0b_43 : Norm := ⟨"建设单位", "将防治扬尘污染的费用列入工程造价，并在工程承包合同中明确扬尘污染防治责任", .require⟩
theorem cases_224eedd27f0b_43 : Cases norm_224eedd27f0b_43 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　矿山企业应当按照设计和开发利用方案作业，设置废石、废渣、泥土等专门存放地，并采取围挡、硬化施工道路、洒水降尘、设置防风抑尘网等防尘、降尘措施，并及时进行生态修复，防治扬尘污染。 -/
def norm_224eedd27f0b_44 : Norm := ⟨"矿山企业", "按照设计和开发利用方案作业，设置废石、废渣、泥土等专门存放地，并采取围挡、硬化施工道路、洒水降尘、设置防风抑尘网等防尘、降尘措施，并及时进行生态修复，防治扬尘污染", .require⟩
theorem cases_224eedd27f0b_44 : Cases norm_224eedd27f0b_44 .aligned .opposed := obligation _ _

/- 原文节选　第五十一条　县级以上人民政府民政部门应当加强对殡葬服务机构祭祀活动的监督管理，引导公民文明、绿色祭祀，防止产生大气污染。 -/
def norm_224eedd27f0b_51 : Norm := ⟨"县级以上人民政府民政部门", "加强对殡葬服务机构祭祀活动的监督管理，引导公民文明、绿色祭祀，防止产生大气污染", .require⟩
theorem cases_224eedd27f0b_51 : Cases norm_224eedd27f0b_51 .aligned .opposed := obligation _ _

/- 原文节选　第五十三条　县级以上人民政府应当制定重污染天气应急预案，报上一级人民政府生态环境主管部门备案，并向社会公布。 -/
def norm_224eedd27f0b_53 : Norm := ⟨"县级以上人民政府", "制定重污染天气应急预案，报上一级人民政府生态环境主管部门备案，并向社会公布", .require⟩
theorem cases_224eedd27f0b_53 : Cases norm_224eedd27f0b_53 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府应当依据重污染天气的预警等级，采取大气污染防治法规定的应急措施。 -/
def norm_224eedd27f0b_55 : Norm := ⟨"县级以上人民政府", "依据重污染天气的预警等级，采取大气污染防治法规定的应急措施", .require⟩
theorem cases_224eedd27f0b_55 : Cases norm_224eedd27f0b_55 .aligned .opposed := obligation _ _

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
-/
/- 原文节选　第三条　县级以上人民政府应当加强对女职工劳动保护工作的领导，采取措施保护女职工的合法权益，将女职工劳动保护纳入社会信用体系。 -/
def norm_3dd6d638f74d_3 : Norm := ⟨"县级以上人民政府", "加强对女职工劳动保护工作的领导，采取措施保护女职工的合法权益，将女职工劳动保护纳入社会信用体系", .require⟩
theorem cases_3dd6d638f74d_3 : Cases norm_3dd6d638f74d_3 .aligned .opposed := obligation _ _

/- 原文节选　第七条　企业以及实行企业化管理的事业单位应当就女职工劳动保护事项与职工方开展集体协商，订立女职工权益保护专项集体合同。 -/
def norm_3dd6d638f74d_7 : Norm := ⟨"企业以及实行企业化管理的事业单位", "就女职工劳动保护事项与职工方开展集体协商，订立女职工权益保护专项集体合同", .require⟩
theorem cases_3dd6d638f74d_7 : Cases norm_3dd6d638f74d_7 .aligned .opposed := obligation _ _

/- 原文节选　第九条　用人单位应当对从事有职业危害作业的女职工组织上岗前、在岗期间和离岗时职业健康检查，建立职业健康检查档案，如实告知其检查结果。 -/
def norm_3dd6d638f74d_9 : Norm := ⟨"用人单位", "对从事有职业危害作业的女职工组织上岗前、在岗期间和离岗时职业健康检查，建立职业健康检查档案，如实告知其检查结果", .require⟩
theorem cases_3dd6d638f74d_9 : Cases norm_3dd6d638f74d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　用人单位应当为在职女职工每人每月发放不低于三十元的卫生费。 -/
def norm_3dd6d638f74d_10 : Norm := ⟨"用人单位", "为在职女职工每人每月发放不低于三十元的卫生费", .require⟩
theorem cases_3dd6d638f74d_10 : Cases norm_3dd6d638f74d_10 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　用人单位应当采取措施妥善解决从事流动性或者分散性工作的女职工在生理卫生、哺乳等方面的困难。 -/
def norm_3dd6d638f74d_18 : Norm := ⟨"用人单位", "采取措施妥善解决从事流动性或者分散性工作的女职工在生理卫生、哺乳等方面的困难", .require⟩
theorem cases_3dd6d638f74d_18 : Cases norm_3dd6d638f74d_18 .aligned .opposed := obligation _ _

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
-/
/- 原文节选　第七条　学校应当履行安全管理主体责任，落实学校安全工作负责制。 -/
def norm_e27fb7a7b4a1_7 : Norm := ⟨"学校", "履行安全管理主体责任，落实学校安全工作负责制", .require⟩
theorem cases_e27fb7a7b4a1_7 : Cases norm_e27fb7a7b4a1_7 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府卫生健康主管部门应当加强对学校卫生防疫和卫生保健工作的监督指导，实施学校公共卫生风险监测，督促学校落实传染病防控措施，协助建立精神卫生医疗机构对学校心理健康教育和心理危机干预的支持协作机制。 -/
def norm_e27fb7a7b4a1_14 : Norm := ⟨"县级以上人民政府卫生健康主管部门", "加强对学校卫生防疫和卫生保健工作的监督指导，实施学校公共卫生风险监测，督促学校落实传染病防控措施，协助建立精神卫生医疗机构对学校心理健康教育和心理危机干预的支持协作机制", .require⟩
theorem cases_e27fb7a7b4a1_14 : Cases norm_e27fb7a7b4a1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　网信部门应当加强网络内容管理，开展网络生态治理和法治宣传教育，协调涉校网络舆情应急处置，会同公安部门查处利用网络从事危害学生身心健康的行为。 -/
def norm_e27fb7a7b4a1_17 : Norm := ⟨"网信部门", "加强网络内容管理，开展网络生态治理和法治宣传教育，协调涉校网络舆情应急处置，会同公安部门查处利用网络从事危害学生身心健康的行为", .require⟩
theorem cases_e27fb7a7b4a1_17 : Cases norm_e27fb7a7b4a1_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　学校应当建立健全安全管理制度和工作责任制，严格执行入职报告、准入查询和侵害未成年人案件强制报告制度。 -/
def norm_e27fb7a7b4a1_18 : Norm := ⟨"学校", "建立健全安全管理制度和工作责任制，严格执行入职报告、准入查询和侵害未成年人案件强制报告制度", .require⟩
theorem cases_e27fb7a7b4a1_18 : Cases norm_e27fb7a7b4a1_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　学校应当落实安全保卫制度。 -/
def norm_e27fb7a7b4a1_20 : Norm := ⟨"学校", "落实安全保卫制度", .require⟩
theorem cases_e27fb7a7b4a1_20 : Cases norm_e27fb7a7b4a1_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　学校应当按照相关标准在校园门口设置硬质防冲撞设施。 -/
def norm_e27fb7a7b4a1_22 : Norm := ⟨"学校", "按照相关标准在校园门口设置硬质防冲撞设施", .require⟩
theorem cases_e27fb7a7b4a1_22 : Cases norm_e27fb7a7b4a1_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　学校应当加强实训室、水暖电气以及电梯、锅炉、压力容器等特种设备的日常安全管理和定期检测维护。 -/
def norm_e27fb7a7b4a1_23 : Norm := ⟨"学校", "加强实训室、水暖电气以及电梯、锅炉、压力容器等特种设备的日常安全管理和定期检测维护", .require⟩
theorem cases_e27fb7a7b4a1_23 : Cases norm_e27fb7a7b4a1_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　学校应当依法履行消防安全职责，健全消防安全制度，严格消防安全管理，每周组织防火巡查，及时消除火灾隐患。 -/
def norm_e27fb7a7b4a1_27 : Norm := ⟨"学校", "依法履行消防安全职责，健全消防安全制度，严格消防安全管理，每周组织防火巡查，及时消除火灾隐患", .require⟩
theorem cases_e27fb7a7b4a1_27 : Cases norm_e27fb7a7b4a1_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　学校应当建立食品和饮用水安全管理制度，规范学校食堂管理和校外供餐管理，落实陪餐制度。 -/
def norm_e27fb7a7b4a1_28 : Norm := ⟨"学校", "建立食品和饮用水安全管理制度，规范学校食堂管理和校外供餐管理，落实陪餐制度", .require⟩
theorem cases_e27fb7a7b4a1_28 : Cases norm_e27fb7a7b4a1_28 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　设立食堂的学校应当依法取得食品卫生许可，每周开展食品安全自查，加强对食品采购、加工、供应、留样、餐饮器具清洗消毒等环节的管理，建立工作台账。 -/
def norm_e27fb7a7b4a1_29 : Norm := ⟨"设立食堂的学校", "依法取得食品卫生许可，每周开展食品安全自查，加强对食品采购、加工、供应、留样、餐饮器具清洗消毒等环节的管理，建立工作台账", .require⟩
theorem cases_e27fb7a7b4a1_29 : Cases norm_e27fb7a7b4a1_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　学校应当加强对校园内道路和通行车辆的交通安全管理，合理设置车辆停放位置、警示标识和减速装置。 -/
def norm_e27fb7a7b4a1_30 : Norm := ⟨"学校", "加强对校园内道路和通行车辆的交通安全管理，合理设置车辆停放位置、警示标识和减速装置", .require⟩
theorem cases_e27fb7a7b4a1_30 : Cases norm_e27fb7a7b4a1_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　学校应当建立校园电动自行车管理制度，设置符合消防要求的电动自行车停放充电场所，加强充电设施日常维护检修和巡查登记，开展电动自行车安全教育，及时纠正违规停放、充电等行为。 -/
def norm_e27fb7a7b4a1_31 : Norm := ⟨"学校", "建立校园电动自行车管理制度，设置符合消防要求的电动自行车停放充电场所，加强充电设施日常维护检修和巡查登记，开展电动自行车安全教育，及时纠正违规停放、充电等行为", .require⟩
theorem cases_e27fb7a7b4a1_31 : Cases norm_e27fb7a7b4a1_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　学校应当按照规定建立健全防治学生欺凌和暴力工作制度，做好防范和教育培训工作，定期开展隐患排查。 -/
def norm_e27fb7a7b4a1_32 : Norm := ⟨"学校", "按照规定建立健全防治学生欺凌和暴力工作制度，做好防范和教育培训工作，定期开展隐患排查", .require⟩
theorem cases_e27fb7a7b4a1_32 : Cases norm_e27fb7a7b4a1_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　学校应当建立预防性侵害、性骚扰工作制度。 -/
def norm_e27fb7a7b4a1_33 : Norm := ⟨"学校", "建立预防性侵害、性骚扰工作制度", .require⟩
theorem cases_e27fb7a7b4a1_33 : Cases norm_e27fb7a7b4a1_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　学校应当按照国家规定设置医院或者卫生室，配备具有执业资格的医务人员或者卫生保健教师，落实学生定期健康体检制度，做好传染病疫情等突发公共卫生事件的预防控制工作。 -/
def norm_e27fb7a7b4a1_34 : Norm := ⟨"学校", "按照国家规定设置医院或者卫生室，配备具有执业资格的医务人员或者卫生保健教师，落实学生定期健康体检制度，做好传染病疫情等突发公共卫生事件的预防控制工作", .require⟩
theorem cases_e27fb7a7b4a1_34 : Cases norm_e27fb7a7b4a1_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　学校应当建立学生宿舍安全管理制度，配备专人负责学生宿舍管理，落实巡查责任，加强安全管理。 -/
def norm_e27fb7a7b4a1_35 : Norm := ⟨"学校", "建立学生宿舍安全管理制度，配备专人负责学生宿舍管理，落实巡查责任，加强安全管理", .require⟩
theorem cases_e27fb7a7b4a1_35 : Cases norm_e27fb7a7b4a1_35 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　学校应当加强网络和信息安全管理，保护学生和教师信息，防止信息泄露、篡改、丢失。 -/
def norm_e27fb7a7b4a1_37 : Norm := ⟨"学校", "加强网络和信息安全管理，保护学生和教师信息，防止信息泄露、篡改、丢失", .require⟩
theorem cases_e27fb7a7b4a1_37 : Cases norm_e27fb7a7b4a1_37 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　特殊教育学校应当加强学校无障碍环境建设，配备必要的残疾人教育教学、康复评估和康复训练等仪器设备，为残疾学生学习、生活提供便利，保障残疾学生人身安全。 -/
def norm_e27fb7a7b4a1_38 : Norm := ⟨"特殊教育学校", "加强学校无障碍环境建设，配备必要的残疾人教育教学、康复评估和康复训练等仪器设备，为残疾学生学习、生活提供便利，保障残疾学生人身安全", .require⟩
theorem cases_e27fb7a7b4a1_38 : Cases norm_e27fb7a7b4a1_38 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　专门学校应当加强对接受专门教育的未成年人的安全管理，有针对性地开展道德教育、法治教育、心理健康教育。 -/
def norm_e27fb7a7b4a1_39 : Norm := ⟨"专门学校", "加强对接受专门教育的未成年人的安全管理，有针对性地开展道德教育、法治教育、心理健康教育", .require⟩
theorem cases_e27fb7a7b4a1_39 : Cases norm_e27fb7a7b4a1_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府教育行政部门应当将安全教育纳入幼儿园、普通中小学校、特殊教育学校、专门学校校（园）长和教师继续教育的必修内容。 -/
def norm_e27fb7a7b4a1_40 : Norm := ⟨"县级以上人民政府教育行政部门", "将安全教育纳入幼儿园、普通中小学校、特殊教育学校、专门学校校（园）长和教师继续教育的必修内容", .require⟩
theorem cases_e27fb7a7b4a1_40 : Cases norm_e27fb7a7b4a1_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　学校应当按照国家课程标准和地方课程设置要求，将安全教育纳入教学内容，对学生开展安全教育，培养学生的安全意识，提高学生的自我防护能力。 -/
def norm_e27fb7a7b4a1_41 : Norm := ⟨"学校", "按照国家课程标准和地方课程设置要求，将安全教育纳入教学内容，对学生开展安全教育，培养学生的安全意识，提高学生的自我防护能力", .require⟩
theorem cases_e27fb7a7b4a1_41 : Cases norm_e27fb7a7b4a1_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　学校应当根据不同年龄阶段学生的生理、心理特点和可能遇到的安全风险，采取适当方式开展交通安全、消防安全、气象灾害防御、防震减灾、食品和药品安全、卫生防疫、校园欺凌和暴力伤害、性侵害等方面的教育，提升学生的安全意识和应急避险技能。 -/
def norm_e27fb7a7b4a1_42 : Norm := ⟨"学校", "根据不同年龄阶段学生的生理、心理特点和可能遇到的安全风险，采取适当方式开展交通安全、消防安全、气象灾害防御、防震减灾、食品和药品安全、卫生防疫、校园欺凌和暴力伤害、性侵害等方面的教育，提升学生的安全意识和应急避险技能", .require⟩
theorem cases_e27fb7a7b4a1_42 : Cases norm_e27fb7a7b4a1_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十四条　县级以上人民政府应当加强对学校安全事故预防与处理工作的领导，建立工作协调机制，组织、协调有关部门做好相关工作。 -/
def norm_e27fb7a7b4a1_44 : Norm := ⟨"县级以上人民政府", "加强对学校安全事故预防与处理工作的领导，建立工作协调机制，组织、协调有关部门做好相关工作", .require⟩
theorem cases_e27fb7a7b4a1_44 : Cases norm_e27fb7a7b4a1_44 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　司法行政部门应当健全学校安全事故处理的法律服务机制，组织法律援助机构依法为学校安全事故当事人提供法律援助，指导律师事务所、公证机构等为当事人提供法律服务。 -/
def norm_e27fb7a7b4a1_48 : Norm := ⟨"司法行政部门", "健全学校安全事故处理的法律服务机制，组织法律援助机构依法为学校安全事故当事人提供法律援助，指导律师事务所、公证机构等为当事人提供法律服务", .require⟩
theorem cases_e27fb7a7b4a1_48 : Cases norm_e27fb7a7b4a1_48 .aligned .opposed := obligation _ _

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
-/
/- 原文节选　第四条　县级以上人民政府应当加强对安全生产工作的领导，根据国民经济和社会发展规划，制定安全生产规划，并组织实施。 -/
def norm_d5ea0dcba52e_4 : Norm := ⟨"县级以上人民政府", "加强对安全生产工作的领导，根据国民经济和社会发展规划，制定安全生产规划，并组织实施", .require⟩
theorem cases_d5ea0dcba52e_4 : Cases norm_d5ea0dcba52e_4 .aligned .opposed := obligation _ _

/- 原文节选　第七条　各级人民政府及有关部门应当加强安全生产宣传教育，普及安全生产知识。 -/
def norm_d5ea0dcba52e_7 : Norm := ⟨"各级人民政府及有关部门", "加强安全生产宣传教育，普及安全生产知识", .require⟩
theorem cases_d5ea0dcba52e_7 : Cases norm_d5ea0dcba52e_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　生产经营单位应当建立健全全员安全生产责任制，明确全员安全生产责任范围、监督检查和考核标准等内容，编制安全生产责任清单。 -/
def norm_d5ea0dcba52e_11 : Norm := ⟨"生产经营单位", "建立健全全员安全生产责任制，明确全员安全生产责任范围、监督检查和考核标准等内容，编制安全生产责任清单", .require⟩
theorem cases_d5ea0dcba52e_11 : Cases norm_d5ea0dcba52e_11 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　生产经营单位应当建立安全风险分级管控制度，对安全风险进行全面辨识、评估、分级，并编制安全风险分级管控清单，落实管控措施。 -/
def norm_d5ea0dcba52e_19 : Norm := ⟨"生产经营单位", "建立安全风险分级管控制度，对安全风险进行全面辨识、评估、分级，并编制安全风险分级管控清单，落实管控措施", .require⟩
theorem cases_d5ea0dcba52e_19 : Cases norm_d5ea0dcba52e_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　生产经营单位应当及时排查治理事故隐患，如实记录排查、治理、评估、验收等内容。 -/
def norm_d5ea0dcba52e_20 : Norm := ⟨"生产经营单位", "及时排查治理事故隐患，如实记录排查、治理、评估、验收等内容", .require⟩
theorem cases_d5ea0dcba52e_20 : Cases norm_d5ea0dcba52e_20 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　化工园区以及涉及重大危险源的生产经营单位应当开展安全风险智能化管控平台建设。 -/
def norm_d5ea0dcba52e_33 : Norm := ⟨"化工园区以及涉及重大危险源的生产经营单位", "开展安全风险智能化管控平台建设", .require⟩
theorem cases_d5ea0dcba52e_33 : Cases norm_d5ea0dcba52e_33 .aligned .opposed := obligation _ _

/- 原文节选　第五十五条　县级以上人民政府应当加强安全生产监督管理执法力量建设，按照国家和省的规定配备安全生产监督管理执法人员，保障监管执法所需的制式服装和标志、用车、装备、办公设施。 -/
def norm_d5ea0dcba52e_55 : Norm := ⟨"县级以上人民政府", "加强安全生产监督管理执法力量建设，按照国家和省的规定配备安全生产监督管理执法人员，保障监管执法所需的制式服装和标志、用车、装备、办公设施", .require⟩
theorem cases_d5ea0dcba52e_55 : Cases norm_d5ea0dcba52e_55 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　负有安全生产监督管理职责的部门应当落实安全生产监管责任，按照相关规定对生产经营单位实行分级分类监管。 -/
def norm_d5ea0dcba52e_60 : Norm := ⟨"负有安全生产监督管理职责的部门", "落实安全生产监管责任，按照相关规定对生产经营单位实行分级分类监管", .require⟩
theorem cases_d5ea0dcba52e_60 : Cases norm_d5ea0dcba52e_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十四条　县级以上人民政府应当建立健全生产安全事故应急救援体系，完善应急救援机制，建立相应的应急救援队伍，保障应急救援工作经费和应急救援物资、装备的足额储备。 -/
def norm_d5ea0dcba52e_64 : Norm := ⟨"县级以上人民政府", "建立健全生产安全事故应急救援体系，完善应急救援机制，建立相应的应急救援队伍，保障应急救援工作经费和应急救援物资、装备的足额储备", .require⟩
theorem cases_d5ea0dcba52e_64 : Cases norm_d5ea0dcba52e_64 .aligned .opposed := obligation _ _

/- 原文节选　第六十五条　县级以上人民政府应当组织有关部门制定本行政区域内生产安全事故的应急救援预案。 -/
def norm_d5ea0dcba52e_65 : Norm := ⟨"县级以上人民政府", "组织有关部门制定本行政区域内生产安全事故的应急救援预案", .require⟩
theorem cases_d5ea0dcba52e_65 : Cases norm_d5ea0dcba52e_65 .aligned .opposed := obligation _ _

/- 原文节选　第六十八条　县级以上人民政府应急管理部门应当定期统计、分析本行政区域内发生生产安全事故的情况，并及时向社会公布。 -/
def norm_d5ea0dcba52e_68 : Norm := ⟨"县级以上人民政府应急管理部门", "定期统计、分析本行政区域内发生生产安全事故的情况，并及时向社会公布", .require⟩
theorem cases_d5ea0dcba52e_68 : Cases norm_d5ea0dcba52e_68 .aligned .opposed := obligation _ _

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
-/
/- 原文节选　第五条　各级人民政府应当加强宗教工作，建立健全宗教工作机制，落实宗教工作责任，保障工作力量和必要的工作条件。 -/
def norm_3db002981768_5 : Norm := ⟨"各级人民政府", "加强宗教工作，建立健全宗教工作机制，落实宗教工作责任，保障工作力量和必要的工作条件", .require⟩
theorem cases_3db002981768_5 : Cases norm_3db002981768_5 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　宗教教职人员应当由宗教团体按照全国性宗教团体制定的办法认定，并报县级以上宗教事务部门备案。 -/
def norm_3db002981768_17 : Norm := ⟨"宗教教职人员", "由宗教团体按照全国性宗教团体制定的办法认定，并报县级以上宗教事务部门备案", .require⟩
theorem cases_3db002981768_17 : Cases norm_3db002981768_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上宗教事务部门应当与网络安全和信息化、通信管理、公安等部门建立健全工作协调机制，依法对互联网宗教信息服务进行监督管理。 -/
def norm_3db002981768_25 : Norm := ⟨"县级以上宗教事务部门", "与网络安全和信息化、通信管理、公安等部门建立健全工作协调机制，依法对互联网宗教信息服务进行监督管理", .require⟩
theorem cases_3db002981768_25 : Cases norm_3db002981768_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上宗教事务部门和其他相关部门应当加强监督管理，遏制宗教商业化倾向。 -/
def norm_3db002981768_28 : Norm := ⟨"县级以上宗教事务部门和其他相关部门", "加强监督管理，遏制宗教商业化倾向", .require⟩
theorem cases_3db002981768_28 : Cases norm_3db002981768_28 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
-/
/- 原文节选　第十条　代表应当参加大会全体会议、代表团全体会议、小组会议，审议列入会议议程的各项议案和报告。 -/
def norm_7c3410b654ad_10 : Norm := ⟨"代表", "参加大会全体会议、代表团全体会议、小组会议，审议列入会议议程的各项议案和报告", .require⟩
theorem cases_7c3410b654ad_10 : Cases norm_7c3410b654ad_10 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上的各级人民代表大会常务委员会应当加强对代表联络站的业务指导和培训，定期听取工作汇报。 -/
def norm_7c3410b654ad_36 : Norm := ⟨"县级以上的各级人民代表大会常务委员会", "加强对代表联络站的业务指导和培训，定期听取工作汇报", .require⟩
theorem cases_7c3410b654ad_36 : Cases norm_7c3410b654ad_36 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上的各级人民代表大会常务委员会应当有计划地采取远程学习、集体学习等形式，组织代表学习法律知识和其他专业知识，组织集体学习每年不少于一次。 -/
def norm_7c3410b654ad_41 : Norm := ⟨"县级以上的各级人民代表大会常务委员会", "有计划地采取远程学习、集体学习等形式，组织代表学习法律知识和其他专业知识，组织集体学习每年不少于一次", .require⟩
theorem cases_7c3410b654ad_41 : Cases norm_7c3410b654ad_41 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
-/
/- 原文节选　第三条　县级以上人民政府应当加强对农业技术推广工作的领导，将其纳入国民经济和社会发展规划及年度计划，完善农业技术推广体系，加强基础设施和队伍建设，保障工作经费，加快农业技术普及应用，提升农业科技服务能力。 -/
def norm_fee73ff7866d_3 : Norm := ⟨"县级以上人民政府", "加强对农业技术推广工作的领导，将其纳入国民经济和社会发展规划及年度计划，完善农业技术推广体系，加强基础设施和队伍建设，保障工作经费，加快农业技术普及应用，提升农业科技服务能力", .require⟩
theorem cases_fee73ff7866d_3 : Cases norm_fee73ff7866d_3 .aligned .opposed := obligation _ _

/- 原文节选　第九条　乡镇人民政府应当根据产业需求、森林资源、水系和水利设施分布、农村集体经济组织以及成员数量、服务范围等因素，合理配备农业技术服务岗和专业技术人员，并纳入全省农业专业技术人员队伍体系。 -/
def norm_fee73ff7866d_9 : Norm := ⟨"乡镇人民政府", "根据产业需求、森林资源、水系和水利设施分布、农村集体经济组织以及成员数量、服务范围等因素，合理配备农业技术服务岗和专业技术人员，并纳入全省农业专业技术人员队伍体系", .require⟩
theorem cases_fee73ff7866d_9 : Cases norm_fee73ff7866d_9 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当采取定向培养、公开招聘等方式，充实和加强基层农业技术推广队伍。 -/
def norm_fee73ff7866d_12 : Norm := ⟨"县级以上人民政府", "采取定向培养、公开招聘等方式，充实和加强基层农业技术推广队伍", .require⟩
theorem cases_fee73ff7866d_12 : Cases norm_fee73ff7866d_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当支持农业科研单位和有关学校建立有利于农业技术推广人才发展的管理、评价、流动、激励机制，发挥人才、科研、成果优势，开展农业技术开发和推广工作。 -/
def norm_fee73ff7866d_13 : Norm := ⟨"县级以上人民政府", "支持农业科研单位和有关学校建立有利于农业技术推广人才发展的管理、评价、流动、激励机制，发挥人才、科研、成果优势，开展农业技术开发和推广工作", .require⟩
theorem cases_fee73ff7866d_13 : Cases norm_fee73ff7866d_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上农业技术推广部门应当制定农业技术推广年度计划，落实推广措施。 -/
def norm_fee73ff7866d_15 : Norm := ⟨"县级以上农业技术推广部门", "制定农业技术推广年度计划，落实推广措施", .require⟩
theorem cases_fee73ff7866d_15 : Cases norm_fee73ff7866d_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府应当将重大农业技术的推广，列入相关发展规划、计划。 -/
def norm_fee73ff7866d_16 : Norm := ⟨"县级以上人民政府", "将重大农业技术的推广，列入相关发展规划、计划", .require⟩
theorem cases_fee73ff7866d_16 : Cases norm_fee73ff7866d_16 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上农业技术推广部门应当推进谷子、高粱、杂豆、莜麦等杂粮育种技术科技攻关，培育具有突破性的优质、高产、抗逆新品种，推广杂粮品种标准和操作规程，推动杂粮精深加工，提高杂粮产业附加值。 -/
def norm_fee73ff7866d_18 : Norm := ⟨"县级以上农业技术推广部门", "推进谷子、高粱、杂豆、莜麦等杂粮育种技术科技攻关，培育具有突破性的优质、高产、抗逆新品种，推广杂粮品种标准和操作规程，推动杂粮精深加工，提高杂粮产业附加值", .require⟩
theorem cases_fee73ff7866d_18 : Cases norm_fee73ff7866d_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当支持农民专业合作社、涉农企业、家庭农场等农业生产经营组织进行数字化改造，建设智慧农场、智慧牧场，推广适合特优农业发展的精准作业、智能灌溉、环境智能调控、病虫害智能监测预警、智能饲喂等技术。 -/
def norm_fee73ff7866d_19 : Norm := ⟨"县级以上人民政府", "支持农民专业合作社、涉农企业、家庭农场等农业生产经营组织进行数字化改造，建设智慧农场、智慧牧场，推广适合特优农业发展的精准作业、智能灌溉、环境智能调控、病虫害智能监测预警、智能饲喂等技术", .require⟩
theorem cases_fee73ff7866d_19 : Cases norm_fee73ff7866d_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当支持推广传统农业和现代农业相结合的集成配套技术，促进农业科技成果系统性转化和应用，提升农业综合生产能力。 -/
def norm_fee73ff7866d_23 : Norm := ⟨"各级人民政府", "支持推广传统农业和现代农业相结合的集成配套技术，促进农业科技成果系统性转化和应用，提升农业综合生产能力", .require⟩
theorem cases_fee73ff7866d_23 : Cases norm_fee73ff7866d_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　各级国家农业技术推广机构和乡镇农业技术服务岗人员应当通过新兴媒体，为农业劳动者和农业生产经营组织提供农业科技信息服务，加强农业技术推广的指导。 -/
def norm_fee73ff7866d_26 : Norm := ⟨"各级国家农业技术推广机构和乡镇农业技术服务岗人员", "通过新兴媒体，为农业劳动者和农业生产经营组织提供农业科技信息服务，加强农业技术推广的指导", .require⟩
theorem cases_fee73ff7866d_26 : Cases norm_fee73ff7866d_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　各级人民政府应当逐步提高对农业技术推广的投入，在财政预算内保障用于农业技术推广的资金，并按照规定使该资金逐年增长。 -/
def norm_fee73ff7866d_27 : Norm := ⟨"各级人民政府", "逐步提高对农业技术推广的投入，在财政预算内保障用于农业技术推广的资金，并按照规定使该资金逐年增长", .require⟩
theorem cases_fee73ff7866d_27 : Cases norm_fee73ff7866d_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　各级人民政府应当采取措施，保障国家农业技术推广机构和乡镇农业技术服务岗获得必需的试验示范场所、公共场所、测试化验仪器等工作条件，并配置农业技术推广先进设备。 -/
def norm_fee73ff7866d_28 : Norm := ⟨"各级人民政府", "采取措施，保障国家农业技术推广机构和乡镇农业技术服务岗获得必需的试验示范场所、公共场所、测试化验仪器等工作条件，并配置农业技术推广先进设备", .require⟩
theorem cases_fee73ff7866d_28 : Cases norm_fee73ff7866d_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府应当采取措施，稳定农业技术推广队伍，保障和改善农业技术推广专业技术人员的工作、生活条件和待遇，并按照国家规定给予补贴。 -/
def norm_fee73ff7866d_31 : Norm := ⟨"各级人民政府", "采取措施，稳定农业技术推广队伍，保障和改善农业技术推广专业技术人员的工作、生活条件和待遇，并按照国家规定给予补贴", .require⟩
theorem cases_fee73ff7866d_31 : Cases norm_fee73ff7866d_31 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
-/
/- 原文节选　第五条　县级以上人民政府应当将农村土地承包经营、承包经营合同管理、登记颁证和农村土地承包经营纠纷仲裁等工作经费列入本级财政预算。 -/
def norm_75338733373c_5 : Norm := ⟨"县级以上人民政府", "将农村土地承包经营、承包经营合同管理、登记颁证和农村土地承包经营纠纷仲裁等工作经费列入本级财政预算", .require⟩
theorem cases_75338733373c_5 : Cases norm_75338733373c_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级人民政府和乡镇人民政府应当建立健全农村土地承包经营管理服务体系，加强农村集体经济组织经营管理队伍建设。 -/
def norm_75338733373c_6 : Norm := ⟨"县级人民政府和乡镇人民政府", "建立健全农村土地承包经营管理服务体系，加强农村集体经济组织经营管理队伍建设", .require⟩
theorem cases_75338733373c_6 : Cases norm_75338733373c_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当建立健全农村产权交易服务体系，开展土地经营权流转政策咨询、信息发布、合同签订、交易鉴证、权益评估、融资担保等服务，引导流转双方依法有序开展土地经营权流转，发展农业适度规模经营。 -/
def norm_75338733373c_24 : Norm := ⟨"县级以上人民政府", "建立健全农村产权交易服务体系，开展土地经营权流转政策咨询、信息发布、合同签订、交易鉴证、权益评估、融资担保等服务，引导流转双方依法有序开展土地经营权流转，发展农业适度规模经营", .require⟩
theorem cases_75338733373c_24 : Cases norm_75338733373c_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当按照国家有关规定，建立健全工商企业等社会资本通过流转取得土地经营权的资格审查、项目审核和风险防范制度。 -/
def norm_75338733373c_25 : Norm := ⟨"县级以上人民政府", "按照国家有关规定，建立健全工商企业等社会资本通过流转取得土地经营权的资格审查、项目审核和风险防范制度", .require⟩
theorem cases_75338733373c_25 : Cases norm_75338733373c_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　县级以上人民政府应当按照统一标准和技术规范，加强农村土地承包经营管理数字化建设，开展土地承包经营信息服务和数据共享，促进确权登记数据成果应用。 -/
def norm_75338733373c_27 : Norm := ⟨"县级以上人民政府", "按照统一标准和技术规范，加强农村土地承包经营管理数字化建设，开展土地承包经营信息服务和数据共享，促进确权登记数据成果应用", .require⟩
theorem cases_75338733373c_27 : Cases norm_75338733373c_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　乡镇人民政府应当向当事人提供农村土地承包和流转合同示范文本，并建立农村土地承包经营权和土地经营权流转台账，及时准确记载承包和流转情况。 -/
def norm_75338733373c_28 : Norm := ⟨"乡镇人民政府", "向当事人提供农村土地承包和流转合同示范文本，并建立农村土地承包经营权和土地经营权流转台账，及时准确记载承包和流转情况", .require⟩
theorem cases_75338733373c_28 : Cases norm_75338733373c_28 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
-/
/- 原文节选　第七条　常务委员会应当根据监督工作计划，听取和审议本级人民政府、人民法院和人民检察院的专项工作报告。 -/
def norm_3b4db355cb08_7 : Norm := ⟨"常务委员会", "根据监督工作计划，听取和审议本级人民政府、人民法院和人民检察院的专项工作报告", .require⟩
theorem cases_3b4db355cb08_7 : Cases norm_3b4db355cb08_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当在每年六月至八月，将上一年度的本级决算草案提请常务委员会审查和批准。 -/
def norm_3b4db355cb08_11 : Norm := ⟨"县级以上人民政府", "在每年六月至八月，将上一年度的本级决算草案提请常务委员会审查和批准", .require⟩
theorem cases_3b4db355cb08_11 : Cases norm_3b4db355cb08_11 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　常务委员会应当根据监督工作计划对人民政府、人民法院和人民检察院有关法律、法规的实施情况组织执法检查。 -/
def norm_3b4db355cb08_22 : Norm := ⟨"常务委员会", "根据监督工作计划对人民政府、人民法院和人民检察院有关法律、法规的实施情况组织执法检查", .require⟩
theorem cases_3b4db355cb08_22 : Cases norm_3b4db355cb08_22 .aligned .opposed := obligation _ _

/- 原文节选　第三十七条　常务委员会组成人员应当围绕监督议题，根据视察或者调查研究的情况，提出审议意见。 -/
def norm_3b4db355cb08_37 : Norm := ⟨"常务委员会组成人员", "围绕监督议题，根据视察或者调查研究的情况，提出审议意见", .require⟩
theorem cases_3b4db355cb08_37 : Cases norm_3b4db355cb08_37 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　常务委员会应当将研究处理情况报告印发常务委员会组成人员。 -/
def norm_3b4db355cb08_41 : Norm := ⟨"常务委员会", "将研究处理情况报告印发常务委员会组成人员", .require⟩
theorem cases_3b4db355cb08_41 : Cases norm_3b4db355cb08_41 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　县级以上人民代表大会常务委员会应当根据监督法和本办法的规定，结合本地实际，建立和完善开展监督工作的具体制度，保证监督法律、法规在本行政区域内的实施。 -/
def norm_3b4db355cb08_46 : Norm := ⟨"县级以上人民代表大会常务委员会", "根据监督法和本办法的规定，结合本地实际，建立和完善开展监督工作的具体制度，保证监督法律、法规在本行政区域内的实施", .require⟩
theorem cases_3b4db355cb08_46 : Cases norm_3b4db355cb08_46 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280197da4318
-/
/- 原文节选　第四条　县级以上人民政府应当加强国防动员工作的领导，将国防动员建设纳入国民经济和社会发展规划，保障本行政区域国防动员工作的开展。 -/
def norm_c3ed34ecc74f_4 : Norm := ⟨"县级以上人民政府", "加强国防动员工作的领导，将国防动员建设纳入国民经济和社会发展规划，保障本行政区域国防动员工作的开展", .require⟩
theorem cases_c3ed34ecc74f_4 : Cases norm_c3ed34ecc74f_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　公民和组织应当依法履行国防动员义务，其履行国防动员义务而享有的权利受法律保护。 -/
def norm_c3ed34ecc74f_6 : Norm := ⟨"公民和组织", "依法履行国防动员义务，其履行国防动员义务而享有的权利受法律保护", .require⟩
theorem cases_c3ed34ecc74f_6 : Cases norm_c3ed34ecc74f_6 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上国防动员委员会应当加强对机关、团体、企业事业单位执行国防动员计划和国防动员实施预案的指导和监督，建立健全评估检查制度，科学评估计划、实施预案的执行效果。 -/
def norm_c3ed34ecc74f_12 : Norm := ⟨"县级以上国防动员委员会", "加强对机关、团体、企业事业单位执行国防动员计划和国防动员实施预案的指导和监督，建立健全评估检查制度，科学评估计划、实施预案的执行效果", .require⟩
theorem cases_c3ed34ecc74f_12 : Cases norm_c3ed34ecc74f_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上国防动员委员会应当根据国防动员实施预案，组织开展国防动员演练，检验和完善实施预案，提高组织指挥和快速反应能力。 -/
def norm_c3ed34ecc74f_13 : Norm := ⟨"县级以上国防动员委员会", "根据国防动员实施预案，组织开展国防动员演练，检验和完善实施预案，提高组织指挥和快速反应能力", .require⟩
theorem cases_c3ed34ecc74f_13 : Cases norm_c3ed34ecc74f_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级以上人民政府应当为预备役人员的训练、储备提供经费、场地、物资等保障。 -/
def norm_c3ed34ecc74f_22 : Norm := ⟨"县级以上人民政府", "为预备役人员的训练、储备提供经费、场地、物资等保障", .require⟩
theorem cases_c3ed34ecc74f_22 : Cases norm_c3ed34ecc74f_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　被征召的预备役人员所在单位应当协助当地人民政府兵役机关做好本单位预备役人员的征召工作，并提供必要的条件。 -/
def norm_c3ed34ecc74f_24 : Norm := ⟨"被征召的预备役人员所在单位", "协助当地人民政府兵役机关做好本单位预备役人员的征召工作，并提供必要的条件", .require⟩
theorem cases_c3ed34ecc74f_24 : Cases norm_c3ed34ecc74f_24 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当在经费、物资、技术等方面扶持和帮助承担军品科研、转产、扩大生产的单位开发、应用先进的军民两用技术，提高转产、扩大生产军品的综合保障能力。 -/
def norm_c3ed34ecc74f_31 : Norm := ⟨"县级以上人民政府", "在经费、物资、技术等方面扶持和帮助承担军品科研、转产、扩大生产的单位开发、应用先进的军民两用技术，提高转产、扩大生产军品的综合保障能力", .require⟩
theorem cases_c3ed34ecc74f_31 : Cases norm_c3ed34ecc74f_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府及其有关部门应当按照国防保密的要求，对军品科研、生产单位采取必要的安全措施。 -/
def norm_c3ed34ecc74f_33 : Norm := ⟨"县级以上人民政府及其有关部门", "按照国防保密的要求，对军品科研、生产单位采取必要的安全措施", .require⟩
theorem cases_c3ed34ecc74f_33 : Cases norm_c3ed34ecc74f_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当规范、引导、支持社会资源进入军品科研、生产领域，根据军品需求，发展关键原材料和配套产品。 -/
def norm_c3ed34ecc74f_34 : Norm := ⟨"县级以上人民政府", "规范、引导、支持社会资源进入军品科研、生产领域，根据军品需求，发展关键原材料和配套产品", .require⟩
theorem cases_c3ed34ecc74f_34 : Cases norm_c3ed34ecc74f_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十五条　县级以上人民政府应当将重要目标防护建设纳入城乡规划，并会同有关军事机关共同组织实施重要目标的防护工作。 -/
def norm_c3ed34ecc74f_35 : Norm := ⟨"县级以上人民政府", "将重要目标防护建设纳入城乡规划，并会同有关军事机关共同组织实施重要目标的防护工作", .require⟩
theorem cases_c3ed34ecc74f_35 : Cases norm_c3ed34ecc74f_35 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　县级以上人民政府应当将担负国防勤务的专业保障队伍纳入应急救援体系，为队伍建设、训练演练提供必要的保障，发挥专业保障队伍在应对突发事件、维护社会稳定等方面的作用。 -/
def norm_c3ed34ecc74f_40 : Norm := ⟨"县级以上人民政府", "将担负国防勤务的专业保障队伍纳入应急救援体系，为队伍建设、训练演练提供必要的保障，发挥专业保障队伍在应对突发事件、维护社会稳定等方面的作用", .require⟩
theorem cases_c3ed34ecc74f_40 : Cases norm_c3ed34ecc74f_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十六条　各级人民政府应当采取多种形式开展拥军优属和慰问活动，按照国家有关规定做好抚恤优待工作。 -/
def norm_c3ed34ecc74f_46 : Norm := ⟨"各级人民政府", "采取多种形式开展拥军优属和慰问活动，按照国家有关规定做好抚恤优待工作", .require⟩
theorem cases_c3ed34ecc74f_46 : Cases norm_c3ed34ecc74f_46 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
-/
/- 原文节选　第三条　县级以上人民政府应当加强对土地管理工作的组织领导，全面规划，严格管理，保护和合理开发利用土地资源，提高用地效率，依法查处非法占用土地和破坏土地资源的行为。 -/
def norm_d2a70db78af1_3 : Norm := ⟨"县级以上人民政府", "加强对土地管理工作的组织领导，全面规划，严格管理，保护和合理开发利用土地资源，提高用地效率，依法查处非法占用土地和破坏土地资源的行为", .require⟩
theorem cases_d2a70db78af1_3 : Cases norm_d2a70db78af1_3 .aligned .opposed := obligation _ _

/- 原文节选　第六条　任何单位和个人不得侵占、买卖或者以其他形式非法转让土地。 -/
def norm_d2a70db78af1_6 : Norm := ⟨"任何单位和个人", "侵占、买卖或者以其他形式非法转让土地", .forbid⟩
theorem cases_d2a70db78af1_6 : Cases norm_d2a70db78af1_6 .opposed .aligned := prohibition _ _

/- 原文节选　第七条　县级以上人民政府自然资源主管部门应当加强信息化建设，建立统一的国土空间基础信息平台，整合自然资源、生态环境、经济社会发展等相关空间数据，实行土地管理全流程信息化管理。 -/
def norm_d2a70db78af1_7 : Norm := ⟨"县级以上人民政府自然资源主管部门", "加强信息化建设，建立统一的国土空间基础信息平台，整合自然资源、生态环境、经济社会发展等相关空间数据，实行土地管理全流程信息化管理", .require⟩
theorem cases_d2a70db78af1_7 : Cases norm_d2a70db78af1_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府及有关部门应当通过广播、电视、报刊、互联网等多种方式，加强对土地管理法律、法规的宣传，提升全社会珍惜土地、节约用地、保护耕地的意识。 -/
def norm_d2a70db78af1_8 : Norm := ⟨"各级人民政府及有关部门", "通过广播、电视、报刊、互联网等多种方式，加强对土地管理法律、法规的宣传，提升全社会珍惜土地、节约用地、保护耕地的意识", .require⟩
theorem cases_d2a70db78af1_8 : Cases norm_d2a70db78af1_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当根据国土空间规划和土地利用年度计划，采取组织开垦、土地整治等措施，确保本行政区域内耕地总量不减少、质量不降低。 -/
def norm_d2a70db78af1_14 : Norm := ⟨"县级以上人民政府", "根据国土空间规划和土地利用年度计划，采取组织开垦、土地整治等措施，确保本行政区域内耕地总量不减少、质量不降低", .require⟩
theorem cases_d2a70db78af1_14 : Cases norm_d2a70db78af1_14 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上人民政府应当根据本级国土空间规划，加强土地利用年度计划管理，严格按照土地利用年度计划依法批准建设用地，实行建设用地总量控制。 -/
def norm_d2a70db78af1_19 : Norm := ⟨"县级以上人民政府", "根据本级国土空间规划，加强土地利用年度计划管理，严格按照土地利用年度计划依法批准建设用地，实行建设用地总量控制", .require⟩
theorem cases_d2a70db78af1_19 : Cases norm_d2a70db78af1_19 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当将被征地农民纳入相应的养老等社会保障体系，依法安排符合条件的被征地农民的社会保障费用。 -/
def norm_d2a70db78af1_34 : Norm := ⟨"县级以上人民政府", "将被征地农民纳入相应的养老等社会保障体系，依法安排符合条件的被征地农民的社会保障费用", .require⟩
theorem cases_d2a70db78af1_34 : Cases norm_d2a70db78af1_34 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当定期向同级人民代表大会或者其常务委员会报告土地管理有关情况。 -/
def norm_d2a70db78af1_42 : Norm := ⟨"各级人民政府", "定期向同级人民代表大会或者其常务委员会报告土地管理有关情况", .require⟩
theorem cases_d2a70db78af1_42 : Cases norm_d2a70db78af1_42 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
-/
/- 原文节选　第三条　各级人民政府应当重视和加强妇女权益保障工作，采取有效措施，贯彻落实男女平等基本国策。 -/
def norm_fac3b17b4d69_3 : Norm := ⟨"各级人民政府", "重视和加强妇女权益保障工作，采取有效措施，贯彻落实男女平等基本国策", .require⟩
theorem cases_fac3b17b4d69_3 : Cases norm_fac3b17b4d69_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当根据中国妇女发展纲要，制定和组织实施本行政区域的妇女发展规划，并纳入国民经济和社会发展规划，将妇女权益保障所需经费列入本级财政预算。 -/
def norm_fac3b17b4d69_5 : Norm := ⟨"县级以上人民政府", "根据中国妇女发展纲要，制定和组织实施本行政区域的妇女发展规划，并纳入国民经济和社会发展规划，将妇女权益保障所需经费列入本级财政预算", .require⟩
theorem cases_fac3b17b4d69_5 : Cases norm_fac3b17b4d69_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级以上人民政府应当建立健全妇女发展统计监测数据库，每年至少开展一次妇女发展状况和权益保障统计调查分析，发布有关信息。 -/
def norm_fac3b17b4d69_11 : Norm := ⟨"县级以上人民政府", "建立健全妇女发展统计监测数据库，每年至少开展一次妇女发展状况和权益保障统计调查分析，发布有关信息", .require⟩
theorem cases_fac3b17b4d69_11 : Cases norm_fac3b17b4d69_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级以上人民政府应当加强妇女权益保障工作数字化建设，推动现代信息技术在保障妇女合法权益工作中的应用。 -/
def norm_fac3b17b4d69_12 : Norm := ⟨"县级以上人民政府", "加强妇女权益保障工作数字化建设，推动现代信息技术在保障妇女合法权益工作中的应用", .require⟩
theorem cases_fac3b17b4d69_12 : Cases norm_fac3b17b4d69_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当建立健全男女平等和维护妇女合法权益的宣传教育体系，开展宣传、教育和培训工作，增强全社会的男女平等意识，培育尊重和关爱妇女的社会风尚。 -/
def norm_fac3b17b4d69_13 : Norm := ⟨"县级以上人民政府", "建立健全男女平等和维护妇女合法权益的宣传教育体系，开展宣传、教育和培训工作，增强全社会的男女平等意识，培育尊重和关爱妇女的社会风尚", .require⟩
theorem cases_fac3b17b4d69_13 : Cases norm_fac3b17b4d69_13 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当建立健全妇女健康服务体系，保障妇女享有基本医疗卫生服务，开展妇科常见病、多发病的预防、筛查和诊疗，提高妇女健康水平。 -/
def norm_fac3b17b4d69_24 : Norm := ⟨"县级以上人民政府", "建立健全妇女健康服务体系，保障妇女享有基本医疗卫生服务，开展妇科常见病、多发病的预防、筛查和诊疗，提高妇女健康水平", .require⟩
theorem cases_fac3b17b4d69_24 : Cases norm_fac3b17b4d69_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当设立妇幼保健机构，推进各级妇幼保健机构标准化建设和规范化管理，提升妇女保健以及妇女常见病防治服务能力，加大孕早期疾病检测和干预力度，提高艾滋病、梅毒等重大传染性疾病及乙肝母婴传播的预防能力。 -/
def norm_fac3b17b4d69_25 : Norm := ⟨"县级以上人民政府", "设立妇幼保健机构，推进各级妇幼保健机构标准化建设和规范化管理，提升妇女保健以及妇女常见病防治服务能力，加大孕早期疾病检测和干预力度，提高艾滋病、梅毒等重大传染性疾病及乙肝母婴传播的预防能力", .require⟩
theorem cases_fac3b17b4d69_25 : Cases norm_fac3b17b4d69_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府有关部门和学校应当保障女性在入学、升学、授予学位、就业推荐、派出留学、承担科研项目等方面享有与男性平等的权利。 -/
def norm_fac3b17b4d69_28 : Norm := ⟨"县级以上人民政府有关部门和学校", "保障女性在入学、升学、授予学位、就业推荐、派出留学、承担科研项目等方面享有与男性平等的权利", .require⟩
theorem cases_fac3b17b4d69_28 : Cases norm_fac3b17b4d69_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　各级人民政府和有关部门应当开展适合女性特点的职业教育、创业就业培训和实用技能培训，提高妇女的劳动技能和创业就业能力，并优先安排产后返岗、失业、残疾、农村留守等特定群体的妇女参加。 -/
def norm_fac3b17b4d69_31 : Norm := ⟨"各级人民政府和有关部门", "开展适合女性特点的职业教育、创业就业培训和实用技能培训，提高妇女的劳动技能和创业就业能力，并优先安排产后返岗、失业、残疾、农村留守等特定群体的妇女参加", .require⟩
theorem cases_fac3b17b4d69_31 : Cases norm_fac3b17b4d69_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　县级以上人民政府应当建立女性人才的培养、引进、评价、激励、成长发展、服务保障机制。 -/
def norm_fac3b17b4d69_32 : Norm := ⟨"县级以上人民政府", "建立女性人才的培养、引进、评价、激励、成长发展、服务保障机制", .require⟩
theorem cases_fac3b17b4d69_32 : Cases norm_fac3b17b4d69_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　各级人民政府和有关部门应当完善就业创业政策和保障措施，为妇女就业创业创造公平环境。 -/
def norm_fac3b17b4d69_33 : Norm := ⟨"各级人民政府和有关部门", "完善就业创业政策和保障措施，为妇女就业创业创造公平环境", .require⟩
theorem cases_fac3b17b4d69_33 : Cases norm_fac3b17b4d69_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　用人单位应当保证女职工的工资、津贴、奖金和其他福利待遇与同工种、同类别的男职工相同。 -/
def norm_fac3b17b4d69_39 : Norm := ⟨"用人单位", "保证女职工的工资、津贴、奖金和其他福利待遇与同工种、同类别的男职工相同", .require⟩
theorem cases_fac3b17b4d69_39 : Cases norm_fac3b17b4d69_39 .aligned .opposed := obligation _ _

/- 原文节选　第四十条　用人单位应当依法缴纳生育保险费，女职工按照国家规定享受生育保险待遇。 -/
def norm_fac3b17b4d69_40 : Norm := ⟨"用人单位", "依法缴纳生育保险费，女职工按照国家规定享受生育保险待遇", .require⟩
theorem cases_fac3b17b4d69_40 : Cases norm_fac3b17b4d69_40 .aligned .opposed := obligation _ _

/- 原文节选　第四十二条　各级人民政府应当建立健全农村留守妇女关爱服务体系，完善就业指导、精神关爱、权益维护、社会救助、家庭教育支持等工作机制，支持农村留守妇女参与乡村振兴和家庭文明建设。 -/
def norm_fac3b17b4d69_42 : Norm := ⟨"各级人民政府", "建立健全农村留守妇女关爱服务体系，完善就业指导、精神关爱、权益维护、社会救助、家庭教育支持等工作机制，支持农村留守妇女参与乡村振兴和家庭文明建设", .require⟩
theorem cases_fac3b17b4d69_42 : Cases norm_fac3b17b4d69_42 .aligned .opposed := obligation _ _

/- 原文节选　第四十八条　各级人民政府应当引导建立平等、和睦、文明的婚姻家庭关系，将妇女权益保障作为家庭教育工作的重要内容。 -/
def norm_fac3b17b4d69_48 : Norm := ⟨"各级人民政府", "引导建立平等、和睦、文明的婚姻家庭关系，将妇女权益保障作为家庭教育工作的重要内容", .require⟩
theorem cases_fac3b17b4d69_48 : Cases norm_fac3b17b4d69_48 .aligned .opposed := obligation _ _

/- 原文节选　第四十九条　任何组织和个人不得干涉妇女婚姻自由。 -/
def norm_fac3b17b4d69_49 : Norm := ⟨"任何组织和个人", "干涉妇女婚姻自由", .forbid⟩
theorem cases_fac3b17b4d69_49 : Cases norm_fac3b17b4d69_49 .opposed .aligned := prohibition _ _

/- 原文节选　第五十七条　县级以上人民政府应当通过政策引导、资金扶持、购买服务等方式，引导社会组织为妇女提供法律咨询、纠纷调解、家庭教育指导、心理辅导等专业化、个性化服务。 -/
def norm_fac3b17b4d69_57 : Norm := ⟨"县级以上人民政府", "通过政策引导、资金扶持、购买服务等方式，引导社会组织为妇女提供法律咨询、纠纷调解、家庭教育指导、心理辅导等专业化、个性化服务", .require⟩
theorem cases_fac3b17b4d69_57 : Cases norm_fac3b17b4d69_57 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　县级以上人民政府应当健全婚姻家庭纠纷预防化解工作联席会议制度，建立信息共享、协同处置机制，依托同级社会治安综合治理中心、妇联维权服务中心等，常态化开展婚姻家庭矛盾纠纷化解工作。 -/
def norm_fac3b17b4d69_58 : Norm := ⟨"县级以上人民政府", "健全婚姻家庭纠纷预防化解工作联席会议制度，建立信息共享、协同处置机制，依托同级社会治安综合治理中心、妇联维权服务中心等，常态化开展婚姻家庭矛盾纠纷化解工作", .require⟩
theorem cases_fac3b17b4d69_58 : Cases norm_fac3b17b4d69_58 .aligned .opposed := obligation _ _

/- 原文节选　第五十九条　学校应当加强中小学教育阶段儿童防性侵安全知识教育，有针对性的开展专业课程，提高儿童特别是女童的自我保护意识和能力，防止性侵案件的发生。 -/
def norm_fac3b17b4d69_59 : Norm := ⟨"学校", "加强中小学教育阶段儿童防性侵安全知识教育，有针对性的开展专业课程，提高儿童特别是女童的自我保护意识和能力，防止性侵案件的发生", .require⟩
theorem cases_fac3b17b4d69_59 : Cases norm_fac3b17b4d69_59 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　各级人民政府应当建立健全分层分类救助制度体系，加大对低保、特困和低收入妇女的救助力度。 -/
def norm_fac3b17b4d69_60 : Norm := ⟨"各级人民政府", "建立健全分层分类救助制度体系，加大对低保、特困和低收入妇女的救助力度", .require⟩
theorem cases_fac3b17b4d69_60 : Cases norm_fac3b17b4d69_60 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
-/
/- 原文节选　第十二条　用人单位应当支持职工依法组织建立工会。 -/
def norm_d71271ee31c6_12 : Norm := ⟨"用人单位", "支持职工依法组织建立工会", .require⟩
theorem cases_d71271ee31c6_12 : Cases norm_d71271ee31c6_12 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　施工企业应当支持用工人数二十五人以上、建设周期六个月以上的工程项目建立项目工会。 -/
def norm_d71271ee31c6_14 : Norm := ⟨"施工企业", "支持用工人数二十五人以上、建设周期六个月以上的工程项目建立项目工会", .require⟩
theorem cases_d71271ee31c6_14 : Cases norm_d71271ee31c6_14 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　基层工会委员会应当每年至少组织召开一次会员大会或者会员代表大会，审议和批准基层工会委员会、经费审查委员会的工作报告、经费收支预算决算情况报告，选举、补选或者罢免基层工会委员会和经费审查委员会组成人员、会员代表，讨论决定基层工会其他重大事项。 -/
def norm_d71271ee31c6_17 : Norm := ⟨"基层工会委员会", "每年至少组织召开一次会员大会或者会员代表大会，审议和批准基层工会委员会、经费审查委员会的工作报告、经费收支预算决算情况报告，选举、补选或者罢免基层工会委员会和经费审查委员会组成人员、会员代表，讨论决定基层工会其他重大事项", .require⟩
theorem cases_d71271ee31c6_17 : Cases norm_d71271ee31c6_17 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　职工二百人以上企业应当设立由职工代表和企业代表组成的劳动争议调解委员会。 -/
def norm_d71271ee31c6_33 : Norm := ⟨"职工二百人以上企业", "设立由职工代表和企业代表组成的劳动争议调解委员会", .require⟩
theorem cases_d71271ee31c6_33 : Cases norm_d71271ee31c6_33 .aligned .opposed := obligation _ _

/- 原文节选　第四十一条　县级以上人民政府应当根据实际情况给予同级总工会适当的经费补助。 -/
def norm_d71271ee31c6_41 : Norm := ⟨"县级以上人民政府", "根据实际情况给予同级总工会适当的经费补助", .require⟩
theorem cases_d71271ee31c6_41 : Cases norm_d71271ee31c6_41 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa4dc33b11
-/
/- 原文节选　第二条　各级人民政府应当重视和加强归侨、侨眷合法权益的保护工作。 -/
def norm_17149e0ce26b_2 : Norm := ⟨"各级人民政府", "重视和加强归侨、侨眷合法权益的保护工作", .require⟩
theorem cases_17149e0ce26b_2 : Cases norm_17149e0ce26b_2 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
-/
/- 原文节选　第五条　县级以上人民政府应当将村民委员会经费补助列入年度财政预算，并建立动态调整机制予以保障。 -/
def norm_496b186005d9_5 : Norm := ⟨"县级以上人民政府", "将村民委员会经费补助列入年度财政预算，并建立动态调整机制予以保障", .require⟩
theorem cases_496b186005d9_5 : Cases norm_496b186005d9_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　村民委员会应当协助乡（镇）人民政府做好环境与资源保护、土地管理、建设规划、优抚救助、公共安全、治安保卫、社会矫正、安全生产、应急管理等工作。 -/
def norm_496b186005d9_8 : Norm := ⟨"村民委员会", "协助乡（镇）人民政府做好环境与资源保护、土地管理、建设规划、优抚救助、公共安全、治安保卫、社会矫正、安全生产、应急管理等工作", .require⟩
theorem cases_496b186005d9_8 : Cases norm_496b186005d9_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　村务监督委员会应当每年定期向村民会议或者村民代表会议报告工作，接受村民会议或者村民代表会议对其履行职责情况的民主评议和监督。 -/
def norm_496b186005d9_29 : Norm := ⟨"村务监督委员会", "每年定期向村民会议或者村民代表会议报告工作，接受村民会议或者村民代表会议对其履行职责情况的民主评议和监督", .require⟩
theorem cases_496b186005d9_29 : Cases norm_496b186005d9_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　村民委员会和村务监督委员会应当建立村务档案，按照有关规定收集、整理、立卷、管理。 -/
def norm_496b186005d9_33 : Norm := ⟨"村民委员会和村务监督委员会", "建立村务档案，按照有关规定收集、整理、立卷、管理", .require⟩
theorem cases_496b186005d9_33 : Cases norm_496b186005d9_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级人民政府民政部门以及乡（镇）人民政府应当加强对村民委员会成员、村务监督委员会成员、村民小组组长、村民代表的教育培训，提高其履职能力。 -/
def norm_496b186005d9_34 : Norm := ⟨"县级人民政府民政部门以及乡（镇）人民政府", "加强对村民委员会成员、村务监督委员会成员、村民小组组长、村民代表的教育培训，提高其履职能力", .require⟩
theorem cases_496b186005d9_34 : Cases norm_496b186005d9_34 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
-/
/- 原文节选　第二十条　森林病虫害防治检疫机构应当加强森林病虫害预测预报，建立病虫害测报网络，监测和报告病虫害发生动态，做好林木种子、苗木、木材的检疫工作，控制病虫害的传播和蔓延。 -/
def norm_06e6f8ea9e51_20 : Norm := ⟨"森林病虫害防治检疫机构", "加强森林病虫害预测预报，建立病虫害测报网络，监测和报告病虫害发生动态，做好林木种子、苗木、木材的检疫工作，控制病虫害的传播和蔓延", .require⟩
theorem cases_06e6f8ea9e51_20 : Cases norm_06e6f8ea9e51_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府应当对本行政区域内25度以上的坡地进行普查，定标划界，限期植树种草。 -/
def norm_06e6f8ea9e51_28 : Norm := ⟨"县级以上人民政府", "对本行政区域内25度以上的坡地进行普查，定标划界，限期植树种草", .require⟩
theorem cases_06e6f8ea9e51_28 : Cases norm_06e6f8ea9e51_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府应当建立林业基金。 -/
def norm_06e6f8ea9e51_31 : Norm := ⟨"省人民政府", "建立林业基金", .require⟩
theorem cases_06e6f8ea9e51_31 : Cases norm_06e6f8ea9e51_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级林业主管部门应当按照土地利用总体规划做好宜林荒山荒地的造林绿化规划，组织种苗供应，给予技术指导。 -/
def norm_06e6f8ea9e51_33 : Norm := ⟨"县级林业主管部门", "按照土地利用总体规划做好宜林荒山荒地的造林绿化规划，组织种苗供应，给予技术指导", .require⟩
theorem cases_06e6f8ea9e51_33 : Cases norm_06e6f8ea9e51_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　各级人民政府应当鼓励支持发展民营林业，对营造的生态公益林，给予一定的经济扶持和生态补偿;对营造的商品林，给予政策扶持或者长期贷款。 -/
def norm_06e6f8ea9e51_34 : Norm := ⟨"各级人民政府", "鼓励支持发展民营林业，对营造的生态公益林，给予一定的经济扶持和生态补偿;对营造的商品林，给予政策扶持或者长期贷款", .require⟩
theorem cases_06e6f8ea9e51_34 : Cases norm_06e6f8ea9e51_34 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　县级以上林业主管部门应当对各单位当年植树造林的情况进行检查验收，造林成活率不达国家规定标准的不计入年度造林完成面积。 -/
def norm_06e6f8ea9e51_36 : Norm := ⟨"县级以上林业主管部门", "对各单位当年植树造林的情况进行检查验收，造林成活率不达国家规定标准的不计入年度造林完成面积", .require⟩
theorem cases_06e6f8ea9e51_36 : Cases norm_06e6f8ea9e51_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　任何单位和个人不得收购、加工、运输明知是盗伐、滥伐等非法来源的林木。 -/
def norm_06e6f8ea9e51_39 : Norm := ⟨"任何单位和个人", "收购、加工、运输明知是盗伐、滥伐等非法来源的林木", .forbid⟩
theorem cases_06e6f8ea9e51_39 : Cases norm_06e6f8ea9e51_39 .opposed .aligned := prohibition _ _

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
-/
/- 原文节选　第三条　民办学校应当贯彻国家的教育方针，保证教育质量，致力于培养德、智、体等方面全面发展的各类人才。 -/
def norm_047247a013ef_3 : Norm := ⟨"民办学校", "贯彻国家的教育方针，保证教育质量，致力于培养德、智、体等方面全面发展的各类人才", .require⟩
theorem cases_047247a013ef_3 : Cases norm_047247a013ef_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　各级人民政府应当根据本行政区域的实际情况，按照积极鼓励、大力支持、正确引导、依法管理的方针以及布局和结构合理的原则，制定民办教育事业发展规划，并采取措施，保障民办学校的办学自主权，促进民办教育事业的发展。 -/
def norm_047247a013ef_4 : Norm := ⟨"各级人民政府", "根据本行政区域的实际情况，按照积极鼓励、大力支持、正确引导、依法管理的方针以及布局和结构合理的原则，制定民办教育事业发展规划，并采取措施，保障民办学校的办学自主权，促进民办教育事业的发展", .require⟩
theorem cases_047247a013ef_4 : Cases norm_047247a013ef_4 .aligned .opposed := obligation _ _

/- 原文节选　第十条　设立民办学校应当具备法律、法规规定的条件。 -/
def norm_047247a013ef_10 : Norm := ⟨"设立民办学校", "具备法律、法规规定的条件", .require⟩
theorem cases_047247a013ef_10 : Cases norm_047247a013ef_10 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　民办学校应当有与其办学层次、规模和专业设置相适应的专职教师。 -/
def norm_047247a013ef_16 : Norm := ⟨"民办学校", "有与其办学层次、规模和专业设置相适应的专职教师", .require⟩
theorem cases_047247a013ef_16 : Cases norm_047247a013ef_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　民办学校应当加强对教师的职业道德教育和教学业务培训，提高教师的思想道德素质和教育教学能力。 -/
def norm_047247a013ef_17 : Norm := ⟨"民办学校", "加强对教师的职业道德教育和教学业务培训，提高教师的思想道德素质和教育教学能力", .require⟩
theorem cases_047247a013ef_17 : Cases norm_047247a013ef_17 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　民办学校应当对举办者投入民办学校的各类资产、受赠的资产以及从年度净收益中提取的发展基金等，分别登记建账，依法管理和使用，并接受审批机关和其他有关部门的监督。 -/
def norm_047247a013ef_26 : Norm := ⟨"民办学校", "对举办者投入民办学校的各类资产、受赠的资产以及从年度净收益中提取的发展基金等，分别登记建账，依法管理和使用，并接受审批机关和其他有关部门的监督", .require⟩
theorem cases_047247a013ef_26 : Cases norm_047247a013ef_26 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552761f4504
-/
/- 原文节选　第二十四条　县级以上人民政府应当对所辖的重点渔业水域划定保护区，并切实采取措施，保护和改善渔业水域的生态环境。 -/
def norm_5926530a6f55_24 : Norm := ⟨"县级以上人民政府", "对所辖的重点渔业水域划定保护区，并切实采取措施，保护和改善渔业水域的生态环境", .require⟩
theorem cases_5926530a6f55_24 : Cases norm_5926530a6f55_24 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
-/
/- 原文节选　第四条　县级以上人民政府应当加强对老年人权益保障工作的领导，根据国家老龄事业发展规划，制定本行政区域的老龄事业发展规划和年度计划，建立健全保障老年人权益和优待老年人的政策措施，并将老龄工作纳入目标责任考核。 -/
def norm_d192356ce639_4 : Norm := ⟨"县级以上人民政府", "加强对老年人权益保障工作的领导，根据国家老龄事业发展规划，制定本行政区域的老龄事业发展规划和年度计划，建立健全保障老年人权益和优待老年人的政策措施，并将老龄工作纳入目标责任考核", .require⟩
theorem cases_d192356ce639_4 : Cases norm_d192356ce639_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当将老龄事业经费列入本级财政预算，建立与人口老龄化和社会发展水平相适应的稳定的经费保障机制。 -/
def norm_d192356ce639_5 : Norm := ⟨"县级以上人民政府", "将老龄事业经费列入本级财政预算，建立与人口老龄化和社会发展水平相适应的稳定的经费保障机制", .require⟩
theorem cases_d192356ce639_5 : Cases norm_d192356ce639_5 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　赡养人以及其他家庭成员应当关心老年人的精神需求，尊重老年人健康有益的生活方式，尽量满足老年人精神文化生活需要。 -/
def norm_d192356ce639_11 : Norm := ⟨"赡养人以及其他家庭成员", "关心老年人的精神需求，尊重老年人健康有益的生活方式，尽量满足老年人精神文化生活需要", .require⟩
theorem cases_d192356ce639_11 : Cases norm_d192356ce639_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当整合各类救助资源和救助资金，统筹安排救助生活困难的老年人。 -/
def norm_d192356ce639_17 : Norm := ⟨"县级以上人民政府", "整合各类救助资源和救助资金，统筹安排救助生活困难的老年人", .require⟩
theorem cases_d192356ce639_17 : Cases norm_d192356ce639_17 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级人民政府应当对最低生活保障家庭中的失能老年人，按照本省有关标准发放补贴。 -/
def norm_d192356ce639_19 : Norm := ⟨"县级人民政府", "对最低生活保障家庭中的失能老年人，按照本省有关标准发放补贴", .require⟩
theorem cases_d192356ce639_19 : Cases norm_d192356ce639_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　各级人民政府应当建立和完善以居家为基础、社区为依托、机构为补充、医养相结合，功能完善、规模适度、覆盖城乡的养老服务体系。 -/
def norm_d192356ce639_23 : Norm := ⟨"各级人民政府", "建立和完善以居家为基础、社区为依托、机构为补充、医养相结合，功能完善、规模适度、覆盖城乡的养老服务体系", .require⟩
theorem cases_d192356ce639_23 : Cases norm_d192356ce639_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　县级以上人民政府应当通过多种形式加强公办养老机构建设，优先保障经济困难的孤寡、高龄、失能以及独生子女伤残或者死亡的老年人的养老服务需求。 -/
def norm_d192356ce639_26 : Norm := ⟨"县级以上人民政府", "通过多种形式加强公办养老机构建设，优先保障经济困难的孤寡、高龄、失能以及独生子女伤残或者死亡的老年人的养老服务需求", .require⟩
theorem cases_d192356ce639_26 : Cases norm_d192356ce639_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　养老机构应当建立健全安全、消防、卫生、财务、应急、值班、档案管理等制度，保障老年人的生命财产安全。 -/
def norm_d192356ce639_30 : Norm := ⟨"养老机构", "建立健全安全、消防、卫生、财务、应急、值班、档案管理等制度，保障老年人的生命财产安全", .require⟩
theorem cases_d192356ce639_30 : Cases norm_d192356ce639_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　养老机构应当规范和加强对养老服务从业人员的管理和培训，提高职业道德素养和业务技术水平。 -/
def norm_d192356ce639_31 : Norm := ⟨"养老机构", "规范和加强对养老服务从业人员的管理和培训，提高职业道德素养和业务技术水平", .require⟩
theorem cases_d192356ce639_31 : Cases norm_d192356ce639_31 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　养老机构应当与接受服务的老年人或者其代理人签订服务协议，按照国家有关标准和协议约定，提供生活照料、康复护理、精神慰藉、文化娱乐等服务。 -/
def norm_d192356ce639_32 : Norm := ⟨"养老机构", "与接受服务的老年人或者其代理人签订服务协议，按照国家有关标准和协议约定，提供生活照料、康复护理、精神慰藉、文化娱乐等服务", .require⟩
theorem cases_d192356ce639_32 : Cases norm_d192356ce639_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府和有关部门应当推进医疗卫生与养老服务融合发展，支持医疗机构依托自身优势兴办养老机构，支持有条件的养老机构设置医疗机构。 -/
def norm_d192356ce639_33 : Norm := ⟨"县级以上人民政府和有关部门", "推进医疗卫生与养老服务融合发展，支持医疗机构依托自身优势兴办养老机构，支持有条件的养老机构设置医疗机构", .require⟩
theorem cases_d192356ce639_33 : Cases norm_d192356ce639_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十八条　基层医疗卫生机构应当为辖区内六十五周岁以上常住老年人免费建立健康档案，每年至少提供一次免费体格检查和健康指导，开展健康管理服务。 -/
def norm_d192356ce639_38 : Norm := ⟨"基层医疗卫生机构", "为辖区内六十五周岁以上常住老年人免费建立健康档案，每年至少提供一次免费体格检查和健康指导，开展健康管理服务", .require⟩
theorem cases_d192356ce639_38 : Cases norm_d192356ce639_38 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f818c5a5bcf
-/
/- 原文节选　第三条　县级以上人民政府应当加强对职业教育工作的领导，将发展职业教育纳入国民经济和社会发展规划，优化布局结构，科学配置资源，与促进就业创业和推动发展方式转变、产业结构调整、技术优化升级等整体部署、统筹实施。 -/
def norm_aece02b685da_3 : Norm := ⟨"县级以上人民政府", "加强对职业教育工作的领导，将发展职业教育纳入国民经济和社会发展规划，优化布局结构，科学配置资源，与促进就业创业和推动发展方式转变、产业结构调整、技术优化升级等整体部署、统筹实施", .require⟩
theorem cases_aece02b685da_3 : Cases norm_aece02b685da_3 .aligned .opposed := obligation _ _

/- 原文节选　第十条　县级以上人民政府教育行政部门应当会同有关部门，根据产业布局和行业发展需要，共同引导和支持职业学校优先发展产业转型和现代化产业体系建设所需专业，开设文旅、康养、养老、托育、护理、家政等服务类专业，大力发展人工智能相关专业。 -/
def norm_aece02b685da_10 : Norm := ⟨"县级以上人民政府教育行政部门", "会同有关部门，根据产业布局和行业发展需要，共同引导和支持职业学校优先发展产业转型和现代化产业体系建设所需专业，开设文旅、康养、养老、托育、护理、家政等服务类专业，大力发展人工智能相关专业", .require⟩
theorem cases_aece02b685da_10 : Cases norm_aece02b685da_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府教育行政部门应当会同有关部门，围绕经济社会发展需求，结合区域职业教育特色，建设省级规划教材，并发布省级规划教材目录。 -/
def norm_aece02b685da_11 : Norm := ⟨"省人民政府教育行政部门", "会同有关部门，围绕经济社会发展需求，结合区域职业教育特色，建设省级规划教材，并发布省级规划教材目录", .require⟩
theorem cases_aece02b685da_11 : Cases norm_aece02b685da_11 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　省人民政府应当按照国家规定完善文化素质与职业技能相结合的职业教育考试招生制度。 -/
def norm_aece02b685da_17 : Norm := ⟨"省人民政府", "按照国家规定完善文化素质与职业技能相结合的职业教育考试招生制度", .require⟩
theorem cases_aece02b685da_17 : Cases norm_aece02b685da_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　职业学校和职业培训机构应当履行安全管理主体责任，落实安全工作负责制，健全安全保障措施，加强法治、安全和心理健康教育。 -/
def norm_aece02b685da_18 : Norm := ⟨"职业学校和职业培训机构", "履行安全管理主体责任，落实安全工作负责制，健全安全保障措施，加强法治、安全和心理健康教育", .require⟩
theorem cases_aece02b685da_18 : Cases norm_aece02b685da_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　县级以上人民政府及其有关部门应当加强职业教育研究机构和专家队伍建设，组织开展职业教育研究、课程教材建设、教学资源开发等工作。 -/
def norm_aece02b685da_20 : Norm := ⟨"县级以上人民政府及其有关部门", "加强职业教育研究机构和专家队伍建设，组织开展职业教育研究、课程教材建设、教学资源开发等工作", .require⟩
theorem cases_aece02b685da_20 : Cases norm_aece02b685da_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　职业学校应当建立健全教师岗位设置和考核评价标准，在核定的岗位结构比例内，按照规定开展职称评审、自主评价、按岗聘用，并将师德表现作为职称评聘的首要条件。 -/
def norm_aece02b685da_24 : Norm := ⟨"职业学校", "建立健全教师岗位设置和考核评价标准，在核定的岗位结构比例内，按照规定开展职称评审、自主评价、按岗聘用，并将师德表现作为职称评聘的首要条件", .require⟩
theorem cases_aece02b685da_24 : Cases norm_aece02b685da_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府及其有关部门应当将职业教育教师的培养和培训工作纳入教师队伍建设规划，并安排专款用于培养培训职业教育教师。 -/
def norm_aece02b685da_25 : Norm := ⟨"县级以上人民政府及其有关部门", "将职业教育教师的培养和培训工作纳入教师队伍建设规划，并安排专款用于培养培训职业教育教师", .require⟩
theorem cases_aece02b685da_25 : Cases norm_aece02b685da_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　职业学校应当依法组织学生参加实习，根据不同专业实习需求提供差异化保障，并加强安全生产教育和职业卫生教育。 -/
def norm_aece02b685da_26 : Norm := ⟨"职业学校", "依法组织学生参加实习，根据不同专业实习需求提供差异化保障，并加强安全生产教育和职业卫生教育", .require⟩
theorem cases_aece02b685da_26 : Cases norm_aece02b685da_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　职业学校应当对符合国家规定条件的学生减免学费和其他必要费用。 -/
def norm_aece02b685da_27 : Norm := ⟨"职业学校", "对符合国家规定条件的学生减免学费和其他必要费用", .require⟩
theorem cases_aece02b685da_27 : Cases norm_aece02b685da_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　县级以上人民政府应当制定政策、采取措施，支持职业教育产教融合，推动学校与企业在资源统筹与共享、人才培养与交流、技术创新与服务、学生就业与创业等方面开展合作。 -/
def norm_aece02b685da_29 : Norm := ⟨"县级以上人民政府", "制定政策、采取措施，支持职业教育产教融合，推动学校与企业在资源统筹与共享、人才培养与交流、技术创新与服务、学生就业与创业等方面开展合作", .require⟩
theorem cases_aece02b685da_29 : Cases norm_aece02b685da_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级以上人民政府应当组织行业主管部门、工会和中华职业教育社等群团组织、行业组织、企业等，建设产教融合实习实训基地和开放型区域产教融合实践中心，一体化开展实践教学、社会培训、真实生产和技术服务。 -/
def norm_aece02b685da_33 : Norm := ⟨"县级以上人民政府", "组织行业主管部门、工会和中华职业教育社等群团组织、行业组织、企业等，建设产教融合实习实训基地和开放型区域产教融合实践中心，一体化开展实践教学、社会培训、真实生产和技术服务", .require⟩
theorem cases_aece02b685da_33 : Cases norm_aece02b685da_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十四条　县级以上人民政府应当将职业教育经费列入年度财政预算，优化教育经费支出结构，新增教育经费向职业教育倾斜，确保职业教育经费投入与办学规模、培养成本、办学质量等相适应。 -/
def norm_aece02b685da_34 : Norm := ⟨"县级以上人民政府", "将职业教育经费列入年度财政预算，优化教育经费支出结构，新增教育经费向职业教育倾斜，确保职业教育经费投入与办学规模、培养成本、办学质量等相适应", .require⟩
theorem cases_aece02b685da_34 : Cases norm_aece02b685da_34 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
-/
/- 原文节选　第三条　县级以上人民政府应当加强对道路交通安全管理工作的领导，实行道路交通安全领导责任制;建立、健全重大建设项目的交通影响评价制度和道路交通安全防范责任制度;建立、健全道路交通安全管理工作的协调机制，统筹解决道路交通安全工作的有关事宜。 -/
def norm_4729a5747ba5_3 : Norm := ⟨"县级以上人民政府", "加强对道路交通安全管理工作的领导，实行道路交通安全领导责任制;建立、健全重大建设项目的交通影响评价制度和道路交通安全防范责任制度;建立、健全道路交通安全管理工作的协调机制，统筹解决道路交通安全工作的有关事宜", .require⟩
theorem cases_4729a5747ba5_3 : Cases norm_4729a5747ba5_3 .aligned .opposed := obligation _ _

/- 原文节选　第四条　县级以上人民政府应当根据本行政区域的经济建设、社会发展以及道路交通安全、畅通的需要，依照道路交通安全法律、法规和国家有关政策，制定道路交通安全管理规划，并组织实施。 -/
def norm_4729a5747ba5_4 : Norm := ⟨"县级以上人民政府", "根据本行政区域的经济建设、社会发展以及道路交通安全、畅通的需要，依照道路交通安全法律、法规和国家有关政策，制定道路交通安全管理规划，并组织实施", .require⟩
theorem cases_4729a5747ba5_4 : Cases norm_4729a5747ba5_4 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当将道路交通安全宣传教育、道路交通安全基础设施的建设和维护、道路交通安全管理装备、交通事故处理等所需经费列入财政预算，增加对道路交通安全管理的科技投入。 -/
def norm_4729a5747ba5_5 : Norm := ⟨"县级以上人民政府", "将道路交通安全宣传教育、道路交通安全基础设施的建设和维护、道路交通安全管理装备、交通事故处理等所需经费列入财政预算，增加对道路交通安全管理的科技投入", .require⟩
theorem cases_4729a5747ba5_5 : Cases norm_4729a5747ba5_5 .aligned .opposed := obligation _ _

/- 原文节选　第八条　各级人民政府和有关部门应当经常组织开展道路交通安全教育，增强公众的道路交通安全意识，提高公众的道路交通安全素养。 -/
def norm_4729a5747ba5_8 : Norm := ⟨"各级人民政府和有关部门", "经常组织开展道路交通安全教育，增强公众的道路交通安全意识，提高公众的道路交通安全素养", .require⟩
theorem cases_4729a5747ba5_8 : Cases norm_4729a5747ba5_8 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　机动车驾驶培训学校应当严格按照国家有关规定，对学员进行交通安全法律、法规、驾驶技能和职业道德的培训，确保培训质量。 -/
def norm_4729a5747ba5_21 : Norm := ⟨"机动车驾驶培训学校", "严格按照国家有关规定，对学员进行交通安全法律、法规、驾驶技能和职业道德的培训，确保培训质量", .require⟩
theorem cases_4729a5747ba5_21 : Cases norm_4729a5747ba5_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　任何单位和个人不得占用道路从事经营、打场晒粮等与道路交通无关的活动。 -/
def norm_4729a5747ba5_29 : Norm := ⟨"任何单位和个人", "占用道路从事经营、打场晒粮等与道路交通无关的活动", .forbid⟩
theorem cases_4729a5747ba5_29 : Cases norm_4729a5747ba5_29 .opposed .aligned := prohibition _ _

/- 原文节选　第三十七条　任何单位和个人不得非法使用警报器、标志灯具。 -/
def norm_4729a5747ba5_37 : Norm := ⟨"任何单位和个人", "非法使用警报器、标志灯具", .forbid⟩
theorem cases_4729a5747ba5_37 : Cases norm_4729a5747ba5_37 .opposed .aligned := prohibition _ _

/- 原文节选　第四十八条　县级以上人民政府应当组织制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全突发事件的应急预案。 -/
def norm_4729a5747ba5_48 : Norm := ⟨"县级以上人民政府", "组织制定应对自然灾害、恶劣气象条件以及其他影响道路交通安全突发事件的应急预案", .require⟩
theorem cases_4729a5747ba5_48 : Cases norm_4729a5747ba5_48 .aligned .opposed := obligation _ _

/- 原文节选　第五十条　道路运输企业应当建立道路运输车辆动态监管平台，规范使用和管理，保证有效运行。 -/
def norm_4729a5747ba5_50 : Norm := ⟨"道路运输企业", "建立道路运输车辆动态监管平台，规范使用和管理，保证有效运行", .require⟩
theorem cases_4729a5747ba5_50 : Cases norm_4729a5747ba5_50 .aligned .opposed := obligation _ _

/- 原文节选　第五十八条　公安机关交通管理部门应当对交通警察进行职业道德教育、法制教育和交通安全管理业务培训、考核。 -/
def norm_4729a5747ba5_58 : Norm := ⟨"公安机关交通管理部门", "对交通警察进行职业道德教育、法制教育和交通安全管理业务培训、考核", .require⟩
theorem cases_4729a5747ba5_58 : Cases norm_4729a5747ba5_58 .aligned .opposed := obligation _ _

/- 原文节选　第六十条　公安机关交通管理部门应当建立公开办事制度、执法责任制度、执法质量考核评议制度和执法过错追究制度，并接受社会和公众的监督。 -/
def norm_4729a5747ba5_60 : Norm := ⟨"公安机关交通管理部门", "建立公开办事制度、执法责任制度、执法质量考核评议制度和执法过错追究制度，并接受社会和公众的监督", .require⟩
theorem cases_4729a5747ba5_60 : Cases norm_4729a5747ba5_60 .aligned .opposed := obligation _ _

/- 原文节选　第六十三条　任何单位和个人不得非法干预公安机关交通管理部门及其交通警察依法履行职责。 -/
def norm_4729a5747ba5_63 : Norm := ⟨"任何单位和个人", "非法干预公安机关交通管理部门及其交通警察依法履行职责", .forbid⟩
theorem cases_4729a5747ba5_63 : Cases norm_4729a5747ba5_63 .opposed .aligned := prohibition _ _

/- 原文节选　第六十四条　农业机械主管部门应当根据法律、法规的规定，建立、健全对拖拉机及其驾驶人的管理制度，依法行使监督、检查职权，并接受公安机关交通管理部门的监督。 -/
def norm_4729a5747ba5_64 : Norm := ⟨"农业机械主管部门", "根据法律、法规的规定，建立、健全对拖拉机及其驾驶人的管理制度，依法行使监督、检查职权，并接受公安机关交通管理部门的监督", .require⟩
theorem cases_4729a5747ba5_64 : Cases norm_4729a5747ba5_64 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
-/
/- 原文节选　第十一条　各级人民政府应当广泛开展保护野生动物及其栖息地的宣传教育，提高公民保护野生动物及其栖息地的意识。 -/
def norm_d9f667b498b0_11 : Norm := ⟨"各级人民政府", "广泛开展保护野生动物及其栖息地的宣传教育，提高公民保护野生动物及其栖息地的意识", .require⟩
theorem cases_d9f667b498b0_11 : Cases norm_d9f667b498b0_11 .aligned .opposed := obligation _ _

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
-/
/- 原文节选　第六条　公民不得在其居住地以外的城市发动、组织、参加当地公民的集会、游行、示威。 -/
def norm_0e4272cdcfeb_6 : Norm := ⟨"公民", "在其居住地以外的城市发动、组织、参加当地公民的集会、游行、示威", .forbid⟩
theorem cases_0e4272cdcfeb_6 : Cases norm_0e4272cdcfeb_6 .opposed .aligned := prohibition _ _

/- 《山西省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ae841245304
-/
/- 原文节选　第九条　高等学校应当根据经济社会发展需求，明确办学定位，自主设置和调整学科专业，优化学科专业结构，提高学科专业建设水平。 -/
def norm_ebe976809862_9 : Norm := ⟨"高等学校", "根据经济社会发展需求，明确办学定位，自主设置和调整学科专业，优化学科专业结构，提高学科专业建设水平", .require⟩
theorem cases_ebe976809862_9 : Cases norm_ebe976809862_9 .aligned .opposed := obligation _ _

/- 原文节选　第十条　高等学校应当遵循教育规律和学生成长规律，自主制定人才培养方案，构建科教融合、产教融合、多学科交叉融合等协同育人机制。 -/
def norm_ebe976809862_10 : Norm := ⟨"高等学校", "遵循教育规律和学生成长规律，自主制定人才培养方案，构建科教融合、产教融合、多学科交叉融合等协同育人机制", .require⟩
theorem cases_ebe976809862_10 : Cases norm_ebe976809862_10 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　高等学校应当按照有关规定，自主开展对外交流与合作，支持师生出国访学、留学，扩大国际学生规模，与境外高水平高等学校开展学生互换、学分互认和学位互授联授。 -/
def norm_ebe976809862_12 : Norm := ⟨"高等学校", "按照有关规定，自主开展对外交流与合作，支持师生出国访学、留学，扩大国际学生规模，与境外高水平高等学校开展学生互换、学分互认和学位互授联授", .require⟩
theorem cases_ebe976809862_12 : Cases norm_ebe976809862_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　公办高等学校应当按照有关规定，积极开展人员总量管理试点，自主制定招聘或者解聘条件，公开招聘人才。 -/
def norm_ebe976809862_13 : Norm := ⟨"公办高等学校", "按照有关规定，积极开展人员总量管理试点，自主制定招聘或者解聘条件，公开招聘人才", .require⟩
theorem cases_ebe976809862_13 : Cases norm_ebe976809862_13 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　高等学校应当健全以学术委员会为核心的学术管理体系与组织架构，保障学术委员会统筹行使学术事务的决策、审议、评定和咨询等职权。 -/
def norm_ebe976809862_15 : Norm := ⟨"高等学校", "健全以学术委员会为核心的学术管理体系与组织架构，保障学术委员会统筹行使学术事务的决策、审议、评定和咨询等职权", .require⟩
theorem cases_ebe976809862_15 : Cases norm_ebe976809862_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　高等学校应当完善办学水平、教育质量评估制度，健全内部质量保障体系，发布年度质量报告，接受社会监督。 -/
def norm_ebe976809862_16 : Norm := ⟨"高等学校", "完善办学水平、教育质量评估制度，健全内部质量保障体系，发布年度质量报告，接受社会监督", .require⟩
theorem cases_ebe976809862_16 : Cases norm_ebe976809862_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　高等学校应当依法完善财务管理制度，合理使用、严格管理教育经费，提高教育投资效益，依法接受审计和监督。 -/
def norm_ebe976809862_17 : Norm := ⟨"高等学校", "依法完善财务管理制度，合理使用、严格管理教育经费，提高教育投资效益，依法接受审计和监督", .require⟩
theorem cases_ebe976809862_17 : Cases norm_ebe976809862_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　高等学校应当加强校园安全管理和校园环境治理，优化育人环境。 -/
def norm_ebe976809862_18 : Norm := ⟨"高等学校", "加强校园安全管理和校园环境治理，优化育人环境", .require⟩
theorem cases_ebe976809862_18 : Cases norm_ebe976809862_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　省人民政府教育行政部门应当组织专家或者委托第三方专业机构对高等学校的办学水平、效益和教育质量进行评估，评估结果向社会公布。 -/
def norm_ebe976809862_19 : Norm := ⟨"省人民政府教育行政部门", "组织专家或者委托第三方专业机构对高等学校的办学水平、效益和教育质量进行评估，评估结果向社会公布", .require⟩
theorem cases_ebe976809862_19 : Cases norm_ebe976809862_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十条　省人民政府教育督导委员会应当依法对高等学校执行法律、法规、教育方针政策、办学行为规范等进行督导，对高等教育质量和发展状况进行评估和监测。 -/
def norm_ebe976809862_20 : Norm := ⟨"省人民政府教育督导委员会", "依法对高等学校执行法律、法规、教育方针政策、办学行为规范等进行督导，对高等教育质量和发展状况进行评估和监测", .require⟩
theorem cases_ebe976809862_20 : Cases norm_ebe976809862_20 .aligned .opposed := obligation _ _

/- 原文节选　第二十一条　省人民政府学位委员会应当在国务院学位委员会的委托或者授权范围内，统筹实施学位授权点的动态调整，支持高等学校根据办学定位和特色，结合社会需求，开展学位授权单位和学位授权点的建设和调整工作。 -/
def norm_ebe976809862_21 : Norm := ⟨"省人民政府学位委员会", "在国务院学位委员会的委托或者授权范围内，统筹实施学位授权点的动态调整，支持高等学校根据办学定位和特色，结合社会需求，开展学位授权单位和学位授权点的建设和调整工作", .require⟩
theorem cases_ebe976809862_21 : Cases norm_ebe976809862_21 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　高等学校应当建立健全教师准入、培训、考核和流动制度，加强校级教师发展中心建设，安排专项经费，提高教师职业能力。 -/
def norm_ebe976809862_23 : Norm := ⟨"高等学校", "建立健全教师准入、培训、考核和流动制度，加强校级教师发展中心建设，安排专项经费，提高教师职业能力", .require⟩
theorem cases_ebe976809862_23 : Cases norm_ebe976809862_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　高等学校应当健全教师分类评价标准，在核定的岗位结构比例内，自主组织职称评审、自主评价、按岗聘用，将师德表现作为职称评聘的首要条件，提高教学业绩在评聘和考核评价中的比重。 -/
def norm_ebe976809862_24 : Norm := ⟨"高等学校", "健全教师分类评价标准，在核定的岗位结构比例内，自主组织职称评审、自主评价、按岗聘用，将师德表现作为职称评聘的首要条件，提高教学业绩在评聘和考核评价中的比重", .require⟩
theorem cases_ebe976809862_24 : Cases norm_ebe976809862_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　高等学校应当加强基层教学组织建设，开展教育教学改革研究，建立健全教授为本科生授课、教学奖励等制度。 -/
def norm_ebe976809862_25 : Norm := ⟨"高等学校", "加强基层教学组织建设，开展教育教学改革研究，建立健全教授为本科生授课、教学奖励等制度", .require⟩
theorem cases_ebe976809862_25 : Cases norm_ebe976809862_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　高等学校应当严格教育教学管理，完善过程性考核与结果性考核相结合的学业考评制度，促使学生认真完成学业、掌握较高的科学文化知识和专业技能。 -/
def norm_ebe976809862_26 : Norm := ⟨"高等学校", "严格教育教学管理，完善过程性考核与结果性考核相结合的学业考评制度，促使学生认真完成学业、掌握较高的科学文化知识和专业技能", .require⟩
theorem cases_ebe976809862_26 : Cases norm_ebe976809862_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　高等学校应当健全学生职业指导和就业服务体系，及时向社会公布毕业生相关信息，组织分层次、分类别、分行业的校园招聘活动。 -/
def norm_ebe976809862_27 : Norm := ⟨"高等学校", "健全学生职业指导和就业服务体系，及时向社会公布毕业生相关信息，组织分层次、分类别、分行业的校园招聘活动", .require⟩
theorem cases_ebe976809862_27 : Cases norm_ebe976809862_27 .aligned .opposed := obligation _ _

/- 原文节选　第二十九条　高等学校应当组织学生参加社会实践活动。 -/
def norm_ebe976809862_29 : Norm := ⟨"高等学校", "组织学生参加社会实践活动", .require⟩
theorem cases_ebe976809862_29 : Cases norm_ebe976809862_29 .aligned .opposed := obligation _ _

/- 原文节选　第三十二条　省人民政府应当通过重点投入、政策支持、资源保障等措施，推进高水平大学、重点学科和一流专业建设。 -/
def norm_ebe976809862_32 : Norm := ⟨"省人民政府", "通过重点投入、政策支持、资源保障等措施，推进高水平大学、重点学科和一流专业建设", .require⟩
theorem cases_ebe976809862_32 : Cases norm_ebe976809862_32 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　省人民政府应当制定政策，设立专项资金，支持高等学校培养、引进高层次人才，支持高端领军人才、中青年拔尖创新人才和优秀创新团队的发展。 -/
def norm_ebe976809862_33 : Norm := ⟨"省人民政府", "制定政策，设立专项资金，支持高等学校培养、引进高层次人才，支持高端领军人才、中青年拔尖创新人才和优秀创新团队的发展", .require⟩
theorem cases_ebe976809862_33 : Cases norm_ebe976809862_33 .aligned .opposed := obligation _ _

/- 原文节选　第三十六条　省人民政府应当建立适应本省高等教育事业发展需求的收入分配制度。 -/
def norm_ebe976809862_36 : Norm := ⟨"省人民政府", "建立适应本省高等教育事业发展需求的收入分配制度", .require⟩
theorem cases_ebe976809862_36 : Cases norm_ebe976809862_36 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　省人民政府及其有关部门应当制定奖学金、助学金、助学贷款、勤工助学、困难补助、学费减免等资助政策，用于奖励优秀学生、资助困难学生。 -/
def norm_ebe976809862_39 : Norm := ⟨"省人民政府及其有关部门", "制定奖学金、助学金、助学贷款、勤工助学、困难补助、学费减免等资助政策，用于奖励优秀学生、资助困难学生", .require⟩
theorem cases_ebe976809862_39 : Cases norm_ebe976809862_39 .aligned .opposed := obligation _ _

/- 《山西省小杂粮保护促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8dfaf0c1347
-/
/- 原文节选　第四条　县级以上人民政府应当加强对小杂粮保护促进工作的领导，将小杂粮产业发展纳入国民经济和社会发展规划，建立联席会议制度，研究解决小杂粮保护促进中的重大问题。 -/
def norm_8ff6659734f8_4 : Norm := ⟨"县级以上人民政府", "加强对小杂粮保护促进工作的领导，将小杂粮产业发展纳入国民经济和社会发展规划，建立联席会议制度，研究解决小杂粮保护促进中的重大问题", .require⟩
theorem cases_8ff6659734f8_4 : Cases norm_8ff6659734f8_4 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当统筹涉农资金，重点用于小杂粮种质资源保护、新品种选育、生产集成技术研究和推广、标准化基地建设、产品质量提升、贮存加工、流通体系建设、品牌建设、科技研发和人才培养等。 -/
def norm_8ff6659734f8_6 : Norm := ⟨"县级以上人民政府", "统筹涉农资金，重点用于小杂粮种质资源保护、新品种选育、生产集成技术研究和推广、标准化基地建设、产品质量提升、贮存加工、流通体系建设、品牌建设、科技研发和人才培养等", .require⟩
theorem cases_8ff6659734f8_6 : Cases norm_8ff6659734f8_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府及其有关部门应当利用广播、电视、报刊、互联网等媒体，对小杂粮科学文化知识进行宣传。 -/
def norm_8ff6659734f8_7 : Norm := ⟨"县级以上人民政府及其有关部门", "利用广播、电视、报刊、互联网等媒体，对小杂粮科学文化知识进行宣传", .require⟩
theorem cases_8ff6659734f8_7 : Cases norm_8ff6659734f8_7 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　省人民政府农业农村主管部门应当建立小杂粮种质资源保护制度，建设小杂粮种质资源库，定期公布可供利用的小杂粮种质资源目录。 -/
def norm_8ff6659734f8_11 : Norm := ⟨"省人民政府农业农村主管部门", "建立小杂粮种质资源保护制度，建设小杂粮种质资源库，定期公布可供利用的小杂粮种质资源目录", .require⟩
theorem cases_8ff6659734f8_11 : Cases norm_8ff6659734f8_11 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府农业农村主管部门应当建设小杂粮良种繁育基地，支持优质小杂粮种子生产和良种示范推广工作，保障小杂粮良种供应。 -/
def norm_8ff6659734f8_13 : Norm := ⟨"县级以上人民政府农业农村主管部门", "建设小杂粮良种繁育基地，支持优质小杂粮种子生产和良种示范推广工作，保障小杂粮良种供应", .require⟩
theorem cases_8ff6659734f8_13 : Cases norm_8ff6659734f8_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　省人民政府应当建立小杂粮种子储备制度。 -/
def norm_8ff6659734f8_14 : Norm := ⟨"省人民政府", "建立小杂粮种子储备制度", .require⟩
theorem cases_8ff6659734f8_14 : Cases norm_8ff6659734f8_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　县级以上人民政府应当根据区域资源禀赋、生态条件和产业基础，优化小杂粮生产布局，推广小杂粮有机旱作生产，完善生产基础设施，发展规模化种植。 -/
def norm_8ff6659734f8_15 : Norm := ⟨"县级以上人民政府", "根据区域资源禀赋、生态条件和产业基础，优化小杂粮生产布局，推广小杂粮有机旱作生产，完善生产基础设施，发展规模化种植", .require⟩
theorem cases_8ff6659734f8_15 : Cases norm_8ff6659734f8_15 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　县级以上人民政府及其有关部门应当培育家庭农场、农民合作社、农业龙头企业等新型农业经营主体，从事小杂粮种植。 -/
def norm_8ff6659734f8_16 : Norm := ⟨"县级以上人民政府及其有关部门", "培育家庭农场、农民合作社、农业龙头企业等新型农业经营主体，从事小杂粮种植", .require⟩
theorem cases_8ff6659734f8_16 : Cases norm_8ff6659734f8_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当支持科研机构、高等院校、农机生产企业研发适宜小杂粮生产区域特点、覆盖生产全过程的智能化、多用途小杂粮农机设备。 -/
def norm_8ff6659734f8_17 : Norm := ⟨"县级以上人民政府", "支持科研机构、高等院校、农机生产企业研发适宜小杂粮生产区域特点、覆盖生产全过程的智能化、多用途小杂粮农机设备", .require⟩
theorem cases_8ff6659734f8_17 : Cases norm_8ff6659734f8_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府农业农村主管部门应当在小杂粮种植中推广集成技术、旱作节水技术、病虫害综合防控技术，组织开展测土配方施肥。 -/
def norm_8ff6659734f8_18 : Norm := ⟨"县级以上人民政府农业农村主管部门", "在小杂粮种植中推广集成技术、旱作节水技术、病虫害综合防控技术，组织开展测土配方施肥", .require⟩
theorem cases_8ff6659734f8_18 : Cases norm_8ff6659734f8_18 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级以上粮食和储备部门应当加强小杂粮仓储设施建设，提高小杂粮收储能力。 -/
def norm_8ff6659734f8_19 : Norm := ⟨"县级以上粮食和储备部门", "加强小杂粮仓储设施建设，提高小杂粮收储能力", .require⟩
theorem cases_8ff6659734f8_19 : Cases norm_8ff6659734f8_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　省人民政府标准化行政主管部门应当组织农业农村、卫生健康、粮食和储备等部门和单位依法制定种子繁育、小杂粮种植、加工技术规范等方面的地方标准。 -/
def norm_8ff6659734f8_22 : Norm := ⟨"省人民政府标准化行政主管部门", "组织农业农村、卫生健康、粮食和储备等部门和单位依法制定种子繁育、小杂粮种植、加工技术规范等方面的地方标准", .require⟩
theorem cases_8ff6659734f8_22 : Cases norm_8ff6659734f8_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　县级以上人民政府应当建立小杂粮产品质量安全追溯体系，实现种植、加工、贮存、运输、销售质量全程可追溯。 -/
def norm_8ff6659734f8_23 : Norm := ⟨"县级以上人民政府", "建立小杂粮产品质量安全追溯体系，实现种植、加工、贮存、运输、销售质量全程可追溯", .require⟩
theorem cases_8ff6659734f8_23 : Cases norm_8ff6659734f8_23 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当建立健全小杂粮区域公用品牌运营管理制度，完善小杂粮区域公用品牌的培育、推介、保护机制，支持市场主体、行业协会参与区域公用品牌建设。 -/
def norm_8ff6659734f8_24 : Norm := ⟨"县级以上人民政府", "建立健全小杂粮区域公用品牌运营管理制度，完善小杂粮区域公用品牌的培育、推介、保护机制，支持市场主体、行业协会参与区域公用品牌建设", .require⟩
theorem cases_8ff6659734f8_24 : Cases norm_8ff6659734f8_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十五条　县级以上人民政府应当支持小杂粮生产经营主体开展企业品牌和产品品牌建设，申请中华老字号、绿色食品、有机农产品、地理标志农产品等认证。 -/
def norm_8ff6659734f8_25 : Norm := ⟨"县级以上人民政府", "支持小杂粮生产经营主体开展企业品牌和产品品牌建设，申请中华老字号、绿色食品、有机农产品、地理标志农产品等认证", .require⟩
theorem cases_8ff6659734f8_25 : Cases norm_8ff6659734f8_25 .aligned .opposed := obligation _ _

/- 原文节选　第二十七条　省人民政府应当加强小杂粮出口平台建设，打造全国小杂粮出口交易中心、产品集散中心。 -/
def norm_8ff6659734f8_27 : Norm := ⟨"省人民政府", "加强小杂粮出口平台建设，打造全国小杂粮出口交易中心、产品集散中心", .require⟩
theorem cases_8ff6659734f8_27 : Cases norm_8ff6659734f8_27 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级以上人民政府应当向小杂粮生产、加工、经营企业提供贷款贴息项目。 -/
def norm_8ff6659734f8_30 : Norm := ⟨"县级以上人民政府", "向小杂粮生产、加工、经营企业提供贷款贴息项目", .require⟩
theorem cases_8ff6659734f8_30 : Cases norm_8ff6659734f8_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　县级以上人民政府应当按照规定对农民和农业生产经营组织购买的小杂粮生产、加工、仓储等农业机械给予财政补贴。 -/
def norm_8ff6659734f8_31 : Norm := ⟨"县级以上人民政府", "按照规定对农民和农业生产经营组织购买的小杂粮生产、加工、仓储等农业机械给予财政补贴", .require⟩
theorem cases_8ff6659734f8_31 : Cases norm_8ff6659734f8_31 .aligned .opposed := obligation _ _

/- 《山西省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e291b12181
-/
/- 原文节选　第三条　县级以上人民政府应当建立促进就业工作协调机制，研究解决就业工作中的重大问题;建立健全促进就业工作目标责任考核制度，开展促进就业工作宣传，组织促进就业工作情况的监督检查;统筹就业服务资源，促进就业创业。 -/
def norm_6a0607183667_3 : Norm := ⟨"县级以上人民政府", "建立促进就业工作协调机制，研究解决就业工作中的重大问题;建立健全促进就业工作目标责任考核制度，开展促进就业工作宣传，组织促进就业工作情况的监督检查;统筹就业服务资源，促进就业创业", .require⟩
theorem cases_6a0607183667_3 : Cases norm_6a0607183667_3 .aligned .opposed := obligation _ _

/- 原文节选　第五条　县级以上人民政府应当统筹城乡就业，培育、完善统一开放、竞争有序的人力资源市场，建立健全就业服务体系，加强就业创业教育和培训，提供就业援助，创造公平就业环境，保障劳动者合法权益。 -/
def norm_6a0607183667_5 : Norm := ⟨"县级以上人民政府", "统筹城乡就业，培育、完善统一开放、竞争有序的人力资源市场，建立健全就业服务体系，加强就业创业教育和培训，提供就业援助，创造公平就业环境，保障劳动者合法权益", .require⟩
theorem cases_6a0607183667_5 : Cases norm_6a0607183667_5 .aligned .opposed := obligation _ _

/- 原文节选　第六条　县级以上人民政府应当加强失业动态监测工作，逐步建立失业预警机制，制定应急预案，对可能出现的较大规模失业，实施预防、调节和控制。 -/
def norm_6a0607183667_6 : Norm := ⟨"县级以上人民政府", "加强失业动态监测工作，逐步建立失业预警机制，制定应急预案，对可能出现的较大规模失业，实施预防、调节和控制", .require⟩
theorem cases_6a0607183667_6 : Cases norm_6a0607183667_6 .aligned .opposed := obligation _ _

/- 原文节选　第七条　县级以上人民政府应当根据就业状况、就业工作目标和创业带动就业的实际需要，在财政预算中安排就业专项资金和创业资金。 -/
def norm_6a0607183667_7 : Norm := ⟨"县级以上人民政府", "根据就业状况、就业工作目标和创业带动就业的实际需要，在财政预算中安排就业专项资金和创业资金", .require⟩
theorem cases_6a0607183667_7 : Cases norm_6a0607183667_7 .aligned .opposed := obligation _ _

/- 原文节选　第八条　县级以上人民政府应当采取措施，在资源型城市和独立工矿区发展与市场需求相适应的产业，拓宽就业渠道。 -/
def norm_6a0607183667_8 : Norm := ⟨"县级以上人民政府", "采取措施，在资源型城市和独立工矿区发展与市场需求相适应的产业，拓宽就业渠道", .require⟩
theorem cases_6a0607183667_8 : Cases norm_6a0607183667_8 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　省人民政府及其有关部门应当制定、实施促进高等学校毕业生就业创业的政策，开展高等学校毕业生就业状况评估，指导各类高等学校的专业建设。 -/
def norm_6a0607183667_12 : Norm := ⟨"省人民政府及其有关部门", "制定、实施促进高等学校毕业生就业创业的政策，开展高等学校毕业生就业状况评估，指导各类高等学校的专业建设", .require⟩
theorem cases_6a0607183667_12 : Cases norm_6a0607183667_12 .aligned .opposed := obligation _ _

/- 原文节选　第十三条　县级以上人民政府应当通过推进城镇化建设，带动和扩大就业;鼓励和扶持在农村创办经济实体和专业合作社，引导农业富余劳动力就地就近就业创业;加强信息引导和就业服务，开展跨地区劳务协作，推动农业富余劳动力转移就业。 -/
def norm_6a0607183667_13 : Norm := ⟨"县级以上人民政府", "通过推进城镇化建设，带动和扩大就业;鼓励和扶持在农村创办经济实体和专业合作社，引导农业富余劳动力就地就近就业创业;加强信息引导和就业服务，开展跨地区劳务协作，推动农业富余劳动力转移就业", .require⟩
theorem cases_6a0607183667_13 : Cases norm_6a0607183667_13 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　县级以上人民政府应当完善进城就业农村劳动者的劳动就业、工资支付、社会保险以及子女就学等方面的制度、政策措施，保障其享有与城镇劳动者公平的就业条件和待遇。 -/
def norm_6a0607183667_14 : Norm := ⟨"县级以上人民政府", "完善进城就业农村劳动者的劳动就业、工资支付、社会保险以及子女就学等方面的制度、政策措施，保障其享有与城镇劳动者公平的就业条件和待遇", .require⟩
theorem cases_6a0607183667_14 : Cases norm_6a0607183667_14 .aligned .opposed := obligation _ _

/- 原文节选　第十五条　用人单位应当依法履行促进残疾人就业的义务，按照规定比例安排残疾人就业，并为录用的残疾人提供适当的岗位。 -/
def norm_6a0607183667_15 : Norm := ⟨"用人单位", "依法履行促进残疾人就业的义务，按照规定比例安排残疾人就业，并为录用的残疾人提供适当的岗位", .require⟩
theorem cases_6a0607183667_15 : Cases norm_6a0607183667_15 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　县级以上人民政府应当按照国家和本省有关规定合理开发公益性岗位，优先安置就业困难人员。 -/
def norm_6a0607183667_17 : Norm := ⟨"县级以上人民政府", "按照国家和本省有关规定合理开发公益性岗位，优先安置就业困难人员", .require⟩
theorem cases_6a0607183667_17 : Cases norm_6a0607183667_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　县级以上人民政府应当建立完善公共就业服务机构，提供服务场所，配备工作人员和设施，加强信息网络建设，提高服务能力和水平。 -/
def norm_6a0607183667_18 : Norm := ⟨"县级以上人民政府", "建立完善公共就业服务机构，提供服务场所，配备工作人员和设施，加强信息网络建设，提高服务能力和水平", .require⟩
theorem cases_6a0607183667_18 : Cases norm_6a0607183667_18 .aligned .opposed := obligation _ _

/- 原文节选　第二十四条　县级以上人民政府应当根据市场就业需求，统筹各类教育和培训资源，加大资金投入，规划和建设公益性、示范性公共实训基地，加强职业教育和职业能力开发，提高劳动者的就业创业能力。 -/
def norm_6a0607183667_24 : Norm := ⟨"县级以上人民政府", "根据市场就业需求，统筹各类教育和培训资源，加大资金投入，规划和建设公益性、示范性公共实训基地，加强职业教育和职业能力开发，提高劳动者的就业创业能力", .require⟩
theorem cases_6a0607183667_24 : Cases norm_6a0607183667_24 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　企业应当建立健全职工教育和培训制度，改善培训条件，提高职工素质。 -/
def norm_6a0607183667_26 : Norm := ⟨"企业", "建立健全职工教育和培训制度，改善培训条件，提高职工素质", .require⟩
theorem cases_6a0607183667_26 : Cases norm_6a0607183667_26 .aligned .opposed := obligation _ _

/- 原文节选　第二十八条　县级以上人民政府人力资源和社会保障等行政部门应当对公共就业服务、职业中介、职业培训和职业技能鉴定等机构开展就业服务情况进行业务指导和监督检查，促进其提高服务质量。 -/
def norm_6a0607183667_28 : Norm := ⟨"县级以上人民政府人力资源和社会保障等行政部门", "对公共就业服务、职业中介、职业培训和职业技能鉴定等机构开展就业服务情况进行业务指导和监督检查，促进其提高服务质量", .require⟩
theorem cases_6a0607183667_28 : Cases norm_6a0607183667_28 .aligned .opposed := obligation _ _

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
-/
/- 原文节选　第十条　招标代理机构不得超越代理权限接受招标代理业务。 -/
def norm_18b91f7b3923_10 : Norm := ⟨"招标代理机构", "超越代理权限接受招标代理业务", .forbid⟩
theorem cases_18b91f7b3923_10 : Cases norm_18b91f7b3923_10 .opposed .aligned := prohibition _ _

/- 原文节选　第二十六条　工程建设项目招标投标活动及其当事人应当接受依法实施的监督。 -/
def norm_18b91f7b3923_26 : Norm := ⟨"工程建设项目招标投标活动及其当事人", "接受依法实施的监督", .require⟩
theorem cases_18b91f7b3923_26 : Cases norm_18b91f7b3923_26 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　有关行政监督部门应当设立并公布举报电话。 -/
def norm_18b91f7b3923_30 : Norm := ⟨"有关行政监督部门", "设立并公布举报电话", .require⟩
theorem cases_18b91f7b3923_30 : Cases norm_18b91f7b3923_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十一条　省人民政府应当建立工程建设项目招标投标活动违法行为记录系统，记载招标人、招标代理机构、投标人、评标委员会成员等招标投标活动当事人的违法行为及相应的处理结果。 -/
def norm_18b91f7b3923_31 : Norm := ⟨"省人民政府", "建立工程建设项目招标投标活动违法行为记录系统，记载招标人、招标代理机构、投标人、评标委员会成员等招标投标活动当事人的违法行为及相应的处理结果", .require⟩
theorem cases_18b91f7b3923_31 : Cases norm_18b91f7b3923_31 .aligned .opposed := obligation _ _

end LocalLaw.Duty
