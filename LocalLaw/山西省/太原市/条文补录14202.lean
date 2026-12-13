import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第六十三条（节选）　本市其他地方性法规的有关规定与本条例规定不一致的，按照本条例执行。
转引依据与办理记录
-/
def check_8d9d6755b5dc_63 : Rule :=
  ⟨"本市其他地方性法规的有关规定与本条例规定不一致的，", "本条例", "执行", .direct⟩
theorem rule_8d9d6755b5dc_63 (e : Evidence) :
    documented check_8d9d6755b5dc_63 e = true ↔ e.sameVersion = true ∧ e.inScope check_8d9d6755b5dc_63.matter = .yes ∧
      e.identified check_8d9d6755b5dc_63.basis = .yes ∧ e.fits check_8d9d6755b5dc_63.matter check_8d9d6755b5dc_63.basis = .yes ∧
      condition check_8d9d6755b5dc_63.mode e = true ∧ e.performed check_8d9d6755b5dc_63.basis check_8d9d6755b5dc_63.action = .yes :=
  documented_iff check_8d9d6755b5dc_63 e
example : tests check_8d9d6755b5dc_63 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
