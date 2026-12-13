import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《青岛市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebe5092b95
原文节选
第六条（节选）　市、区（市）人民政府可以根据需要，划定临时性禁止吸烟场所。
层级权限核对
-/
def check_21266bedeb7d_6 : Rule :=
  ⟨"市、区（市）人民政府", [.city, .countyCity, .district], none, false, .power, "根据需要，划定临时性禁止吸烟场所"⟩
theorem rule_21266bedeb7d_6 (e : Evidence) :
    review check_21266bedeb7d_6 e = .differentLevel ↔
    (e check_21266bedeb7d_6).area = .yes ∧ ∃ k, (e check_21266bedeb7d_6).category = some k ∧
      k ∉ check_21266bedeb7d_6.named := other_level_iff check_21266bedeb7d_6 e
example : tests check_21266bedeb7d_6 =
    [.differentLevel, .empowered, .differentLevel, .empowered, .differentLevel, .empowered, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
