import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第十六条（节选）　对在中医药传承创新发展中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_570e1d1c54eb_16 : Rule :=
  ⟨"对在中医药传承创新发展中做出突出贡献的组织和个人，", "国家有关规定", "给予表彰、奖励", .direct⟩
theorem rule_570e1d1c54eb_16 (e : Evidence) :
    documented check_570e1d1c54eb_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_570e1d1c54eb_16.matter = .yes ∧
      e.identified check_570e1d1c54eb_16.basis = .yes ∧ e.fits check_570e1d1c54eb_16.matter check_570e1d1c54eb_16.basis = .yes ∧
      condition check_570e1d1c54eb_16.mode e = true ∧ e.performed check_570e1d1c54eb_16.basis check_570e1d1c54eb_16.action = .yes :=
  documented_iff check_570e1d1c54eb_16 e
example : tests check_570e1d1c54eb_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
