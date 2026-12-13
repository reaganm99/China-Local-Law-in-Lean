import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《衡水市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b4ebb614cd
原文节选
第二十八条（节选）　电梯检验、检测机构应当依法经过核准，从事检验、检测的人员应当按照规定取得相应资格。
明确转引的办理依据及事项
-/
def check_3c3275fb22f5_28 : Rule :=
  ⟨"电梯检验、检测机构应当依法经过核准，从事检验、检测的人员应当", "照规定", "取得相应资格", .direct⟩
theorem rule_3c3275fb22f5_28 (e : Evidence) :
    documented check_3c3275fb22f5_28 e = true ↔ e.sameVersion = true ∧ e.inScope check_3c3275fb22f5_28.matter = .yes ∧
      e.identified check_3c3275fb22f5_28.basis = .yes ∧ e.fits check_3c3275fb22f5_28.matter check_3c3275fb22f5_28.basis = .yes ∧
      condition check_3c3275fb22f5_28.mode e = true ∧ e.performed check_3c3275fb22f5_28.basis check_3c3275fb22f5_28.action = .yes :=
  documented_iff check_3c3275fb22f5_28 e
example : tests check_3c3275fb22f5_28 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
