import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第四条（节选）　市人民政府负责推进全市海绵城市建设管理工作，将海绵城市建设管理有关要求和内容纳入国民经济和社会发展规划、国土空间总体规划，安排全市海绵城市建设管理资金，建立健全协调机制，协调解决海绵城市建设管理中的重大问题。
层级职责核对
-/
def check_946b43d36635_4 : Rule :=
  ⟨"市人民政府", [.city], none, false, .assignment, "推进全市海绵城市建设管理工作，将海绵城市建设管理有关要求和内容纳入国民经济和社会发展规划、国土空间总体规划，安排全市海绵城市建设管理资金，建立健全协调机制，协调解决海绵城市建设管理中的重大问题"⟩
theorem rule_946b43d36635_4 (e : Evidence) :
    review check_946b43d36635_4 e = .differentLevel ↔
    (e check_946b43d36635_4).area = .yes ∧ ∃ k, (e check_946b43d36635_4).category = some k ∧
      k ∉ check_946b43d36635_4.named := other_level_iff check_946b43d36635_4 e
example : tests check_946b43d36635_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .assigned, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
