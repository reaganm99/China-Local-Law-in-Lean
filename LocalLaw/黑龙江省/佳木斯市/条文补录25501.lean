import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第十七条（节选）　城市绿化工程施工前，建设单位应当按照国家有关规定
明示依据与义务适用事项
-/
def check_ef3f9f89286a_17 : Rule :=
  ⟨"城市绿化工程施工前，建设单位", "国家有关规定", "应当按照", .direct⟩
theorem rule_ef3f9f89286a_17 (e : Evidence) :
    documented check_ef3f9f89286a_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_ef3f9f89286a_17.matter = .yes ∧
      e.identified check_ef3f9f89286a_17.basis = .yes ∧ e.fits check_ef3f9f89286a_17.matter check_ef3f9f89286a_17.basis = .yes ∧
      condition check_ef3f9f89286a_17.mode e = true ∧ e.performed check_ef3f9f89286a_17.basis check_ef3f9f89286a_17.action = .yes :=
  documented_iff check_ef3f9f89286a_17 e
example : tests check_ef3f9f89286a_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
