import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第三十四条（节选）　市、县（区）人民政府应当加快行政执法数字化建设，运用互联网、大数据、人工智能等技术，加强各部门监管业务系统互联互通，推行掌上执法、移动办案，实现远程监管、移动监管、预警防控等非现场监管执法，提升监管智能化水平。
层级履行核对
-/
def check_23826127f011_34 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加快行政执法数字化建设，运用互联网、大数据、人工智能等技术，加强各部门监管业务系统互联互通，推行掌上执法、移动办案，实现远程监管、移动监管、预警防控等非现场监管执法，提升监管智能化水平"⟩
theorem rule_23826127f011_34 (e : Evidence) :
    review check_23826127f011_34 e = .differentLevel ↔
    (e check_23826127f011_34).area = .yes ∧ ∃ k, (e check_23826127f011_34).category = some k ∧
      k ∉ check_23826127f011_34.named := other_level_iff check_23826127f011_34 e
example : tests check_23826127f011_34 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a101276ff2bef
原文节选
第四十条（节选）　市、县（区）人民政府应当畅通行政复议渠道，对涉及市场主体的行政复议案件做到应收尽收、应受尽受、高效办理。
层级履行核对
-/
def check_23826127f011_40 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "畅通行政复议渠道，对涉及市场主体的行政复议案件做到应收尽收、应受尽受、高效办理"⟩
theorem rule_23826127f011_40 (e : Evidence) :
    review check_23826127f011_40 e = .differentLevel ↔
    (e check_23826127f011_40).area = .yes ∧ ∃ k, (e check_23826127f011_40).category = some k ∧
      k ∉ check_23826127f011_40.named := other_level_iff check_23826127f011_40 e
example : tests check_23826127f011_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第十条（节选）　市、县人民政府应当推行规划行政审批与技术审查分离制度，加强规划管理信息化和档案库建设，建立市、县联网的电子报建审查平台，对城乡规划实施动态监测和管理，提高管理效能。
层级履行核对
-/
def check_4a91a1a6dd0d_10 : Rule :=
  ⟨"市、县人民政府", [.city, .county], none, false, .duty, "推行规划行政审批与技术审查分离制度，加强规划管理信息化和档案库建设，建立市、县联网的电子报建审查平台，对城乡规划实施动态监测和管理，提高管理效能"⟩
theorem rule_4a91a1a6dd0d_10 (e : Evidence) :
    review check_4a91a1a6dd0d_10 e = .differentLevel ↔
    (e check_4a91a1a6dd0d_10).area = .yes ∧ ∃ k, (e check_4a91a1a6dd0d_10).category = some k ∧
      k ∉ check_4a91a1a6dd0d_10.named := other_level_iff check_4a91a1a6dd0d_10 e
example : tests check_4a91a1a6dd0d_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eaa6a6005
原文节选
第四十条（节选）　乡（镇）人民政府可以建立巡查制度，对本辖区内的建设活动进行监督检查，及时发现和制止违法建设行为，并依法查处或者协助查处。
层级权限核对
-/
def check_4a91a1a6dd0d_40 : Rule :=
  ⟨"乡（镇）人民政府", [.township, .town], none, false, .power, "建立巡查制度，对本辖区内的建设活动进行监督检查，及时发现和制止违法建设行为，并依法查处或者协助查处"⟩
theorem rule_4a91a1a6dd0d_40 (e : Evidence) :
    review check_4a91a1a6dd0d_40 e = .differentLevel ↔
    (e check_4a91a1a6dd0d_40).area = .yes ∧ ∃ k, (e check_4a91a1a6dd0d_40).category = some k ∧
      k ∉ check_4a91a1a6dd0d_40.named := other_level_iff check_4a91a1a6dd0d_40 e
example : tests check_4a91a1a6dd0d_40 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第十五条（节选）　市、县（区）人民政府应当转变经济发展方式，调整能源结构、产业结构、运输结构、农业投入结构，推进循环经济发展和清洁生产，提高绿化率和森林覆盖率，从源头上防治大气污染。
层级履行核对
-/
def check_68710c08cc61_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "转变经济发展方式，调整能源结构、产业结构、运输结构、农业投入结构，推进循环经济发展和清洁生产，提高绿化率和森林覆盖率，从源头上防治大气污染"⟩
theorem rule_68710c08cc61_15 (e : Evidence) :
    review check_68710c08cc61_15 e = .differentLevel ↔
    (e check_68710c08cc61_15).area = .yes ∧ ∃ k, (e check_68710c08cc61_15).category = some k ∧
      k ∉ check_68710c08cc61_15.named := other_level_iff check_68710c08cc61_15 e
example : tests check_68710c08cc61_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0238d986565e5
原文节选
第二十六条（节选）　市、县（区）人民政府应当通过优化客运线路、增加公交班次、科学设置公交专用车道等措施大力发展城市公共交通，加强城市步行和自行车交通系统建设，制定有利于绿色出行的政策，鼓励公众绿色、低碳出行。
层级履行核对
-/
def check_68710c08cc61_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "通过优化客运线路、增加公交班次、科学设置公交专用车道等措施大力发展城市公共交通，加强城市步行和自行车交通系统建设，制定有利于绿色出行的政策，鼓励公众绿色、低碳出行"⟩
theorem rule_68710c08cc61_26 (e : Evidence) :
    review check_68710c08cc61_26 e = .differentLevel ↔
    (e check_68710c08cc61_26).area = .yes ∧ ∃ k, (e check_68710c08cc61_26).category = some k ∧
      k ∉ check_68710c08cc61_26.named := other_level_iff check_68710c08cc61_26 e
example : tests check_68710c08cc61_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第三十一条（节选）　市、县（区）人民政府应当组织有关部门，依法做好湿地的确权登记工作。
层级履行核对
-/
def check_68bcc2768834_31 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "组织有关部门，依法做好湿地的确权登记工作"⟩
theorem rule_68bcc2768834_31 (e : Evidence) :
    review check_68bcc2768834_31 e = .differentLevel ↔
    (e check_68bcc2768834_31).area = .yes ∧ ∃ k, (e check_68bcc2768834_31).category = some k ∧
      k ∉ check_68bcc2768834_31.named := other_level_iff check_68bcc2768834_31 e
example : tests check_68bcc2768834_31 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1027006c51e4
原文节选
第三十二条（节选）　市、县（区）人民政府应当对湿地保护规划实施情况、湿地保护状况进行监督检查，对发现的问题及时纠正、处理。
层级履行核对
-/
def check_68bcc2768834_32 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对湿地保护规划实施情况、湿地保护状况进行监督检查，对发现的问题及时纠正、处理"⟩
theorem rule_68bcc2768834_32 (e : Evidence) :
    review check_68bcc2768834_32 e = .differentLevel ↔
    (e check_68bcc2768834_32).area = .yes ∧ ∃ k, (e check_68bcc2768834_32).category = some k ∧
      k ∉ check_68bcc2768834_32.named := other_level_iff check_68bcc2768834_32 e
example : tests check_68bcc2768834_32 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
原文节选
第四条（节选）　市、县（区）人民政府应当将健康融入所有政策，建立健康影响评价评估制度，把爱国卫生工作纳入国民经济和社会发展规划以及政府绩效考核内容，所需经费列入本级财政预算。
层级履行核对
-/
def check_43baf589ed49_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将健康融入所有政策，建立健康影响评价评估制度，把爱国卫生工作纳入国民经济和社会发展规划以及政府绩效考核内容，所需经费列入本级财政预算"⟩
theorem rule_43baf589ed49_4 (e : Evidence) :
    review check_43baf589ed49_4 e = .differentLevel ↔
    (e check_43baf589ed49_4).area = .yes ∧ ∃ k, (e check_43baf589ed49_4).category = some k ∧
      k ∉ check_43baf589ed49_4.named := other_level_iff check_43baf589ed49_4 e
example : tests check_43baf589ed49_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市节水控水管理办法》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11838474f82
原文节选
第十条（节选）　市、县（区）人民政府应当根据经济社会发展状况，结合省级骨干水网布局，统筹规划建设本行政区域内的现代水网。
层级履行核对
-/
def check_106482520aac_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据经济社会发展状况，结合省级骨干水网布局，统筹规划建设本行政区域内的现代水网"⟩
theorem rule_106482520aac_10 (e : Evidence) :
    review check_106482520aac_10 e = .differentLevel ↔
    (e check_106482520aac_10).area = .yes ∧ ∃ k, (e check_106482520aac_10).category = some k ∧
      k ∉ check_106482520aac_10.named := other_level_iff check_106482520aac_10 e
example : tests check_106482520aac_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第四条（节选）　市、县（区）人民政府应当对本行政区域的生态状况负责，将生态保护与修复纳入国民经济和社会发展规划，统筹生态保护修复和经济社会发展。
层级履行核对
-/
def check_5658314f30bb_4 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对本行政区域的生态状况负责，将生态保护与修复纳入国民经济和社会发展规划，统筹生态保护修复和经济社会发展"⟩
theorem rule_5658314f30bb_4 (e : Evidence) :
    review check_5658314f30bb_4 e = .differentLevel ↔
    (e check_5658314f30bb_4).area = .yes ∧ ∃ k, (e check_5658314f30bb_4).category = some k ∧
      k ∉ check_5658314f30bb_4.named := other_level_iff check_5658314f30bb_4 e
example : tests check_5658314f30bb_4 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第十七条（节选）　市、县（区）人民政府应当建立完善生态突发事件应急管理体系，预防和减少因自然或者人为因素造成的突发生态灾害，保障生态安全。
层级履行核对
-/
def check_5658314f30bb_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建立完善生态突发事件应急管理体系，预防和减少因自然或者人为因素造成的突发生态灾害，保障生态安全"⟩
theorem rule_5658314f30bb_17 (e : Evidence) :
    review check_5658314f30bb_17 e = .differentLevel ↔
    (e check_5658314f30bb_17).area = .yes ∧ ∃ k, (e check_5658314f30bb_17).category = some k ∧
      k ∉ check_5658314f30bb_17.named := other_level_iff check_5658314f30bb_17 e
example : tests check_5658314f30bb_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二十三条（节选）　市、县（区）人民政府应当依托小清河、支脉河、广利河、挑河等重要水系，联通流域内自然保护地、生态林地、重要湿地等生态空间，打造具有生态、景观、休闲等功能的生态廊道。
层级履行核对
-/
def check_5658314f30bb_23 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托小清河、支脉河、广利河、挑河等重要水系，联通流域内自然保护地、生态林地、重要湿地等生态空间，打造具有生态、景观、休闲等功能的生态廊道"⟩
theorem rule_5658314f30bb_23 (e : Evidence) :
    review check_5658314f30bb_23 e = .differentLevel ↔
    (e check_5658314f30bb_23).area = .yes ∧ ∃ k, (e check_5658314f30bb_23).category = some k ∧
      k ∉ check_5658314f30bb_23.named := other_level_iff check_5658314f30bb_23 e
example : tests check_5658314f30bb_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第二十四条（节选）　市、县（区）人民政府应当依照《东营市湿地保护条例》和《东营市湿地城市建设条例》的有关规定，构建分级管控体系，加强对纳入保护名录的湿地和其他具有自然生态或者社会服务功能的天然或者人工湿地的保护管理。
层级履行核对
-/
def check_5658314f30bb_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依照《东营市湿地保护条例》和《东营市湿地城市建设条例》的有关规定，构建分级管控体系，加强对纳入保护名录的湿地和其他具有自然生态或者社会服务功能的天然或者人工湿地的保护管理"⟩
theorem rule_5658314f30bb_24 (e : Evidence) :
    review check_5658314f30bb_24 e = .differentLevel ↔
    (e check_5658314f30bb_24).area = .yes ∧ ∃ k, (e check_5658314f30bb_24).category = some k ∧
      k ∉ check_5658314f30bb_24.named := other_level_iff check_5658314f30bb_24 e
example : tests check_5658314f30bb_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第三十九条（节选）　市、县（区）人民政府应当优化水资源配置，探索淡水、半咸水、海水、再生水相结合的生态补水模式，加强清水沟、刁口河河道综合治理，保障黄河河道和河口湿地生态流量，扩大自然湿地面积，恢复生态系统健康。
层级履行核对
-/
def check_5658314f30bb_39 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "优化水资源配置，探索淡水、半咸水、海水、再生水相结合的生态补水模式，加强清水沟、刁口河河道综合治理，保障黄河河道和河口湿地生态流量，扩大自然湿地面积，恢复生态系统健康"⟩
theorem rule_5658314f30bb_39 (e : Evidence) :
    review check_5658314f30bb_39 e = .differentLevel ↔
    (e check_5658314f30bb_39).area = .yes ∧ ∃ k, (e check_5658314f30bb_39).category = some k ∧
      k ∉ check_5658314f30bb_39.named := other_level_iff check_5658314f30bb_39 e
example : tests check_5658314f30bb_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《东营市黄河三角洲生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca04ace854cc
原文节选
第四十四条（节选）　市、县（区）人民政府应当按照市县两级财政事权和支出责任划分原则，根据生态保护与修复年度确定的投资计划安排年度支出预算，统筹城乡生态保护与修复投入、生态保护与修复年度建设项目和生态资源长效管护投入。
层级履行核对
-/
def check_5658314f30bb_44 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照市县两级财政事权和支出责任划分原则，根据生态保护与修复年度确定的投资计划安排年度支出预算，统筹城乡生态保护与修复投入、生态保护与修复年度建设项目和生态资源长效管护投入"⟩
theorem rule_5658314f30bb_44 (e : Evidence) :
    review check_5658314f30bb_44 e = .differentLevel ↔
    (e check_5658314f30bb_44).area = .yes ∧ ∃ k, (e check_5658314f30bb_44).category = some k ∧
      k ∉ check_5658314f30bb_44.named := other_level_iff check_5658314f30bb_44 e
example : tests check_5658314f30bb_44 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
