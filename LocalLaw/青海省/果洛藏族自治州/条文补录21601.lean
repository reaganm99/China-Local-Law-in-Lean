import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第六条（节选）　州、县人民政府对在促进藏医药事业发展中作出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明确转引的办理依据及事项
-/
def check_ce04c12af57f_6 : Rule :=
  ⟨"州、县人民政府对在促进藏医药事业发展中作出突出贡献的组织和个人，", "有关规定", "给予表彰、奖励", .direct⟩
theorem rule_ce04c12af57f_6 (e : Evidence) :
    documented check_ce04c12af57f_6 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce04c12af57f_6.matter = .yes ∧
      e.identified check_ce04c12af57f_6.basis = .yes ∧ e.fits check_ce04c12af57f_6.matter check_ce04c12af57f_6.basis = .yes ∧
      condition check_ce04c12af57f_6.mode e = true ∧ e.performed check_ce04c12af57f_6.basis check_ce04c12af57f_6.action = .yes :=
  documented_iff check_ce04c12af57f_6 e
example : tests check_ce04c12af57f_6 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
