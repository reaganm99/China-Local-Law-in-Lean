import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第十九条（节选）　修复或者更换后，继续按照热计量收费标准收费。
转引依据与办理记录
-/
def check_80c65d310abd_19 : Rule :=
  ⟨"修复或者更换后，继续", "热计量收费标准", "收费", .direct⟩
theorem rule_80c65d310abd_19 (e : Evidence) :
    documented check_80c65d310abd_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_80c65d310abd_19.matter = .yes ∧
      e.identified check_80c65d310abd_19.basis = .yes ∧ e.fits check_80c65d310abd_19.matter check_80c65d310abd_19.basis = .yes ∧
      condition check_80c65d310abd_19.mode e = true ∧ e.performed check_80c65d310abd_19.basis check_80c65d310abd_19.action = .yes :=
  documented_iff check_80c65d310abd_19 e
example : tests check_80c65d310abd_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
