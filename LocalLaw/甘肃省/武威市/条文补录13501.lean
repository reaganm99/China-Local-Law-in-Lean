import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《武威市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a685096474400
原文节选
第十八条（节选）　暂时不能开工的建设用地的临时绿化要求，按照大气污染防治的有关法律法规执行。
转引依据与办理记录
-/
def check_4ab6886f219c_18 : Rule :=
  ⟨"暂时不能开工的建设用地的临时绿化要求，", "大气污染防治的有关法律法规", "执行", .direct⟩
theorem rule_4ab6886f219c_18 (e : Evidence) :
    documented check_4ab6886f219c_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_4ab6886f219c_18.matter = .yes ∧
      e.identified check_4ab6886f219c_18.basis = .yes ∧ e.fits check_4ab6886f219c_18.matter check_4ab6886f219c_18.basis = .yes ∧
      condition check_4ab6886f219c_18.mode e = true ∧ e.performed check_4ab6886f219c_18.basis check_4ab6886f219c_18.action = .yes :=
  documented_iff check_4ab6886f219c_18 e
example : tests check_4ab6886f219c_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
