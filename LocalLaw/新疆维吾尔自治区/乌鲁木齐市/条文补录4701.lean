import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《乌鲁木齐市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22608e380564
原文节选
第二十七条（节选）　市、区（县）人民政府应当统一规划建设犬只收容场所，纳入本级公共设施建设体系。
层级履行核对
-/
def check_9526c430861e_27 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "统一规划建设犬只收容场所，纳入本级公共设施建设体系"⟩
theorem rule_9526c430861e_27 (e : Evidence) :
    review check_9526c430861e_27 e = .differentLevel ↔
    (e check_9526c430861e_27).area = .yes ∧ ∃ k, (e check_9526c430861e_27).category = some k ∧
      k ∉ check_9526c430861e_27.named := other_level_iff check_9526c430861e_27 e
example : tests check_9526c430861e_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《乌鲁木齐市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f2b031e5f
原文节选
第六条（节选）　市、区（县）人民政府应当安排建筑节能专项资金，用于支持建筑节能的技术研究和标准制定、既有建筑围护结构和供热系统的节能改造、可再生能源的应用，以及低能耗民用建筑节能示范工程、节能材料和产品的推广。
层级履行核对
-/
def check_fcff33f0bec0_6 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "安排建筑节能专项资金，用于支持建筑节能的技术研究和标准制定、既有建筑围护结构和供热系统的节能改造、可再生能源的应用，以及低能耗民用建筑节能示范工程、节能材料和产品的推广"⟩
theorem rule_fcff33f0bec0_6 (e : Evidence) :
    review check_fcff33f0bec0_6 e = .differentLevel ↔
    (e check_fcff33f0bec0_6).area = .yes ∧ ∃ k, (e check_fcff33f0bec0_6).category = some k ∧
      k ∉ check_fcff33f0bec0_6.named := other_level_iff check_fcff33f0bec0_6 e
example : tests check_fcff33f0bec0_6 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《乌鲁木齐市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683cd8218609b1
原文节选
第二十六条（节选）　市人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_bb0aee8de5a2_26 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_bb0aee8de5a2_26 (e : Evidence) :
    review check_bb0aee8de5a2_26 e = .differentLevel ↔
    (e check_bb0aee8de5a2_26).area = .yes ∧ ∃ k, (e check_bb0aee8de5a2_26).category = some k ∧
      k ∉ check_bb0aee8de5a2_26.named := other_level_iff check_bb0aee8de5a2_26 e
example : tests check_bb0aee8de5a2_26 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第二十九条（节选）　市、区（县）人民政府应当推行节水灌溉方式和节水技术，对农业蓄水、输水工程采取防渗漏措施，开展信息化建设，提高农业用水科学管理水平。
层级履行核对
-/
def check_6ecc7719b904_29 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], none, false, .duty, "推行节水灌溉方式和节水技术，对农业蓄水、输水工程采取防渗漏措施，开展信息化建设，提高农业用水科学管理水平"⟩
theorem rule_6ecc7719b904_29 (e : Evidence) :
    review check_6ecc7719b904_29 e = .differentLevel ↔
    (e check_6ecc7719b904_29).area = .yes ∧ ∃ k, (e check_6ecc7719b904_29).category = some k ∧
      k ∉ check_6ecc7719b904_29.named := other_level_iff check_6ecc7719b904_29 e
example : tests check_6ecc7719b904_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《乌鲁木齐市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd2f293274b06
原文节选
第三十条（节选）　市、区（县）人民政府及相关部门应当积极培育和发展农民用水协会等民间用水组织，充分发挥其在农业节水中民主决策、民主管理、民主监督的作用。
层级履行核对
-/
def check_6ecc7719b904_30 : Rule :=
  ⟨"市、区（县）人民政府", [.city, .county, .district], (some "相关部门"), true, .duty, "积极培育和发展农民用水协会等民间用水组织，充分发挥其在农业节水中民主决策、民主管理、民主监督的作用"⟩
theorem rule_6ecc7719b904_30 (e : Evidence) :
    review check_6ecc7719b904_30 e = .differentLevel ↔
    (e check_6ecc7719b904_30).area = .yes ∧ ∃ k, (e check_6ecc7719b904_30).category = some k ∧
      k ∉ check_6ecc7719b904_30.named := other_level_iff check_6ecc7719b904_30 e
example : tests check_6ecc7719b904_30 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《乌鲁木齐市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9444e39f6
原文节选
第三条（节选）　区（县）人民政府负责组织实施辖区内道路交通安全管理规划，并将道路交通安全宣传教育、道路交通安全基础设施的建设、维护等经费纳入财政预算。
层级职责核对
-/
def check_3be8499e9693_3 : Rule :=
  ⟨"区（县）人民政府", [.county, .district], none, false, .assignment, "组织实施辖区内道路交通安全管理规划，并将道路交通安全宣传教育、道路交通安全基础设施的建设、维护等经费纳入财政预算"⟩
theorem rule_3be8499e9693_3 (e : Evidence) :
    review check_3be8499e9693_3 e = .differentLevel ↔
    (e check_3be8499e9693_3).area = .yes ∧ ∃ k, (e check_3be8499e9693_3).category = some k ∧
      k ∉ check_3be8499e9693_3.named := other_level_iff check_3be8499e9693_3 e
example : tests check_3be8499e9693_3 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
