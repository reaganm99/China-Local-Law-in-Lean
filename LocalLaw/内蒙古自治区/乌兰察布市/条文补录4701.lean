import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《乌兰察布市治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4950fa8f7014
原文节选
第十九条（节选）　市人民政府交通运输主管部门负责技术监控设备的定期维护更新，损毁的及时进行修复、更换，确保运行状况良好。
层级职责核对
-/
def check_bdf1d6c99213_19 : Rule :=
  ⟨"市人民政府", [.city], (some "交通运输主管部门"), false, .assignment, "技术监控设备的定期维护更新，损毁的及时进行修复、更换，确保运行状况良好"⟩
theorem rule_bdf1d6c99213_19 (e : Evidence) :
    review check_bdf1d6c99213_19 e = .differentLevel ↔
    (e check_bdf1d6c99213_19).area = .yes ∧ ∃ k, (e check_bdf1d6c99213_19).category = some k ∧
      k ∉ check_bdf1d6c99213_19.named := other_level_iff check_bdf1d6c99213_19 e
example : tests check_bdf1d6c99213_19 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

end LocalLaw.Supplement
