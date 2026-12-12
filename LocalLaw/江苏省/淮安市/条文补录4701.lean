import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《淮安市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
原文节选
第十一条（节选）　市、县（区）人民政府应当在车站、机场、城市交通枢纽、旅游集散中心等区域，建设换乘的公共停车场或者设置道路停车泊位。
层级履行核对
-/
def check_abb0fd635a27_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在车站、机场、城市交通枢纽、旅游集散中心等区域，建设换乘的公共停车场或者设置道路停车泊位"⟩
theorem rule_abb0fd635a27_11 (e : Evidence) :
    review check_abb0fd635a27_11 e = .differentLevel ↔
    (e check_abb0fd635a27_11).area = .yes ∧ ∃ k, (e check_abb0fd635a27_11).category = some k ∧
      k ∉ check_abb0fd635a27_11.named := other_level_iff check_abb0fd635a27_11 e
example : tests check_abb0fd635a27_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市古淮河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843ae0240805
原文节选
第二十八条（节选）　市、县（区）人民政府应当出台政策，鼓励植树造林、优化树种、建设湿地，提高古淮河沿线植被覆盖率。
层级履行核对
-/
def check_886a0c835495_28 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "出台政策，鼓励植树造林、优化树种、建设湿地，提高古淮河沿线植被覆盖率"⟩
theorem rule_886a0c835495_28 (e : Evidence) :
    review check_886a0c835495_28 e = .differentLevel ↔
    (e check_886a0c835495_28).area = .yes ∧ ∃ k, (e check_886a0c835495_28).category = some k ∧
      k ∉ check_886a0c835495_28.named := other_level_iff check_886a0c835495_28 e
example : tests check_886a0c835495_28 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第十二条（节选）　市、县（区）人民政府应当按照全省统一的大运河文化遗产保护和展示标识系统，在划定的大运河文化遗产保护区域规范设置大运河文化遗产保护标识标志和界桩。
层级履行核对
-/
def check_6d9eb4f7537e_12 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "按照全省统一的大运河文化遗产保护和展示标识系统，在划定的大运河文化遗产保护区域规范设置大运河文化遗产保护标识标志和界桩"⟩
theorem rule_6d9eb4f7537e_12 (e : Evidence) :
    review check_6d9eb4f7537e_12 e = .differentLevel ↔
    (e check_6d9eb4f7537e_12).area = .yes ∧ ∃ k, (e check_6d9eb4f7537e_12).category = some k ∧
      k ∉ check_6d9eb4f7537e_12.named := other_level_iff check_6d9eb4f7537e_12 e
example : tests check_6d9eb4f7537e_12 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当深入挖掘、全面阐释、提炼升华大运河文化的当代价值和时代精神，涵养社会主义核心价值观，增强文化自觉和文化自信，优化活态传承、创新发展的社会环境和文化空间，打造大运河淮扬文化高地。
层级履行核对
-/
def check_6d9eb4f7537e_24 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "深入挖掘、全面阐释、提炼升华大运河文化的当代价值和时代精神，涵养社会主义核心价值观，增强文化自觉和文化自信，优化活态传承、创新发展的社会环境和文化空间，打造大运河淮扬文化高地"⟩
theorem rule_6d9eb4f7537e_24 (e : Evidence) :
    review check_6d9eb4f7537e_24 e = .differentLevel ↔
    (e check_6d9eb4f7537e_24).area = .yes ∧ ∃ k, (e check_6d9eb4f7537e_24).category = some k ∧
      k ∉ check_6d9eb4f7537e_24.named := other_level_iff check_6d9eb4f7537e_24 e
example : tests check_6d9eb4f7537e_24 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二十六条（节选）　市、县（区）人民政府应当科学规划和建设水工科技馆等各类大运河文化展陈设施，鼓励支持引导社会力量参与大运河文化各类展陈设施建设。
层级履行核对
-/
def check_6d9eb4f7537e_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "科学规划和建设水工科技馆等各类大运河文化展陈设施，鼓励支持引导社会力量参与大运河文化各类展陈设施建设"⟩
theorem rule_6d9eb4f7537e_26 (e : Evidence) :
    review check_6d9eb4f7537e_26 e = .differentLevel ↔
    (e check_6d9eb4f7537e_26).area = .yes ∧ ∃ k, (e check_6d9eb4f7537e_26).category = some k ∧
      k ∉ check_6d9eb4f7537e_26.named := other_level_iff check_6d9eb4f7537e_26 e
example : tests check_6d9eb4f7537e_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08439b0782fa8
原文节选
第二十七条（节选）　市、县（区）人民政府应当改善大运河文化遗产旅游条件，优化旅游环境，提升旅游品质，打造旅游品牌，促进文化遗产保护和旅游融合发展。
层级履行核对
-/
def check_6d9eb4f7537e_27 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "改善大运河文化遗产旅游条件，优化旅游环境，提升旅游品质，打造旅游品牌，促进文化遗产保护和旅游融合发展"⟩
theorem rule_6d9eb4f7537e_27 (e : Evidence) :
    review check_6d9eb4f7537e_27 e = .differentLevel ↔
    (e check_6d9eb4f7537e_27).area = .yes ∧ ∃ k, (e check_6d9eb4f7537e_27).category = some k ∧
      k ∉ check_6d9eb4f7537e_27.named := other_level_iff check_6d9eb4f7537e_27 e
example : tests check_6d9eb4f7537e_27 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第十条（节选）　市、县（区）人民政府应当对发现、保护文物做出显著成绩和突出贡献的单位或者个人给予表彰、奖励。
层级履行核对
-/
def check_0cf3cf18efbb_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对发现、保护文物做出显著成绩和突出贡献的单位或者个人给予表彰、奖励"⟩
theorem rule_0cf3cf18efbb_10 (e : Evidence) :
    review check_0cf3cf18efbb_10 e = .differentLevel ↔
    (e check_0cf3cf18efbb_10).area = .yes ∧ ∃ k, (e check_0cf3cf18efbb_10).category = some k ∧
      k ∉ check_0cf3cf18efbb_10.named := other_level_iff check_0cf3cf18efbb_10 e
example : tests check_0cf3cf18efbb_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282caa006fcc
原文节选
第十三条（节选）　市、县（区）人民政府应当将具有较高历史文化价值和鲜明地域特色的农业遗产、工业遗产、商业老字号、传统村落、革命遗址、历史文化村镇、街区等，纳入保护名录。
层级履行核对
-/
def check_0cf3cf18efbb_13 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将具有较高历史文化价值和鲜明地域特色的农业遗产、工业遗产、商业老字号、传统村落、革命遗址、历史文化村镇、街区等，纳入保护名录"⟩
theorem rule_0cf3cf18efbb_13 (e : Evidence) :
    review check_0cf3cf18efbb_13 e = .differentLevel ↔
    (e check_0cf3cf18efbb_13).area = .yes ∧ ∃ k, (e check_0cf3cf18efbb_13).category = some k ∧
      k ∉ check_0cf3cf18efbb_13.named := other_level_iff check_0cf3cf18efbb_13 e
example : tests check_0cf3cf18efbb_13 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第二十二条（节选）　市、县（区）人民政府应当将水资源利用与湿地保护紧密结合，加强湿地生态用水补水和流域水环境综合治理。
层级履行核对
-/
def check_bfc91567ae57_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将水资源利用与湿地保护紧密结合，加强湿地生态用水补水和流域水环境综合治理"⟩
theorem rule_bfc91567ae57_22 (e : Evidence) :
    review check_bfc91567ae57_22 e = .differentLevel ↔
    (e check_bfc91567ae57_22).area = .yes ∧ ∃ k, (e check_bfc91567ae57_22).category = some k ∧
      k ∉ check_bfc91567ae57_22.named := other_level_iff check_bfc91567ae57_22 e
example : tests check_bfc91567ae57_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第二十五条（节选）　市、县（区）人民政府应当坚持自然恢复为主、自然恢复和人工修复相结合的原则，通过湿地植被恢复、栖息地修复营造、生态廊道建设、湿地环境整治等措施，进行综合整治和修复，优先修复生态功能严重退化的重要湿地。
层级履行核对
-/
def check_bfc91567ae57_25 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "坚持自然恢复为主、自然恢复和人工修复相结合的原则，通过湿地植被恢复、栖息地修复营造、生态廊道建设、湿地环境整治等措施，进行综合整治和修复，优先修复生态功能严重退化的重要湿地"⟩
theorem rule_bfc91567ae57_25 (e : Evidence) :
    review check_bfc91567ae57_25 e = .differentLevel ↔
    (e check_bfc91567ae57_25).area = .yes ∧ ∃ k, (e check_bfc91567ae57_25).category = some k ∧
      k ∉ check_bfc91567ae57_25.named := other_level_iff check_bfc91567ae57_25 e
example : tests check_bfc91567ae57_25 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《淮安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3a898e86a3b
原文节选
第二十六条（节选）　市、县（区）人民政府可以按照谁修复、谁受益原则，通过赋予一定期限的自然资源资产使用权等方式，激励社会投资主体参与湿地修复。
层级权限核对
-/
def check_bfc91567ae57_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "按照谁修复、谁受益原则，通过赋予一定期限的自然资源资产使用权等方式，激励社会投资主体参与湿地修复"⟩
theorem rule_bfc91567ae57_26 (e : Evidence) :
    review check_bfc91567ae57_26 e = .differentLevel ↔
    (e check_bfc91567ae57_26).area = .yes ∧ ∃ k, (e check_bfc91567ae57_26).category = some k ∧
      k ∉ check_bfc91567ae57_26.named := other_level_iff check_bfc91567ae57_26 e
example : tests check_bfc91567ae57_26 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
