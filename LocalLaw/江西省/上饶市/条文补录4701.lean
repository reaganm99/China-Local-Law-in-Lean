import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第十六条（节选）　市、县（市、区）人民政府体育主管部门应当会同住房城乡建设、市场监管、城市管理、消防救援等部门、机构，依法对公共体育设施的建设、使用和管理等情况进行监督检查，对发现的问题及时督促整改，确保公共体育设施使用安全。
层级履行核对
-/
def check_1d4c3836d242_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "体育主管部门"), false, .duty, "会同住房城乡建设、市场监管、城市管理、消防救援等部门、机构，依法对公共体育设施的建设、使用和管理等情况进行监督检查，对发现的问题及时督促整改，确保公共体育设施使用安全"⟩
theorem rule_1d4c3836d242_16 (e : Evidence) :
    review check_1d4c3836d242_16 e = .differentLevel ↔
    (e check_1d4c3836d242_16).area = .yes ∧ ∃ k, (e check_1d4c3836d242_16).category = some k ∧
      k ∉ check_1d4c3836d242_16.named := other_level_iff check_1d4c3836d242_16 e
example : tests check_1d4c3836d242_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第五条（节选）　县级以上人民政府城市管理委员会负责组织、指导、协调、考核和监督城市管理工作，研究解决城市管理中的重大问题。
层级职责核对
-/
def check_b173d151d448_5 : Rule :=
  ⟨"县级以上人民政府", [.province, .city, .dividedCity, .countyCity, .county, .district], (some "城市管理委员会"), false, .assignment, "组织、指导、协调、考核和监督城市管理工作，研究解决城市管理中的重大问题"⟩
theorem rule_b173d151d448_5 (e : Evidence) :
    review check_b173d151d448_5 e = .differentLevel ↔
    (e check_b173d151d448_5).area = .yes ∧ ∃ k, (e check_b173d151d448_5).category = some k ∧
      k ∉ check_b173d151d448_5.named := other_level_iff check_b173d151d448_5 e
example : tests check_b173d151d448_5 =
    [.assigned, .assigned, .assigned, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第十九条（节选）　市、县（市、区）人民政府应当制定和实施公共交通发展规划，优先发展公共交通，完善公共交通基础设施，建设与经济社会发展水平相适应的公共交通系统。
层级履行核对
-/
def check_5d7f81370d13_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "制定和实施公共交通发展规划，优先发展公共交通，完善公共交通基础设施，建设与经济社会发展水平相适应的公共交通系统"⟩
theorem rule_5d7f81370d13_19 (e : Evidence) :
    review check_5d7f81370d13_19 e = .differentLevel ↔
    (e check_5d7f81370d13_19).area = .yes ∧ ∃ k, (e check_5d7f81370d13_19).category = some k ∧
      k ∉ check_5d7f81370d13_19.named := other_level_iff check_5d7f81370d13_19 e
example : tests check_5d7f81370d13_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十条（节选）　市、县（市、区）人民政府应当在城市建成区完善非机动车和行人的过街通道，优化交叉路口设计；
层级履行核对
-/
def check_5d7f81370d13_20 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "在城市建成区完善非机动车和行人的过街通道，优化交叉路口设计"⟩
theorem rule_5d7f81370d13_20 (e : Evidence) :
    review check_5d7f81370d13_20 e = .differentLevel ↔
    (e check_5d7f81370d13_20).area = .yes ∧ ∃ k, (e check_5d7f81370d13_20).category = some k ∧
      k ∉ check_5d7f81370d13_20.named := other_level_iff check_5d7f81370d13_20 e
example : tests check_5d7f81370d13_20 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
