import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十条（节选）　市、县（市、区）人民政府应当在报刊、广播、电视、网络等媒体宣传全域治水工作，普及全域治水知识，增强公众参与全域治水的意识。
层级履行核对
-/
def check_7b43cc60864e_10 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在报刊、广播、电视、网络等媒体宣传全域治水工作，普及全域治水知识，增强公众参与全域治水的意识"⟩
theorem rule_7b43cc60864e_10 (e : Evidence) :
    review check_7b43cc60864e_10 e = .differentLevel ↔
    (e check_7b43cc60864e_10).area = .yes ∧ ∃ k, (e check_7b43cc60864e_10).category = some k ∧
      k ∉ check_7b43cc60864e_10.named := other_level_iff check_7b43cc60864e_10 e
example : tests check_7b43cc60864e_10 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第十六条（节选）　市、县（市、区）人民政府应当保护并扩展城市以及周边天然雨洪通道和自然调蓄空间，因地制宜建设雨水调蓄设施。
层级履行核对
-/
def check_7b43cc60864e_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "保护并扩展城市以及周边天然雨洪通道和自然调蓄空间，因地制宜建设雨水调蓄设施"⟩
theorem rule_7b43cc60864e_16 (e : Evidence) :
    review check_7b43cc60864e_16 e = .differentLevel ↔
    (e check_7b43cc60864e_16).area = .yes ∧ ∃ k, (e check_7b43cc60864e_16).category = some k ∧
      k ∉ check_7b43cc60864e_16.named := other_level_iff check_7b43cc60864e_16 e
example : tests check_7b43cc60864e_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当统筹规划和建设港口、码头的船舶污染物、废弃物接收、转运以及处理处置设施，建立船舶水上污染防治执法联动机制，对船舶污染物实行由船到岸的全程监管。
层级履行核对
-/
def check_7b43cc60864e_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "统筹规划和建设港口、码头的船舶污染物、废弃物接收、转运以及处理处置设施，建立船舶水上污染防治执法联动机制，对船舶污染物实行由船到岸的全程监管"⟩
theorem rule_7b43cc60864e_35 (e : Evidence) :
    review check_7b43cc60864e_35 e = .differentLevel ↔
    (e check_7b43cc60864e_35).area = .yes ∧ ∃ k, (e check_7b43cc60864e_35).category = some k ∧
      k ∉ check_7b43cc60864e_35.named := other_level_iff check_7b43cc60864e_35 e
example : tests check_7b43cc60864e_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第四十二条（节选）　市、县（市、区）人民政府应当按照省水网建设规划和本行政区域水资源综合规划，根据实际情况组织编制本行政区域水网建设规划，建立具备水资源优化配置、流域防洪减灾、水生态保护修复等功能的水网体系。
层级履行核对
-/
def check_7b43cc60864e_42 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照省水网建设规划和本行政区域水资源综合规划，根据实际情况组织编制本行政区域水网建设规划，建立具备水资源优化配置、流域防洪减灾、水生态保护修复等功能的水网体系"⟩
theorem rule_7b43cc60864e_42 (e : Evidence) :
    review check_7b43cc60864e_42 e = .differentLevel ↔
    (e check_7b43cc60864e_42).area = .yes ∧ ∃ k, (e check_7b43cc60864e_42).category = some k ∧
      k ∉ check_7b43cc60864e_42.named := other_level_iff check_7b43cc60864e_42 e
example : tests check_7b43cc60864e_42 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市全域治水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a3a7cf06f6a
原文节选
第五十九条（节选）　市、县（市、区）人民政府应当利用滨江滨海以及城市内河等自然景观和圣寿宝塔、烟台山近代建筑、福建船政建筑等特色资源，发展滨江滨海、城市内河等涉水文化旅游项目。
层级履行核对
-/
def check_7b43cc60864e_59 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "利用滨江滨海以及城市内河等自然景观和圣寿宝塔、烟台山近代建筑、福建船政建筑等特色资源，发展滨江滨海、城市内河等涉水文化旅游项目"⟩
theorem rule_7b43cc60864e_59 (e : Evidence) :
    review check_7b43cc60864e_59 e = .differentLevel ↔
    (e check_7b43cc60864e_59).area = .yes ∧ ∃ k, (e check_7b43cc60864e_59).category = some k ∧
      k ∉ check_7b43cc60864e_59.named := other_level_iff check_7b43cc60864e_59 e
example : tests check_7b43cc60864e_59 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb4123fe5
原文节选
第十一条（节选）　市人民政府可以根据经济社会发展的实际需要，逐步增设禁止吸烟的场所。
层级权限核对
-/
def check_c628b85c2c8b_11 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据经济社会发展的实际需要，逐步增设禁止吸烟的场所"⟩
theorem rule_c628b85c2c8b_11 (e : Evidence) :
    review check_c628b85c2c8b_11 e = .differentLevel ↔
    (e check_c628b85c2c8b_11).area = .yes ∧ ∃ k, (e check_c628b85c2c8b_11).category = some k ∧
      k ∉ check_c628b85c2c8b_11.named := other_level_iff check_c628b85c2c8b_11 e
example : tests check_c628b85c2c8b_11 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第四条（节选）　市、区人民政府负责本行政区域内的历史文化名城保护和管理，将其纳入国民经济和社会发展规划以及年度工作计划，并将历史文化名城保护专项资金列入本级财政预算。
层级职责核对
-/
def check_25f57fdafde8_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .assignment, "本行政区域内的历史文化名城保护和管理，将其纳入国民经济和社会发展规划以及年度工作计划，并将历史文化名城保护专项资金列入本级财政预算"⟩
theorem rule_25f57fdafde8_4 (e : Evidence) :
    review check_25f57fdafde8_4 e = .differentLevel ↔
    (e check_25f57fdafde8_4).area = .yes ∧ ∃ k, (e check_25f57fdafde8_4).category = some k ∧
      k ∉ check_25f57fdafde8_4.named := other_level_iff check_25f57fdafde8_4 e
example : tests check_25f57fdafde8_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第十六条（节选）　市、县（市）人民政府应当利用城市山体、水系、园林绿地等自然环境，建设以林荫道为主，连接公园、街头绿地、风景名胜、历史古迹等的绿色廊道。
层级履行核对
-/
def check_29311054c9b5_16 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "利用城市山体、水系、园林绿地等自然环境，建设以林荫道为主，连接公园、街头绿地、风景名胜、历史古迹等的绿色廊道"⟩
theorem rule_29311054c9b5_16 (e : Evidence) :
    review check_29311054c9b5_16 e = .differentLevel ↔
    (e check_29311054c9b5_16).area = .yes ∧ ∃ k, (e check_29311054c9b5_16).category = some k ∧
      k ∉ check_29311054c9b5_16.named := other_level_iff check_29311054c9b5_16 e
example : tests check_29311054c9b5_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市城市内河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04782e9b90689
原文节选
第二十一条（节选）　市、县（区）人民政府应当在城市内河沿线规划和建设信息咨询、公共交通、安全保障等旅游公共服务设施。
层级履行核对
-/
def check_4b6be2c98b9b_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在城市内河沿线规划和建设信息咨询、公共交通、安全保障等旅游公共服务设施"⟩
theorem rule_4b6be2c98b9b_21 (e : Evidence) :
    review check_4b6be2c98b9b_21 e = .differentLevel ↔
    (e check_4b6be2c98b9b_21).area = .yes ∧ ∃ k, (e check_4b6be2c98b9b_21).category = some k ∧
      k ∉ check_4b6be2c98b9b_21.named := other_level_iff check_4b6be2c98b9b_21 e
example : tests check_4b6be2c98b9b_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第十二条（节选）　市、县（市、区）人民政府应当在本行政区域内实施大气污染物排放源网格化监管，明确网格管理的范围、对象、标准和责任人。
层级履行核对
-/
def check_d6b2df6b6a33_12 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在本行政区域内实施大气污染物排放源网格化监管，明确网格管理的范围、对象、标准和责任人"⟩
theorem rule_d6b2df6b6a33_12 (e : Evidence) :
    review check_d6b2df6b6a33_12 e = .differentLevel ↔
    (e check_d6b2df6b6a33_12).area = .yes ∧ ∃ k, (e check_d6b2df6b6a33_12).category = some k ∧
      k ∉ check_d6b2df6b6a33_12.named := other_level_iff check_d6b2df6b6a33_12 e
example : tests check_d6b2df6b6a33_12 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17ffed1be471b
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当推广绿色建筑新技术、新工艺、新材料和新设备，推行绿色建造，预防和减少建筑施工扬尘。
层级履行核对
-/
def check_d6b2df6b6a33_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "推广绿色建筑新技术、新工艺、新材料和新设备，推行绿色建造，预防和减少建筑施工扬尘"⟩
theorem rule_d6b2df6b6a33_25 (e : Evidence) :
    review check_d6b2df6b6a33_25 e = .differentLevel ↔
    (e check_d6b2df6b6a33_25).area = .yes ∧ ∃ k, (e check_d6b2df6b6a33_25).category = some k ∧
      k ∉ check_d6b2df6b6a33_25.named := other_level_iff check_d6b2df6b6a33_25 e
example : tests check_d6b2df6b6a33_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第二十一条（节选）　市、县（市）区人民政府负责水工程除险加固工作的组织协调，并采取措施不断提高抗洪抢险和水毁工程修复的总水平。
层级职责核对
-/
def check_2a1923a44b40_21 : Rule :=
  ⟨"市、县（市）区人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "水工程除险加固工作的组织协调，并采取措施不断提高抗洪抢险和水毁工程修复的总水平"⟩
theorem rule_2a1923a44b40_21 (e : Evidence) :
    review check_2a1923a44b40_21 e = .differentLevel ↔
    (e check_2a1923a44b40_21).area = .yes ∧ ∃ k, (e check_2a1923a44b40_21).category = some k ∧
      k ∉ check_2a1923a44b40_21.named := other_level_iff check_2a1923a44b40_21 e
example : tests check_2a1923a44b40_21 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第五条（节选）　市、县（市、区）人民政府设立的消防安全委员会负责协调解决本行政区域内消防工作中的重大问题，督促成员单位落实本系统、本行业的消防安全管理责任，并组织开展消防工作巡查、考核和消防安全专项治理等工作。
层级职责核对
-/
def check_31bbeea1599a_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "设立的消防安全委员会"), false, .assignment, "协调解决本行政区域内消防工作中的重大问题，督促成员单位落实本系统、本行业的消防安全管理责任，并组织开展消防工作巡查、考核和消防安全专项治理等工作"⟩
theorem rule_31bbeea1599a_5 (e : Evidence) :
    review check_31bbeea1599a_5 e = .differentLevel ↔
    (e check_31bbeea1599a_5).area = .yes ∧ ∃ k, (e check_31bbeea1599a_5).category = some k ∧
      k ∉ check_31bbeea1599a_5.named := other_level_iff check_31bbeea1599a_5 e
example : tests check_31bbeea1599a_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《福州市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7ef9c8c5601
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当利用消防救援站、博物馆、历史遗存、公园等，建设消防科普教育基地、消防体验馆、消防主题公园、消防主题街道、消防主题广场等公益性消防宣传教育培训场所，组织开展经常性消防应急演练和消防法律、法规宣传教育，普及防火、灭火和应急逃生知识，提高公民的消防安全意识。
层级履行核对
-/
def check_31bbeea1599a_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "利用消防救援站、博物馆、历史遗存、公园等，建设消防科普教育基地、消防体验馆、消防主题公园、消防主题街道、消防主题广场等公益性消防宣传教育培训场所，组织开展经常性消防应急演练和消防法律、法规宣传教育，普及防火、灭火和应急逃生知识，提高公民的消防安全意识"⟩
theorem rule_31bbeea1599a_7 (e : Evidence) :
    review check_31bbeea1599a_7 e = .differentLevel ↔
    (e check_31bbeea1599a_7).area = .yes ∧ ∃ k, (e check_31bbeea1599a_7).category = some k ∧
      k ∉ check_31bbeea1599a_7.named := other_level_iff check_31bbeea1599a_7 e
example : tests check_31bbeea1599a_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《福州市湿地保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1800635da0e99
原文节选
第十八条（节选）　市、县（市、区）人民政府应当将湿地面积总量管控目标纳入湿地保护目标责任制，采取数字化动态监测、严格监管湿地用途、建设人工湿地等措施，落实湿地面积总量管控目标要求。
层级履行核对
-/
def check_39f63e2f1184_18 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将湿地面积总量管控目标纳入湿地保护目标责任制，采取数字化动态监测、严格监管湿地用途、建设人工湿地等措施，落实湿地面积总量管控目标要求"⟩
theorem rule_39f63e2f1184_18 (e : Evidence) :
    review check_39f63e2f1184_18 e = .differentLevel ↔
    (e check_39f63e2f1184_18).area = .yes ∧ ∃ k, (e check_39f63e2f1184_18).category = some k ∧
      k ∉ check_39f63e2f1184_18.named := other_level_iff check_39f63e2f1184_18 e
example : tests check_39f63e2f1184_18 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第二十八条（节选）　县（市、区）人民政府应当对农村生活垃圾的分类收集、运输和处置给予财政补助和支持。
层级履行核对
-/
def check_f7489d76a3d3_28 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .duty, "对农村生活垃圾的分类收集、运输和处置给予财政补助和支持"⟩
theorem rule_f7489d76a3d3_28 (e : Evidence) :
    review check_f7489d76a3d3_28 e = .differentLevel ↔
    (e check_f7489d76a3d3_28).area = .yes ∧ ∃ k, (e check_f7489d76a3d3_28).category = some k ∧
      k ∉ check_f7489d76a3d3_28.named := other_level_iff check_f7489d76a3d3_28 e
example : tests check_f7489d76a3d3_28 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18001db41474c
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当遵循资源节约、环境保护与生产生活安全原则，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制。
层级履行核对
-/
def check_f7489d76a3d3_31 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "遵循资源节约、环境保护与生产生活安全原则，建立涵盖生产、流通、消费等领域的生活垃圾源头减量工作机制"⟩
theorem rule_f7489d76a3d3_31 (e : Evidence) :
    review check_f7489d76a3d3_31 e = .differentLevel ↔
    (e check_f7489d76a3d3_31).area = .yes ∧ ∃ k, (e check_f7489d76a3d3_31).category = some k ∧
      k ∉ check_f7489d76a3d3_31.named := other_level_iff check_f7489d76a3d3_31 e
example : tests check_f7489d76a3d3_31 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市老年教育促进规定》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9e8d4f700c4
原文节选
第八条（节选）　市、县（市、区）人民政府应当建设不少于一所场所独立、经费稳定、师资充足、管理规范的老年大学。
层级履行核对
-/
def check_d7bf4fdee09a_8 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建设不少于一所场所独立、经费稳定、师资充足、管理规范的老年大学"⟩
theorem rule_d7bf4fdee09a_8 (e : Evidence) :
    review check_d7bf4fdee09a_8 e = .differentLevel ↔
    (e check_d7bf4fdee09a_8).area = .yes ∧ ∃ k, (e check_d7bf4fdee09a_8).category = some k ∧
      k ∉ check_d7bf4fdee09a_8.named := other_level_iff check_d7bf4fdee09a_8 e
example : tests check_d7bf4fdee09a_8 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第六条（节选）　市人民政府负责组织市蔬菜行政主管部门、土地管理部门和城市规划部门编制蔬菜基地规划，并按城市吃菜人口每人不低于20平方米的标准划定蔬菜基地，公布实施。
层级职责核对
-/
def check_32a5609c54be_6 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "组织市蔬菜行政主管部门、土地管理部门和城市规划部门编制蔬菜基地规划，并按城市吃菜人口每人不低于20平方米的标准划定蔬菜基地，公布实施"⟩
theorem rule_32a5609c54be_6 (e : Evidence) :
    review check_32a5609c54be_6 e = .differentLevel ↔
    (e check_32a5609c54be_6).area = .yes ∧ ∃ k, (e check_32a5609c54be_6).category = some k ∧
      k ∉ check_32a5609c54be_6.named := other_level_iff check_32a5609c54be_6 e
example : tests check_32a5609c54be_6 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立与闽剧保护传承工作相适应的经费保障机制，在年度财政预算中落实闽剧保护传承经费。
层级履行核对
-/
def check_1087593c9d7e_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立与闽剧保护传承工作相适应的经费保障机制，在年度财政预算中落实闽剧保护传承经费"⟩
theorem rule_1087593c9d7e_7 (e : Evidence) :
    review check_1087593c9d7e_7 e = .differentLevel ↔
    (e check_1087593c9d7e_7).area = .yes ∧ ∃ k, (e check_1087593c9d7e_7).category = some k ∧
      k ∉ check_1087593c9d7e_7.named := other_level_iff check_1087593c9d7e_7 e
example : tests check_1087593c9d7e_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十六条（节选）　市、县（市、区）人民政府应当合理布局闽剧演出空间，支持建设闽剧排练、演出、展示场所等基础设施，支持设置闽剧博物馆、陈列馆等特色鲜明的闽剧文化展示区。
层级履行核对
-/
def check_1087593c9d7e_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "合理布局闽剧演出空间，支持建设闽剧排练、演出、展示场所等基础设施，支持设置闽剧博物馆、陈列馆等特色鲜明的闽剧文化展示区"⟩
theorem rule_1087593c9d7e_16 (e : Evidence) :
    review check_1087593c9d7e_16 e = .differentLevel ↔
    (e check_1087593c9d7e_16).area = .yes ∧ ∃ k, (e check_1087593c9d7e_16).category = some k ∧
      k ∉ check_1087593c9d7e_16.named := other_level_iff check_1087593c9d7e_16 e
example : tests check_1087593c9d7e_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市闽剧保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b6125daab01cd
原文节选
第十九条（节选）　市、县（市、区）人民政府应当通过报刊、广播、电视、网络等多种形式普及、宣传、推广闽剧艺术。
层级履行核对
-/
def check_1087593c9d7e_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "通过报刊、广播、电视、网络等多种形式普及、宣传、推广闽剧艺术"⟩
theorem rule_1087593c9d7e_19 (e : Evidence) :
    review check_1087593c9d7e_19 e = .differentLevel ↔
    (e check_1087593c9d7e_19).area = .yes ∧ ∃ k, (e check_1087593c9d7e_19).category = some k ∧
      k ∉ check_1087593c9d7e_19.named := other_level_iff check_1087593c9d7e_19 e
example : tests check_1087593c9d7e_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《福州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eea5dcc1223
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当以昙石山文化、三坊七巷文化、船政文化、寿山石文化、福州古厝等闽都地域特色文化为重点内容，结合陈靖姑信俗、拗九节等民俗、节庆，开展具有地方特色的非物质文化遗产的宣传、展示、展演、体验等活动。
层级履行核对
-/
def check_f3a21e21da68_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "以昙石山文化、三坊七巷文化、船政文化、寿山石文化、福州古厝等闽都地域特色文化为重点内容，结合陈靖姑信俗、拗九节等民俗、节庆，开展具有地方特色的非物质文化遗产的宣传、展示、展演、体验等活动"⟩
theorem rule_f3a21e21da68_22 (e : Evidence) :
    review check_f3a21e21da68_22 e = .differentLevel ↔
    (e check_f3a21e21da68_22).area = .yes ∧ ∃ k, (e check_f3a21e21da68_22).category = some k ∧
      k ∉ check_f3a21e21da68_22.named := other_level_iff check_f3a21e21da68_22 e
example : tests check_f3a21e21da68_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
