import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第七条（节选）　市、县（区）人民政府应当对养老服务工作中成绩显著的单位和个人，按照有关规定给予表彰或者奖励。
层级履行核对
-/
def check_0e62bd00764a_7 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "对养老服务工作中成绩显著的单位和个人，按照有关规定给予表彰或者奖励"⟩
theorem rule_0e62bd00764a_7 (e : Evidence) :
    review check_0e62bd00764a_7 e = .differentLevel ↔
    (e check_0e62bd00764a_7).area = .yes ∧ ∃ k, (e check_0e62bd00764a_7).category = some k ∧
      k ∉ check_0e62bd00764a_7.named := other_level_iff check_0e62bd00764a_7 e
example : tests check_0e62bd00764a_7 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
