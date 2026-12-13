import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第三十八条（节选）　自治州人民政府依据本条例制定实施细则。
转引依据与办理记录
-/
def check_7d43e321c21c_38 : Rule :=
  ⟨"自治州人民政府", "本条例", "制定实施细则", .direct⟩
theorem rule_7d43e321c21c_38 (e : Evidence) :
    documented check_7d43e321c21c_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_7d43e321c21c_38.matter = .yes ∧
      e.identified check_7d43e321c21c_38.basis = .yes ∧ e.fits check_7d43e321c21c_38.matter check_7d43e321c21c_38.basis = .yes ∧
      condition check_7d43e321c21c_38.mode e = true ∧ e.performed check_7d43e321c21c_38.basis check_7d43e321c21c_38.action = .yes :=
  documented_iff check_7d43e321c21c_38 e
example : tests check_7d43e321c21c_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
