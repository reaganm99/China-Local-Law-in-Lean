import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第六十五条（节选）　违反本条例规定的行为，依照有关法律法规执行。
转引依据与办理记录
-/
def check_0deb042d1e21_65 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律法规", "执行", .direct⟩
theorem rule_0deb042d1e21_65 (e : Evidence) :
    documented check_0deb042d1e21_65 e = true ↔ e.sameVersion = true ∧ e.inScope check_0deb042d1e21_65.matter = .yes ∧
      e.identified check_0deb042d1e21_65.basis = .yes ∧ e.fits check_0deb042d1e21_65.matter check_0deb042d1e21_65.basis = .yes ∧
      condition check_0deb042d1e21_65.mode e = true ∧ e.performed check_0deb042d1e21_65.basis check_0deb042d1e21_65.action = .yes :=
  documented_iff check_0deb042d1e21_65 e
example : tests check_0deb042d1e21_65 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
