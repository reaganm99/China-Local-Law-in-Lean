import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吉安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019102e3cb25792c
原文节选
第四条（节选）　具有行政管理职能的井冈山经济技术开发区管委会、庐陵新区管委会根据市人民政府的规定，承担前款规定的职责。
转引依据与办理记录
-/
def check_a557d4ea7abe_4 : Rule :=
  ⟨"具有行政管理职能的井冈山经济技术开发区管委会、庐陵新区管委会", "市人民政府的规定", "承担前款规定的职责", .direct⟩
theorem rule_a557d4ea7abe_4 (e : Evidence) :
    documented check_a557d4ea7abe_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_a557d4ea7abe_4.matter = .yes ∧
      e.identified check_a557d4ea7abe_4.basis = .yes ∧ e.fits check_a557d4ea7abe_4.matter check_a557d4ea7abe_4.basis = .yes ∧
      condition check_a557d4ea7abe_4.mode e = true ∧ e.performed check_a557d4ea7abe_4.basis check_a557d4ea7abe_4.action = .yes :=
  documented_iff check_a557d4ea7abe_4 e
example : tests check_a557d4ea7abe_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
