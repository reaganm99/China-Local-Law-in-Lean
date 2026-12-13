import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第三十三条（节选）　本条例施行前已经认定的绍兴老字号，不需要重新申报，依照本条例进行管理。
转引依据与办理记录
-/
def check_bb72ebc40a63_33 : Rule :=
  ⟨"本条例施行前已经认定的绍兴老字号，不需要重新申报，", "本条例", "进行管理", .direct⟩
theorem rule_bb72ebc40a63_33 (e : Evidence) :
    documented check_bb72ebc40a63_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_bb72ebc40a63_33.matter = .yes ∧
      e.identified check_bb72ebc40a63_33.basis = .yes ∧ e.fits check_bb72ebc40a63_33.matter check_bb72ebc40a63_33.basis = .yes ∧
      condition check_bb72ebc40a63_33.mode e = true ∧ e.performed check_bb72ebc40a63_33.basis check_bb72ebc40a63_33.action = .yes :=
  documented_iff check_bb72ebc40a63_33 e
example : tests check_bb72ebc40a63_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
