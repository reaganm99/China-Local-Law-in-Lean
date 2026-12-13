import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《泰安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e51e0c613d
原文节选
第二条（节选）　本条例适用于泰安市城市规划区、县城规划区内城市绿化的规划、建设、保护和管理，城市规划区、县城规划区外的镇规划区的绿化工作参照本条例执行。
参照依据与可比性记录
-/
def check_b2c5ca888163_2 : Rule :=
  ⟨"本条例适用于泰安市城市规划区、县城规划区内城市绿化的规划、建设、保护和管理，城市规划区、县城规划区外的镇规划区的绿化工作", "本条例", "执行", .reference⟩
theorem rule_b2c5ca888163_2 (e : Evidence) :
    documented check_b2c5ca888163_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_b2c5ca888163_2.matter = .yes ∧
      e.identified check_b2c5ca888163_2.basis = .yes ∧ e.fits check_b2c5ca888163_2.matter check_b2c5ca888163_2.basis = .yes ∧
      condition check_b2c5ca888163_2.mode e = true ∧ e.performed check_b2c5ca888163_2.basis check_b2c5ca888163_2.action = .yes :=
  documented_iff check_b2c5ca888163_2 e
example : tests check_b2c5ca888163_2 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
