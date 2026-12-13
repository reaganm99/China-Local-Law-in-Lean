import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第四十条（节选）　古树名木的保护和管理依照《安徽省古树名木保护条例》和有关法律法规执行。
转引依据与办理记录
-/
def check_1f22c159645e_40 : Rule :=
  ⟨"古树名木的保护和管理", "《安徽省古树名木保护条例》和有关法律法规", "执行", .direct⟩
theorem rule_1f22c159645e_40 (e : Evidence) :
    documented check_1f22c159645e_40 e = true ↔ e.sameVersion = true ∧ e.inScope check_1f22c159645e_40.matter = .yes ∧
      e.identified check_1f22c159645e_40.basis = .yes ∧ e.fits check_1f22c159645e_40.matter check_1f22c159645e_40.basis = .yes ∧
      condition check_1f22c159645e_40.mode e = true ∧ e.performed check_1f22c159645e_40.basis check_1f22c159645e_40.action = .yes :=
  documented_iff check_1f22c159645e_40 e
example : tests check_1f22c159645e_40 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
