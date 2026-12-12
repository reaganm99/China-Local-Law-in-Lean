import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《青岛市专利保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288686363e1a
原文节选
第四条（节选）　市、区（市）人民政府应当设立专利专项资金,用于资助本市的单位和个人申请国内外专利,扶持专利技术在本市的转化。
层级履行核对
-/
def check_46af0c27b3cf_4 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "设立专利专项资金,用于资助本市的单位和个人申请国内外专利,扶持专利技术在本市的转化"⟩
theorem rule_46af0c27b3cf_4 (e : Evidence) :
    review check_46af0c27b3cf_4 e = .differentLevel ↔
    (e check_46af0c27b3cf_4).area = .yes ∧ ∃ k, (e check_46af0c27b3cf_4).category = some k ∧
      k ∉ check_46af0c27b3cf_4.named := other_level_iff check_46af0c27b3cf_4 e
example : tests check_46af0c27b3cf_4 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市中小企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df94324a65a26
原文节选
第二十五条（节选）　市、区（市）人民政府应当在本级财政预算中安排中小企业发展专项资金。
层级履行核对
-/
def check_a7b60cb15b17_25 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "在本级财政预算中安排中小企业发展专项资金"⟩
theorem rule_a7b60cb15b17_25 (e : Evidence) :
    review check_a7b60cb15b17_25 e = .differentLevel ↔
    (e check_a7b60cb15b17_25).area = .yes ∧ ∃ k, (e check_a7b60cb15b17_25).category = some k ∧
      k ∉ check_a7b60cb15b17_25.named := other_level_iff check_a7b60cb15b17_25 e
example : tests check_a7b60cb15b17_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第三十二条（节选）　市、区（市）人民政府应当设立供热政策性补贴资金，专项用于补贴供热单位成本与价格倒挂亏损、供热系统节能和环保改造、既有住宅供热经营设施改造等。
层级履行核对
-/
def check_9ebeece0cf03_32 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "设立供热政策性补贴资金，专项用于补贴供热单位成本与价格倒挂亏损、供热系统节能和环保改造、既有住宅供热经营设施改造等"⟩
theorem rule_9ebeece0cf03_32 (e : Evidence) :
    review check_9ebeece0cf03_32 e = .differentLevel ↔
    (e check_9ebeece0cf03_32).area = .yes ∧ ∃ k, (e check_9ebeece0cf03_32).category = some k ∧
      k ∉ check_9ebeece0cf03_32.named := other_level_iff check_9ebeece0cf03_32 e
example : tests check_9ebeece0cf03_32 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d
原文节选
第九条（节选）　市、区（市）人民政府应当对在全民健身工作中作出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
层级履行核对
-/
def check_ee8c890a4a03_9 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "对在全民健身工作中作出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励"⟩
theorem rule_ee8c890a4a03_9 (e : Evidence) :
    review check_ee8c890a4a03_9 e = .differentLevel ↔
    (e check_ee8c890a4a03_9).area = .yes ∧ ∃ k, (e check_ee8c890a4a03_9).category = some k ∧
      k ∉ check_ee8c890a4a03_9.named := other_level_iff check_ee8c890a4a03_9 e
example : tests check_ee8c890a4a03_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第七条（节选）　市、区（市）人民政府应当对在历史建筑和传统风貌建筑保护利用工作中做出显著成绩的单位和个人给予表彰或者奖励。
层级履行核对
-/
def check_be1e75f810e4_7 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "对在历史建筑和传统风貌建筑保护利用工作中做出显著成绩的单位和个人给予表彰或者奖励"⟩
theorem rule_be1e75f810e4_7 (e : Evidence) :
    review check_be1e75f810e4_7 e = .differentLevel ↔
    (e check_be1e75f810e4_7).area = .yes ∧ ∃ k, (e check_be1e75f810e4_7).category = some k ∧
      k ∉ check_be1e75f810e4_7.named := other_level_iff check_be1e75f810e4_7 e
example : tests check_be1e75f810e4_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第十八条（节选）　市、区（市）人民政府应当自历史建筑和传统风貌建筑公布之日起三个月内设置保护标志。
层级履行核对
-/
def check_be1e75f810e4_18 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "自历史建筑和传统风貌建筑公布之日起三个月内设置保护标志"⟩
theorem rule_be1e75f810e4_18 (e : Evidence) :
    review check_be1e75f810e4_18 e = .differentLevel ↔
    (e check_be1e75f810e4_18).area = .yes ∧ ∃ k, (e check_be1e75f810e4_18).category = some k ∧
      k ∉ check_be1e75f810e4_18.named := other_level_iff check_be1e75f810e4_18 e
example : tests check_be1e75f810e4_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第七条（节选）　镇人民政府应当根据实际需要建设至少一所公办幼儿园。
层级履行核对
-/
def check_a2ace94286c2_7 : Rule :=
  ⟨"镇人民政府", [.town], none, false, .duty, "根据实际需要建设至少一所公办幼儿园"⟩
theorem rule_a2ace94286c2_7 (e : Evidence) :
    review check_a2ace94286c2_7 e = .differentLevel ↔
    (e check_a2ace94286c2_7).area = .yes ∧ ∃ k, (e check_a2ace94286c2_7).category = some k ∧
      k ∉ check_a2ace94286c2_7.named := other_level_iff check_a2ace94286c2_7 e
example : tests check_a2ace94286c2_7 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市实施《中华人民共和国老年人权益保障法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128230dad6515
原文节选
第十三条（节选）　市、区（市）人民政府应当在发展社会福利和慈善事业的同时,为生活困难的老年人开展多种形式的救济、救助活动。
层级履行核对
-/
def check_18ac2ae92b39_13 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "在发展社会福利和慈善事业的同时,为生活困难的老年人开展多种形式的救济、救助活动"⟩
theorem rule_18ac2ae92b39_13 (e : Evidence) :
    review check_18ac2ae92b39_13 e = .differentLevel ↔
    (e check_18ac2ae92b39_13).area = .yes ∧ ∃ k, (e check_18ac2ae92b39_13).category = some k ∧
      k ∉ check_18ac2ae92b39_13.named := other_level_iff check_18ac2ae92b39_13 e
example : tests check_18ac2ae92b39_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第十三条（节选）　市、区（市）人民政府应当对控制吸烟的行为干预、戒烟服务、宣传教育、人员培训等工作所需经费予以保障。
层级履行核对
-/
def check_21266bedeb7d_13 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "对控制吸烟的行为干预、戒烟服务、宣传教育、人员培训等工作所需经费予以保障"⟩
theorem rule_21266bedeb7d_13 (e : Evidence) :
    review check_21266bedeb7d_13 e = .differentLevel ↔
    (e check_21266bedeb7d_13).area = .yes ∧ ∃ k, (e check_21266bedeb7d_13).category = some k ∧
      k ∉ check_21266bedeb7d_13.named := other_level_iff check_21266bedeb7d_13 e
example : tests check_21266bedeb7d_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第八条（节选）　市、区（市）人民政府应当按照督学与学校数不少于一比五的比例配备督学。
层级履行核对
-/
def check_b1ab4f580d0f_8 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "按照督学与学校数不少于一比五的比例配备督学"⟩
theorem rule_b1ab4f580d0f_8 (e : Evidence) :
    review check_b1ab4f580d0f_8 e = .differentLevel ↔
    (e check_b1ab4f580d0f_8).area = .yes ∧ ∃ k, (e check_b1ab4f580d0f_8).category = some k ∧
      k ∉ check_b1ab4f580d0f_8.named := other_level_iff check_b1ab4f580d0f_8 e
example : tests check_b1ab4f580d0f_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第三十三条（节选）　市、区（市）人民政府及其有关部门应当将督导报告作为对被督导单位及其主要负责人进行考核、奖惩的重要依据。
层级履行核对
-/
def check_b1ab4f580d0f_33 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "将督导报告作为对被督导单位及其主要负责人进行考核、奖惩的重要依据"⟩
theorem rule_b1ab4f580d0f_33 (e : Evidence) :
    review check_b1ab4f580d0f_33 e = .differentLevel ↔
    (e check_b1ab4f580d0f_33).area = .yes ∧ ∃ k, (e check_b1ab4f580d0f_33).category = some k ∧
      k ∉ check_b1ab4f580d0f_33.named := other_level_iff check_b1ab4f580d0f_33 e
example : tests check_b1ab4f580d0f_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第三十四条（节选）　市、区（市）人民政府及其有关部门应当将督导报告和评估监测报告作为制定教育政策、作出教育决策和配置教育资源的重要参考。
层级履行核对
-/
def check_b1ab4f580d0f_34 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "将督导报告和评估监测报告作为制定教育政策、作出教育决策和配置教育资源的重要参考"⟩
theorem rule_b1ab4f580d0f_34 (e : Evidence) :
    review check_b1ab4f580d0f_34 e = .differentLevel ↔
    (e check_b1ab4f580d0f_34).area = .yes ∧ ∃ k, (e check_b1ab4f580d0f_34).category = some k ∧
      k ∉ check_b1ab4f580d0f_34.named := other_level_iff check_b1ab4f580d0f_34 e
example : tests check_b1ab4f580d0f_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第三十五条（节选）　市、区（市）人民政府应当构建教育督导与监察、审计、督查、考核等相贯通的监督体系，建立教育督导与教育行政执法联动机制，实现督导结果共享。
层级履行核对
-/
def check_b1ab4f580d0f_35 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "构建教育督导与监察、审计、督查、考核等相贯通的监督体系，建立教育督导与教育行政执法联动机制，实现督导结果共享"⟩
theorem rule_b1ab4f580d0f_35 (e : Evidence) :
    review check_b1ab4f580d0f_35 e = .differentLevel ↔
    (e check_b1ab4f580d0f_35).area = .yes ∧ ∃ k, (e check_b1ab4f580d0f_35).category = some k ∧
      k ∉ check_b1ab4f580d0f_35.named := other_level_iff check_b1ab4f580d0f_35 e
example : tests check_b1ab4f580d0f_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第七条（节选）　市、区（市）人民政府应当将动物疫病监测、强制免疫、动物扑杀补偿、物资储备、无害化处理等无疫区建设和管理经费纳入本级财政预算。
层级履行核对
-/
def check_628777519e11_7 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "将动物疫病监测、强制免疫、动物扑杀补偿、物资储备、无害化处理等无疫区建设和管理经费纳入本级财政预算"⟩
theorem rule_628777519e11_7 (e : Evidence) :
    review check_628777519e11_7 e = .differentLevel ↔
    (e check_628777519e11_7).area = .yes ∧ ∃ k, (e check_628777519e11_7).category = some k ∧
      k ∉ check_628777519e11_7.named := other_level_iff check_628777519e11_7 e
example : tests check_628777519e11_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第八条（节选）　市、区（市）人民政府和有关部门应当对在经济发展和社会建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出突出贡献的组织和个人，按照规定给予表彰和奖励。
层级履行核对
-/
def check_99d386e0fb91_8 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "对在经济发展和社会建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出突出贡献的组织和个人，按照规定给予表彰和奖励"⟩
theorem rule_99d386e0fb91_8 (e : Evidence) :
    review check_99d386e0fb91_8 e = .differentLevel ↔
    (e check_99d386e0fb91_8).area = .yes ∧ ∃ k, (e check_99d386e0fb91_8).category = some k ∧
      k ∉ check_99d386e0fb91_8.named := other_level_iff check_99d386e0fb91_8 e
example : tests check_99d386e0fb91_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《青岛市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d28c2c11dc
原文节选
第二十九条（节选）　市、区（市）人民政府应当对残疾人创业孵化机构予以扶持，对带动残疾人创业从业的组织和个人按照规定给予奖励。
层级履行核对
-/
def check_99d386e0fb91_29 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "对残疾人创业孵化机构予以扶持，对带动残疾人创业从业的组织和个人按照规定给予奖励"⟩
theorem rule_99d386e0fb91_29 (e : Evidence) :
    review check_99d386e0fb91_29 e = .differentLevel ↔
    (e check_99d386e0fb91_29).area = .yes ∧ ∃ k, (e check_99d386e0fb91_29).category = some k ∧
      k ∉ check_99d386e0fb91_29.named := other_level_iff check_99d386e0fb91_29 e
example : tests check_99d386e0fb91_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第十八条（节选）　市、区（市）人民政府应当组织气象、海洋、海事等部门，加强海洋气象灾害防御体系建设，完善防波堤、护岸工程、避风锚地等防御设施，运用气象卫星、海洋浮标、雷达等构建立体监测网络，建立专业化海洋气象灾害预警系统和应急救援队伍，为海洋渔业、海上生产作业、海上交通运输防灾减灾提供保障服务。
层级履行核对
-/
def check_b8060134f688_18 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "组织气象、海洋、海事等部门，加强海洋气象灾害防御体系建设，完善防波堤、护岸工程、避风锚地等防御设施，运用气象卫星、海洋浮标、雷达等构建立体监测网络，建立专业化海洋气象灾害预警系统和应急救援队伍，为海洋渔业、海上生产作业、海上交通运输防灾减灾提供保障服务"⟩
theorem rule_b8060134f688_18 (e : Evidence) :
    review check_b8060134f688_18 e = .differentLevel ↔
    (e check_b8060134f688_18).area = .yes ∧ ∃ k, (e check_b8060134f688_18).category = some k ∧
      k ∉ check_b8060134f688_18.named := other_level_iff check_b8060134f688_18 e
example : tests check_b8060134f688_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f53c79ff7d6d
原文节选
第二十六条（节选）　市、区（市）人民政府应当根据气象灾害防御需要，在交通枢纽、公共场所等人口密集区域以及气象灾害易发区域、重点工程所在地设立气象灾害预警信息接收和播发设施，并保证设施正常运转。
层级履行核对
-/
def check_b8060134f688_26 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "根据气象灾害防御需要，在交通枢纽、公共场所等人口密集区域以及气象灾害易发区域、重点工程所在地设立气象灾害预警信息接收和播发设施，并保证设施正常运转"⟩
theorem rule_b8060134f688_26 (e : Evidence) :
    review check_b8060134f688_26 e = .differentLevel ↔
    (e check_b8060134f688_26).area = .yes ∧ ∃ k, (e check_b8060134f688_26).category = some k ∧
      k ∉ check_b8060134f688_26.named := other_level_iff check_b8060134f688_26 e
example : tests check_b8060134f688_26 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第十九条（节选）　市人民政府可以根据生态保护需要，对浮山和太平山公园特定区域采取全封、半封或者轮封的方式封山育林，并将封育范围和措施予以公告。
层级权限核对
-/
def check_a10912f5ae98_19 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据生态保护需要，对浮山和太平山公园特定区域采取全封、半封或者轮封的方式封山育林，并将封育范围和措施予以公告"⟩
theorem rule_a10912f5ae98_19 (e : Evidence) :
    review check_a10912f5ae98_19 e = .differentLevel ↔
    (e check_a10912f5ae98_19).area = .yes ∧ ∃ k, (e check_a10912f5ae98_19).category = some k ∧
      k ∉ check_a10912f5ae98_19.named := other_level_iff check_a10912f5ae98_19 e
example : tests check_a10912f5ae98_19 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第二十四条（节选）　市、区（市）人民政府应当坚持科技创新驱动，构建以企业为主体、市场为导向、产学研深度融合的海洋产业协同创新体系，打造海洋科技创新策源地。
层级履行核对
-/
def check_911482436ee2_24 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "坚持科技创新驱动，构建以企业为主体、市场为导向、产学研深度融合的海洋产业协同创新体系，打造海洋科技创新策源地"⟩
theorem rule_911482436ee2_24 (e : Evidence) :
    review check_911482436ee2_24 e = .differentLevel ↔
    (e check_911482436ee2_24).area = .yes ∧ ∃ k, (e check_911482436ee2_24).category = some k ∧
      k ∉ check_911482436ee2_24.named := other_level_iff check_911482436ee2_24 e
example : tests check_911482436ee2_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十一条（节选）　市、区（市）人民政府应当支持按照规定举办或者承办高水平的国际海洋展览会、博览会、会议等活动，丰富国际帆船周等海洋赛事活动，推动海洋产业合作和海洋文化交流。
层级履行核对
-/
def check_911482436ee2_41 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "支持按照规定举办或者承办高水平的国际海洋展览会、博览会、会议等活动，丰富国际帆船周等海洋赛事活动，推动海洋产业合作和海洋文化交流"⟩
theorem rule_911482436ee2_41 (e : Evidence) :
    review check_911482436ee2_41 e = .differentLevel ↔
    (e check_911482436ee2_41).area = .yes ∧ ∃ k, (e check_911482436ee2_41).category = some k ∧
      k ∉ check_911482436ee2_41.named := other_level_iff check_911482436ee2_41 e
example : tests check_911482436ee2_41 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10060d4f249e
原文节选
第四十二条（节选）　市、区（市）人民政府应当持续优化海洋经济发展环境，实施全国统一的市场准入负面清单制度和外商投资准入前国民待遇加负面清单管理制度，保障各类市场主体公平参与市场竞争。
层级履行核对
-/
def check_911482436ee2_42 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "持续优化海洋经济发展环境，实施全国统一的市场准入负面清单制度和外商投资准入前国民待遇加负面清单管理制度，保障各类市场主体公平参与市场竞争"⟩
theorem rule_911482436ee2_42 (e : Evidence) :
    review check_911482436ee2_42 e = .differentLevel ↔
    (e check_911482436ee2_42).area = .yes ∧ ∃ k, (e check_911482436ee2_42).category = some k ∧
      k ∉ check_911482436ee2_42.named := other_level_iff check_911482436ee2_42 e
example : tests check_911482436ee2_42 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第十七条（节选）　市、区（市）人民政府及其有关部门应当为种业企业搭建产品展示、交流、合作平台，支持举办种业会展和交流活动，推进种权交易和项目合作。
层级履行核对
-/
def check_1136f1144e33_17 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "为种业企业搭建产品展示、交流、合作平台，支持举办种业会展和交流活动，推进种权交易和项目合作"⟩
theorem rule_1136f1144e33_17 (e : Evidence) :
    review check_1136f1144e33_17 e = .differentLevel ↔
    (e check_1136f1144e33_17).area = .yes ∧ ∃ k, (e check_1136f1144e33_17).category = some k ∧
      k ∉ check_1136f1144e33_17.named := other_level_iff check_1136f1144e33_17 e
example : tests check_1136f1144e33_17 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十四条（节选）　市、区（市）人民政府应当创新财政性资金投入方式，通过设立种业领域财政股权投资资金、种业发展基金或者后补助、成果奖励等方式，引导社会资金投资种业企业，支持关键核心技术研发、重大科研成果转化等。
层级履行核对
-/
def check_1136f1144e33_24 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "创新财政性资金投入方式，通过设立种业领域财政股权投资资金、种业发展基金或者后补助、成果奖励等方式，引导社会资金投资种业企业，支持关键核心技术研发、重大科研成果转化等"⟩
theorem rule_1136f1144e33_24 (e : Evidence) :
    review check_1136f1144e33_24 e = .differentLevel ↔
    (e check_1136f1144e33_24).area = .yes ∧ ∃ k, (e check_1136f1144e33_24).category = some k ∧
      k ∉ check_1136f1144e33_24.named := other_level_iff check_1136f1144e33_24 e
example : tests check_1136f1144e33_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四十条（节选）　市、区（市）人民政府应当加大青年科技人才培养力度，在科技项目承担、专家遴选、表彰奖励等方面向青年科技人才倾斜，合理提高其参与或者主持科学技术计划项目的比例。
层级履行核对
-/
def check_ab0717cf7995_40 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "加大青年科技人才培养力度，在科技项目承担、专家遴选、表彰奖励等方面向青年科技人才倾斜，合理提高其参与或者主持科学技术计划项目的比例"⟩
theorem rule_ab0717cf7995_40 (e : Evidence) :
    review check_ab0717cf7995_40 e = .differentLevel ↔
    (e check_ab0717cf7995_40).area = .yes ∧ ∃ k, (e check_ab0717cf7995_40).category = some k ∧
      k ∉ check_ab0717cf7995_40.named := other_level_iff check_ab0717cf7995_40 e
example : tests check_ab0717cf7995_40 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c27f139b6d81
原文节选
第四十六条（节选）　市、区（市）人民政府应当发挥财政性科技资金的引导、示范作用，通过补助、奖励、风险补偿、贷款贴息等方式，支持科技创新和高新技术产业。
层级履行核对
-/
def check_ab0717cf7995_46 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "发挥财政性科技资金的引导、示范作用，通过补助、奖励、风险补偿、贷款贴息等方式，支持科技创新和高新技术产业"⟩
theorem rule_ab0717cf7995_46 (e : Evidence) :
    review check_ab0717cf7995_46 e = .differentLevel ↔
    (e check_ab0717cf7995_46).area = .yes ∧ ∃ k, (e check_ab0717cf7995_46).category = some k ∧
      k ∉ check_ab0717cf7995_46.named := other_level_iff check_ab0717cf7995_46 e
example : tests check_ab0717cf7995_46 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b355bf14e2f8f
原文节选
第十九条（节选）　市、区（市）人民政府和有关部门应当将红十字志愿服务纳入当地精神文明建设、志愿服务工作总体部署，支持自然人、法人以及其他组织参与红十字志愿服务，维护红十字志愿者的合法权益，并为其开展志愿服务活动提供必要保障。
层级履行核对
-/
def check_f178e0000861_19 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "将红十字志愿服务纳入当地精神文明建设、志愿服务工作总体部署，支持自然人、法人以及其他组织参与红十字志愿服务，维护红十字志愿者的合法权益，并为其开展志愿服务活动提供必要保障"⟩
theorem rule_f178e0000861_19 (e : Evidence) :
    review check_f178e0000861_19 e = .differentLevel ↔
    (e check_f178e0000861_19).area = .yes ∧ ∃ k, (e check_f178e0000861_19).category = some k ∧
      k ∉ check_f178e0000861_19.named := other_level_iff check_f178e0000861_19 e
example : tests check_f178e0000861_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十三条（节选）　市、区（市）人民政府应当对金融发展给予资金扶持，设立金融发展专项资金，主要用于金融发展的奖励和补助。
层级履行核对
-/
def check_c7aa265ed432_23 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "对金融发展给予资金扶持，设立金融发展专项资金，主要用于金融发展的奖励和补助"⟩
theorem rule_c7aa265ed432_23 (e : Evidence) :
    review check_c7aa265ed432_23 e = .differentLevel ↔
    (e check_c7aa265ed432_23).area = .yes ∧ ∃ k, (e check_c7aa265ed432_23).category = some k ∧
      k ∉ check_c7aa265ed432_23.named := other_level_iff check_c7aa265ed432_23 e
example : tests check_c7aa265ed432_23 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市金融发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5ecbd14ee
原文节选
第二十五条（节选）　市、区（市）人民政府及有关部门应当规划建设适应金融聚集区发展需求的基础设施。
层级履行核对
-/
def check_c7aa265ed432_25 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], (some "有关部门"), true, .duty, "规划建设适应金融聚集区发展需求的基础设施"⟩
theorem rule_c7aa265ed432_25 (e : Evidence) :
    review check_c7aa265ed432_25 e = .differentLevel ↔
    (e check_c7aa265ed432_25).area = .yes ∧ ∃ k, (e check_c7aa265ed432_25).category = some k ∧
      k ∉ check_c7aa265ed432_25.named := other_level_iff check_c7aa265ed432_25 e
example : tests check_c7aa265ed432_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第九条（节选）　市人民政府有关部门应当通过预算联网监督系统及时推送财政、审计、税务、国资、社会保障等有关信息。
层级履行核对
-/
def check_b6efe121ab1a_9 : Rule :=
  ⟨"市人民政府", [.city], (some "有关部门"), false, .duty, "通过预算联网监督系统及时推送财政、审计、税务、国资、社会保障等有关信息"⟩
theorem rule_b6efe121ab1a_9 (e : Evidence) :
    review check_b6efe121ab1a_9 e = .differentLevel ↔
    (e check_b6efe121ab1a_9).area = .yes ∧ ∃ k, (e check_b6efe121ab1a_9).category = some k ∧
      k ∉ check_b6efe121ab1a_9.named := other_level_iff check_b6efe121ab1a_9 e
example : tests check_b6efe121ab1a_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第十二条（节选）　市人民政府财政部门应当每半年向市人民代表大会财政经济委员会和市人民代表大会常务委员会预算工作机构书面报告政府债务管理情况。
层级履行核对
-/
def check_b6efe121ab1a_12 : Rule :=
  ⟨"市人民政府", [.city], (some "财政部门"), false, .duty, "每半年向市人民代表大会财政经济委员会和市人民代表大会常务委员会预算工作机构书面报告政府债务管理情况"⟩
theorem rule_b6efe121ab1a_12 (e : Evidence) :
    review check_b6efe121ab1a_12 e = .differentLevel ↔
    (e check_b6efe121ab1a_12).area = .yes ∧ ∃ k, (e check_b6efe121ab1a_12).category = some k ∧
      k ∉ check_b6efe121ab1a_12.named := other_level_iff check_b6efe121ab1a_12 e
example : tests check_b6efe121ab1a_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第四十二条（节选）　市人民政府审计部门应当在市人民代表大会常务委员会举行会议审查和批准市级决算的三十日前，向市人民代表大会财政经济委员会提交对市级预算执行和其他财政收支情况的审计工作报告及其他有关资料。
层级履行核对
-/
def check_b6efe121ab1a_42 : Rule :=
  ⟨"市人民政府", [.city], (some "审计部门"), false, .duty, "在市人民代表大会常务委员会举行会议审查和批准市级决算的三十日前，向市人民代表大会财政经济委员会提交对市级预算执行和其他财政收支情况的审计工作报告及其他有关资料"⟩
theorem rule_b6efe121ab1a_42 (e : Evidence) :
    review check_b6efe121ab1a_42 e = .differentLevel ↔
    (e check_b6efe121ab1a_42).area = .yes ∧ ∃ k, (e check_b6efe121ab1a_42).category = some k ∧
      k ∉ check_b6efe121ab1a_42.named := other_level_iff check_b6efe121ab1a_42 e
example : tests check_b6efe121ab1a_42 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第十条（节选）　市、区（市）人民政府应当根据本行政区域经济社会发展需要和水资源开发利用现状，按照优先保障城乡居民饮用水的要求，统筹规划配置饮用水水源。
层级履行核对
-/
def check_018cd44129b4_10 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "根据本行政区域经济社会发展需要和水资源开发利用现状，按照优先保障城乡居民饮用水的要求，统筹规划配置饮用水水源"⟩
theorem rule_018cd44129b4_10 (e : Evidence) :
    review check_018cd44129b4_10 e = .differentLevel ↔
    (e check_018cd44129b4_10).area = .yes ∧ ∃ k, (e check_018cd44129b4_10).category = some k ∧
      k ∉ check_018cd44129b4_10.named := other_level_iff check_018cd44129b4_10 e
example : tests check_018cd44129b4_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第二十八条（节选）　市、区（市）人民政府应当组织有关部门，根据保护饮用水水源的实际需要，在饮用水水源二级保护区、准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体。
层级履行核对
-/
def check_018cd44129b4_28 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "组织有关部门，根据保护饮用水水源的实际需要，在饮用水水源二级保护区、准保护区内采取工程措施或者建造湿地、水源涵养林等生态保护措施，防止水污染物直接排入饮用水水体"⟩
theorem rule_018cd44129b4_28 (e : Evidence) :
    review check_018cd44129b4_28 e = .differentLevel ↔
    (e check_018cd44129b4_28).area = .yes ∧ ∃ k, (e check_018cd44129b4_28).category = some k ∧
      k ∉ check_018cd44129b4_28.named := other_level_iff check_018cd44129b4_28 e
example : tests check_018cd44129b4_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《青岛市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb26472b517a
原文节选
第三十一条（节选）　市、区（市）人民政府应当组织水务、生态环境等有关部门，分别对饮用水水源地进行安全评估和环境状况评估，及时采取相应措施，防止水体污染和水生态恶化。
层级履行核对
-/
def check_018cd44129b4_31 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .duty, "组织水务、生态环境等有关部门，分别对饮用水水源地进行安全评估和环境状况评估，及时采取相应措施，防止水体污染和水生态恶化"⟩
theorem rule_018cd44129b4_31 (e : Evidence) :
    review check_018cd44129b4_31 e = .differentLevel ↔
    (e check_018cd44129b4_31).area = .yes ∧ ∃ k, (e check_018cd44129b4_31).category = some k ∧
      k ∉ check_018cd44129b4_31.named := other_level_iff check_018cd44129b4_31 e
example : tests check_018cd44129b4_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
