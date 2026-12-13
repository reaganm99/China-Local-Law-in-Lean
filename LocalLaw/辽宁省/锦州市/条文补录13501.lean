import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《锦州市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf84e93c81f2f
原文节选
第三十条（节选）　违反本条例规定的行为，依照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_5de7790272c4_30 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_5de7790272c4_30 (e : Evidence) :
    documented check_5de7790272c4_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_5de7790272c4_30.matter = .yes ∧
      e.identified check_5de7790272c4_30.basis = .yes ∧ e.fits check_5de7790272c4_30.matter check_5de7790272c4_30.basis = .yes ∧
      condition check_5de7790272c4_30.mode e = true ∧ e.performed check_5de7790272c4_30.basis check_5de7790272c4_30.action = .yes :=
  documented_iff check_5de7790272c4_30 e
example : tests check_5de7790272c4_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
