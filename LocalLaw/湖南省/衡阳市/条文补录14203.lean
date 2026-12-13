import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《衡阳市城市道路挖掘施工管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019328725d3c7fcf
原文节选
第九条（节选）　各县（市）和南岳区的城市道路挖掘施工管理工作可以参照本规定执行。
参照依据与可比性记录
-/
def check_29b665f23472_9 : Rule :=
  ⟨"各县（市）和南岳区的城市道路挖掘施工管理工作可以", "本规定", "执行", .reference⟩
theorem rule_29b665f23472_9 (e : Evidence) :
    documented check_29b665f23472_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_29b665f23472_9.matter = .yes ∧
      e.identified check_29b665f23472_9.basis = .yes ∧ e.fits check_29b665f23472_9.matter check_29b665f23472_9.basis = .yes ∧
      condition check_29b665f23472_9.mode e = true ∧ e.performed check_29b665f23472_9.basis check_29b665f23472_9.action = .yes :=
  documented_iff check_29b665f23472_9 e
example : tests check_29b665f23472_9 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

end LocalLaw.Supplement
