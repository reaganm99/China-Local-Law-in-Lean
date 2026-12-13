import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第十六条（节选）　保护区内的饮用水源地、河道、文物保护单位、传统村落、古树名木等按照有关法律、法规进行管理和保护。
转引依据与办理记录
-/
def check_d7ca7bd1ef78_16 : Rule :=
  ⟨"保护区内的饮用水源地、河道、文物保护单位、传统村落、古树名木等", "有关法律、法规", "进行管理和保护", .direct⟩
theorem rule_d7ca7bd1ef78_16 (e : Evidence) :
    documented check_d7ca7bd1ef78_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_d7ca7bd1ef78_16.matter = .yes ∧
      e.identified check_d7ca7bd1ef78_16.basis = .yes ∧ e.fits check_d7ca7bd1ef78_16.matter check_d7ca7bd1ef78_16.basis = .yes ∧
      condition check_d7ca7bd1ef78_16.mode e = true ∧ e.performed check_d7ca7bd1ef78_16.basis check_d7ca7bd1ef78_16.action = .yes :=
  documented_iff check_d7ca7bd1ef78_16 e
example : tests check_d7ca7bd1ef78_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
