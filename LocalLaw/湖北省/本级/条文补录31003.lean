import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9d00cc34a1b
原文节选
第十八条（节选）　防御长江洪水，按照国务院批准的防御洪水方案执行。
明确转引的办理依据及事项
-/
def check_b04108c9d107_18 : Rule :=
  ⟨"防御长江洪水，", "国务院批准的防御洪水方案", "执行", .direct⟩
theorem rule_b04108c9d107_18 (e : Evidence) :
    documented check_b04108c9d107_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_b04108c9d107_18.matter = .yes ∧
      e.identified check_b04108c9d107_18.basis = .yes ∧ e.fits check_b04108c9d107_18.matter check_b04108c9d107_18.basis = .yes ∧
      condition check_b04108c9d107_18.mode e = true ∧ e.performed check_b04108c9d107_18.basis check_b04108c9d107_18.action = .yes :=
  documented_iff check_b04108c9d107_18 e
example : tests check_b04108c9d107_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
