import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第三十五条（节选）　智能网联矿用车的应用主体应当按照国家和自治区有关规定
明示依据与义务适用事项
-/
def check_f34818534d4b_35 : Rule :=
  ⟨"智能网联矿用车的应用主体", "国家和自治区有关规定", "应当按照", .direct⟩
theorem rule_f34818534d4b_35 (e : Evidence) :
    documented check_f34818534d4b_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_f34818534d4b_35.matter = .yes ∧
      e.identified check_f34818534d4b_35.basis = .yes ∧ e.fits check_f34818534d4b_35.matter check_f34818534d4b_35.basis = .yes ∧
      condition check_f34818534d4b_35.mode e = true ∧ e.performed check_f34818534d4b_35.basis check_f34818534d4b_35.action = .yes :=
  documented_iff check_f34818534d4b_35 e
example : tests check_f34818534d4b_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
