import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《果洛藏族自治州促进藏医药发展条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192703f13063a2f
原文节选
第四十九条（节选）　自治州人民政府可以依据本条例制定实施办法。
转引依据与办理记录
-/
def check_ce04c12af57f_49 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_ce04c12af57f_49 (e : Evidence) :
    documented check_ce04c12af57f_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce04c12af57f_49.matter = .yes ∧
      e.identified check_ce04c12af57f_49.basis = .yes ∧ e.fits check_ce04c12af57f_49.matter check_ce04c12af57f_49.basis = .yes ∧
      condition check_ce04c12af57f_49.mode e = true ∧ e.performed check_ce04c12af57f_49.basis check_ce04c12af57f_49.action = .yes :=
  documented_iff check_ce04c12af57f_49 e
example : tests check_ce04c12af57f_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
