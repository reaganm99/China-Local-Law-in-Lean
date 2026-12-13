import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第八条（节选）　林地所有权和使用权发生争议，按照《森林法》及其他有关法律、法规和规章的规定处理。
转引依据与办理记录
-/
def check_c5379a1fe1a7_8 : Rule :=
  ⟨"林地所有权和使用权发生争议，", "《森林法》及其他有关法律、法规和规章的规定", "处理", .direct⟩
theorem rule_c5379a1fe1a7_8 (e : Evidence) :
    documented check_c5379a1fe1a7_8 e = true ↔ e.sameVersion = true ∧ e.inScope check_c5379a1fe1a7_8.matter = .yes ∧
      e.identified check_c5379a1fe1a7_8.basis = .yes ∧ e.fits check_c5379a1fe1a7_8.matter check_c5379a1fe1a7_8.basis = .yes ∧
      condition check_c5379a1fe1a7_8.mode e = true ∧ e.performed check_c5379a1fe1a7_8.basis check_c5379a1fe1a7_8.action = .yes :=
  documented_iff check_c5379a1fe1a7_8 e
example : tests check_c5379a1fe1a7_8 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
