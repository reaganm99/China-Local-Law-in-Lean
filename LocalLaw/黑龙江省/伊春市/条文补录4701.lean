import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第七条（节选）　市、县（市）、区人民政府应当对在城市绿化工作中做出显著成绩的单位和个人给予表彰和奖励。
层级履行核对
-/
def check_e84057daca7b_7 : Rule :=
  ⟨"市、县（市）、区人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "对在城市绿化工作中做出显著成绩的单位和个人给予表彰和奖励"⟩
theorem rule_e84057daca7b_7 (e : Evidence) :
    review check_e84057daca7b_7 e = .differentLevel ↔
    (e check_e84057daca7b_7).area = .yes ∧ ∃ k, (e check_e84057daca7b_7).category = some k ∧
      k ∉ check_e84057daca7b_7.named := other_level_iff check_e84057daca7b_7 e
example : tests check_e84057daca7b_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
