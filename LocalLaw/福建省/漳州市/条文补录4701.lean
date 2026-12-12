import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第八条（节选）　市、县（区）人民政府应当根据上一级人民政府下达的大气污染物排放总量控制计划，结合本行政区域大气污染防治的需要，制定实施方案，控制或者削减大气污染物排放总量。
层级履行核对
-/
def check_63f46cd41419_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "根据上一级人民政府下达的大气污染物排放总量控制计划，结合本行政区域大气污染防治的需要，制定实施方案，控制或者削减大气污染物排放总量"⟩
theorem rule_63f46cd41419_8 (e : Evidence) :
    review check_63f46cd41419_8 e = .differentLevel ↔
    (e check_63f46cd41419_8).area = .yes ∧ ∃ k, (e check_63f46cd41419_8).category = some k ∧
      k ∉ check_63f46cd41419_8.named := other_level_iff check_63f46cd41419_8 e
example : tests check_63f46cd41419_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第十五条（节选）　市、县（区）人民政府应当采取措施改进能源结构，推广清洁能源的生产和使用、煤炭的清洁高效利用，逐步降低煤炭在一次能源消费中的比重。
层级履行核对
-/
def check_63f46cd41419_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "采取措施改进能源结构，推广清洁能源的生产和使用、煤炭的清洁高效利用，逐步降低煤炭在一次能源消费中的比重"⟩
theorem rule_63f46cd41419_15 (e : Evidence) :
    review check_63f46cd41419_15 e = .differentLevel ↔
    (e check_63f46cd41419_15).area = .yes ∧ ∃ k, (e check_63f46cd41419_15).category = some k ∧
      k ∉ check_63f46cd41419_15.named := other_level_iff check_63f46cd41419_15 e
example : tests check_63f46cd41419_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第十六条（节选）　市、县（区）人民政府应当推广使用高效节能环保型锅炉。
层级履行核对
-/
def check_63f46cd41419_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "推广使用高效节能环保型锅炉"⟩
theorem rule_63f46cd41419_16 (e : Evidence) :
    review check_63f46cd41419_16 e = .differentLevel ↔
    (e check_63f46cd41419_16).area = .yes ∧ ∃ k, (e check_63f46cd41419_16).category = some k ∧
      k ∉ check_63f46cd41419_16.named := other_level_iff check_63f46cd41419_16 e
example : tests check_63f46cd41419_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《漳州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d15e680226
原文节选
第二十一条（节选）　市、县（区）人民政府可以根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域。
层级权限核对
-/
def check_63f46cd41419_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .power, "根据大气环境质量状况，划定并公布禁止使用高排放非道路移动机械的区域"⟩
theorem rule_63f46cd41419_21 (e : Evidence) :
    review check_63f46cd41419_21 e = .differentLevel ↔
    (e check_63f46cd41419_21).area = .yes ∧ ∃ k, (e check_63f46cd41419_21).category = some k ∧
      k ∉ check_63f46cd41419_21.named := other_level_iff check_63f46cd41419_21 e
example : tests check_63f46cd41419_21 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《漳州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529fa291a2b9a
原文节选
第七条（节选）　市、县（区）人民政府应当依托全国一体化在线政务服务平台，实现政务服务跨地区、跨部门、跨层级数据共享和业务协同。
层级履行核对
-/
def check_04c9c217521d_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "依托全国一体化在线政务服务平台，实现政务服务跨地区、跨部门、跨层级数据共享和业务协同"⟩
theorem rule_04c9c217521d_7 (e : Evidence) :
    review check_04c9c217521d_7 e = .differentLevel ↔
    (e check_04c9c217521d_7).area = .yes ∧ ∃ k, (e check_04c9c217521d_7).category = some k ∧
      k ∉ check_04c9c217521d_7.named := other_level_iff check_04c9c217521d_7 e
example : tests check_04c9c217521d_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第五条（节选）　市、县（区）人民政府负责统筹海绵城市建设管理工作，将海绵城市建设纳入国民经济和社会发展规划、国土空间规划，建立健全体制机制，协调解决重大问题，落实资金保障。
层级职责核对
-/
def check_643663e2c9d1_5 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .assignment, "统筹海绵城市建设管理工作，将海绵城市建设纳入国民经济和社会发展规划、国土空间规划，建立健全体制机制，协调解决重大问题，落实资金保障"⟩
theorem rule_643663e2c9d1_5 (e : Evidence) :
    review check_643663e2c9d1_5 e = .differentLevel ↔
    (e check_643663e2c9d1_5).area = .yes ∧ ∃ k, (e check_643663e2c9d1_5).category = some k ∧
      k ∉ check_643663e2c9d1_5.named := other_level_iff check_643663e2c9d1_5 e
example : tests check_643663e2c9d1_5 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
