import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第二十八条（节选）　国家公园、自然保护区、自然公园等自然保护地按照国家有关规定纳入生态保护红线的保护范围。
转引依据与办理记录
-/
def check_b3a1bd18e58b_28 : Rule :=
  ⟨"国家公园、自然保护区、自然公园等自然保护地", "国家有关规定", "纳入生态保护红线的保护范围", .direct⟩
theorem rule_b3a1bd18e58b_28 (e : Evidence) :
    documented check_b3a1bd18e58b_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_b3a1bd18e58b_28.matter = .yes ∧
      e.identified check_b3a1bd18e58b_28.basis = .yes ∧ e.fits check_b3a1bd18e58b_28.matter check_b3a1bd18e58b_28.basis = .yes ∧
      condition check_b3a1bd18e58b_28.mode e = true ∧ e.performed check_b3a1bd18e58b_28.basis check_b3a1bd18e58b_28.action = .yes :=
  documented_iff check_b3a1bd18e58b_28 e
example : tests check_b3a1bd18e58b_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
