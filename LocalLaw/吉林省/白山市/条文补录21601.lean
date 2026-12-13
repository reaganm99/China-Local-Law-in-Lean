import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《白山市西北岔水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
原文节选
第八条（节选）　水源保护区的划定按照吉林省人民政府的批复执行。
明确转引的办理依据及事项
-/
def check_4c3cfbd4396d_8 : Rule :=
  ⟨"水源保护区的划定", "吉林省人民政府的批复", "执行", .direct⟩
theorem rule_4c3cfbd4396d_8 (e : Evidence) :
    documented check_4c3cfbd4396d_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_4c3cfbd4396d_8.matter = .yes ∧
      e.identified check_4c3cfbd4396d_8.basis = .yes ∧ e.fits check_4c3cfbd4396d_8.matter check_4c3cfbd4396d_8.basis = .yes ∧
      condition check_4c3cfbd4396d_8.mode e = true ∧ e.performed check_4c3cfbd4396d_8.basis check_4c3cfbd4396d_8.action = .yes :=
  documented_iff check_4c3cfbd4396d_8 e
example : tests check_4c3cfbd4396d_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
