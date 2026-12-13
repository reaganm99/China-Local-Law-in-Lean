import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆维吾尔自治区平原天然林保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511c4f97e2b32
原文节选
第十八条（节选）　在平原天然林地内放牧应当遵守森林保护有关法律、法规的规定
明示的遵守事项与依据
-/
def check_4bcab60e3e1d_18 : Rule :=
  ⟨"在平原天然林地内放牧", "森林保护有关法律、法规的规定", "应当遵守", .direct⟩
theorem rule_4bcab60e3e1d_18 (e : Evidence) :
    documented check_4bcab60e3e1d_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_4bcab60e3e1d_18.matter = .yes ∧
      e.identified check_4bcab60e3e1d_18.basis = .yes ∧ e.fits check_4bcab60e3e1d_18.matter check_4bcab60e3e1d_18.basis = .yes ∧
      condition check_4bcab60e3e1d_18.mode e = true ∧ e.performed check_4bcab60e3e1d_18.basis check_4bcab60e3e1d_18.action = .yes :=
  documented_iff check_4bcab60e3e1d_18 e
example : tests check_4bcab60e3e1d_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
