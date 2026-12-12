import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《中卫市城乡居民饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b22d80d702d7
原文节选
第八条（节选）　市、县（区）人民政府应当在自治区人民政府批准后一个月内公布饮用水水源保护区的名称及四址范围，接受社会监督。
层级履行核对
-/
def check_c4b1c1c3b9c8_8 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "在自治区人民政府批准后一个月内公布饮用水水源保护区的名称及四址范围，接受社会监督"⟩
theorem rule_c4b1c1c3b9c8_8 (e : Evidence) :
    review check_c4b1c1c3b9c8_8 e = .differentLevel ↔
    (e check_c4b1c1c3b9c8_8).area = .yes ∧ ∃ k, (e check_c4b1c1c3b9c8_8).category = some k ∧
      k ∉ check_c4b1c1c3b9c8_8.named := other_level_iff check_c4b1c1c3b9c8_8 e
example : tests check_c4b1c1c3b9c8_8 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《中卫市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
原文节选
第十一条（节选）　市、县（区）人民政府应当因地制宜持续开展历史遗留矿山生态环境治理和恢复，加强对在建和生产矿山的监督管理，督促采矿权人履行矿山污染防治和生态修复责任。
层级履行核对
-/
def check_0c516cd0c8c6_11 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "因地制宜持续开展历史遗留矿山生态环境治理和恢复，加强对在建和生产矿山的监督管理，督促采矿权人履行矿山污染防治和生态修复责任"⟩
theorem rule_0c516cd0c8c6_11 (e : Evidence) :
    review check_0c516cd0c8c6_11 e = .differentLevel ↔
    (e check_0c516cd0c8c6_11).area = .yes ∧ ∃ k, (e check_0c516cd0c8c6_11).category = some k ∧
      k ∉ check_0c516cd0c8c6_11.named := other_level_iff check_0c516cd0c8c6_11 e
example : tests check_0c516cd0c8c6_11 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十条（节选）　市、县（区）人民政府应当将湿地面积总量管控纳入湿地保护目标责任制，落实湿地面积管控目标，确保湿地面积不减少。
层级履行核对
-/
def check_cbccb66906a4_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "将湿地面积总量管控纳入湿地保护目标责任制，落实湿地面积管控目标，确保湿地面积不减少"⟩
theorem rule_cbccb66906a4_10 (e : Evidence) :
    review check_cbccb66906a4_10 e = .differentLevel ↔
    (e check_cbccb66906a4_10).area = .yes ∧ ∃ k, (e check_cbccb66906a4_10).category = some k ∧
      k ∉ check_cbccb66906a4_10.named := other_level_iff check_cbccb66906a4_10 e
example : tests check_cbccb66906a4_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
