import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《杭州市限制养犬规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cabaa1be9
原文节选
第二十三条（节选）　各县（市）的犬类管理，可以参照本规定执行。
参照依据与可比性记录
-/
def check_f08faaa45063_23 : Rule :=
  ⟨"各县（市）的犬类管理，可以", "本规定", "执行", .reference⟩
theorem rule_f08faaa45063_23 (e : Evidence) :
    documented check_f08faaa45063_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_f08faaa45063_23.matter = .yes ∧
      e.identified check_f08faaa45063_23.basis = .yes ∧ e.fits check_f08faaa45063_23.matter check_f08faaa45063_23.basis = .yes ∧
      condition check_f08faaa45063_23.mode e = true ∧ e.performed check_f08faaa45063_23.basis check_f08faaa45063_23.action = .yes :=
  documented_iff check_f08faaa45063_23 e
example : tests check_f08faaa45063_23 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
