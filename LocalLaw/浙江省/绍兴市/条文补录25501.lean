import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第十四条（节选）　养护人应当按照养护技术规范
明示依据与义务适用事项
-/
def check_f2245953167f_14 : Rule :=
  ⟨"养护人", "养护技术规范", "应当按照", .direct⟩
theorem rule_f2245953167f_14 (e : Evidence) :
    documented check_f2245953167f_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_f2245953167f_14.matter = .yes ∧
      e.identified check_f2245953167f_14.basis = .yes ∧ e.fits check_f2245953167f_14.matter check_f2245953167f_14.basis = .yes ∧
      condition check_f2245953167f_14.mode e = true ∧ e.performed check_f2245953167f_14.basis check_f2245953167f_14.action = .yes :=
  documented_iff check_f2245953167f_14 e
example : tests check_f2245953167f_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
