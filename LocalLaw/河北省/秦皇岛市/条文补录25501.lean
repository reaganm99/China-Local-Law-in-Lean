import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《秦皇岛市沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019169adc44c371d
原文节选
第三条（节选）　自然保护区、风景名胜区、森林公园、湿地公园等各类保护地内沿海防护林的保护，应当同时符合各类保护地的有关法律、法规
明确适用的标准或规范
-/
def check_ca4279ab4aa8_3 : Rule :=
  ⟨"自然保护区、风景名胜区、森林公园、湿地公园等各类保护地内沿海防护林的保护，", "各类保护地的有关法律、法规", "应当同时符合", .direct⟩
theorem rule_ca4279ab4aa8_3 (e : Evidence) :
    documented check_ca4279ab4aa8_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_ca4279ab4aa8_3.matter = .yes ∧
      e.identified check_ca4279ab4aa8_3.basis = .yes ∧ e.fits check_ca4279ab4aa8_3.matter check_ca4279ab4aa8_3.basis = .yes ∧
      condition check_ca4279ab4aa8_3.mode e = true ∧ e.performed check_ca4279ab4aa8_3.basis check_ca4279ab4aa8_3.action = .yes :=
  documented_iff check_ca4279ab4aa8_3 e
example : tests check_ca4279ab4aa8_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
