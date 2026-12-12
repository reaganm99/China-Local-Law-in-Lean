import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第四条（节选）　县（市、区）人民政府负责实施本辖区的农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，组织落实市人民政府确定的治理目标。
层级职责核对
-/
def check_1e8ce9ade0f5_4 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .assignment, "实施本辖区的农村生活垃圾治理工作，将农村生活垃圾治理纳入国民经济和社会发展规划，组织落实市人民政府确定的治理目标"⟩
theorem rule_1e8ce9ade0f5_4 (e : Evidence) :
    review check_1e8ce9ade0f5_4 e = .differentLevel ↔
    (e check_1e8ce9ade0f5_4).area = .yes ∧ ∃ k, (e check_1e8ce9ade0f5_4).category = some k ∧
      k ∉ check_1e8ce9ade0f5_4.named := other_level_iff check_1e8ce9ade0f5_4 e
example : tests check_1e8ce9ade0f5_4 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第十四条（节选）　市、县（市、区）人民政府应当根据古桂花树保护级别给予养护责任人适当养护补助。
层级履行核对
-/
def check_1d395759dc42_14 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "根据古桂花树保护级别给予养护责任人适当养护补助"⟩
theorem rule_1d395759dc42_14 (e : Evidence) :
    review check_1d395759dc42_14 e = .differentLevel ↔
    (e check_1d395759dc42_14).area = .yes ∧ ∃ k, (e check_1d395759dc42_14).category = some k ∧
      k ∉ check_1d395759dc42_14.named := other_level_iff check_1d395759dc42_14 e
example : tests check_1d395759dc42_14 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当将古民居保护经费列入财政预算，统筹和安排古民居保护专项资金。
层级履行核对
-/
def check_d2cb3a6c9dc7_35 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将古民居保护经费列入财政预算，统筹和安排古民居保护专项资金"⟩
theorem rule_d2cb3a6c9dc7_35 (e : Evidence) :
    review check_d2cb3a6c9dc7_35 e = .differentLevel ↔
    (e check_d2cb3a6c9dc7_35).area = .yes ∧ ∃ k, (e check_d2cb3a6c9dc7_35).category = some k ∧
      k ∉ check_d2cb3a6c9dc7_35.named := other_level_iff check_d2cb3a6c9dc7_35 e
example : tests check_d2cb3a6c9dc7_35 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第三十七条（节选）　县（市、区）人民政府可以采取奖励或者补助的方式，支持古民居的维护和修缮。
层级权限核对
-/
def check_d2cb3a6c9dc7_37 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .power, "采取奖励或者补助的方式，支持古民居的维护和修缮"⟩
theorem rule_d2cb3a6c9dc7_37 (e : Evidence) :
    review check_d2cb3a6c9dc7_37 e = .differentLevel ↔
    (e check_d2cb3a6c9dc7_37).area = .yes ∧ ∃ k, (e check_d2cb3a6c9dc7_37).category = some k ∧
      k ∉ check_d2cb3a6c9dc7_37.named := other_level_iff check_d2cb3a6c9dc7_37 e
example : tests check_d2cb3a6c9dc7_37 =
    [.differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《咸宁市地热资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281788ff5819
原文节选
第二十条（节选）　市、县（市、区）人民政府国土资源行政主管部门应当对遗留的探矿井（孔）和报废的开采井的封、填工作进行指导监督。
层级履行核对
-/
def check_78057e6cea68_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "国土资源行政主管部门"), false, .duty, "对遗留的探矿井（孔）和报废的开采井的封、填工作进行指导监督"⟩
theorem rule_78057e6cea68_20 (e : Evidence) :
    review check_78057e6cea68_20 e = .differentLevel ↔
    (e check_78057e6cea68_20).area = .yes ∧ ∃ k, (e check_78057e6cea68_20).category = some k ∧
      k ∉ check_78057e6cea68_20.named := other_level_iff check_78057e6cea68_20 e
example : tests check_78057e6cea68_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第十九条（节选）　市、县（市、区）人民政府应当按照财政管理体制建立山体保护资金保障制度。
层级履行核对
-/
def check_a8a6ce332521_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "按照财政管理体制建立山体保护资金保障制度"⟩
theorem rule_a8a6ce332521_19 (e : Evidence) :
    review check_a8a6ce332521_19 e = .differentLevel ↔
    (e check_a8a6ce332521_19).area = .yes ∧ ∃ k, (e check_a8a6ce332521_19).category = some k ∧
      k ∉ check_a8a6ce332521_19.named := other_level_iff check_a8a6ce332521_19 e
example : tests check_a8a6ce332521_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三十三条（节选）　市、县（市、区）人民政府及其有关部门应当科学规划、合理布局，建设完善交通出行、环境卫生、文化体育、休闲娱乐、公益宣传等公共服务设施，加强日常检查和维护管理，保障文明行为促进工作的实施。
层级履行核对
-/
def check_fadb820f5d6d_33 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "有关部门"), true, .duty, "科学规划、合理布局，建设完善交通出行、环境卫生、文化体育、休闲娱乐、公益宣传等公共服务设施，加强日常检查和维护管理，保障文明行为促进工作的实施"⟩
theorem rule_fadb820f5d6d_33 (e : Evidence) :
    review check_fadb820f5d6d_33 e = .differentLevel ↔
    (e check_fadb820f5d6d_33).area = .yes ∧ ∃ k, (e check_fadb820f5d6d_33).category = some k ∧
      k ∉ check_fadb820f5d6d_33.named := other_level_iff check_fadb820f5d6d_33 e
example : tests check_fadb820f5d6d_33 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

end LocalLaw.Supplement
