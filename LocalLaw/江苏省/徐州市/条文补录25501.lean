import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《徐州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186580042cd67e9
原文节选
第二十条（节选）　从事犬只养殖、寄养、培训、美容、诊疗等经营服务活动，应当符合有关法律、法规
明确适用的标准或规范
-/
def check_eec5fca10179_20 : Rule :=
  ⟨"从事犬只养殖、寄养、培训、美容、诊疗等经营服务活动，", "有关法律、法规", "应当符合", .direct⟩
theorem rule_eec5fca10179_20 (e : Evidence) :
    documented check_eec5fca10179_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_eec5fca10179_20.matter = .yes ∧
      e.identified check_eec5fca10179_20.basis = .yes ∧ e.fits check_eec5fca10179_20.matter check_eec5fca10179_20.basis = .yes ∧
      condition check_eec5fca10179_20.mode e = true ∧ e.performed check_eec5fca10179_20.basis check_eec5fca10179_20.action = .yes :=
  documented_iff check_eec5fca10179_20 e
example : tests check_eec5fca10179_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
