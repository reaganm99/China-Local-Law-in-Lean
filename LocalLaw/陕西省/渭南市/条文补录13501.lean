import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《渭南市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd66a6de53554
原文节选
第三十一条（节选）　本条例对湿地保护未作规定的，按照相关法律法规执行。
补充转引与本地空缺记录
-/
def check_fa2fa2b150d9_31 : Rule :=
  ⟨"本条例对湿地保护未作规定的，", "相关法律法规", "执行", .gap⟩
theorem rule_fa2fa2b150d9_31 (e : Evidence) :
    documented check_fa2fa2b150d9_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_fa2fa2b150d9_31.matter = .yes ∧
      e.identified check_fa2fa2b150d9_31.basis = .yes ∧ e.fits check_fa2fa2b150d9_31.matter check_fa2fa2b150d9_31.basis = .yes ∧
      condition check_fa2fa2b150d9_31.mode e = true ∧ e.performed check_fa2fa2b150d9_31.basis check_fa2fa2b150d9_31.action = .yes :=
  documented_iff check_fa2fa2b150d9_31 e
example : tests check_fa2fa2b150d9_31 =
    [true, false, false, false, false, false, false, false, false, true, true] := by rfl

end LocalLaw.Supplement
