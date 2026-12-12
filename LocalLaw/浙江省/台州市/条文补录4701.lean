import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据传统村落保护发展规划在本级财政预算中安排资金，专项用于传统村落保护发展规划编制和实施、传统村落日常管理、传统建筑工匠培训、工作奖励等保护和利用工作。
层级履行核对
-/
def check_eb7ff3bd2059_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据传统村落保护发展规划在本级财政预算中安排资金，专项用于传统村落保护发展规划编制和实施、传统村落日常管理、传统建筑工匠培训、工作奖励等保护和利用工作"⟩
theorem rule_eb7ff3bd2059_8 (e : Evidence) :
    review check_eb7ff3bd2059_8 e = .differentLevel ↔
    (e check_eb7ff3bd2059_8).area = .yes ∧ ∃ k, (e check_eb7ff3bd2059_8).category = some k ∧
      k ∉ check_eb7ff3bd2059_8.named := other_level_iff check_eb7ff3bd2059_8 e
example : tests check_eb7ff3bd2059_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第十五条（节选）　县（市、区）人民政府应当对传统村落和传统建筑的名称给予有效保护，传承优秀地名文化。
层级履行核对
-/
def check_eb7ff3bd2059_15 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "对传统村落和传统建筑的名称给予有效保护，传承优秀地名文化"⟩
theorem rule_eb7ff3bd2059_15 (e : Evidence) :
    review check_eb7ff3bd2059_15 e = .differentLevel ↔
    (e check_eb7ff3bd2059_15).area = .yes ∧ ∃ k, (e check_eb7ff3bd2059_15).category = some k ∧
      k ∉ check_eb7ff3bd2059_15.named := other_level_iff check_eb7ff3bd2059_15 e
example : tests check_eb7ff3bd2059_15 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第九条（节选）　县（市、区）人民政府及其相关部门应当围绕户外休闲、家居用品、塑料制品、照明制品、工艺品、车饰品、服饰、鞋业、食品、眼镜等具有地方特色的产业链，引导相关生产加工环节在农村布局。
层级履行核对
-/
def check_b7a5371a28f7_9 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "相关部门"), true, .duty, "围绕户外休闲、家居用品、塑料制品、照明制品、工艺品、车饰品、服饰、鞋业、食品、眼镜等具有地方特色的产业链，引导相关生产加工环节在农村布局"⟩
theorem rule_b7a5371a28f7_9 (e : Evidence) :
    review check_b7a5371a28f7_9 e = .differentLevel ↔
    (e check_b7a5371a28f7_9).area = .yes ∧ ∃ k, (e check_b7a5371a28f7_9).category = some k ∧
      k ∉ check_b7a5371a28f7_9.named := other_level_iff check_b7a5371a28f7_9 e
example : tests check_b7a5371a28f7_9 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《台州市共富工坊建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8baec20468c
原文节选
第十二条（节选）　市、县（市、区）人民政府应当结合山海协作工程，鼓励、支持沿海发达地区的企业等市场主体，以项目合作等方式，推动结对地区共富工坊建设。
层级履行核对
-/
def check_b7a5371a28f7_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合山海协作工程，鼓励、支持沿海发达地区的企业等市场主体，以项目合作等方式，推动结对地区共富工坊建设"⟩
theorem rule_b7a5371a28f7_12 (e : Evidence) :
    review check_b7a5371a28f7_12 e = .differentLevel ↔
    (e check_b7a5371a28f7_12).area = .yes ∧ ∃ k, (e check_b7a5371a28f7_12).category = some k ∧
      k ∉ check_b7a5371a28f7_12.named := other_level_iff check_b7a5371a28f7_12 e
example : tests check_b7a5371a28f7_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第八条（节选）　市、县（市）人民政府应当成立城市更新专家委员会，为城市更新有关活动提供论证、咨询意见。
层级履行核对
-/
def check_4464008d9449_8 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "成立城市更新专家委员会，为城市更新有关活动提供论证、咨询意见"⟩
theorem rule_4464008d9449_8 (e : Evidence) :
    review check_4464008d9449_8 e = .differentLevel ↔
    (e check_4464008d9449_8).area = .yes ∧ ∃ k, (e check_4464008d9449_8).category = some k ∧
      k ∉ check_4464008d9449_8.named := other_level_iff check_4464008d9449_8 e
example : tests check_4464008d9449_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当发挥政府产业基金引导作用，合理把握投资风险容忍度。
层级履行核对
-/
def check_bc11b548a2a2_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "发挥政府产业基金引导作用，合理把握投资风险容忍度"⟩
theorem rule_bc11b548a2a2_21 (e : Evidence) :
    review check_bc11b548a2a2_21 e = .differentLevel ↔
    (e check_bc11b548a2a2_21).area = .yes ∧ ∃ k, (e check_bc11b548a2a2_21).category = some k ∧
      k ∉ check_bc11b548a2a2_21.named := other_level_iff check_bc11b548a2a2_21 e
example : tests check_bc11b548a2a2_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当联合金融机构、高校院所等各界力量，建立健全小微企业金融顾问制度和融资辅导体系，提高小微企业金融素养，引导小微企业规范经营。
层级履行核对
-/
def check_bc11b548a2a2_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "联合金融机构、高校院所等各界力量，建立健全小微企业金融顾问制度和融资辅导体系，提高小微企业金融素养，引导小微企业规范经营"⟩
theorem rule_bc11b548a2a2_38 (e : Evidence) :
    review check_bc11b548a2a2_38 e = .differentLevel ↔
    (e check_bc11b548a2a2_38).area = .yes ∧ ∃ k, (e check_bc11b548a2a2_38).category = some k ∧
      k ∉ check_bc11b548a2a2_38.named := other_level_iff check_bc11b548a2a2_38 e
example : tests check_bc11b548a2a2_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《台州市居住出租房屋安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a6d46233307b2
原文节选
第三条（节选）　市、县（市、区）人民政府负责本行政区域内的居住出租房屋安全管理工作，建立联席会议制度，加强对居住出租房屋安全管理工作的组织领导和综合协调，督促有关部门依法履行监督管理职责，保障居住出租房屋安全管理工作所需的人员和经费，推进居住出租房屋管理信息化建设，整合和共享利用各类信息资源。
层级职责核对
-/
def check_b2492acd9a8e_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本行政区域内的居住出租房屋安全管理工作，建立联席会议制度，加强对居住出租房屋安全管理工作的组织领导和综合协调，督促有关部门依法履行监督管理职责，保障居住出租房屋安全管理工作所需的人员和经费，推进居住出租房屋管理信息化建设，整合和共享利用各类信息资源"⟩
theorem rule_b2492acd9a8e_3 (e : Evidence) :
    review check_b2492acd9a8e_3 e = .differentLevel ↔
    (e check_b2492acd9a8e_3).area = .yes ∧ ∃ k, (e check_b2492acd9a8e_3).category = some k ∧
      k ∉ check_b2492acd9a8e_3.named := other_level_iff check_b2492acd9a8e_3 e
example : tests check_b2492acd9a8e_3 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
