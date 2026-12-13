import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第七十六条（节选）　市人民代表大会及其常务委员会通过具有立法性质的决定，参照本条例规定的有关程序执行。
参照依据与可比性记录
-/
def check_f3d48d5c2350_76 : Rule :=
  ⟨"市人民代表大会及其常务委员会通过具有立法性质的决定，", "本条例规定的有关程序", "执行", .reference⟩
theorem rule_f3d48d5c2350_76 (e : Evidence) :
    documented check_f3d48d5c2350_76 e = true ↔ e.sameVersion = true ∧ e.inScope check_f3d48d5c2350_76.matter = .yes ∧
      e.identified check_f3d48d5c2350_76.basis = .yes ∧ e.fits check_f3d48d5c2350_76.matter check_f3d48d5c2350_76.basis = .yes ∧
      condition check_f3d48d5c2350_76.mode e = true ∧ e.performed check_f3d48d5c2350_76.basis check_f3d48d5c2350_76.action = .yes :=
  documented_iff check_f3d48d5c2350_76 e
example : tests check_f3d48d5c2350_76 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
