import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《柳州市柳江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bab57eab4307e
原文节选
第二十三条（节选）　柳江流域生态环境保护范围内医疗卫生机构产生的污水，应当按照国家相关规定
明示依据与义务适用事项
-/
def check_ced97e37df00_23 : Rule :=
  ⟨"柳江流域生态环境保护范围内医疗卫生机构产生的污水，", "国家相关规定", "应当按照", .direct⟩
theorem rule_ced97e37df00_23 (e : Evidence) :
    documented check_ced97e37df00_23 e = true ↔ e.sameVersion = true ∧ e.inScope check_ced97e37df00_23.matter = .yes ∧
      e.identified check_ced97e37df00_23.basis = .yes ∧ e.fits check_ced97e37df00_23.matter check_ced97e37df00_23.basis = .yes ∧
      condition check_ced97e37df00_23.mode e = true ∧ e.performed check_ced97e37df00_23.basis check_ced97e37df00_23.action = .yes :=
  documented_iff check_ced97e37df00_23 e
example : tests check_ced97e37df00_23 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
