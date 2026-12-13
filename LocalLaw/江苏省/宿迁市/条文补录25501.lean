import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第二十二条（节选）　农村公路养护应当符合国家和省规定
明确适用的标准或规范
-/
def check_0bdce701464a_22 : Rule :=
  ⟨"农村公路养护", "国家和省规定", "应当符合", .direct⟩
theorem rule_0bdce701464a_22 (e : Evidence) :
    documented check_0bdce701464a_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_0bdce701464a_22.matter = .yes ∧
      e.identified check_0bdce701464a_22.basis = .yes ∧ e.fits check_0bdce701464a_22.matter check_0bdce701464a_22.basis = .yes ∧
      condition check_0bdce701464a_22.mode e = true ∧ e.performed check_0bdce701464a_22.basis check_0bdce701464a_22.action = .yes :=
  documented_iff check_0bdce701464a_22 e
example : tests check_0bdce701464a_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
