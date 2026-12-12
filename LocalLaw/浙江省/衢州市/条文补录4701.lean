import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当宣传企业家的先进事迹和突出贡献，营造尊重企业家价值、鼓励企业家创新、发挥企业家作用的社会氛围，激发和弘扬企业家精神，增强企业家的荣誉感和社会价值感。
层级履行核对
-/
def check_99ca78556179_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "宣传企业家的先进事迹和突出贡献，营造尊重企业家价值、鼓励企业家创新、发挥企业家作用的社会氛围，激发和弘扬企业家精神，增强企业家的荣誉感和社会价值感"⟩
theorem rule_99ca78556179_6 (e : Evidence) :
    review check_99ca78556179_6 e = .differentLevel ↔
    (e check_99ca78556179_6).area = .yes ∧ ∃ k, (e check_99ca78556179_6).category = some k ∧
      k ∉ check_99ca78556179_6.named := other_level_iff check_99ca78556179_6 e
example : tests check_99ca78556179_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第七条（节选）　市、县（市、区）人民政府应当根据本地产业定位，编制产业发展规划，依法制定招商引资政策，建立健全项目投资咨询服务机制，为企业投资提供高效便捷的咨询服务。
层级履行核对
-/
def check_99ca78556179_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据本地产业定位，编制产业发展规划，依法制定招商引资政策，建立健全项目投资咨询服务机制，为企业投资提供高效便捷的咨询服务"⟩
theorem rule_99ca78556179_7 (e : Evidence) :
    review check_99ca78556179_7 e = .differentLevel ↔
    (e check_99ca78556179_7).area = .yes ∧ ∃ k, (e check_99ca78556179_7).category = some k ∧
      k ∉ check_99ca78556179_7.named := other_level_iff check_99ca78556179_7 e
example : tests check_99ca78556179_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第五条（节选）　市、县（市、区）人民政府应当将南孔文化传承发展工作纳入本级国民经济和社会发展规划纲要，负责南孔文化传承发展中重大事项的统筹、协调和监督。
层级履行核对
-/
def check_a7216d840af1_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将南孔文化传承发展工作纳入本级国民经济和社会发展规划纲要，负责南孔文化传承发展中重大事项的统筹、协调和监督"⟩
theorem rule_a7216d840af1_5 (e : Evidence) :
    review check_a7216d840af1_5 e = .differentLevel ↔
    (e check_a7216d840af1_5).area = .yes ∧ ∃ k, (e check_a7216d840af1_5).category = some k ∧
      k ∉ check_a7216d840af1_5.named := other_level_iff check_a7216d840af1_5 e
example : tests check_a7216d840af1_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第五条（节选）　市、县（市、区）人民政府负责历史文化街区保护、利用和管理工作，将历史文化街区的保护纳入国民经济和社会发展规划，所需资金纳入本级财政预算。
层级职责核对
-/
def check_4b0f51f78fb4_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .assignment, "历史文化街区保护、利用和管理工作，将历史文化街区的保护纳入国民经济和社会发展规划，所需资金纳入本级财政预算"⟩
theorem rule_4b0f51f78fb4_5 (e : Evidence) :
    review check_4b0f51f78fb4_5 e = .differentLevel ↔
    (e check_4b0f51f78fb4_5).area = .yes ∧ ∃ k, (e check_4b0f51f78fb4_5).category = some k ∧
      k ∉ check_4b0f51f78fb4_5.named := other_level_iff check_4b0f51f78fb4_5 e
example : tests check_4b0f51f78fb4_5 =
    [.differentLevel, .assigned, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第九条（节选）　市、县（市、区）人民政府及其有关部门应当在衢州烂柯围棋周组织开展围棋知识普及、围棋赛事、烂柯围棋文化交流以及围棋产业展示等活动。
层级履行核对
-/
def check_1c458dddcc82_9 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "在衢州烂柯围棋周组织开展围棋知识普及、围棋赛事、烂柯围棋文化交流以及围棋产业展示等活动"⟩
theorem rule_1c458dddcc82_9 (e : Evidence) :
    review check_1c458dddcc82_9 e = .differentLevel ↔
    (e check_1c458dddcc82_9).area = .yes ∧ ∃ k, (e check_1c458dddcc82_9).category = some k ∧
      k ∉ check_1c458dddcc82_9.named := other_level_iff check_1c458dddcc82_9 e
example : tests check_1c458dddcc82_9 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第十三条（节选）　市、县（市、区）人民政府应当依托城市轴线、山体、水系、道路以及生态用地等基础骨架体系，在重要景观片区、历史文化街区、传统特色街巷等区域建设城市观花赏叶场景。
层级履行核对
-/
def check_6479b605db2b_13 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "依托城市轴线、山体、水系、道路以及生态用地等基础骨架体系，在重要景观片区、历史文化街区、传统特色街巷等区域建设城市观花赏叶场景"⟩
theorem rule_6479b605db2b_13 (e : Evidence) :
    review check_6479b605db2b_13 e = .differentLevel ↔
    (e check_6479b605db2b_13).area = .yes ∧ ∃ k, (e check_6479b605db2b_13).category = some k ∧
      k ∉ check_6479b605db2b_13.named := other_level_iff check_6479b605db2b_13 e
example : tests check_6479b605db2b_13 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当对反映农业、工业、商业文明发展历程，具有历史、科技、文化、艺术、经济、社会等价值的农业、工业、商业遗产遗址进行综合开发利用，有效保护建筑、设施等综合整体以及相关景观。
层级履行核对
-/
def check_6479b605db2b_29 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对反映农业、工业、商业文明发展历程，具有历史、科技、文化、艺术、经济、社会等价值的农业、工业、商业遗产遗址进行综合开发利用，有效保护建筑、设施等综合整体以及相关景观"⟩
theorem rule_6479b605db2b_29 (e : Evidence) :
    review check_6479b605db2b_29 e = .differentLevel ↔
    (e check_6479b605db2b_29).area = .yes ∧ ∃ k, (e check_6479b605db2b_29).category = some k ∧
      k ∉ check_6479b605db2b_29.named := other_level_iff check_6479b605db2b_29 e
example : tests check_6479b605db2b_29 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当坚持人才优先战略，深化人才发展体制机制改革，实施全方位人才招引活动，创新探索创业激励和保障机制，持续提升人才吸引力和竞争力，为建设四省边际中心城市提供人才保障。
层级履行核对
-/
def check_6479b605db2b_46 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持人才优先战略，深化人才发展体制机制改革，实施全方位人才招引活动，创新探索创业激励和保障机制，持续提升人才吸引力和竞争力，为建设四省边际中心城市提供人才保障"⟩
theorem rule_6479b605db2b_46 (e : Evidence) :
    review check_6479b605db2b_46 e = .differentLevel ↔
    (e check_6479b605db2b_46).area = .yes ∧ ∃ k, (e check_6479b605db2b_46).category = some k ∧
      k ∉ check_6479b605db2b_46.named := other_level_iff check_6479b605db2b_46 e
example : tests check_6479b605db2b_46 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十七条（节选）　市、县（市、区）人民政府应当坚持创新驱动，推进产业生态圈和产业功能区建设，大力发展新经济、培育新动能，构建科技创新与产业发展、动能转换与优势重塑互促共进的新格局。
层级履行核对
-/
def check_6479b605db2b_47 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "坚持创新驱动，推进产业生态圈和产业功能区建设，大力发展新经济、培育新动能，构建科技创新与产业发展、动能转换与优势重塑互促共进的新格局"⟩
theorem rule_6479b605db2b_47 (e : Evidence) :
    review check_6479b605db2b_47 e = .differentLevel ↔
    (e check_6479b605db2b_47).area = .yes ∧ ∃ k, (e check_6479b605db2b_47).category = some k ∧
      k ∉ check_6479b605db2b_47.named := other_level_iff check_6479b605db2b_47 e
example : tests check_6479b605db2b_47 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当对生活垃圾实行分类投放、分类收集、分类运输和分类处理。
层级履行核对
-/
def check_982e4f2c8726_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对生活垃圾实行分类投放、分类收集、分类运输和分类处理"⟩
theorem rule_982e4f2c8726_22 (e : Evidence) :
    review check_982e4f2c8726_22 e = .differentLevel ↔
    (e check_982e4f2c8726_22).area = .yes ∧ ∃ k, (e check_982e4f2c8726_22).category = some k ∧
      k ∉ check_982e4f2c8726_22.named := other_level_iff check_982e4f2c8726_22 e
example : tests check_982e4f2c8726_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当对在居家养老服务工作中作出突出贡献的单位和个人给予褒扬和奖励。
层级履行核对
-/
def check_e7d352b9b692_34 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在居家养老服务工作中作出突出贡献的单位和个人给予褒扬和奖励"⟩
theorem rule_e7d352b9b692_34 (e : Evidence) :
    review check_e7d352b9b692_34 e = .differentLevel ↔
    (e check_e7d352b9b692_34).area = .yes ∧ ∃ k, (e check_e7d352b9b692_34).category = some k ∧
      k ∉ check_e7d352b9b692_34.named := other_level_iff check_e7d352b9b692_34 e
example : tests check_e7d352b9b692_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第七条（节选）　市、县（市、区）人民政府应当鼓励和扶持工业固体废物综合利用项目建设，对科技开发、技术改造和产品的示范与推广给予资金或者其他支持。
层级履行核对
-/
def check_411f5f8d79e5_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "鼓励和扶持工业固体废物综合利用项目建设，对科技开发、技术改造和产品的示范与推广给予资金或者其他支持"⟩
theorem rule_411f5f8d79e5_7 (e : Evidence) :
    review check_411f5f8d79e5_7 e = .differentLevel ↔
    (e check_411f5f8d79e5_7).area = .yes ∧ ∃ k, (e check_411f5f8d79e5_7).category = some k ∧
      k ∉ check_411f5f8d79e5_7.named := other_level_iff check_411f5f8d79e5_7 e
example : tests check_411f5f8d79e5_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当创新体制机制，营造有利于科创平台高质量发展的政策环境，推动科创平台相关的人才服务、科技金融、成果转化与股权激励等方面改革创新，促进科技创新能力提升。
层级履行核对
-/
def check_0cd8da420cc0_6 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "创新体制机制，营造有利于科创平台高质量发展的政策环境，推动科创平台相关的人才服务、科技金融、成果转化与股权激励等方面改革创新，促进科技创新能力提升"⟩
theorem rule_0cd8da420cc0_6 (e : Evidence) :
    review check_0cd8da420cc0_6 e = .differentLevel ↔
    (e check_0cd8da420cc0_6).area = .yes ∧ ∃ k, (e check_0cd8da420cc0_6).category = some k ∧
      k ∉ check_0cd8da420cc0_6.named := other_level_iff check_0cd8da420cc0_6 e
example : tests check_0cd8da420cc0_6 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《衢州市科创平台高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01948c183f1a6e7e
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当将科创平台高质量发展情况作为向本级人民代表大会及其常务委员会报告科技创新工作的重要内容。
层级履行核对
-/
def check_0cd8da420cc0_34 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将科创平台高质量发展情况作为向本级人民代表大会及其常务委员会报告科技创新工作的重要内容"⟩
theorem rule_0cd8da420cc0_34 (e : Evidence) :
    review check_0cd8da420cc0_34 e = .differentLevel ↔
    (e check_0cd8da420cc0_34).area = .yes ∧ ∃ k, (e check_0cd8da420cc0_34).category = some k ∧
      k ∉ check_0cd8da420cc0_34.named := other_level_iff check_0cd8da420cc0_34 e
example : tests check_0cd8da420cc0_34 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
