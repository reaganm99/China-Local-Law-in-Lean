import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第二十八条（节选）　农村公路养护工程按照每年不低于农村公路总里程5%的比例安排实施。
转引依据与办理记录
-/
def check_561d2a8daa56_28 : Rule :=
  ⟨"农村公路养护工程", "每年不低于农村公路总里程5%的比例", "安排实施", .direct⟩
theorem rule_561d2a8daa56_28 (e : Evidence) :
    documented check_561d2a8daa56_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_561d2a8daa56_28.matter = .yes ∧
      e.identified check_561d2a8daa56_28.basis = .yes ∧ e.fits check_561d2a8daa56_28.matter check_561d2a8daa56_28.basis = .yes ∧
      condition check_561d2a8daa56_28.mode e = true ∧ e.performed check_561d2a8daa56_28.basis check_561d2a8daa56_28.action = .yes :=
  documented_iff check_561d2a8daa56_28 e
example : tests check_561d2a8daa56_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
