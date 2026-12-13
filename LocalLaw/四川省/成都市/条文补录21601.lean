import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第二十五条（节选）　免收门票的公园内举行临时性活动，可按价格行政管理部门批准的标准，收取门票。
明确转引的办理依据及事项
-/
def check_150ddaea0c1c_25 : Rule :=
  ⟨"免收门票的公园内举行临时性活动，可", "价格行政管理部门批准的标准", "收取门票", .direct⟩
theorem rule_150ddaea0c1c_25 (e : Evidence) :
    documented check_150ddaea0c1c_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_150ddaea0c1c_25.matter = .yes ∧
      e.identified check_150ddaea0c1c_25.basis = .yes ∧ e.fits check_150ddaea0c1c_25.matter check_150ddaea0c1c_25.basis = .yes ∧
      condition check_150ddaea0c1c_25.mode e = true ∧ e.performed check_150ddaea0c1c_25.basis check_150ddaea0c1c_25.action = .yes :=
  documented_iff check_150ddaea0c1c_25 e
example : tests check_150ddaea0c1c_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
