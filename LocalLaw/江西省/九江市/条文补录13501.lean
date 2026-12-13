import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第五十八条（节选）　市人民政府规章的备案和审查，依照相关法律、法规执行。
转引依据与办理记录
-/
def check_ea03e2b1a720_58 : Rule :=
  ⟨"市人民政府规章的备案和审查，", "相关法律、法规", "执行", .direct⟩
theorem rule_ea03e2b1a720_58 (e : Evidence) :
    documented check_ea03e2b1a720_58 e = true ↔ e.sameVersion = true ∧ e.inScope check_ea03e2b1a720_58.matter = .yes ∧
      e.identified check_ea03e2b1a720_58.basis = .yes ∧ e.fits check_ea03e2b1a720_58.matter check_ea03e2b1a720_58.basis = .yes ∧
      condition check_ea03e2b1a720_58.mode e = true ∧ e.performed check_ea03e2b1a720_58.basis check_ea03e2b1a720_58.action = .yes :=
  documented_iff check_ea03e2b1a720_58 e
example : tests check_ea03e2b1a720_58 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
