import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第二十条（节选）　养犬人应当按照国家相关规定
明示依据与义务适用事项
-/
def check_95c68c1d4b17_20 : Rule :=
  ⟨"养犬人", "国家相关规定", "应当按照", .direct⟩
theorem rule_95c68c1d4b17_20 (e : Evidence) :
    documented check_95c68c1d4b17_20 e = true ↔ e.sameVersion = true ∧ e.inScope check_95c68c1d4b17_20.matter = .yes ∧
      e.identified check_95c68c1d4b17_20.basis = .yes ∧ e.fits check_95c68c1d4b17_20.matter check_95c68c1d4b17_20.basis = .yes ∧
      condition check_95c68c1d4b17_20.mode e = true ∧ e.performed check_95c68c1d4b17_20.basis check_95c68c1d4b17_20.action = .yes :=
  documented_iff check_95c68c1d4b17_20 e
example : tests check_95c68c1d4b17_20 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
