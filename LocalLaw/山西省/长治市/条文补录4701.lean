import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《长治市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd4f4e00a1541
原文节选
第二十一条（节选）　市、县（区）人民政府应当实行中小学校、幼儿园建设项目联审联批制度，组织教育、发展和改革、行政审批等部门，根据有关法律、法规的规定，简化中小学校、幼儿园建设的审批程序，明确审批条件、时限和责任，提高审批效率。
层级履行核对
-/
def check_0262f14c67f1_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "实行中小学校、幼儿园建设项目联审联批制度，组织教育、发展和改革、行政审批等部门，根据有关法律、法规的规定，简化中小学校、幼儿园建设的审批程序，明确审批条件、时限和责任，提高审批效率"⟩
theorem rule_0262f14c67f1_21 (e : Evidence) :
    review check_0262f14c67f1_21 e = .differentLevel ↔
    (e check_0262f14c67f1_21).area = .yes ∧ ∃ k, (e check_0262f14c67f1_21).category = some k ∧
      k ∉ check_0262f14c67f1_21.named := other_level_iff check_0262f14c67f1_21 e
example : tests check_0262f14c67f1_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第十三条（节选）　市、县（区）人民政府应当加快推进与老年人日常生活密切相关的交通、文化等公共设施无障碍改造，推进已建成的多层住宅和养老服务设施加装电梯，在公共活动空间增设适合老年人活动、休息的设施。
层级履行核对
-/
def check_2a31c16b0e0b_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加快推进与老年人日常生活密切相关的交通、文化等公共设施无障碍改造，推进已建成的多层住宅和养老服务设施加装电梯，在公共活动空间增设适合老年人活动、休息的设施"⟩
theorem rule_2a31c16b0e0b_13 (e : Evidence) :
    review check_2a31c16b0e0b_13 e = .differentLevel ↔
    (e check_2a31c16b0e0b_13).area = .yes ∧ ∃ k, (e check_2a31c16b0e0b_13).category = some k ∧
      k ∉ check_2a31c16b0e0b_13.named := other_level_iff check_2a31c16b0e0b_13 e
example : tests check_2a31c16b0e0b_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第二十条（节选）　市、县（区）人民政府应当建立健全老年人探访关爱制度，强化社区、社会组织、社会工作者、社区志愿者、社会慈善资源联动作用，通过政府购买服务等方式，对独居、空巢、留守、失能、残疾、计划生育特殊家庭等老年人开展定期探访，着力解决老年人居家养老困难或者帮助化解安全风险。
层级履行核对
-/
def check_2a31c16b0e0b_20 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立健全老年人探访关爱制度，强化社区、社会组织、社会工作者、社区志愿者、社会慈善资源联动作用，通过政府购买服务等方式，对独居、空巢、留守、失能、残疾、计划生育特殊家庭等老年人开展定期探访，着力解决老年人居家养老困难或者帮助化解安全风险"⟩
theorem rule_2a31c16b0e0b_20 (e : Evidence) :
    review check_2a31c16b0e0b_20 e = .differentLevel ↔
    (e check_2a31c16b0e0b_20).area = .yes ∧ ∃ k, (e check_2a31c16b0e0b_20).category = some k ∧
      k ∉ check_2a31c16b0e0b_20.named := other_level_iff check_2a31c16b0e0b_20 e
example : tests check_2a31c16b0e0b_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第十七条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当因地制宜，编制农村自建低层房屋设计通用图册，免费供建房人选用。
层级履行核对
-/
def check_c6a002628e8d_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "住房和城乡建设主管部门"), false, .duty, "因地制宜，编制农村自建低层房屋设计通用图册，免费供建房人选用"⟩
theorem rule_c6a002628e8d_17 (e : Evidence) :
    review check_c6a002628e8d_17 e = .differentLevel ↔
    (e check_c6a002628e8d_17).area = .yes ∧ ∃ k, (e check_c6a002628e8d_17).category = some k ∧
      k ∉ check_c6a002628e8d_17.named := other_level_iff check_c6a002628e8d_17 e
example : tests check_c6a002628e8d_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第四条（节选）　市、县（区）人民政府应当对本行政区域的大气环境质量负责，制定规划，采取措施，控制或者逐步削减大气污染物的排放量，使大气环境质量达到规定标准并逐步改善。
层级履行核对
-/
def check_7d1c0d672e3e_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对本行政区域的大气环境质量负责，制定规划，采取措施，控制或者逐步削减大气污染物的排放量，使大气环境质量达到规定标准并逐步改善"⟩
theorem rule_7d1c0d672e3e_4 (e : Evidence) :
    review check_7d1c0d672e3e_4 e = .differentLevel ↔
    (e check_7d1c0d672e3e_4).area = .yes ∧ ∃ k, (e check_7d1c0d672e3e_4).category = some k ∧
      k ∉ check_7d1c0d672e3e_4.named := other_level_iff check_7d1c0d672e3e_4 e
example : tests check_7d1c0d672e3e_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第九条（节选）　市人民政府应当对省人民政府下达的大气污染物排放总量控制指标逐级分解落实到县（区）人民政府。
层级履行核对
-/
def check_7d1c0d672e3e_9 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "对省人民政府下达的大气污染物排放总量控制指标逐级分解落实到县（区）人民政府"⟩
theorem rule_7d1c0d672e3e_9 (e : Evidence) :
    review check_7d1c0d672e3e_9 e = .differentLevel ↔
    (e check_7d1c0d672e3e_9).area = .yes ∧ ∃ k, (e check_7d1c0d672e3e_9).category = some k ∧
      k ∉ check_7d1c0d672e3e_9.named := other_level_iff check_7d1c0d672e3e_9 e
example : tests check_7d1c0d672e3e_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第十二条（节选）　市、县（区）人民政府生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息。
层级职责核对
-/
def check_7d1c0d672e3e_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "生态环境主管部门"), false, .assignment, "组织建设与管理本行政区域大气环境质量和大气污染源监测网，开展大气环境质量和大气污染源监测，统一发布本行政区域大气环境质量状况信息"⟩
theorem rule_7d1c0d672e3e_12 (e : Evidence) :
    review check_7d1c0d672e3e_12 e = .differentLevel ↔
    (e check_7d1c0d672e3e_12).area = .yes ∧ ∃ k, (e check_7d1c0d672e3e_12).category = some k ∧
      k ∉ check_7d1c0d672e3e_12.named := other_level_iff check_7d1c0d672e3e_12 e
example : tests check_7d1c0d672e3e_12 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《长治市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017345e331db47cc
原文节选
第三十一条（节选）　市、县（区）人民政府应当推广符合国家标准的节能与新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车、市容环境卫生、邮政、物流配送、机场铁路通勤等行业用车和公务用车使用新能源汽车。
层级履行核对
-/
def check_7d1c0d672e3e_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "推广符合国家标准的节能与新能源汽车，规划建设相应的充电站（桩）、加气站等基础设施，鼓励和支持公共交通、出租车、市容环境卫生、邮政、物流配送、机场铁路通勤等行业用车和公务用车使用新能源汽车"⟩
theorem rule_7d1c0d672e3e_31 (e : Evidence) :
    review check_7d1c0d672e3e_31 e = .differentLevel ↔
    (e check_7d1c0d672e3e_31).area = .yes ∧ ∃ k, (e check_7d1c0d672e3e_31).category = some k ∧
      k ∉ check_7d1c0d672e3e_31.named := other_level_iff check_7d1c0d672e3e_31 e
example : tests check_7d1c0d672e3e_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第十六条（节选）　市、县（区）人民政府应当根据水资源和水环境承载能力，按照水生态环境功能区划和重要水体保护区范围限制性规定，组织编制漳河流域产业发展规划。
层级履行核对
-/
def check_c4f8107887d8_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据水资源和水环境承载能力，按照水生态环境功能区划和重要水体保护区范围限制性规定，组织编制漳河流域产业发展规划"⟩
theorem rule_c4f8107887d8_16 (e : Evidence) :
    review check_c4f8107887d8_16 e = .differentLevel ↔
    (e check_c4f8107887d8_16).area = .yes ∧ ∃ k, (e check_c4f8107887d8_16).category = some k ∧
      k ∉ check_c4f8107887d8_16.named := other_level_iff check_c4f8107887d8_16 e
example : tests check_c4f8107887d8_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第十七条（节选）　市、县（区）人民政府应当坚持保护优先、自然恢复为主的原则，推进山水林田湖草系统治理，修复生态系统结构和功能，提高流域生态环境承载能力，维护流域生态系统健康。
层级履行核对
-/
def check_c4f8107887d8_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持保护优先、自然恢复为主的原则，推进山水林田湖草系统治理，修复生态系统结构和功能，提高流域生态环境承载能力，维护流域生态系统健康"⟩
theorem rule_c4f8107887d8_17 (e : Evidence) :
    review check_c4f8107887d8_17 e = .differentLevel ↔
    (e check_c4f8107887d8_17).area = .yes ∧ ∃ k, (e check_c4f8107887d8_17).category = some k ∧
      k ∉ check_c4f8107887d8_17.named := other_level_iff check_c4f8107887d8_17 e
example : tests check_c4f8107887d8_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第二十四条（节选）　市、县（区）人民政府应当规范煤矿、铁矿等矿山的闭矿管理，对闭矿老窑水的处理及水质进行监管。
层级履行核对
-/
def check_c4f8107887d8_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "规范煤矿、铁矿等矿山的闭矿管理，对闭矿老窑水的处理及水质进行监管"⟩
theorem rule_c4f8107887d8_24 (e : Evidence) :
    review check_c4f8107887d8_24 e = .differentLevel ↔
    (e check_c4f8107887d8_24).area = .yes ∧ ∃ k, (e check_c4f8107887d8_24).category = some k ∧
      k ∉ check_c4f8107887d8_24.named := other_level_iff check_c4f8107887d8_24 e
example : tests check_c4f8107887d8_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十四条（节选）　市、县（区）人民政府水行政主管部门负责岩溶泉域管理与保护，会同生态环境主管部门加强对存在渗漏的河段和水库入口断面的水质监测，禁止不达标的水体入河入库。
层级职责核对
-/
def check_c4f8107887d8_34 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "水行政主管部门"), false, .assignment, "岩溶泉域管理与保护，会同生态环境主管部门加强对存在渗漏的河段和水库入口断面的水质监测，禁止不达标的水体入河入库"⟩
theorem rule_c4f8107887d8_34 (e : Evidence) :
    review check_c4f8107887d8_34 e = .differentLevel ↔
    (e check_c4f8107887d8_34).area = .yes ∧ ∃ k, (e check_c4f8107887d8_34).category = some k ∧
      k ∉ check_c4f8107887d8_34.named := other_level_iff check_c4f8107887d8_34 e
example : tests check_c4f8107887d8_34 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十八条（节选）　市、县（区）人民政府应当恢复流域自然湿地面积，在强化原有防洪体系，确保防洪安全的前提下，增加河道及两侧调蓄水功能，科学利用洪水资源。
层级履行核对
-/
def check_c4f8107887d8_38 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "恢复流域自然湿地面积，在强化原有防洪体系，确保防洪安全的前提下，增加河道及两侧调蓄水功能，科学利用洪水资源"⟩
theorem rule_c4f8107887d8_38 (e : Evidence) :
    review check_c4f8107887d8_38 e = .differentLevel ↔
    (e check_c4f8107887d8_38).area = .yes ∧ ∃ k, (e check_c4f8107887d8_38).category = some k ∧
      k ∉ check_c4f8107887d8_38.named := other_level_iff check_c4f8107887d8_38 e
example : tests check_c4f8107887d8_38 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十九条（节选）　市、县（区）人民政府应当落实生态保护红线制度，依法控制煤炭、煤层气等矿产资源开发项目布局和开发规模，在煤矿采空区、矸石山区、煤层气集中开采区等区域，划定重点生态修复治理区，实施区域性生态修复。
层级履行核对
-/
def check_c4f8107887d8_39 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "落实生态保护红线制度，依法控制煤炭、煤层气等矿产资源开发项目布局和开发规模，在煤矿采空区、矸石山区、煤层气集中开采区等区域，划定重点生态修复治理区，实施区域性生态修复"⟩
theorem rule_c4f8107887d8_39 (e : Evidence) :
    review check_c4f8107887d8_39 e = .differentLevel ↔
    (e check_c4f8107887d8_39).area = .yes ∧ ∃ k, (e check_c4f8107887d8_39).category = some k ∧
      k ∉ check_c4f8107887d8_39.named := other_level_iff check_c4f8107887d8_39 e
example : tests check_c4f8107887d8_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四十一条（节选）　市人民政府负责统一指导、统筹协调漳河流域生态修复与保护工作，建立生态修复与保护联席会议制度，按照漳河流域生态修复与保护目标，对县（区）人民政府生态修复与保护工作进行监督检查和考核评价。
层级职责核对
-/
def check_c4f8107887d8_41 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "统一指导、统筹协调漳河流域生态修复与保护工作，建立生态修复与保护联席会议制度，按照漳河流域生态修复与保护目标，对县（区）人民政府生态修复与保护工作进行监督检查和考核评价"⟩
theorem rule_c4f8107887d8_41 (e : Evidence) :
    review check_c4f8107887d8_41 e = .differentLevel ↔
    (e check_c4f8107887d8_41).area = .yes ∧ ∃ k, (e check_c4f8107887d8_41).category = some k ∧
      k ∉ check_c4f8107887d8_41.named := other_level_iff check_c4f8107887d8_41 e
example : tests check_c4f8107887d8_41 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
