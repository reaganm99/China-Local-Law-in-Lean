import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第二条（节选）　植物新品种保护依照有关法律、行政法规的规定执行。
转引依据与办理记录
-/
def check_ea7d5f1b9db0_2 : Rule :=
  ⟨"植物新品种保护", "有关法律、行政法规的规定", "执行", .direct⟩
theorem rule_ea7d5f1b9db0_2 (e : Evidence) :
    documented check_ea7d5f1b9db0_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_ea7d5f1b9db0_2.matter = .yes ∧
      e.identified check_ea7d5f1b9db0_2.basis = .yes ∧ e.fits check_ea7d5f1b9db0_2.matter check_ea7d5f1b9db0_2.basis = .yes ∧
      condition check_ea7d5f1b9db0_2.mode e = true ∧ e.performed check_ea7d5f1b9db0_2.basis check_ea7d5f1b9db0_2.action = .yes :=
  documented_iff check_ea7d5f1b9db0_2 e
example : tests check_ea7d5f1b9db0_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
