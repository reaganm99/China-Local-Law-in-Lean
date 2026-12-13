import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第十四条（节选）　地质遗迹保护区的设立、建设、保护，按照国家和省的有关规定执行。
转引依据与办理记录
-/
def check_e38c14fe24de_14 : Rule :=
  ⟨"地质遗迹保护区的设立、建设、保护，", "国家和省的有关规定", "执行", .direct⟩
theorem rule_e38c14fe24de_14 (e : Evidence) :
    documented check_e38c14fe24de_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_e38c14fe24de_14.matter = .yes ∧
      e.identified check_e38c14fe24de_14.basis = .yes ∧ e.fits check_e38c14fe24de_14.matter check_e38c14fe24de_14.basis = .yes ∧
      condition check_e38c14fe24de_14.mode e = true ∧ e.performed check_e38c14fe24de_14.basis check_e38c14fe24de_14.action = .yes :=
  documented_iff check_e38c14fe24de_14 e
example : tests check_e38c14fe24de_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
