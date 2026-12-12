import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第二十六条（节选）　市、县、区人民政府应当综合考虑伊洛河流域水资源条件、区域生态环境状况和经济社会发展需要，科学论证、规划和建设伊洛河干流及其主要支流蓄水、节水、调水等水资源配置工程，加快构建水网体系，优化伊洛河水资源配置。
层级履行核对
-/
def check_935c4c01bb83_26 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "综合考虑伊洛河流域水资源条件、区域生态环境状况和经济社会发展需要，科学论证、规划和建设伊洛河干流及其主要支流蓄水、节水、调水等水资源配置工程，加快构建水网体系，优化伊洛河水资源配置"⟩
theorem rule_935c4c01bb83_26 (e : Evidence) :
    review check_935c4c01bb83_26 e = .differentLevel ↔
    (e check_935c4c01bb83_26).area = .yes ∧ ∃ k, (e check_935c4c01bb83_26).category = some k ∧
      k ∉ check_935c4c01bb83_26.named := other_level_iff check_935c4c01bb83_26 e
example : tests check_935c4c01bb83_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第十六条（节选）　市、县、区人民政府应当利用城市边角地、空闲厂区、空闲土地、城市公共设施新改建预留土地、桥梁下空间等场所建设临时停车设施。
层级履行核对
-/
def check_baf0b35fe86c_16 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "利用城市边角地、空闲厂区、空闲土地、城市公共设施新改建预留土地、桥梁下空间等场所建设临时停车设施"⟩
theorem rule_baf0b35fe86c_16 (e : Evidence) :
    review check_baf0b35fe86c_16 e = .differentLevel ↔
    (e check_baf0b35fe86c_16).area = .yes ∧ ∃ k, (e check_baf0b35fe86c_16).category = some k ∧
      k ∉ check_baf0b35fe86c_16.named := other_level_iff check_baf0b35fe86c_16 e
example : tests check_baf0b35fe86c_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三十七条（节选）　市、县（市、区）人民政府应当利用信息管理系统，向社会发布保护对象合理利用的有关信息和指引，为企事业单位、社会团体和个人开展或者参与合理利用提供对接平台。
层级履行核对
-/
def check_1729a8f7a203_37 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用信息管理系统，向社会发布保护对象合理利用的有关信息和指引，为企事业单位、社会团体和个人开展或者参与合理利用提供对接平台"⟩
theorem rule_1729a8f7a203_37 (e : Evidence) :
    review check_1729a8f7a203_37 e = .differentLevel ↔
    (e check_1729a8f7a203_37).area = .yes ∧ ∃ k, (e check_1729a8f7a203_37).category = some k ∧
      k ∉ check_1729a8f7a203_37.named := other_level_iff check_1729a8f7a203_37 e
example : tests check_1729a8f7a203_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69267158a
原文节选
第二十条（节选）　县级以上人民政府应当根据具体情况，对古树名木养护责任单位或者个人给予适当补助。
层级履行核对
-/
def check_e841f9f58b3b_20 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], none, false, .duty, "根据具体情况，对古树名木养护责任单位或者个人给予适当补助"⟩
theorem rule_e841f9f58b3b_20 (e : Evidence) :
    review check_e841f9f58b3b_20 e = .differentLevel ↔
    (e check_e841f9f58b3b_20).area = .yes ∧ ∃ k, (e check_e841f9f58b3b_20).category = some k ∧
      k ∉ check_e841f9f58b3b_20.named := other_level_iff check_e841f9f58b3b_20 e
example : tests check_e841f9f58b3b_20 =
    [.fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第七条（节选）　市、县、区人民政府应当建立健全大气污染防治问责制度。
层级履行核对
-/
def check_93b9ec6be6c3_7 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "建立健全大气污染防治问责制度"⟩
theorem rule_93b9ec6be6c3_7 (e : Evidence) :
    review check_93b9ec6be6c3_7 e = .differentLevel ↔
    (e check_93b9ec6be6c3_7).area = .yes ∧ ∃ k, (e check_93b9ec6be6c3_7).category = some k ∧
      k ∉ check_93b9ec6be6c3_7.named := other_level_iff check_93b9ec6be6c3_7 e
example : tests check_93b9ec6be6c3_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第九条（节选）　市、县、区人民政府应当对在防治大气污染、保护和改善大气环境方面成绩显著的单位和个人，按照国家和省有关规定给予表彰和奖励。
层级履行核对
-/
def check_93b9ec6be6c3_9 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "对在防治大气污染、保护和改善大气环境方面成绩显著的单位和个人，按照国家和省有关规定给予表彰和奖励"⟩
theorem rule_93b9ec6be6c3_9 (e : Evidence) :
    review check_93b9ec6be6c3_9 e = .differentLevel ↔
    (e check_93b9ec6be6c3_9).area = .yes ∧ ∃ k, (e check_93b9ec6be6c3_9).category = some k ∧
      k ∉ check_93b9ec6be6c3_9.named := other_level_iff check_93b9ec6be6c3_9 e
example : tests check_93b9ec6be6c3_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第二十条（节选）　市、县、区人民政府应当发展循环经济，推进清洁生产，实施污染企业搬迁或者升级改造。
层级履行核对
-/
def check_93b9ec6be6c3_20 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "发展循环经济，推进清洁生产，实施污染企业搬迁或者升级改造"⟩
theorem rule_93b9ec6be6c3_20 (e : Evidence) :
    review check_93b9ec6be6c3_20 e = .differentLevel ↔
    (e check_93b9ec6be6c3_20).area = .yes ∧ ∃ k, (e check_93b9ec6be6c3_20).category = some k ∧
      k ∉ check_93b9ec6be6c3_20.named := other_level_iff check_93b9ec6be6c3_20 e
example : tests check_93b9ec6be6c3_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第二十六条（节选）　市人民政府应当在年初将上一年度政府投资项目计划的执行情况，纳入国民经济和社会发展计划的执行情况，向市人民代表大会报告；
层级履行核对
-/
def check_7af87f512e5e_26 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "在年初将上一年度政府投资项目计划的执行情况，纳入国民经济和社会发展计划的执行情况，向市人民代表大会报告"⟩
theorem rule_7af87f512e5e_26 (e : Evidence) :
    review check_7af87f512e5e_26 e = .differentLevel ↔
    (e check_7af87f512e5e_26).area = .yes ∧ ∃ k, (e check_7af87f512e5e_26).category = some k ∧
      k ∉ check_7af87f512e5e_26.named := other_level_iff check_7af87f512e5e_26 e
example : tests check_7af87f512e5e_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第十三条（节选）　市、县、区人民政府应当结合城市更新和乡村改造，统筹推进民宿业发展相关的道路、供水、排水、污水处理、燃气、通信、消防、电网等基础设施建设。
层级履行核对
-/
def check_b15aa76890a7_13 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "结合城市更新和乡村改造，统筹推进民宿业发展相关的道路、供水、排水、污水处理、燃气、通信、消防、电网等基础设施建设"⟩
theorem rule_b15aa76890a7_13 (e : Evidence) :
    review check_b15aa76890a7_13 e = .differentLevel ↔
    (e check_b15aa76890a7_13).area = .yes ∧ ∃ k, (e check_b15aa76890a7_13).category = some k ∧
      k ∉ check_b15aa76890a7_13.named := other_level_iff check_b15aa76890a7_13 e
example : tests check_b15aa76890a7_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第九条（节选）　市、县（区）人民政府水行政主管部门应当确定重要河流的生态流量控制目标，合理设置生态流量监测站位，建立生态流量监测评估机制。
层级履行核对
-/
def check_a9d4d3f23301_9 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "水行政主管部门"), false, .duty, "确定重要河流的生态流量控制目标，合理设置生态流量监测站位，建立生态流量监测评估机制"⟩
theorem rule_a9d4d3f23301_9 (e : Evidence) :
    review check_a9d4d3f23301_9 e = .differentLevel ↔
    (e check_a9d4d3f23301_9).area = .yes ∧ ∃ k, (e check_a9d4d3f23301_9).category = some k ∧
      k ∉ check_a9d4d3f23301_9.named := other_level_iff check_a9d4d3f23301_9 e
example : tests check_a9d4d3f23301_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十七条（节选）　市、县（区）人民政府应当建设应急水源或者备用水源工程，健全应急水源或者备用水源保护措施，制定城市供水突发事件应急预案，保障城乡生活供水安全。
层级履行核对
-/
def check_a9d4d3f23301_17 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "建设应急水源或者备用水源工程，健全应急水源或者备用水源保护措施，制定城市供水突发事件应急预案，保障城乡生活供水安全"⟩
theorem rule_a9d4d3f23301_17 (e : Evidence) :
    review check_a9d4d3f23301_17 e = .differentLevel ↔
    (e check_a9d4d3f23301_17).area = .yes ∧ ∃ k, (e check_a9d4d3f23301_17).category = some k ∧
      k ∉ check_a9d4d3f23301_17.named := other_level_iff check_a9d4d3f23301_17 e
example : tests check_a9d4d3f23301_17 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第七条（节选）　市、县（市、区）人民政府应当为法制宣传教育工作提供必要条件。
层级履行核对
-/
def check_745bc3093c10_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "为法制宣传教育工作提供必要条件"⟩
theorem rule_745bc3093c10_7 (e : Evidence) :
    review check_745bc3093c10_7 e = .differentLevel ↔
    (e check_745bc3093c10_7).area = .yes ∧ ∃ k, (e check_745bc3093c10_7).category = some k ∧
      k ∉ check_745bc3093c10_7.named := other_level_iff check_745bc3093c10_7 e
example : tests check_745bc3093c10_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市洛阳牡丹保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb19ec7624c95
原文节选
第二十八条（节选）　市、县、区人民政府应当在城乡规划和建设中结合实际融入牡丹元素，支持建设牡丹文化博物馆、特色小镇、主题公园、特色街区等，彰显洛阳牡丹文化特色。
层级履行核对
-/
def check_7028c42ba2d4_28 : Rule :=
  ⟨"市、县、区人民政府", [.city, .county, .district], none, false, .duty, "在城乡规划和建设中结合实际融入牡丹元素，支持建设牡丹文化博物馆、特色小镇、主题公园、特色街区等，彰显洛阳牡丹文化特色"⟩
theorem rule_7028c42ba2d4_28 (e : Evidence) :
    review check_7028c42ba2d4_28 e = .differentLevel ↔
    (e check_7028c42ba2d4_28).area = .yes ∧ ∃ k, (e check_7028c42ba2d4_28).category = some k ∧
      k ∉ check_7028c42ba2d4_28.named := other_level_iff check_7028c42ba2d4_28 e
example : tests check_7028c42ba2d4_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e41a79d508f
原文节选
第二十九条（节选）　市、县（区）人民政府应当落实湿地面积管控目标，确保湿地面积不减少、生态功能不降低。
层级履行核对
-/
def check_feaebb307d06_29 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "落实湿地面积管控目标，确保湿地面积不减少、生态功能不降低"⟩
theorem rule_feaebb307d06_29 (e : Evidence) :
    review check_feaebb307d06_29 e = .differentLevel ↔
    (e check_feaebb307d06_29).area = .yes ∧ ∃ k, (e check_feaebb307d06_29).category = some k ∧
      k ∉ check_feaebb307d06_29.named := other_level_iff check_feaebb307d06_29 e
example : tests check_feaebb307d06_29 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748fcd785806cf
原文节选
第十八条（节选）　市、县（市、区）人民政府应当引导多元化投资主体投资建设各类科技企业孵化器，优先安排孵化器新建或者扩建项目的用地计划指标；
层级履行核对
-/
def check_9bd25fc7e989_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "引导多元化投资主体投资建设各类科技企业孵化器，优先安排孵化器新建或者扩建项目的用地计划指标"⟩
theorem rule_9bd25fc7e989_18 (e : Evidence) :
    review check_9bd25fc7e989_18 e = .differentLevel ↔
    (e check_9bd25fc7e989_18).area = .yes ∧ ∃ k, (e check_9bd25fc7e989_18).category = some k ∧
      k ∉ check_9bd25fc7e989_18.named := other_level_iff check_9bd25fc7e989_18 e
example : tests check_9bd25fc7e989_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第三十六条（节选）　市、县（市）人民政府应当根据当地水资源状况和经济发展水平，在确保居民基本生活用水的基础上，按照补偿成本、合理收益、优质优价、公平负担的原则，建立激励节约用水的水价机制，推动全社会节约用水。
层级履行核对
-/
def check_e0e9044255aa_36 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "根据当地水资源状况和经济发展水平，在确保居民基本生活用水的基础上，按照补偿成本、合理收益、优质优价、公平负担的原则，建立激励节约用水的水价机制，推动全社会节约用水"⟩
theorem rule_e0e9044255aa_36 (e : Evidence) :
    review check_e0e9044255aa_36 e = .differentLevel ↔
    (e check_e0e9044255aa_36).area = .yes ∧ ∃ k, (e check_e0e9044255aa_36).category = some k ∧
      k ∉ check_e0e9044255aa_36.named := other_level_iff check_e0e9044255aa_36 e
example : tests check_e0e9044255aa_36 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第三十七条（节选）　市、县（市）人民政府应当综合运用各种信息化手段，建立节水信息管理系统，提高节约用水管理水平。
层级履行核对
-/
def check_e0e9044255aa_37 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "综合运用各种信息化手段，建立节水信息管理系统，提高节约用水管理水平"⟩
theorem rule_e0e9044255aa_37 (e : Evidence) :
    review check_e0e9044255aa_37 e = .differentLevel ↔
    (e check_e0e9044255aa_37).area = .yes ∧ ∃ k, (e check_e0e9044255aa_37).category = some k ∧
      k ∉ check_e0e9044255aa_37.named := other_level_iff check_e0e9044255aa_37 e
example : tests check_e0e9044255aa_37 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f623c4d555b6f
原文节选
第四十条（节选）　市、县（市）人民政府应当制定措施，鼓励、支持有条件的地区和单位建设集雨水窖、水池、水塘等蓄水工程，适时拦蓄雨洪水，增加有效水源。
层级履行核对
-/
def check_e0e9044255aa_40 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "制定措施，鼓励、支持有条件的地区和单位建设集雨水窖、水池、水塘等蓄水工程，适时拦蓄雨洪水，增加有效水源"⟩
theorem rule_e0e9044255aa_40 (e : Evidence) :
    review check_e0e9044255aa_40 e = .differentLevel ↔
    (e check_e0e9044255aa_40).area = .yes ∧ ∃ k, (e check_e0e9044255aa_40).category = some k ∧
      k ∉ check_e0e9044255aa_40.named := other_level_iff check_e0e9044255aa_40 e
example : tests check_e0e9044255aa_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e45b3d235c
原文节选
第三条（节选）　市、县（市、区）人民政府应当制定并且组织实施道路交通安全管理规划，完善道路交通安全基础设施，逐年增加道路交通事故隐患治理、管理装备、宣传教育等的投入，建立健全道路交通安全管理工作的协调机制和城市建设项目交通影响评价制度。
层级履行核对
-/
def check_1a070ede4f66_3 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定并且组织实施道路交通安全管理规划，完善道路交通安全基础设施，逐年增加道路交通事故隐患治理、管理装备、宣传教育等的投入，建立健全道路交通安全管理工作的协调机制和城市建设项目交通影响评价制度"⟩
theorem rule_1a070ede4f66_3 (e : Evidence) :
    review check_1a070ede4f66_3 e = .differentLevel ↔
    (e check_1a070ede4f66_3).area = .yes ∧ ∃ k, (e check_1a070ede4f66_3).category = some k ∧
      k ∉ check_1a070ede4f66_3.named := other_level_iff check_1a070ede4f66_3 e
example : tests check_1a070ede4f66_3 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第八条（节选）　市、县（市、区）人民政府应当根据非物质文化遗产项目的特点和现状，实行分类保护。
层级履行核对
-/
def check_aef6dd94e169_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据非物质文化遗产项目的特点和现状，实行分类保护"⟩
theorem rule_aef6dd94e169_8 (e : Evidence) :
    review check_aef6dd94e169_8 e = .differentLevel ↔
    (e check_aef6dd94e169_8).area = .yes ∧ ∃ k, (e check_aef6dd94e169_8).category = some k ∧
      k ∉ check_aef6dd94e169_8.named := other_level_iff check_aef6dd94e169_8 e
example : tests check_aef6dd94e169_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《洛阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4e11423e8
原文节选
第十五条（节选）　市、县（市、区）人民政府应当组织文化主管部门和其他有关部门，结合牡丹文化节、河洛文化旅游节、文化遗产日、传统节庆和民间习俗等实际情况，宣传、展示非物质文化遗产代表性项目，营造保护非物质文化遗产的社会氛围。
层级履行核对
-/
def check_aef6dd94e169_15 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "组织文化主管部门和其他有关部门，结合牡丹文化节、河洛文化旅游节、文化遗产日、传统节庆和民间习俗等实际情况，宣传、展示非物质文化遗产代表性项目，营造保护非物质文化遗产的社会氛围"⟩
theorem rule_aef6dd94e169_15 (e : Evidence) :
    review check_aef6dd94e169_15 e = .differentLevel ↔
    (e check_aef6dd94e169_15).area = .yes ∧ ∃ k, (e check_aef6dd94e169_15).category = some k ∧
      k ∉ check_aef6dd94e169_15.named := other_level_iff check_aef6dd94e169_15 e
example : tests check_aef6dd94e169_15 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
