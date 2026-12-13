import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第八条（节选）　市人民政府可以根据举办大型活动的需要，划定临时性禁止吸烟的室外区域。
层级权限核对
-/
def check_a55396d5dbd2_8 : Rule :=
  ⟨"市人民政府", [.city], none, false, .power, "根据举办大型活动的需要，划定临时性禁止吸烟的室外区域"⟩
theorem rule_a55396d5dbd2_8 (e : Evidence) :
    review check_a55396d5dbd2_8 e = .differentLevel ↔
    (e check_a55396d5dbd2_8).area = .yes ∧ ∃ k, (e check_a55396d5dbd2_8).category = some k ∧
      k ∉ check_a55396d5dbd2_8.named := other_level_iff check_a55396d5dbd2_8 e
example : tests check_a55396d5dbd2_8 =
    [.differentLevel, .empowered, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
