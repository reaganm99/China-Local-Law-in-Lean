import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第七条（节选）　物业使用人根据法律法规、管理规约以及其与业主的约定，享有业主权利，承担业主义务。
转引依据与办理记录
-/
def check_964f80f2700f_7 : Rule :=
  ⟨"物业使用人", "法律法规、管理规约以及其与业主的约定", "享有业主权利，承担业主义务", .direct⟩
theorem rule_964f80f2700f_7 (e : Evidence) :
    documented check_964f80f2700f_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_964f80f2700f_7.matter = .yes ∧
      e.identified check_964f80f2700f_7.basis = .yes ∧ e.fits check_964f80f2700f_7.matter check_964f80f2700f_7.basis = .yes ∧
      condition check_964f80f2700f_7.mode e = true ∧ e.performed check_964f80f2700f_7.basis check_964f80f2700f_7.action = .yes :=
  documented_iff check_964f80f2700f_7 e
example : tests check_964f80f2700f_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
