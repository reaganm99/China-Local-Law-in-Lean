import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《山东省规范海洋渔业船舶捕捞规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec7d2d0b0662
原文节选
第十条（节选）　相关设区的市可以根据本规定，制定具体管理办法。
转引依据与办理记录
-/
def check_a49f40e50ea7_10 : Rule :=
  ⟨"相关设区的市可以", "本规定", "制定具体管理办法", .direct⟩
theorem rule_a49f40e50ea7_10 (e : Evidence) :
    documented check_a49f40e50ea7_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_a49f40e50ea7_10.matter = .yes ∧
      e.identified check_a49f40e50ea7_10.basis = .yes ∧ e.fits check_a49f40e50ea7_10.matter check_a49f40e50ea7_10.basis = .yes ∧
      condition check_a49f40e50ea7_10.mode e = true ∧ e.performed check_a49f40e50ea7_10.basis check_a49f40e50ea7_10.action = .yes :=
  documented_iff check_a49f40e50ea7_10 e
example : tests check_a49f40e50ea7_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
