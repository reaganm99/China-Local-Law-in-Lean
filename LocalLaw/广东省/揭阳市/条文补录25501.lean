import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第十一条（节选）　在禁止燃放烟花爆竹的区域和场所之外，燃放烟花爆竹应当符合国家标准
明确适用的标准或规范
-/
def check_8d1266d5c659_11 : Rule :=
  ⟨"在禁止燃放烟花爆竹的区域和场所之外，燃放烟花爆竹", "国家标准", "应当符合", .direct⟩
theorem rule_8d1266d5c659_11 (e : Evidence) :
    documented check_8d1266d5c659_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_8d1266d5c659_11.matter = .yes ∧
      e.identified check_8d1266d5c659_11.basis = .yes ∧ e.fits check_8d1266d5c659_11.matter check_8d1266d5c659_11.basis = .yes ∧
      condition check_8d1266d5c659_11.mode e = true ∧ e.performed check_8d1266d5c659_11.basis check_8d1266d5c659_11.action = .yes :=
  documented_iff check_8d1266d5c659_11 e
example : tests check_8d1266d5c659_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
