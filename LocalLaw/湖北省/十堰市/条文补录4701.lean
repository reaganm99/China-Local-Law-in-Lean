import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第四条（节选）　市人民政府负责全市农业面源污染防治工作，制定农业面源污染防治总体方案。
层级职责核对
-/
def check_2fa121d39c19_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "全市农业面源污染防治工作，制定农业面源污染防治总体方案"⟩
theorem rule_2fa121d39c19_4 (e : Evidence) :
    review check_2fa121d39c19_4 e = .differentLevel ↔
    (e check_2fa121d39c19_4).area = .yes ∧ ∃ k, (e check_2fa121d39c19_4).category = some k ∧
      k ∉ check_2fa121d39c19_4.named := other_level_iff check_2fa121d39c19_4 e
example : tests check_2fa121d39c19_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第六条（节选）　县（市、区）人民政府负责本行政区域内的扬尘污染防治工作，根据市扬尘污染防治总体方案制定具体实施方案并组织实施。
层级职责核对
-/
def check_9ac9a2dbc9d8_6 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], none, false, .assignment, "本行政区域内的扬尘污染防治工作，根据市扬尘污染防治总体方案制定具体实施方案并组织实施"⟩
theorem rule_9ac9a2dbc9d8_6 (e : Evidence) :
    review check_9ac9a2dbc9d8_6 e = .differentLevel ↔
    (e check_9ac9a2dbc9d8_6).area = .yes ∧ ∃ k, (e check_9ac9a2dbc9d8_6).category = some k ∧
      k ∉ check_9ac9a2dbc9d8_6.named := other_level_iff check_9ac9a2dbc9d8_6 e
example : tests check_9ac9a2dbc9d8_6 =
    [.differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

/- 《十堰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e35d49d7158
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当将扬尘污染应急措施纳入重污染天气应急预案，根据应急需要采取责令停止工地土石方作业和建（构）筑物拆除施工等应急措施。
层级履行核对
-/
def check_9ac9a2dbc9d8_28 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "将扬尘污染应急措施纳入重污染天气应急预案，根据应急需要采取责令停止工地土石方作业和建（构）筑物拆除施工等应急措施"⟩
theorem rule_9ac9a2dbc9d8_28 (e : Evidence) :
    review check_9ac9a2dbc9d8_28 e = .differentLevel ↔
    (e check_9ac9a2dbc9d8_28).area = .yes ∧ ∃ k, (e check_9ac9a2dbc9d8_28).category = some k ∧
      k ∉ check_9ac9a2dbc9d8_28.named := other_level_iff check_9ac9a2dbc9d8_28 e
example : tests check_9ac9a2dbc9d8_28 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第五条（节选）　市、县（市、区）人民政府应当建立生态文明建设协调机制，设立或者明确一个部门具体负责生态文明建设的指导、协调、监督工作。
层级履行核对
-/
def check_c55f873407d4_5 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立生态文明建设协调机制，设立或者明确一个部门具体负责生态文明建设的指导、协调、监督工作"⟩
theorem rule_c55f873407d4_5 (e : Evidence) :
    review check_c55f873407d4_5 e = .differentLevel ↔
    (e check_c55f873407d4_5).area = .yes ∧ ∃ k, (e check_c55f873407d4_5).category = some k ∧
      k ∉ check_c55f873407d4_5.named := other_level_iff check_c55f873407d4_5 e
example : tests check_c55f873407d4_5 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当实施绿色发展战略，按照国土空间规划，推进主体功能区的建设管理，建立绿色低碳循环发展的经济体系。
层级履行核对
-/
def check_c55f873407d4_25 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "实施绿色发展战略，按照国土空间规划，推进主体功能区的建设管理，建立绿色低碳循环发展的经济体系"⟩
theorem rule_c55f873407d4_25 (e : Evidence) :
    review check_c55f873407d4_25 e = .differentLevel ↔
    (e check_c55f873407d4_25).area = .yes ∧ ∃ k, (e check_c55f873407d4_25).category = some k ∧
      k ∉ check_c55f873407d4_25.named := other_level_iff check_c55f873407d4_25 e
example : tests check_c55f873407d4_25 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
