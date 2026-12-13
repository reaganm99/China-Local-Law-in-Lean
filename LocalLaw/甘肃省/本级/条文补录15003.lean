import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第十八条（节选）　农村居民利用太阳能供水供热或者购买高效低排节能炉具的，按照国家和本省有关规定享受优惠政策。
转引依据与办理记录
-/
def check_81a17cc5c82d_18 : Rule :=
  ⟨"农村居民利用太阳能供水供热或者购买高效低排节能炉具的，", "国家和本省有关规定", "享受优惠政策", .direct⟩
theorem rule_81a17cc5c82d_18 (e : Evidence) :
    documented check_81a17cc5c82d_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_81a17cc5c82d_18.matter = .yes ∧
      e.identified check_81a17cc5c82d_18.basis = .yes ∧ e.fits check_81a17cc5c82d_18.matter check_81a17cc5c82d_18.basis = .yes ∧
      condition check_81a17cc5c82d_18.mode e = true ∧ e.performed check_81a17cc5c82d_18.basis check_81a17cc5c82d_18.action = .yes :=
  documented_iff check_81a17cc5c82d_18 e
example : tests check_81a17cc5c82d_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
