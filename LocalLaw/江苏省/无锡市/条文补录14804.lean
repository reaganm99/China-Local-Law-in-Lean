import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第三十三条（节选）　见义勇为致残人员符合享受工伤保险待遇条件的，按照工伤保险相关规定执行。
转引依据与办理记录
-/
def check_58f8394d5e5b_33 : Rule :=
  ⟨"见义勇为致残人员符合享受工伤保险待遇条件的，", "工伤保险相关规定", "执行", .direct⟩
theorem rule_58f8394d5e5b_33 (e : Evidence) :
    documented check_58f8394d5e5b_33 e = true ↔ e.sameVersion = true ∧ e.inScope check_58f8394d5e5b_33.matter = .yes ∧
      e.identified check_58f8394d5e5b_33.basis = .yes ∧ e.fits check_58f8394d5e5b_33.matter check_58f8394d5e5b_33.basis = .yes ∧
      condition check_58f8394d5e5b_33.mode e = true ∧ e.performed check_58f8394d5e5b_33.basis check_58f8394d5e5b_33.action = .yes :=
  documented_iff check_58f8394d5e5b_33 e
example : tests check_58f8394d5e5b_33 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
