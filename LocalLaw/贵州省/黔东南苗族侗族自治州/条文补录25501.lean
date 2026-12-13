import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黔东南苗族侗族自治州隆里古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069d9e5c334ae
原文节选
第二十二条（节选）　建（构）筑物所有权人或者使用权人应当按照消防技术标准
明示依据与义务适用事项
-/
def check_7f70057ee054_22 : Rule :=
  ⟨"建（构）筑物所有权人或者使用权人", "消防技术标准", "应当按照", .direct⟩
theorem rule_7f70057ee054_22 (e : Evidence) :
    documented check_7f70057ee054_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_7f70057ee054_22.matter = .yes ∧
      e.identified check_7f70057ee054_22.basis = .yes ∧ e.fits check_7f70057ee054_22.matter check_7f70057ee054_22.basis = .yes ∧
      condition check_7f70057ee054_22.mode e = true ∧ e.performed check_7f70057ee054_22.basis check_7f70057ee054_22.action = .yes :=
  documented_iff check_7f70057ee054_22 e
example : tests check_7f70057ee054_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
