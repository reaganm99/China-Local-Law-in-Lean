import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第四十四条（节选）　资江流域县（市）人民政府参照本章的规定，建立相应跨区域协作机制。
参照依据与可比性记录
-/
def check_38abec50d712_44 : Rule :=
  ⟨"资江流域县（市）人民政府", "本章的规定", "建立相应跨区域协作机制", .reference⟩
theorem rule_38abec50d712_44 (e : Evidence) :
    documented check_38abec50d712_44 e = true ↔ e.sameVersion = true ∧ e.inScope check_38abec50d712_44.matter = .yes ∧
      e.identified check_38abec50d712_44.basis = .yes ∧ e.fits check_38abec50d712_44.matter check_38abec50d712_44.basis = .yes ∧
      condition check_38abec50d712_44.mode e = true ∧ e.performed check_38abec50d712_44.basis check_38abec50d712_44.action = .yes :=
  documented_iff check_38abec50d712_44 e
example : tests check_38abec50d712_44 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
