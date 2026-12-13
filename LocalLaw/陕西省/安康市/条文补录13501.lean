import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第十条（节选）　议事会成员增补程序按照本规定第八条执行。
转引依据与办理记录
-/
def check_f027bfb22b4c_10 : Rule :=
  ⟨"议事会成员增补程序", "本规定第八条", "执行", .direct⟩
theorem rule_f027bfb22b4c_10 (e : Evidence) :
    documented check_f027bfb22b4c_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_f027bfb22b4c_10.matter = .yes ∧
      e.identified check_f027bfb22b4c_10.basis = .yes ∧ e.fits check_f027bfb22b4c_10.matter check_f027bfb22b4c_10.basis = .yes ∧
      condition check_f027bfb22b4c_10.mode e = true ∧ e.performed check_f027bfb22b4c_10.basis check_f027bfb22b4c_10.action = .yes :=
  documented_iff check_f027bfb22b4c_10 e
example : tests check_f027bfb22b4c_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
