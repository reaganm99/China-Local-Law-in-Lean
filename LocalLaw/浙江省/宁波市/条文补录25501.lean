import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第二十六条（节选）　实施人工影响天气作业应当遵守国务院气象主管机构规定
明示的遵守事项与依据
-/
def check_8699ace607c4_26 : Rule :=
  ⟨"实施人工影响天气作业", "国务院气象主管机构规定", "应当遵守", .direct⟩
theorem rule_8699ace607c4_26 (e : Evidence) :
    documented check_8699ace607c4_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_8699ace607c4_26.matter = .yes ∧
      e.identified check_8699ace607c4_26.basis = .yes ∧ e.fits check_8699ace607c4_26.matter check_8699ace607c4_26.basis = .yes ∧
      condition check_8699ace607c4_26.mode e = true ∧ e.performed check_8699ace607c4_26.basis check_8699ace607c4_26.action = .yes :=
  documented_iff check_8699ace607c4_26 e
example : tests check_8699ace607c4_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
