import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第三十条（节选）　本市主城区和主城区外的镇的建成区范围内的单位和个人，应当按照有关规定
明示依据与义务适用事项
-/
def check_6b5b02c7cf71_30 : Rule :=
  ⟨"本市主城区和主城区外的镇的建成区范围内的单位和个人，", "有关规定", "应当按照", .direct⟩
theorem rule_6b5b02c7cf71_30 (e : Evidence) :
    documented check_6b5b02c7cf71_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_6b5b02c7cf71_30.matter = .yes ∧
      e.identified check_6b5b02c7cf71_30.basis = .yes ∧ e.fits check_6b5b02c7cf71_30.matter check_6b5b02c7cf71_30.basis = .yes ∧
      condition check_6b5b02c7cf71_30.mode e = true ∧ e.performed check_6b5b02c7cf71_30.basis check_6b5b02c7cf71_30.action = .yes :=
  documented_iff check_6b5b02c7cf71_30 e
example : tests check_6b5b02c7cf71_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
