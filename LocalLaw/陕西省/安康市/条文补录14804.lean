import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《安康市城市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a28eeb5280281
原文节选
第十九条（节选）　市、县（市、区）人民政府可以在重大节假日或者重大活动期间，划定禁止携带犬只进入的特定区域及时段。
层级权限核对
-/
def check_8bed1bcc9ebe_19 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .power, "在重大节假日或者重大活动期间，划定禁止携带犬只进入的特定区域及时段"⟩
theorem rule_8bed1bcc9ebe_19 (e : Evidence) :
    review check_8bed1bcc9ebe_19 e = .differentLevel ↔
    (e check_8bed1bcc9ebe_19).area = .yes ∧ ∃ k, (e check_8bed1bcc9ebe_19).category = some k ∧
      k ∉ check_8bed1bcc9ebe_19.named := other_level_iff check_8bed1bcc9ebe_19 e
example : tests check_8bed1bcc9ebe_19 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .empowered, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
