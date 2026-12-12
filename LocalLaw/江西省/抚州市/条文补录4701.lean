import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《抚州市门前三包管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddc10ffe80264
原文节选
第十六条（节选）　市、县（区）人民政府城市管理部门应当建立健全门前三包监督检查机制，定期会同街道办事处或者乡（镇）人民政府对责任人落实门前三包情况进行监督检查，依法及时处理违反门前三包管理规定的行为。
层级履行核对
-/
def check_8a5e562fd23f_16 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "城市管理部门"), false, .duty, "建立健全门前三包监督检查机制，定期会同街道办事处或者乡（镇）人民政府对责任人落实门前三包情况进行监督检查，依法及时处理违反门前三包管理规定的行为"⟩
theorem rule_8a5e562fd23f_16 (e : Evidence) :
    review check_8a5e562fd23f_16 e = .differentLevel ↔
    (e check_8a5e562fd23f_16).area = .yes ∧ ∃ k, (e check_8a5e562fd23f_16).category = some k ∧
      k ∉ check_8a5e562fd23f_16.named := other_level_iff check_8a5e562fd23f_16 e
example : tests check_8a5e562fd23f_16 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
