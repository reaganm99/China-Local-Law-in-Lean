import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《茂名市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20bad23de6f30
原文节选
第十八条（节选）　从事烟花爆竹道路运输的专用车辆应当符合危险货物运输车辆资质条件和国家有关危险货物运输安全规定
明确适用的标准或规范
-/
def check_e8afcb552413_18 : Rule :=
  ⟨"从事烟花爆竹道路运输的专用车辆", "危险货物运输车辆资质条件和国家有关危险货物运输安全规定", "应当符合", .direct⟩
theorem rule_e8afcb552413_18 (e : Evidence) :
    documented check_e8afcb552413_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_e8afcb552413_18.matter = .yes ∧
      e.identified check_e8afcb552413_18.basis = .yes ∧ e.fits check_e8afcb552413_18.matter check_e8afcb552413_18.basis = .yes ∧
      condition check_e8afcb552413_18.mode e = true ∧ e.performed check_e8afcb552413_18.basis check_e8afcb552413_18.action = .yes :=
  documented_iff check_e8afcb552413_18 e
example : tests check_e8afcb552413_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
