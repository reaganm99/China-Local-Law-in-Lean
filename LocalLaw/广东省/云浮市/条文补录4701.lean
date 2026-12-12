import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第二十三条（节选）　市、县（市、区）人民政府及有关部门应当落实国家减税降费政策，通过提供便捷高效的政务服务、规范涉企收费、建立供电供水供气标准化服务体系、优化调整运输结构、拓宽企业融资渠道等途径，降低企业生产经营成本和制度性交易成本。
层级履行核对
-/
def check_116f64bd05ae_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "落实国家减税降费政策，通过提供便捷高效的政务服务、规范涉企收费、建立供电供水供气标准化服务体系、优化调整运输结构、拓宽企业融资渠道等途径，降低企业生产经营成本和制度性交易成本"⟩
theorem rule_116f64bd05ae_23 (e : Evidence) :
    review check_116f64bd05ae_23 e = .differentLevel ↔
    (e check_116f64bd05ae_23).area = .yes ∧ ∃ k, (e check_116f64bd05ae_23).category = some k ∧
      k ∉ check_116f64bd05ae_23.named := other_level_iff check_116f64bd05ae_23 e
example : tests check_116f64bd05ae_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第三条（节选）　市、县（市、区）人民政府负责暴雨灾害防御工作的组织、领导和协调，将暴雨灾害防御工作纳入本级国民经济和社会发展规划，建立健全暴雨灾害防御工作机制，统筹暴雨灾害防御基础设施建设，提升暴雨灾害防御工作信息化水平，将暴雨灾害防御工作所需经费纳入本级财政预算。
层级职责核对
-/
def check_a3bfdf7b4694_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "暴雨灾害防御工作的组织、领导和协调，将暴雨灾害防御工作纳入本级国民经济和社会发展规划，建立健全暴雨灾害防御工作机制，统筹暴雨灾害防御基础设施建设，提升暴雨灾害防御工作信息化水平，将暴雨灾害防御工作所需经费纳入本级财政预算"⟩
theorem rule_a3bfdf7b4694_3 (e : Evidence) :
    review check_a3bfdf7b4694_3 e = .differentLevel ↔
    (e check_a3bfdf7b4694_3).area = .yes ∧ ∃ k, (e check_a3bfdf7b4694_3).category = some k ∧
      k ∉ check_a3bfdf7b4694_3.named := other_level_iff check_a3bfdf7b4694_3 e
example : tests check_a3bfdf7b4694_3 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第十五条（节选）　市、县（市、区）人民政府应当通过建立联席会议制度、签订气象水文合作框架协议、联合会商等方式，加强与周边市、县（市、区）的暴雨灾害防御区域合作，促进跨区域暴雨灾害监测数据和预警信息的共享，推动参与联合应急演练和联防联控，加强应急救援协作，提高区域暴雨灾害防御能力。
层级履行核对
-/
def check_a3bfdf7b4694_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过建立联席会议制度、签订气象水文合作框架协议、联合会商等方式，加强与周边市、县（市、区）的暴雨灾害防御区域合作，促进跨区域暴雨灾害监测数据和预警信息的共享，推动参与联合应急演练和联防联控，加强应急救援协作，提高区域暴雨灾害防御能力"⟩
theorem rule_a3bfdf7b4694_15 (e : Evidence) :
    review check_a3bfdf7b4694_15 e = .differentLevel ↔
    (e check_a3bfdf7b4694_15).area = .yes ∧ ∃ k, (e check_a3bfdf7b4694_15).category = some k ∧
      k ∉ check_a3bfdf7b4694_15.named := other_level_iff check_a3bfdf7b4694_15 e
example : tests check_a3bfdf7b4694_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十三条（节选）　市、县（市、区）人民政府及有关部门应当根据暴雨的发展趋势和可能造成的灾害，组织相关部门、专业技术人员进行会商研判，研究相应对策和措施，并依据暴雨灾害应急预案启动标准和会商结果，及时启动相应级别的应急响应，向社会公布，并报告上一级人民政府。
层级履行核对
-/
def check_a3bfdf7b4694_23 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "根据暴雨的发展趋势和可能造成的灾害，组织相关部门、专业技术人员进行会商研判，研究相应对策和措施，并依据暴雨灾害应急预案启动标准和会商结果，及时启动相应级别的应急响应，向社会公布，并报告上一级人民政府"⟩
theorem rule_a3bfdf7b4694_23 (e : Evidence) :
    review check_a3bfdf7b4694_23 e = .differentLevel ↔
    (e check_a3bfdf7b4694_23).area = .yes ∧ ∃ k, (e check_a3bfdf7b4694_23).category = some k ∧
      k ∉ check_a3bfdf7b4694_23.named := other_level_iff check_a3bfdf7b4694_23 e
example : tests check_a3bfdf7b4694_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十七条（节选）　市、县（市、区）人民政府及有关部门应当根据暴雨灾害发展情况，按照规定适时调整应急响应级别，或者作出结束应急响应决定，并向社会公布。
层级履行核对
-/
def check_a3bfdf7b4694_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "根据暴雨灾害发展情况，按照规定适时调整应急响应级别，或者作出结束应急响应决定，并向社会公布"⟩
theorem rule_a3bfdf7b4694_27 (e : Evidence) :
    review check_a3bfdf7b4694_27 e = .differentLevel ↔
    (e check_a3bfdf7b4694_27).area = .yes ∧ ∃ k, (e check_a3bfdf7b4694_27).category = some k ∧
      k ∉ check_a3bfdf7b4694_27.named := other_level_iff check_a3bfdf7b4694_27 e
example : tests check_a3bfdf7b4694_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第九条（节选）　市、县（市、区）人民政府应当发挥规划的引领作用，鼓励社会资本有序参与，引导农村集体经济组织或者村民委员会挖掘、开发与合理利用当地优秀传统文化等资源，发展特色经济。
层级履行核对
-/
def check_598401ebae92_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥规划的引领作用，鼓励社会资本有序参与，引导农村集体经济组织或者村民委员会挖掘、开发与合理利用当地优秀传统文化等资源，发展特色经济"⟩
theorem rule_598401ebae92_9 (e : Evidence) :
    review check_598401ebae92_9 e = .differentLevel ↔
    (e check_598401ebae92_9).area = .yes ∧ ∃ k, (e check_598401ebae92_9).category = some k ∧
      k ∉ check_598401ebae92_9.named := other_level_iff check_598401ebae92_9 e
example : tests check_598401ebae92_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十三条（节选）　市、县（市、区）人民政府应当按照技术标准逐步建设和改造进村主要道路，改善村庄出行条件。
层级履行核对
-/
def check_598401ebae92_43 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照技术标准逐步建设和改造进村主要道路，改善村庄出行条件"⟩
theorem rule_598401ebae92_43 (e : Evidence) :
    review check_598401ebae92_43 e = .differentLevel ↔
    (e check_598401ebae92_43).area = .yes ∧ ∃ k, (e check_598401ebae92_43).category = some k ∧
      k ∉ check_598401ebae92_43.named := other_level_iff check_598401ebae92_43 e
example : tests check_598401ebae92_43 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十九条（节选）　镇人民政府应当加强对村庄规划实施和建设管理的日常巡查监管，创新网格化管理机制，及时发现、依法查处或者协助查处违反村庄规划建设管理的行为。
层级履行核对
-/
def check_598401ebae92_49 : Rule :=
  ⟨"镇人民政府", [.town], none, false, .duty, "加强对村庄规划实施和建设管理的日常巡查监管，创新网格化管理机制，及时发现、依法查处或者协助查处违反村庄规划建设管理的行为"⟩
theorem rule_598401ebae92_49 (e : Evidence) :
    review check_598401ebae92_49 e = .differentLevel ↔
    (e check_598401ebae92_49).area = .yes ∧ ∃ k, (e check_598401ebae92_49).category = some k ∧
      k ∉ check_598401ebae92_49.named := other_level_iff check_598401ebae92_49 e
example : tests check_598401ebae92_49 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第六条（节选）　市人民政府应当按照生活垃圾分类标准，以便于识别的方式，组织制定生活垃圾分类指导目录，向社会公布，并根据需要及时调整。
层级履行核对
-/
def check_00da94801d25_6 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "按照生活垃圾分类标准，以便于识别的方式，组织制定生活垃圾分类指导目录，向社会公布，并根据需要及时调整"⟩
theorem rule_00da94801d25_6 (e : Evidence) :
    review check_00da94801d25_6 e = .differentLevel ↔
    (e check_00da94801d25_6).area = .yes ∧ ∃ k, (e check_00da94801d25_6).category = some k ∧
      k ∉ check_00da94801d25_6.named := other_level_iff check_00da94801d25_6 e
example : tests check_00da94801d25_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十三条（节选）　市、县（市、区）人民政府应当采取措施，依法制止石材废物清理、运输、综合利用活动中的垄断行为、不正当竞争行为，积极营造公平的市场竞争环境。
层级履行核对
-/
def check_4f588c050059_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "采取措施，依法制止石材废物清理、运输、综合利用活动中的垄断行为、不正当竞争行为，积极营造公平的市场竞争环境"⟩
theorem rule_4f588c050059_13 (e : Evidence) :
    review check_4f588c050059_13 e = .differentLevel ↔
    (e check_4f588c050059_13).area = .yes ∧ ∃ k, (e check_4f588c050059_13).category = some k ∧
      k ∉ check_4f588c050059_13.named := other_level_iff check_4f588c050059_13 e
example : tests check_4f588c050059_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第十五条（节选）　市、县（市、区）人民政府应当制定措施鼓励建材、电力等行业企业大宗利用和高附加值利用石材废物。
层级履行核对
-/
def check_4f588c050059_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定措施鼓励建材、电力等行业企业大宗利用和高附加值利用石材废物"⟩
theorem rule_4f588c050059_15 (e : Evidence) :
    review check_4f588c050059_15 e = .differentLevel ↔
    (e check_4f588c050059_15).area = .yes ∧ ∃ k, (e check_4f588c050059_15).category = some k ∧
      k ∉ check_4f588c050059_15.named := other_level_iff check_4f588c050059_15 e
example : tests check_4f588c050059_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
