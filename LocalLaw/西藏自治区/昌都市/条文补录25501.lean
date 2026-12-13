import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第二十五条（节选）　凡调入或者调出本市的苗木、花卉、种子和其他繁殖材料，调运之前，应当按照国家、自治区和本市的有关规定
明示依据与义务适用事项
-/
def check_31bf17b1427c_25 : Rule :=
  ⟨"凡调入或者调出本市的苗木、花卉、种子和其他繁殖材料，调运之前，", "国家、自治区和本市的有关规定", "应当按照", .direct⟩
theorem rule_31bf17b1427c_25 (e : Evidence) :
    documented check_31bf17b1427c_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_31bf17b1427c_25.matter = .yes ∧
      e.identified check_31bf17b1427c_25.basis = .yes ∧ e.fits check_31bf17b1427c_25.matter check_31bf17b1427c_25.basis = .yes ∧
      condition check_31bf17b1427c_25.mode e = true ∧ e.performed check_31bf17b1427c_25.basis check_31bf17b1427c_25.action = .yes :=
  documented_iff check_31bf17b1427c_25 e
example : tests check_31bf17b1427c_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
