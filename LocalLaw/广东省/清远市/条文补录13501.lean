import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第二十条（节选）　备用饮用水源保护区的水质保护参照饮用水源保护区的水质保护标准执行。
参照依据与可比性记录
-/
def check_7cddae4f5473_20 : Rule :=
  ⟨"备用饮用水源保护区的水质保护", "饮用水源保护区的水质保护标准", "执行", .reference⟩
theorem rule_7cddae4f5473_20 (e : Evidence) :
    documented check_7cddae4f5473_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_7cddae4f5473_20.matter = .yes ∧
      e.identified check_7cddae4f5473_20.basis = .yes ∧ e.fits check_7cddae4f5473_20.matter check_7cddae4f5473_20.basis = .yes ∧
      condition check_7cddae4f5473_20.mode e = true ∧ e.performed check_7cddae4f5473_20.basis check_7cddae4f5473_20.action = .yes :=
  documented_iff check_7cddae4f5473_20 e
example : tests check_7cddae4f5473_20 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
