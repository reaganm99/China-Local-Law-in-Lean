import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第三十八条（节选）　各级人民政府及相关部门接到生产安全事故报告后，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_6bddf5aebdfd_38 : Rule :=
  ⟨"各级人民政府及相关部门接到生产安全事故报告后，", "国家有关规定", "应当按照", .direct⟩
theorem rule_6bddf5aebdfd_38 (e : Evidence) :
    documented check_6bddf5aebdfd_38 e = true ↔ e.sameVersion = true ∧ e.inScope check_6bddf5aebdfd_38.matter = .yes ∧
      e.identified check_6bddf5aebdfd_38.basis = .yes ∧ e.fits check_6bddf5aebdfd_38.matter check_6bddf5aebdfd_38.basis = .yes ∧
      condition check_6bddf5aebdfd_38.mode e = true ∧ e.performed check_6bddf5aebdfd_38.basis check_6bddf5aebdfd_38.action = .yes :=
  documented_iff check_6bddf5aebdfd_38 e
example : tests check_6bddf5aebdfd_38 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
