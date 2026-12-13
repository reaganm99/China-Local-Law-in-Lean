import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《兰州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7795537fe
原文节选
第二十六条（节选）　高新区的专业技术职称评审机构，按专业技术职称管理权限，负责对各类专业技术人员申报职称的评定、审核和推荐等工作。
明确转引的办理依据及事项
-/
def check_946244cafcce_26 : Rule :=
  ⟨"高新区的专业技术职称评审机构，", "专业技术职称管理权限", "负责对各类专业技术人员申报职称的评定、审核和推荐等工作", .direct⟩
theorem rule_946244cafcce_26 (e : Evidence) :
    documented check_946244cafcce_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_946244cafcce_26.matter = .yes ∧
      e.identified check_946244cafcce_26.basis = .yes ∧ e.fits check_946244cafcce_26.matter check_946244cafcce_26.basis = .yes ∧
      condition check_946244cafcce_26.mode e = true ∧ e.performed check_946244cafcce_26.basis check_946244cafcce_26.action = .yes :=
  documented_iff check_946244cafcce_26 e
example : tests check_946244cafcce_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
