import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第十六条（节选）　市、县（区）人民政府城乡规划主管部门会同同级文物主管部门根据重点历史文化街区的现状和保护要求，组织编制本行政区域内重点历史文化街区的年度保护修缮计划，指导所有权人、管理人对重点历史文化街区保护范围内的历史建筑和传统风貌建筑进行保护修缮。
转引依据与办理记录
-/
def check_8ac48433caf4_16 : Rule :=
  ⟨"市、县（区）人民政府城乡规划主管部门会同同级文物主管部门", "重点历史文化街区的现状和保护要求", "组织编制本行政区域内重点历史文化街区的年度保护修缮计划，指导所有权人、管理人对重点历史文化街区保护范围内的历史建筑和传统风貌建筑进行保护修缮", .direct⟩
theorem rule_8ac48433caf4_16 (e : Evidence) :
    documented check_8ac48433caf4_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_8ac48433caf4_16.matter = .yes ∧
      e.identified check_8ac48433caf4_16.basis = .yes ∧ e.fits check_8ac48433caf4_16.matter check_8ac48433caf4_16.basis = .yes ∧
      condition check_8ac48433caf4_16.mode e = true ∧ e.performed check_8ac48433caf4_16.basis check_8ac48433caf4_16.action = .yes :=
  documented_iff check_8ac48433caf4_16 e
example : tests check_8ac48433caf4_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
