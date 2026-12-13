import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第十条（节选）　综合档案馆应当按照有关规定
明示依据与义务适用事项
-/
def check_aeb66d2ed47f_10 : Rule :=
  ⟨"综合档案馆", "有关规定", "应当按照", .direct⟩
theorem rule_aeb66d2ed47f_10 (e : Evidence) :
    documented check_aeb66d2ed47f_10 e = true ↔ e.sameVersion = true ∧ e.inScope check_aeb66d2ed47f_10.matter = .yes ∧
      e.identified check_aeb66d2ed47f_10.basis = .yes ∧ e.fits check_aeb66d2ed47f_10.matter check_aeb66d2ed47f_10.basis = .yes ∧
      condition check_aeb66d2ed47f_10.mode e = true ∧ e.performed check_aeb66d2ed47f_10.basis check_aeb66d2ed47f_10.action = .yes :=
  documented_iff check_aeb66d2ed47f_10 e
example : tests check_aeb66d2ed47f_10 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
