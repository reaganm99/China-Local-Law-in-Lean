import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《商洛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882903facf24f0
原文节选
第二十五条（节选）　从事犬只饲养、经营的单位或个人，应当按照国家相关规定
明示依据与义务适用事项
-/
def check_2c9f7054c36e_25 : Rule :=
  ⟨"从事犬只饲养、经营的单位或个人，", "国家相关规定", "应当按照", .direct⟩
theorem rule_2c9f7054c36e_25 (e : Evidence) :
    documented check_2c9f7054c36e_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_2c9f7054c36e_25.matter = .yes ∧
      e.identified check_2c9f7054c36e_25.basis = .yes ∧ e.fits check_2c9f7054c36e_25.matter check_2c9f7054c36e_25.basis = .yes ∧
      condition check_2c9f7054c36e_25.mode e = true ∧ e.performed check_2c9f7054c36e_25.basis check_2c9f7054c36e_25.action = .yes :=
  documented_iff check_2c9f7054c36e_25 e
example : tests check_2c9f7054c36e_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
