import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第三十条（节选）　市、县（市、区）人民政府应当设立供热政策性补贴资金，专项用于补贴供热企业成本与价格倒挂亏损、延长采暖供热期限、供热系统节能和环保改造、既有住宅小区供热经营设施改造等。
层级履行核对
-/
def check_4e48627bf47d_30 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "设立供热政策性补贴资金，专项用于补贴供热企业成本与价格倒挂亏损、延长采暖供热期限、供热系统节能和环保改造、既有住宅小区供热经营设施改造等"⟩
theorem rule_4e48627bf47d_30 (e : Evidence) :
    review check_4e48627bf47d_30 e = .differentLevel ↔
    (e check_4e48627bf47d_30).area = .yes ∧ ∃ k, (e check_4e48627bf47d_30).category = some k ∧
      k ∉ check_4e48627bf47d_30.named := other_level_iff check_4e48627bf47d_30 e
example : tests check_4e48627bf47d_30 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当保证保护范围内交通、通讯、供水、排水、供电、供暖、供气、环卫和消防等基础设施配置以及建筑间距、绿化、通风采光等符合有关标准、规范。
层级履行核对
-/
def check_3fcc33cad437_36 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保证保护范围内交通、通讯、供水、排水、供电、供暖、供气、环卫和消防等基础设施配置以及建筑间距、绿化、通风采光等符合有关标准、规范"⟩
theorem rule_3fcc33cad437_36 (e : Evidence) :
    review check_3fcc33cad437_36 e = .differentLevel ↔
    (e check_3fcc33cad437_36).area = .yes ∧ ∃ k, (e check_3fcc33cad437_36).category = some k ∧
      k ∉ check_3fcc33cad437_36.named := other_level_iff check_3fcc33cad437_36 e
example : tests check_3fcc33cad437_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第二十五条（节选）　市、县（市、区）人民政府工业和信息化主管部门应当制定、实施工业绿色发展规划或者行动方案，完善管理机制，强化工作措施。
层级履行核对
-/
def check_f51297b3b9c9_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "工业和信息化主管部门"), false, .duty, "制定、实施工业绿色发展规划或者行动方案，完善管理机制，强化工作措施"⟩
theorem rule_f51297b3b9c9_25 (e : Evidence) :
    review check_f51297b3b9c9_25 e = .differentLevel ↔
    (e check_f51297b3b9c9_25).area = .yes ∧ ∃ k, (e check_f51297b3b9c9_25).category = some k ∧
      k ∉ check_f51297b3b9c9_25.named := other_level_iff check_f51297b3b9c9_25 e
example : tests check_f51297b3b9c9_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当大力推进全域水城、环保模范城市、森林城市、卫生城市、海绵城市建设，持续开展科学绿化工作，建设和修复生态环境，加强水域、植被的保护和管理，提高大气环境净化能力，减少和控制扬尘污染。
层级履行核对
-/
def check_f51297b3b9c9_38 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "大力推进全域水城、环保模范城市、森林城市、卫生城市、海绵城市建设，持续开展科学绿化工作，建设和修复生态环境，加强水域、植被的保护和管理，提高大气环境净化能力，减少和控制扬尘污染"⟩
theorem rule_f51297b3b9c9_38 (e : Evidence) :
    review check_f51297b3b9c9_38 e = .differentLevel ↔
    (e check_f51297b3b9c9_38).area = .yes ∧ ∃ k, (e check_f51297b3b9c9_38).category = some k ∧
      k ∉ check_f51297b3b9c9_38.named := other_level_iff check_f51297b3b9c9_38 e
example : tests check_f51297b3b9c9_38 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第八条（节选）　市、县（市、区）人民政府应当合理规划城乡社区养老服务设施建设，便利为失能老年人提供日间照护、短期托养、送餐助餐等服务。
层级履行核对
-/
def check_ce119d5a9910_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "合理规划城乡社区养老服务设施建设，便利为失能老年人提供日间照护、短期托养、送餐助餐等服务"⟩
theorem rule_ce119d5a9910_8 (e : Evidence) :
    review check_ce119d5a9910_8 e = .differentLevel ↔
    (e check_ce119d5a9910_8).area = .yes ∧ ∃ k, (e check_ce119d5a9910_8).category = some k ∧
      k ∉ check_ce119d5a9910_8.named := other_level_iff check_ce119d5a9910_8 e
example : tests check_ce119d5a9910_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市失能老年人照护服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797876e951b52
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当统筹协调相关职能部门，加强对照护服务机构的综合监督管理，完善事前事中事后监督管理措施，及时查处违法违规行为，依法维护失能老年人的合法权益。
层级履行核对
-/
def check_ce119d5a9910_27 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹协调相关职能部门，加强对照护服务机构的综合监督管理，完善事前事中事后监督管理措施，及时查处违法违规行为，依法维护失能老年人的合法权益"⟩
theorem rule_ce119d5a9910_27 (e : Evidence) :
    review check_ce119d5a9910_27 e = .differentLevel ↔
    (e check_ce119d5a9910_27).area = .yes ∧ ∃ k, (e check_ce119d5a9910_27).category = some k ∧
      k ∉ check_ce119d5a9910_27.named := other_level_iff check_ce119d5a9910_27 e
example : tests check_ce119d5a9910_27 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照规定对在文物保护中作出突出贡献的组织或者个人给予表彰、奖励。
层级履行核对
-/
def check_306def16cd77_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照规定对在文物保护中作出突出贡献的组织或者个人给予表彰、奖励"⟩
theorem rule_306def16cd77_10 (e : Evidence) :
    review check_306def16cd77_10 e = .differentLevel ↔
    (e check_306def16cd77_10).area = .yes ∧ ∃ k, (e check_306def16cd77_10).category = some k ∧
      k ∉ check_306def16cd77_10.named := other_level_iff check_306def16cd77_10 e
example : tests check_306def16cd77_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第十四条（节选）　市、县（市、区）人民政府应当自文物保护单位公布之日起一年内，根据法定职责，依法合理划定并公布文物保护单位的保护范围，作出标志说明，建立记录档案，确定保护管理责任人。
层级履行核对
-/
def check_306def16cd77_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "自文物保护单位公布之日起一年内，根据法定职责，依法合理划定并公布文物保护单位的保护范围，作出标志说明，建立记录档案，确定保护管理责任人"⟩
theorem rule_306def16cd77_14 (e : Evidence) :
    review check_306def16cd77_14 e = .differentLevel ↔
    (e check_306def16cd77_14).area = .yes ∧ ∃ k, (e check_306def16cd77_14).category = some k ∧
      k ∉ check_306def16cd77_14.named := other_level_iff check_306def16cd77_14 e
example : tests check_306def16cd77_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第十二条（节选）　市人民政府生态环境主管部门负责全市水生态环境质量和水污染源的统一监督监测，每年发布本市水生态环境质量状况公报。
层级职责核对
-/
def check_c05b328b2e02_12 : Rule :=
  ⟨"市人民政府", [.city], (some "生态环境主管部门"), false, .assignment, "全市水生态环境质量和水污染源的统一监督监测，每年发布本市水生态环境质量状况公报"⟩
theorem rule_c05b328b2e02_12 (e : Evidence) :
    review check_c05b328b2e02_12 e = .differentLevel ↔
    (e check_c05b328b2e02_12).area = .yes ∧ ∃ k, (e check_c05b328b2e02_12).category = some k ∧
      k ∉ check_c05b328b2e02_12.named := other_level_iff check_c05b328b2e02_12 e
example : tests check_c05b328b2e02_12 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当建设城市应急水源或者备用水源。
层级履行核对
-/
def check_c05b328b2e02_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设城市应急水源或者备用水源"⟩
theorem rule_c05b328b2e02_35 (e : Evidence) :
    review check_c05b328b2e02_35 e = .differentLevel ↔
    (e check_c05b328b2e02_35).area = .yes ∧ ∃ k, (e check_c05b328b2e02_35).category = some k ∧
      k ∉ check_c05b328b2e02_35.named := other_level_iff check_c05b328b2e02_35 e
example : tests check_c05b328b2e02_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第三十七条（节选）　县（市、区）人民政府应当采取城镇供水管网延伸或者建设跨乡镇、跨村居连片集中供水工程等方式，在农村发展规模集中供水模式，逐步实现城乡供水一体化。
层级履行核对
-/
def check_c05b328b2e02_37 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "采取城镇供水管网延伸或者建设跨乡镇、跨村居连片集中供水工程等方式，在农村发展规模集中供水模式，逐步实现城乡供水一体化"⟩
theorem rule_c05b328b2e02_37 (e : Evidence) :
    review check_c05b328b2e02_37 e = .differentLevel ↔
    (e check_c05b328b2e02_37).area = .yes ∧ ∃ k, (e check_c05b328b2e02_37).category = some k ∧
      k ∉ check_c05b328b2e02_37.named := other_level_iff check_c05b328b2e02_37 e
example : tests check_c05b328b2e02_37 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当在特殊水体保护区边界设立明显的地理界标和警示标志。
层级履行核对
-/
def check_c05b328b2e02_42 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在特殊水体保护区边界设立明显的地理界标和警示标志"⟩
theorem rule_c05b328b2e02_42 (e : Evidence) :
    review check_c05b328b2e02_42 e = .differentLevel ↔
    (e check_c05b328b2e02_42).area = .yes ∧ ∃ k, (e check_c05b328b2e02_42).category = some k ∧
      k ∉ check_c05b328b2e02_42.named := other_level_iff check_c05b328b2e02_42 e
example : tests check_c05b328b2e02_42 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当按照国家有关规定为国家综合性消防救援队、专职消防队建设固定营房，配置与消防和应急救援工作相适应的消防车辆、器材装备。
层级履行核对
-/
def check_3c46f8904565_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照国家有关规定为国家综合性消防救援队、专职消防队建设固定营房，配置与消防和应急救援工作相适应的消防车辆、器材装备"⟩
theorem rule_3c46f8904565_31 (e : Evidence) :
    review check_3c46f8904565_31 e = .differentLevel ↔
    (e check_3c46f8904565_31).area = .yes ∧ ∃ k, (e check_3c46f8904565_31).category = some k ∧
      k ∉ check_3c46f8904565_31.named := other_level_iff check_3c46f8904565_31 e
example : tests check_3c46f8904565_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第九条（节选）　市、县（市、区）人民政府水行政主管部门应当对年使用黄河水10万立方米以上，并且年超计划用水10%以上的用水单位组织开展用水审计，对照用水定额指标和有关标准对用水的各个环节进行剖析、审核，并督促、指导其开展水平衡测试，查找超计划用水原因，制定节约用水方案和措施。
层级履行核对
-/
def check_6f6df8c23dc0_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "水行政主管部门"), false, .duty, "对年使用黄河水10万立方米以上，并且年超计划用水10%以上的用水单位组织开展用水审计，对照用水定额指标和有关标准对用水的各个环节进行剖析、审核，并督促、指导其开展水平衡测试，查找超计划用水原因，制定节约用水方案和措施"⟩
theorem rule_6f6df8c23dc0_9 (e : Evidence) :
    review check_6f6df8c23dc0_9 e = .differentLevel ↔
    (e check_6f6df8c23dc0_9).area = .yes ∧ ∃ k, (e check_6f6df8c23dc0_9).category = some k ∧
      k ∉ check_6f6df8c23dc0_9.named := other_level_iff check_6f6df8c23dc0_9 e
example : tests check_6f6df8c23dc0_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
