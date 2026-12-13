import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第九条（节选）　科学技术普及经费的投入，市本级财政按全市人口每人每年0.5元的标准安排；
明确转引的办理依据及事项
-/
def check_7aa0757f96b2_9 : Rule :=
  ⟨"科学技术普及经费的投入，市本级财政", "全市人口每人每年0.5元的标准", "安排", .direct⟩
theorem rule_7aa0757f96b2_9 (e : Evidence) :
    documented check_7aa0757f96b2_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_7aa0757f96b2_9.matter = .yes ∧
      e.identified check_7aa0757f96b2_9.basis = .yes ∧ e.fits check_7aa0757f96b2_9.matter check_7aa0757f96b2_9.basis = .yes ∧
      condition check_7aa0757f96b2_9.mode e = true ∧ e.performed check_7aa0757f96b2_9.basis check_7aa0757f96b2_9.action = .yes :=
  documented_iff check_7aa0757f96b2_9 e
example : tests check_7aa0757f96b2_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
