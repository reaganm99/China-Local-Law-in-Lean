import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第十八条（节选）　古堡所有人、管理使用人应当根据国家有关法律法规
明示依据与义务适用事项
-/
def check_ac4325271650_18 : Rule :=
  ⟨"古堡所有人、管理使用人", "国家有关法律法规", "应当根据", .direct⟩
theorem rule_ac4325271650_18 (e : Evidence) :
    documented check_ac4325271650_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_ac4325271650_18.matter = .yes ∧
      e.identified check_ac4325271650_18.basis = .yes ∧ e.fits check_ac4325271650_18.matter check_ac4325271650_18.basis = .yes ∧
      condition check_ac4325271650_18.mode e = true ∧ e.performed check_ac4325271650_18.basis check_ac4325271650_18.action = .yes :=
  documented_iff check_ac4325271650_18 e
example : tests check_ac4325271650_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
