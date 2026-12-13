import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十三条（节选）　宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，依照法律和国家有关规定管理和使用；
明确转引的办理依据及事项
-/
def check_4bc68c1b298e_63 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所对依法占有的属于国家、集体所有的财产，", "法律和国家有关规定", "管理和使用", .direct⟩
theorem rule_4bc68c1b298e_63 (e : Evidence) :
    documented check_4bc68c1b298e_63 e = true ↔ e.sameVersion = true ∧ e.inScope check_4bc68c1b298e_63.matter = .yes ∧
      e.identified check_4bc68c1b298e_63.basis = .yes ∧ e.fits check_4bc68c1b298e_63.matter check_4bc68c1b298e_63.basis = .yes ∧
      condition check_4bc68c1b298e_63.mode e = true ∧ e.performed check_4bc68c1b298e_63.basis check_4bc68c1b298e_63.action = .yes :=
  documented_iff check_4bc68c1b298e_63 e
example : tests check_4bc68c1b298e_63 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
