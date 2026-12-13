import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《东营市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceeab7016
原文节选
第二十六条（节选）　从事犬只经营、诊疗活动的，应当符合国家规定
明确适用的标准或规范
-/
def check_9ef7b94ca5c5_26 : Rule :=
  ⟨"从事犬只经营、诊疗活动的，", "国家规定", "应当符合", .direct⟩
theorem rule_9ef7b94ca5c5_26 (e : Evidence) :
    documented check_9ef7b94ca5c5_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_9ef7b94ca5c5_26.matter = .yes ∧
      e.identified check_9ef7b94ca5c5_26.basis = .yes ∧ e.fits check_9ef7b94ca5c5_26.matter check_9ef7b94ca5c5_26.basis = .yes ∧
      condition check_9ef7b94ca5c5_26.mode e = true ∧ e.performed check_9ef7b94ca5c5_26.basis check_9ef7b94ca5c5_26.action = .yes :=
  documented_iff check_9ef7b94ca5c5_26 e
example : tests check_9ef7b94ca5c5_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
