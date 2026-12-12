import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第七条（节选）　市、县（市、区）人民政府应当对在养老服务工作中成绩显著的单位和个人，按照有关规定给予表彰或者奖励。
层级履行核对
-/
def check_314241a8136c_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在养老服务工作中成绩显著的单位和个人，按照有关规定给予表彰或者奖励"⟩
theorem rule_314241a8136c_7 (e : Evidence) :
    review check_314241a8136c_7 e = .differentLevel ↔
    (e check_314241a8136c_7).area = .yes ∧ ∃ k, (e check_314241a8136c_7).category = some k ∧
      k ∉ check_314241a8136c_7.named := other_level_iff check_314241a8136c_7 e
example : tests check_314241a8136c_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7dc3d16d3
原文节选
第二十四条（节选）　市、县（市、区）人民政府及有关部门应当对发展规划的实施情况进行跟踪监测，及时协调解决实施中遇到的问题。
层级履行核对
-/
def check_849a9b82c6da_24 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "对发展规划的实施情况进行跟踪监测，及时协调解决实施中遇到的问题"⟩
theorem rule_849a9b82c6da_24 (e : Evidence) :
    review check_849a9b82c6da_24 e = .differentLevel ↔
    (e check_849a9b82c6da_24).area = .yes ∧ ∃ k, (e check_849a9b82c6da_24).category = some k ∧
      k ∉ check_849a9b82c6da_24.named := other_level_iff check_849a9b82c6da_24 e
example : tests check_849a9b82c6da_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《昆明市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9432d1828
原文节选
第三条（节选）　市、县（市、区）人民政府负责本辖区城市地下管线管理工作的综合协调，制定城市地下管线的重大事故应急预案。
层级职责核对
-/
def check_7ada2b8e38d2_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "本辖区城市地下管线管理工作的综合协调，制定城市地下管线的重大事故应急预案"⟩
theorem rule_7ada2b8e38d2_3 (e : Evidence) :
    review check_7ada2b8e38d2_3 e = .differentLevel ↔
    (e check_7ada2b8e38d2_3).area = .yes ∧ ∃ k, (e check_7ada2b8e38d2_3).category = some k ∧
      k ∉ check_7ada2b8e38d2_3.named := other_level_iff check_7ada2b8e38d2_3 e
example : tests check_7ada2b8e38d2_3 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第五条（节选）　县（市、区）人民政府应当确定城镇排水主管部门，统一负责本行政区域内的城镇排水与污水处理的监督管理工作。
层级履行核对
-/
def check_b731d81dfe0d_5 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "确定城镇排水主管部门，统一负责本行政区域内的城镇排水与污水处理的监督管理工作"⟩
theorem rule_b731d81dfe0d_5 (e : Evidence) :
    review check_b731d81dfe0d_5 e = .differentLevel ↔
    (e check_b731d81dfe0d_5).area = .yes ∧ ∃ k, (e check_b731d81dfe0d_5).category = some k ∧
      k ∉ check_b731d81dfe0d_5.named := other_level_iff check_b731d81dfe0d_5 e
example : tests check_b731d81dfe0d_5 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第九条（节选）　市、县（市、区）人民政府应当按照年度安排专项资金，用于排水与污水处理设施建设、更新改造、维护，以及防涝应急工程建设和专用设备购置。
层级履行核对
-/
def check_b731d81dfe0d_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照年度安排专项资金，用于排水与污水处理设施建设、更新改造、维护，以及防涝应急工程建设和专用设备购置"⟩
theorem rule_b731d81dfe0d_9 (e : Evidence) :
    review check_b731d81dfe0d_9 e = .differentLevel ↔
    (e check_b731d81dfe0d_9).area = .yes ∧ ∃ k, (e check_b731d81dfe0d_9).category = some k ∧
      k ∉ check_b731d81dfe0d_9.named := other_level_iff check_b731d81dfe0d_9 e
example : tests check_b731d81dfe0d_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13d20d1622f77
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当基于污水处理设施生产要素的价格变化、实际治理目标要求的变化以及绿色低碳高质量发展的行业政策导向，定期开展成本监审，建立污水处理费动态调整机制，确保污水处理收费标准能够满足排水与污水处理设施正常运行需求。
层级履行核对
-/
def check_b731d81dfe0d_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "基于污水处理设施生产要素的价格变化、实际治理目标要求的变化以及绿色低碳高质量发展的行业政策导向，定期开展成本监审，建立污水处理费动态调整机制，确保污水处理收费标准能够满足排水与污水处理设施正常运行需求"⟩
theorem rule_b731d81dfe0d_31 (e : Evidence) :
    review check_b731d81dfe0d_31 e = .differentLevel ↔
    (e check_b731d81dfe0d_31).area = .yes ∧ ∃ k, (e check_b731d81dfe0d_31).category = some k ∧
      k ∉ check_b731d81dfe0d_31.named := other_level_iff check_b731d81dfe0d_31 e
example : tests check_b731d81dfe0d_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第六条（节选）　市、县（市、区）人民政府应当以环境容量和城乡综合承载能力为基础，建立多规合一规划体系，科学规划城乡空间布局，提升城乡规划建设管理水平。
层级履行核对
-/
def check_fde551179e24_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "以环境容量和城乡综合承载能力为基础，建立多规合一规划体系，科学规划城乡空间布局，提升城乡规划建设管理水平"⟩
theorem rule_fde551179e24_6 (e : Evidence) :
    review check_fde551179e24_6 e = .differentLevel ↔
    (e check_fde551179e24_6).area = .yes ∧ ∃ k, (e check_fde551179e24_6).category = some k ∧
      k ∉ check_fde551179e24_6.named := other_level_iff check_fde551179e24_6 e
example : tests check_fde551179e24_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立完善对外交流合作机制，加强与南亚东南亚国家和地区在教育、文化、新闻传媒、广播影视、智库等领域的交流合作，推动其在昆明设立常设办事机构、双边或者多边合作机构，建设区域性国际人文交流中心。
层级履行核对
-/
def check_fde551179e24_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立完善对外交流合作机制，加强与南亚东南亚国家和地区在教育、文化、新闻传媒、广播影视、智库等领域的交流合作，推动其在昆明设立常设办事机构、双边或者多边合作机构，建设区域性国际人文交流中心"⟩
theorem rule_fde551179e24_18 (e : Evidence) :
    review check_fde551179e24_18 e = .differentLevel ↔
    (e check_fde551179e24_18).area = .yes ∧ ∃ k, (e check_fde551179e24_18).category = some k ∧
      k ∉ check_fde551179e24_18.named := other_level_iff check_fde551179e24_18 e
example : tests check_fde551179e24_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市建设区域性国际中心城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01643acc928276ec
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当深入挖掘历史文化、民族文化底蕴，加强文化遗产保护利用，延续城市历史文脉，培育城市文化气质，加快文化创意产业发展，提升历史文化名城的国际影响力。
层级履行核对
-/
def check_fde551179e24_21 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "深入挖掘历史文化、民族文化底蕴，加强文化遗产保护利用，延续城市历史文脉，培育城市文化气质，加快文化创意产业发展，提升历史文化名城的国际影响力"⟩
theorem rule_fde551179e24_21 (e : Evidence) :
    review check_fde551179e24_21 e = .differentLevel ↔
    (e check_fde551179e24_21).area = .yes ∧ ∃ k, (e check_fde551179e24_21).category = some k ∧
      k ∉ check_fde551179e24_21.named := other_level_iff check_fde551179e24_21 e
example : tests check_fde551179e24_21 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三十条（节选）　市、县（市、区）人民政府应当把开展志愿服务活动作为文明创建活动的重要内容，评选表彰优秀志愿者和志愿者组织。
层级履行核对
-/
def check_1c29325dfb70_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "把开展志愿服务活动作为文明创建活动的重要内容，评选表彰优秀志愿者和志愿者组织"⟩
theorem rule_1c29325dfb70_30 (e : Evidence) :
    review check_1c29325dfb70_30 e = .differentLevel ↔
    (e check_1c29325dfb70_30).area = .yes ∧ ∃ k, (e check_1c29325dfb70_30).category = some k ∧
      k ∉ check_1c29325dfb70_30.named := other_level_iff check_1c29325dfb70_30 e
example : tests check_1c29325dfb70_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市文明观赏红嘴鸥规定》
https://flk.npc.gov.cn/detail?id=ff8081818b81a500018b81b1fb350069
原文节选
第六条（节选）　县（市、区）人民政府有关部门应当在观赏区域设置举报点并公布举报、救助电话。
层级履行核对
-/
def check_a078c1ea6991_6 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "有关部门"), false, .duty, "在观赏区域设置举报点并公布举报、救助电话"⟩
theorem rule_a078c1ea6991_6 (e : Evidence) :
    review check_a078c1ea6991_6 e = .differentLevel ↔
    (e check_a078c1ea6991_6).area = .yes ∧ ∃ k, (e check_a078c1ea6991_6).category = some k ∧
      k ∉ check_a078c1ea6991_6.named := other_level_iff check_a078c1ea6991_6 e
example : tests check_a078c1ea6991_6 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《昆明市民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951ceb05875761
原文节选
第十一条（节选）　市、县（市、区）人民政府应当推行亲清政商关系行为清单制度，明确政商交往行为规范，构建亲清政商关系，畅通政商沟通机制。
层级履行核对
-/
def check_f4e1f81339bd_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "推行亲清政商关系行为清单制度，明确政商交往行为规范，构建亲清政商关系，畅通政商沟通机制"⟩
theorem rule_f4e1f81339bd_11 (e : Evidence) :
    review check_f4e1f81339bd_11 e = .differentLevel ↔
    (e check_f4e1f81339bd_11).area = .yes ∧ ∃ k, (e check_f4e1f81339bd_11).category = some k ∧
      k ∉ check_f4e1f81339bd_11.named := other_level_iff check_f4e1f81339bd_11 e
example : tests check_f4e1f81339bd_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8197d274f
原文节选
第六条（节选）　市、县（市、区）人民政府应当对清真食品的产业化、规模化生产经营给予鼓励和支持。
层级履行核对
-/
def check_9134a8b2eaa8_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对清真食品的产业化、规模化生产经营给予鼓励和支持"⟩
theorem rule_9134a8b2eaa8_6 (e : Evidence) :
    review check_9134a8b2eaa8_6 e = .differentLevel ↔
    (e check_9134a8b2eaa8_6).area = .yes ∧ ∃ k, (e check_9134a8b2eaa8_6).category = some k ∧
      k ∉ check_9134a8b2eaa8_6.named := other_level_iff check_9134a8b2eaa8_6 e
example : tests check_9134a8b2eaa8_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市知识产权促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f211aa31dd
原文节选
第十一条（节选）　市、县（市、区）人民政府应当突出企业的创新主体地位，发挥高等院校和科研院所在知识产权创造中的作用，支持企业、高等院校和科研院所开展产学研合作，鼓励和引导其增加研发投入和创造产出。
层级履行核对
-/
def check_6932ab7639aa_11 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "突出企业的创新主体地位，发挥高等院校和科研院所在知识产权创造中的作用，支持企业、高等院校和科研院所开展产学研合作，鼓励和引导其增加研发投入和创造产出"⟩
theorem rule_6932ab7639aa_11 (e : Evidence) :
    review check_6932ab7639aa_11 e = .differentLevel ↔
    (e check_6932ab7639aa_11).area = .yes ∧ ∃ k, (e check_6932ab7639aa_11).category = some k ∧
      k ∉ check_6932ab7639aa_11.named := other_level_iff check_6932ab7639aa_11 e
example : tests check_6932ab7639aa_11 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第十四条（节选）　市、县（市、区）人民政府应当围绕改造提升传统产业、发展壮大新兴产业、谋划布局未来产业，推动重点产业的基础技术和关键共性技术的发展，以科技创新推动产业创新，发展新质生产力。
层级履行核对
-/
def check_9a320f1e1525_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "围绕改造提升传统产业、发展壮大新兴产业、谋划布局未来产业，推动重点产业的基础技术和关键共性技术的发展，以科技创新推动产业创新，发展新质生产力"⟩
theorem rule_9a320f1e1525_14 (e : Evidence) :
    review check_9a320f1e1525_14 e = .differentLevel ↔
    (e check_9a320f1e1525_14).area = .yes ∧ ∃ k, (e check_9a320f1e1525_14).category = some k ∧
      k ∉ check_9a320f1e1525_14.named := other_level_iff check_9a320f1e1525_14 e
example : tests check_9a320f1e1525_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市科学技术进步与创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddc7d69d0df7
原文节选
第十六条（节选）　市、县（市、区）人民政府及其相关部门应当围绕乡村振兴、生命健康、公共安全、生态环境、文化旅游等领域，支持关键技术的研究开发及应用，推动民生技术创新与集成应用。
层级履行核对
-/
def check_9a320f1e1525_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "相关部门"), true, .duty, "围绕乡村振兴、生命健康、公共安全、生态环境、文化旅游等领域，支持关键技术的研究开发及应用，推动民生技术创新与集成应用"⟩
theorem rule_9a320f1e1525_16 (e : Evidence) :
    review check_9a320f1e1525_16 e = .differentLevel ↔
    (e check_9a320f1e1525_16).area = .yes ∧ ∃ k, (e check_9a320f1e1525_16).category = some k ∧
      k ∉ check_9a320f1e1525_16.named := other_level_iff check_9a320f1e1525_16 e
example : tests check_9a320f1e1525_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第八条（节选）　市、县（市、区）人民政府及其有关部门应当组织多种形式的敬老活动，对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照有关规定给予表彰或者奖励。
层级履行核对
-/
def check_5e3c948f57b0_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "组织多种形式的敬老活动，对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，按照有关规定给予表彰或者奖励"⟩
theorem rule_5e3c948f57b0_8 (e : Evidence) :
    review check_5e3c948f57b0_8 e = .differentLevel ↔
    (e check_5e3c948f57b0_8).area = .yes ∧ ∃ k, (e check_5e3c948f57b0_8).category = some k ∧
      k ∉ check_5e3c948f57b0_8.named := other_level_iff check_5e3c948f57b0_8 e
example : tests check_5e3c948f57b0_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《昆明市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2c918493367
原文节选
第四十九条（节选）　市、县（市、区）人民政府应当为老年人参与社会发展创造条件，支持和鼓励老年人开展文化、科技、法律等知识的传授活动，参加力所能及的志愿服务。
层级履行核对
-/
def check_5e3c948f57b0_49 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "为老年人参与社会发展创造条件，支持和鼓励老年人开展文化、科技、法律等知识的传授活动，参加力所能及的志愿服务"⟩
theorem rule_5e3c948f57b0_49 (e : Evidence) :
    review check_5e3c948f57b0_49 e = .differentLevel ↔
    (e check_5e3c948f57b0_49).area = .yes ∧ ∃ k, (e check_5e3c948f57b0_49).category = some k ∧
      k ∉ check_5e3c948f57b0_49.named := other_level_iff check_5e3c948f57b0_49 e
example : tests check_5e3c948f57b0_49 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第八条（节选）　市、县（市、区）人民政府及相关部门应当在技术培训、信息交流、资金投入等方面支持社会节能服务机构的发展，鼓励节能产品的研发和推广。
层级履行核对
-/
def check_961704906fb9_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "相关部门"), true, .duty, "在技术培训、信息交流、资金投入等方面支持社会节能服务机构的发展，鼓励节能产品的研发和推广"⟩
theorem rule_961704906fb9_8 (e : Evidence) :
    review check_961704906fb9_8 e = .differentLevel ↔
    (e check_961704906fb9_8).area = .yes ∧ ∃ k, (e check_961704906fb9_8).category = some k ∧
      k ∉ check_961704906fb9_8.named := other_level_iff check_961704906fb9_8 e
example : tests check_961704906fb9_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当运用市场机制推动节能工作开展，逐步推行有利于节能的能源差别价格政策。
层级履行核对
-/
def check_961704906fb9_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "运用市场机制推动节能工作开展，逐步推行有利于节能的能源差别价格政策"⟩
theorem rule_961704906fb9_33 (e : Evidence) :
    review check_961704906fb9_33 e = .differentLevel ↔
    (e check_961704906fb9_33).area = .yes ∧ ∃ k, (e check_961704906fb9_33).category = some k ∧
      k ∉ check_961704906fb9_33.named := other_level_iff check_961704906fb9_33 e
example : tests check_961704906fb9_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当结合文化和自然遗产日、民族节庆和民间习俗等，加强非物质文化遗产保护的宣传、展示。
层级履行核对
-/
def check_7574ffbe1e09_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "结合文化和自然遗产日、民族节庆和民间习俗等，加强非物质文化遗产保护的宣传、展示"⟩
theorem rule_7574ffbe1e09_28 (e : Evidence) :
    review check_7574ffbe1e09_28 e = .differentLevel ↔
    (e check_7574ffbe1e09_28).area = .yes ∧ ∃ k, (e check_7574ffbe1e09_28).category = some k ∧
      k ∉ check_7574ffbe1e09_28.named := other_level_iff check_7574ffbe1e09_28 e
example : tests check_7574ffbe1e09_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
