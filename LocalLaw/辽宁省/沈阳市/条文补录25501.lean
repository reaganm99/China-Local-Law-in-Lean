import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《沈阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
原文节选
第三十六条（节选）　对绿化植物进行有害生物防治，应当遵守有关法律、法规的规定
明示的遵守事项与依据
-/
def check_a1efe5e31b9a_36 : Rule :=
  ⟨"对绿化植物进行有害生物防治，", "有关法律、法规的规定", "应当遵守", .direct⟩
theorem rule_a1efe5e31b9a_36 (e : Evidence) :
    documented check_a1efe5e31b9a_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_a1efe5e31b9a_36.matter = .yes ∧
      e.identified check_a1efe5e31b9a_36.basis = .yes ∧ e.fits check_a1efe5e31b9a_36.matter check_a1efe5e31b9a_36.basis = .yes ∧
      condition check_a1efe5e31b9a_36.mode e = true ∧ e.performed check_a1efe5e31b9a_36.basis check_a1efe5e31b9a_36.action = .yes :=
  documented_iff check_a1efe5e31b9a_36 e
example : tests check_a1efe5e31b9a_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
