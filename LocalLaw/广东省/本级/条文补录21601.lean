import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第二条（节选）　医疗废物分类按国家有关规定执行。
明确转引的办理依据及事项
-/
def check_2ea226a6781a_2 : Rule :=
  ⟨"医疗废物分类", "国家有关规定", "执行", .direct⟩
theorem rule_2ea226a6781a_2 (e : Evidence) :
    documented check_2ea226a6781a_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_2ea226a6781a_2.matter = .yes ∧
      e.identified check_2ea226a6781a_2.basis = .yes ∧ e.fits check_2ea226a6781a_2.matter check_2ea226a6781a_2.basis = .yes ∧
      condition check_2ea226a6781a_2.mode e = true ∧ e.performed check_2ea226a6781a_2.basis check_2ea226a6781a_2.action = .yes :=
  documented_iff check_2ea226a6781a_2 e
example : tests check_2ea226a6781a_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第二十条（节选）　已参加社会养老保险的归侨职工，其养老保险金按照有关规定发放。
明确转引的办理依据及事项
-/
def check_a17c065ff8c9_20 : Rule :=
  ⟨"已参加社会养老保险的归侨职工，其养老保险金", "有关规定", "发放", .direct⟩
theorem rule_a17c065ff8c9_20 (e : Evidence) :
    documented check_a17c065ff8c9_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_a17c065ff8c9_20.matter = .yes ∧
      e.identified check_a17c065ff8c9_20.basis = .yes ∧ e.fits check_a17c065ff8c9_20.matter check_a17c065ff8c9_20.basis = .yes ∧
      condition check_a17c065ff8c9_20.mode e = true ∧ e.performed check_a17c065ff8c9_20.basis check_a17c065ff8c9_20.action = .yes :=
  documented_iff check_a17c065ff8c9_20 e
example : tests check_a17c065ff8c9_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十一条（节选）　湿地自然保护区的建立和管理按照国家和省有关规定执行。
明确转引的办理依据及事项
-/
def check_282842e0aa2d_21 : Rule :=
  ⟨"湿地自然保护区的建立和管理", "国家和省有关规定", "执行", .direct⟩
theorem rule_282842e0aa2d_21 (e : Evidence) :
    documented check_282842e0aa2d_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_282842e0aa2d_21.matter = .yes ∧
      e.identified check_282842e0aa2d_21.basis = .yes ∧ e.fits check_282842e0aa2d_21.matter check_282842e0aa2d_21.basis = .yes ∧
      condition check_282842e0aa2d_21.mode e = true ∧ e.performed check_282842e0aa2d_21.basis check_282842e0aa2d_21.action = .yes :=
  documented_iff check_282842e0aa2d_21 e
example : tests check_282842e0aa2d_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
