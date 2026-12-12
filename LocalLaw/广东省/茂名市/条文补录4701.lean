import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《茂名市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967ff13dd03d8c
原文节选
第四条（节选）　市人民政府负责统筹协调村庄规划建设管理工作，对下级人民政府、本级人民政府有关主管部门的村庄规划建设管理工作进行监督检查。
层级职责核对
-/
def check_666a5303770d_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "统筹协调村庄规划建设管理工作，对下级人民政府、本级人民政府有关主管部门的村庄规划建设管理工作进行监督检查"⟩
theorem rule_666a5303770d_4 (e : Evidence) :
    review check_666a5303770d_4 e = .differentLevel ↔
    (e check_666a5303770d_4).area = .yes ∧ ∃ k, (e check_666a5303770d_4).category = some k ∧
      k ∉ check_666a5303770d_4.named := other_level_iff check_666a5303770d_4 e
example : tests check_666a5303770d_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
