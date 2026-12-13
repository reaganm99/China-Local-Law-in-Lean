import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第五条（节选）　县级以上人民政府应依据有关规定组织制定防洪规划。
转引依据与办理记录
-/
def check_79a6d7b4b86b_5 : Rule :=
  ⟨"县级以上人民政府应", "有关规定", "组织制定防洪规划", .direct⟩
theorem rule_79a6d7b4b86b_5 (e : Evidence) :
    documented check_79a6d7b4b86b_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_79a6d7b4b86b_5.matter = .yes ∧
      e.identified check_79a6d7b4b86b_5.basis = .yes ∧ e.fits check_79a6d7b4b86b_5.matter check_79a6d7b4b86b_5.basis = .yes ∧
      condition check_79a6d7b4b86b_5.mode e = true ∧ e.performed check_79a6d7b4b86b_5.basis check_79a6d7b4b86b_5.action = .yes :=
  documented_iff check_79a6d7b4b86b_5 e
example : tests check_79a6d7b4b86b_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
