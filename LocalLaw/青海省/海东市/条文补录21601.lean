import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十七条（节选）　对从事品种选育、制种的企业按照有关规定给予项目和资金扶持。
明确转引的办理依据及事项
-/
def check_edde271e7cee_27 : Rule :=
  ⟨"对从事品种选育、制种的企业", "有关规定", "给予项目和资金扶持", .direct⟩
theorem rule_edde271e7cee_27 (e : Evidence) :
    documented check_edde271e7cee_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_edde271e7cee_27.matter = .yes ∧
      e.identified check_edde271e7cee_27.basis = .yes ∧ e.fits check_edde271e7cee_27.matter check_edde271e7cee_27.basis = .yes ∧
      condition check_edde271e7cee_27.mode e = true ∧ e.performed check_edde271e7cee_27.basis check_edde271e7cee_27.action = .yes :=
  documented_iff check_edde271e7cee_27 e
example : tests check_edde271e7cee_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
