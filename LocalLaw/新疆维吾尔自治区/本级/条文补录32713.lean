import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《新疆维吾尔自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9ccb2ec3514
原文节选
第十五条（节选）　县级以上人民政府绿化委员会办事机构筹集的义务植树绿化资金，应当按照非税收入管理规定
明示依据与义务适用事项
-/
def check_0c077ca88687_15 : Rule :=
  ⟨"县级以上人民政府绿化委员会办事机构筹集的义务植树绿化资金，", "非税收入管理规定", "应当按照", .direct⟩
theorem rule_0c077ca88687_15 (e : Evidence) :
    documented check_0c077ca88687_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_0c077ca88687_15.matter = .yes ∧
      e.identified check_0c077ca88687_15.basis = .yes ∧ e.fits check_0c077ca88687_15.matter check_0c077ca88687_15.basis = .yes ∧
      condition check_0c077ca88687_15.mode e = true ∧ e.performed check_0c077ca88687_15.basis check_0c077ca88687_15.action = .yes :=
  documented_iff check_0c077ca88687_15 e
example : tests check_0c077ca88687_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
