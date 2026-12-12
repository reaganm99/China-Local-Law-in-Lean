import LocalLaw.Duty

/- 首句节选。主体和行为按原文作为整体标签，义务用 require，禁止用 forbid。
适用范围、例外和行为是否发生，须由外部核实。模型不拆解句内各行为，不推断责任或处罚。
Cases 逐条核对正反事实、证据缺失或冲突、未确定适用性和不适用的结果。
-/
namespace LocalLaw.Duty

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
-/
/- 原文节选　第十条　县级人民政府应当支持和引导供销合作社或者其他再生资源回收经营者根据人口数量、服务半径、交通状况等因素，在乡村设立再生资源回收点，回收废纸屑、废塑料、废金属、废玻璃制品、废织物等可循环利用的生活废弃物。 -/
def norm_d3b3ec594ca7_10 : Norm := ⟨"县级人民政府", "支持和引导供销合作社或者其他再生资源回收经营者根据人口数量、服务半径、交通状况等因素，在乡村设立再生资源回收点，回收废纸屑、废塑料、废金属、废玻璃制品、废织物等可循环利用的生活废弃物", .require⟩
theorem cases_d3b3ec594ca7_10 : Cases norm_d3b3ec594ca7_10 .aligned .opposed := obligation _ _

/- 原文节选　第十一条　县级人民政府农业农村主管部门应当完善农业生产废弃物回收体系建设，推行农作物秸秆综合利用和处理，指导乡镇人民政府（街道办事处）建设农作物秸秆收纳场所，督促、指导农资生产和销售单位等依法开展农药包装物、废旧农膜等农业生产废弃物回收工作。 -/
def norm_d3b3ec594ca7_11 : Norm := ⟨"县级人民政府农业农村主管部门", "完善农业生产废弃物回收体系建设，推行农作物秸秆综合利用和处理，指导乡镇人民政府（街道办事处）建设农作物秸秆收纳场所，督促、指导农资生产和销售单位等依法开展农药包装物、废旧农膜等农业生产废弃物回收工作", .require⟩
theorem cases_d3b3ec594ca7_11 : Cases norm_d3b3ec594ca7_11 .aligned .opposed := obligation _ _

/- 原文节选　第十二条　县级人民政府环境卫生主管部门应当根据需要统筹建设或者依法确定乡村建筑垃圾收纳场所或者临时堆放点。 -/
def norm_d3b3ec594ca7_12 : Norm := ⟨"县级人民政府环境卫生主管部门", "根据需要统筹建设或者依法确定乡村建筑垃圾收纳场所或者临时堆放点", .require⟩
theorem cases_d3b3ec594ca7_12 : Cases norm_d3b3ec594ca7_12 .aligned .opposed := obligation _ _

/- 原文节选　第十九条　县级人民政府应当建立城乡生活垃圾一体化转运处理体系，实行乡村生活垃圾户分类、村（社区）收集、乡（镇）转运、县（区）处理的机制。 -/
def norm_d3b3ec594ca7_19 : Norm := ⟨"县级人民政府", "建立城乡生活垃圾一体化转运处理体系，实行乡村生活垃圾户分类、村（社区）收集、乡（镇）转运、县（区）处理的机制", .require⟩
theorem cases_d3b3ec594ca7_19 : Cases norm_d3b3ec594ca7_19 .aligned .opposed := obligation _ _

/- 原文节选　第二十三条　村（居）民和其他农业生产经营者应当妥善收集和保管农药包装物、废旧农膜等农业生产废弃物，交回农资销售单位设立的回收点或者其他专业回收服务机构等。 -/
def norm_d3b3ec594ca7_23 : Norm := ⟨"村（居）民和其他农业生产经营者", "妥善收集和保管农药包装物、废旧农膜等农业生产废弃物，交回农资销售单位设立的回收点或者其他专业回收服务机构等", .require⟩
theorem cases_d3b3ec594ca7_23 : Cases norm_d3b3ec594ca7_23 .aligned .opposed := obligation _ _

/- 原文节选　第三十条　县级人民政府应当将乡村清洁经费纳入本级财政预算，建立公共财政主导的乡村清洁经费多元化投入机制。 -/
def norm_d3b3ec594ca7_30 : Norm := ⟨"县级人民政府", "将乡村清洁经费纳入本级财政预算，建立公共财政主导的乡村清洁经费多元化投入机制", .require⟩
theorem cases_d3b3ec594ca7_30 : Cases norm_d3b3ec594ca7_30 .aligned .opposed := obligation _ _

/- 原文节选　第三十三条　县级人民政府及其有关部门应当把培育文明、健康、绿色、低碳、环保的生活方式作为践行社会主义核心价值观的重要内容，开展乡村清洁宣传教育，增强村（居）民参与乡村清洁的意识和能力。 -/
def norm_d3b3ec594ca7_33 : Norm := ⟨"县级人民政府及其有关部门", "把培育文明、健康、绿色、低碳、环保的生活方式作为践行社会主义核心价值观的重要内容，开展乡村清洁宣传教育，增强村（居）民参与乡村清洁的意识和能力", .require⟩
theorem cases_d3b3ec594ca7_33 : Cases norm_d3b3ec594ca7_33 .aligned .opposed := obligation _ _

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
-/
/- 原文节选　第八条　市人民代表大会及其常务委员会应当发挥在地方立法中的主导作用，加强对地方立法工作的组织协调。 -/
def norm_a86a5b2b49ea_8 : Norm := ⟨"市人民代表大会及其常务委员会", "发挥在地方立法中的主导作用，加强对地方立法工作的组织协调", .require⟩
theorem cases_a86a5b2b49ea_8 : Cases norm_a86a5b2b49ea_8 .aligned .opposed := obligation _ _

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
-/
/- 原文节选　第二十八条　农村污水集中处理设施运行维护单位应当建立污水集中处理设施运行维护管理台账，记录日常运行维护管理、重大问题故障报告与处理、进出水水质水量监测、年度检修测试等情况，保障设施安全运行。 -/
def norm_fde7b61664bb_28 : Norm := ⟨"农村污水集中处理设施运行维护单位", "建立污水集中处理设施运行维护管理台账，记录日常运行维护管理、重大问题故障报告与处理、进出水水质水量监测、年度检修测试等情况，保障设施安全运行", .require⟩
theorem cases_fde7b61664bb_28 : Cases norm_fde7b61664bb_28 .aligned .opposed := obligation _ _

/- 原文节选　第三十九条　农村污水集中处理设施运行维护单位应当在所在行政村适当位置公示维护范围、维护标准、巡检时间、监督电话等内容，接受当地村民监督。 -/
def norm_fde7b61664bb_39 : Norm := ⟨"农村污水集中处理设施运行维护单位", "在所在行政村适当位置公示维护范围、维护标准、巡检时间、监督电话等内容，接受当地村民监督", .require⟩
theorem cases_fde7b61664bb_39 : Cases norm_fde7b61664bb_39 .aligned .opposed := obligation _ _

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
-/
/- 原文节选　第七条　市人民政府应当制定交通影响评价办法。 -/
def norm_489506208185_7 : Norm := ⟨"市人民政府", "制定交通影响评价办法", .require⟩
theorem cases_489506208185_7 : Cases norm_489506208185_7 .aligned .opposed := obligation _ _

/- 原文节选　第十条　任何单位和个人不得占用城市道路从事施工作业和摆摊设点、堆放物品、倾倒垃圾、设置障碍等非交通活动。 -/
def norm_489506208185_10 : Norm := ⟨"任何单位和个人", "占用城市道路从事施工作业和摆摊设点、堆放物品、倾倒垃圾、设置障碍等非交通活动", .forbid⟩
theorem cases_489506208185_10 : Cases norm_489506208185_10 .opposed .aligned := prohibition _ _

/- 原文节选　第二十二条　任何单位和个人不得使用挡车器、专用牌以及其他任何方式妨碍道路临时停车泊位和非机动车停放点的正常使用。 -/
def norm_489506208185_22 : Norm := ⟨"任何单位和个人", "使用挡车器、专用牌以及其他任何方式妨碍道路临时停车泊位和非机动车停放点的正常使用", .forbid⟩
theorem cases_489506208185_22 : Cases norm_489506208185_22 .opposed .aligned := prohibition _ _

/- 《巴中市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13ec712d16ca3
-/
/- 原文节选　第七条　本市各级人民政府应当组织开展饮用水水源保护法律法规和知识的宣传教育，提高公众参与饮用水水源保护的意识和能力。 -/
def norm_c5f5dd99b720_7 : Norm := ⟨"本市各级人民政府", "组织开展饮用水水源保护法律法规和知识的宣传教育，提高公众参与饮用水水源保护的意识和能力", .require⟩
theorem cases_c5f5dd99b720_7 : Cases norm_c5f5dd99b720_7 .aligned .opposed := obligation _ _

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
-/
/- 原文节选　第八条　生态环境主管部门应当合理设置扬尘监测点位，加强扬尘污染监测，并将扬尘污染相关信息纳入大气污染源监测网，定期发布扬尘污染信息。 -/
def norm_8e7a61b3b04c_8 : Norm := ⟨"生态环境主管部门", "合理设置扬尘监测点位，加强扬尘污染监测，并将扬尘污染相关信息纳入大气污染源监测网，定期发布扬尘污染信息", .require⟩
theorem cases_8e7a61b3b04c_8 : Cases norm_8e7a61b3b04c_8 .aligned .opposed := obligation _ _

/- 原文节选　第十四条　负有扬尘污染防治监督管理职责的部门应当建立健全守信激励和失信惩戒机制，将企业事业单位和其他生产经营者扬尘污染防治的守法、违法信息录入社会信用管理系统。 -/
def norm_8e7a61b3b04c_14 : Norm := ⟨"负有扬尘污染防治监督管理职责的部门", "建立健全守信激励和失信惩戒机制，将企业事业单位和其他生产经营者扬尘污染防治的守法、违法信息录入社会信用管理系统", .require⟩
theorem cases_8e7a61b3b04c_14 : Cases norm_8e7a61b3b04c_14 .aligned .opposed := obligation _ _

/- 原文节选　第十六条　建设单位应当将扬尘污染防治费用列入工程造价并按时足额拨付给施工单位，在施工承包合同中明确施工单位扬尘污染防治责任，督促施工单位落实扬尘污染防治措施。 -/
def norm_8e7a61b3b04c_16 : Norm := ⟨"建设单位", "将扬尘污染防治费用列入工程造价并按时足额拨付给施工单位，在施工承包合同中明确施工单位扬尘污染防治责任，督促施工单位落实扬尘污染防治措施", .require⟩
theorem cases_8e7a61b3b04c_16 : Cases norm_8e7a61b3b04c_16 .aligned .opposed := obligation _ _

/- 原文节选　第十七条　施工单位应当制定具体的施工扬尘污染防治实施方案，落实施工扬尘污染防治措施，按照有关规定使用扬尘污染防治费用。 -/
def norm_8e7a61b3b04c_17 : Norm := ⟨"施工单位", "制定具体的施工扬尘污染防治实施方案，落实施工扬尘污染防治措施，按照有关规定使用扬尘污染防治费用", .require⟩
theorem cases_8e7a61b3b04c_17 : Cases norm_8e7a61b3b04c_17 .aligned .opposed := obligation _ _

/- 原文节选　第十八条　监理单位应当将扬尘污染防治纳入工程监理细则，对施工单位设置、使用扬尘污染防治设施和落实扬尘污染防治措施进行监理。 -/
def norm_8e7a61b3b04c_18 : Norm := ⟨"监理单位", "将扬尘污染防治纳入工程监理细则，对施工单位设置、使用扬尘污染防治设施和落实扬尘污染防治措施进行监理", .require⟩
theorem cases_8e7a61b3b04c_18 : Cases norm_8e7a61b3b04c_18 .aligned .opposed := obligation _ _

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
-/
/- 原文节选　第八条　公民应当遵守法律法规、公序良俗、文明公约以及其他文明行为规范，弘扬传统美德，加强社会公德、职业道德、家庭美德、个人品德建设，践行社会主义核心价值观。 -/
def norm_fcefaa2f431f_8 : Norm := ⟨"公民", "遵守法律法规、公序良俗、文明公约以及其他文明行为规范，弘扬传统美德，加强社会公德、职业道德、家庭美德、个人品德建设，践行社会主义核心价值观", .require⟩
theorem cases_fcefaa2f431f_8 : Cases norm_fcefaa2f431f_8 .aligned .opposed := obligation _ _

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
-/
/- 原文节选　第六条　市人民政府应当按照规定权限和程序在全国重点文物保护单位和省级文物保护单位石窟所在地明确专门机构或者指定专人具体负责石窟保护和日常管理。 -/
def norm_8a715ae5fc2c_6 : Norm := ⟨"市人民政府", "按照规定权限和程序在全国重点文物保护单位和省级文物保护单位石窟所在地明确专门机构或者指定专人具体负责石窟保护和日常管理", .require⟩
theorem cases_8a715ae5fc2c_6 : Cases norm_8a715ae5fc2c_6 .aligned .opposed := obligation _ _

/- 原文节选　第二十二条　县级人民政府文物行政主管部门应当会同乡（镇）人民政府或者街道办事处，聘请文物保护员或者招募志愿服务人员对零散分布的石窟进行日常巡查看护。 -/
def norm_8a715ae5fc2c_22 : Norm := ⟨"县级人民政府文物行政主管部门", "会同乡（镇）人民政府或者街道办事处，聘请文物保护员或者招募志愿服务人员对零散分布的石窟进行日常巡查看护", .require⟩
theorem cases_8a715ae5fc2c_22 : Cases norm_8a715ae5fc2c_22 .aligned .opposed := obligation _ _

/- 原文节选　第二十六条　文物行政主管部门和石窟保护管理机构应当加强同有关研究单位和组织的交流合作，挖掘和展示石窟的历史、艺术、科学价值。 -/
def norm_8a715ae5fc2c_26 : Norm := ⟨"文物行政主管部门和石窟保护管理机构", "加强同有关研究单位和组织的交流合作，挖掘和展示石窟的历史、艺术、科学价值", .require⟩
theorem cases_8a715ae5fc2c_26 : Cases norm_8a715ae5fc2c_26 .aligned .opposed := obligation _ _

/- 《巴中市红军文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf625d5e4e62
-/
/- 原文节选　第七条　本市各级人民政府应当加强红军文物保护的宣传教育，增强公民的文物保护意识。 -/
def norm_05d6aa0fa83f_7 : Norm := ⟨"本市各级人民政府", "加强红军文物保护的宣传教育，增强公民的文物保护意识", .require⟩
theorem cases_05d6aa0fa83f_7 : Cases norm_05d6aa0fa83f_7 .aligned .opposed := obligation _ _

end LocalLaw.Duty
