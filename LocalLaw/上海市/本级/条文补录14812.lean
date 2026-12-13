import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第四十八条（节选）　市人民政府应当确定至少一所专门学校接收实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的未成年人，按照分校区、分班级等方式设置专门场所，实行闭环管理，进行专门矫治教育。
层级履行核对
-/
def check_861079669184_48 : Rule :=
  ⟨"市人民政府", [.city], none, false, .duty, "确定至少一所专门学校接收实施刑法规定的行为、因不满法定刑事责任年龄不予刑事处罚的未成年人，按照分校区、分班级等方式设置专门场所，实行闭环管理，进行专门矫治教育"⟩
theorem rule_861079669184_48 (e : Evidence) :
    review check_861079669184_48 e = .differentLevel ↔
    (e check_861079669184_48).area = .yes ∧ ∃ k, (e check_861079669184_48).category = some k ∧
      k ∉ check_861079669184_48.named := other_level_iff check_861079669184_48 e
example : tests check_861079669184_48 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
