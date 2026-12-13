import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第十三条（节选）　凡开发、利用和保护水资源的新建、扩建、改建的建设项目，建设单位必须在立项之前将建设项目施工方案报送水主管部门审查同意后，方可按照基本建设程序履行审批手续。
转引依据与办理记录
-/
def check_d3f1b09438f5_13 : Rule :=
  ⟨"凡开发、利用和保护水资源的新建、扩建、改建的建设项目，建设单位必须在立项之前将建设项目施工方案报送水主管部门审查同意后，方可", "基本建设程序", "履行审批手续", .direct⟩
theorem rule_d3f1b09438f5_13 (e : Evidence) :
    documented check_d3f1b09438f5_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_d3f1b09438f5_13.matter = .yes ∧
      e.identified check_d3f1b09438f5_13.basis = .yes ∧ e.fits check_d3f1b09438f5_13.matter check_d3f1b09438f5_13.basis = .yes ∧
      condition check_d3f1b09438f5_13.mode e = true ∧ e.performed check_d3f1b09438f5_13.basis check_d3f1b09438f5_13.action = .yes :=
  documented_iff check_d3f1b09438f5_13 e
example : tests check_d3f1b09438f5_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
