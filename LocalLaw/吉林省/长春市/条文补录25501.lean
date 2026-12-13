import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第十四条（节选）　危险物品的生产、经营、储存单位以及矿山、金属冶炼、建筑施工、道路运输、渔业生产等单位还应当依照有关法律、法规的规定
明示依据与义务适用事项
-/
def check_df78ac8642fc_14 : Rule :=
  ⟨"危险物品的生产、经营、储存单位以及矿山、金属冶炼、建筑施工、道路运输、渔业生产等单位还", "有关法律、法规的规定", "应当依照", .direct⟩
theorem rule_df78ac8642fc_14 (e : Evidence) :
    documented check_df78ac8642fc_14 e = true ↔ e.sameVersion = true ∧ e.inScope check_df78ac8642fc_14.matter = .yes ∧
      e.identified check_df78ac8642fc_14.basis = .yes ∧ e.fits check_df78ac8642fc_14.matter check_df78ac8642fc_14.basis = .yes ∧
      condition check_df78ac8642fc_14.mode e = true ∧ e.performed check_df78ac8642fc_14.basis check_df78ac8642fc_14.action = .yes :=
  documented_iff check_df78ac8642fc_14 e
example : tests check_df78ac8642fc_14 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
