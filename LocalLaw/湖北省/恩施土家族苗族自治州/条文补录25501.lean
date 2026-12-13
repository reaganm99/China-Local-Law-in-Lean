import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第十八条（节选）　对穿越饮用水水源保护区和保护范围的公路，公安、交通运输主管部门应当按照各自职责
明示依据与义务适用事项
-/
def check_ed6b243ef825_18 : Rule :=
  ⟨"对穿越饮用水水源保护区和保护范围的公路，公安、交通运输主管部门", "各自职责", "应当按照", .direct⟩
theorem rule_ed6b243ef825_18 (e : Evidence) :
    documented check_ed6b243ef825_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_ed6b243ef825_18.matter = .yes ∧
      e.identified check_ed6b243ef825_18.basis = .yes ∧ e.fits check_ed6b243ef825_18.matter check_ed6b243ef825_18.basis = .yes ∧
      condition check_ed6b243ef825_18.mode e = true ∧ e.performed check_ed6b243ef825_18.basis check_ed6b243ef825_18.action = .yes :=
  documented_iff check_ed6b243ef825_18 e
example : tests check_ed6b243ef825_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
