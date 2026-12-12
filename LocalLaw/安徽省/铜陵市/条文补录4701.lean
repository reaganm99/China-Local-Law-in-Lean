import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第十四条（节选）　市人民政府文物行政主管部门负责制定工业遗产普查和认定的具体办法，并组织实施。
层级职责核对
-/
def check_6215f8bd69db_14 : Rule :=
  ⟨"市人民政府", [.city], (some "文物行政主管部门"), false, .assignment, "制定工业遗产普查和认定的具体办法，并组织实施"⟩
theorem rule_6215f8bd69db_14 (e : Evidence) :
    review check_6215f8bd69db_14 e = .differentLevel ↔
    (e check_6215f8bd69db_14).area = .yes ∧ ∃ k, (e check_6215f8bd69db_14).category = some k ∧
      k ∉ check_6215f8bd69db_14.named := other_level_iff check_6215f8bd69db_14 e
example : tests check_6215f8bd69db_14 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
