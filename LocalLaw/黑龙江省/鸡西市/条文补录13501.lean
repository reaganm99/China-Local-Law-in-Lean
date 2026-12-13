import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《鸡西市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501894cb8728877cc
原文节选
第十三条（节选）　违反本条例规定的行为，依照相关法律法规予以处理。
转引依据与办理记录
-/
def check_f006f1565eb7_13 : Rule :=
  ⟨"违反本条例规定的行为，", "相关法律法规", "予以处理", .direct⟩
theorem rule_f006f1565eb7_13 (e : Evidence) :
    documented check_f006f1565eb7_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_f006f1565eb7_13.matter = .yes ∧
      e.identified check_f006f1565eb7_13.basis = .yes ∧ e.fits check_f006f1565eb7_13.matter check_f006f1565eb7_13.basis = .yes ∧
      condition check_f006f1565eb7_13.mode e = true ∧ e.performed check_f006f1565eb7_13.basis check_f006f1565eb7_13.action = .yes :=
  documented_iff check_f006f1565eb7_13 e
example : tests check_f006f1565eb7_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
