import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第十二条（节选）　养老服务设施应当符合国家和省规定
明确适用的标准或规范
-/
def check_027ede070cb1_12 : Rule :=
  ⟨"养老服务设施", "国家和省规定", "应当符合", .direct⟩
theorem rule_027ede070cb1_12 (e : Evidence) :
    documented check_027ede070cb1_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_027ede070cb1_12.matter = .yes ∧
      e.identified check_027ede070cb1_12.basis = .yes ∧ e.fits check_027ede070cb1_12.matter check_027ede070cb1_12.basis = .yes ∧
      condition check_027ede070cb1_12.mode e = true ∧ e.performed check_027ede070cb1_12.basis check_027ede070cb1_12.action = .yes :=
  documented_iff check_027ede070cb1_12 e
example : tests check_027ede070cb1_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第十七条（节选）　施工单位应当按照施工图设计文件和民用建筑节能施工技术规范
明示依据与义务适用事项
-/
def check_9dc7230bb69a_17 : Rule :=
  ⟨"施工单位", "施工图设计文件和民用建筑节能施工技术规范", "应当按照", .direct⟩
theorem rule_9dc7230bb69a_17 (e : Evidence) :
    documented check_9dc7230bb69a_17 e = true ↔ e.sameVersion = true ∧ e.inScope check_9dc7230bb69a_17.matter = .yes ∧
      e.identified check_9dc7230bb69a_17.basis = .yes ∧ e.fits check_9dc7230bb69a_17.matter check_9dc7230bb69a_17.basis = .yes ∧
      condition check_9dc7230bb69a_17.mode e = true ∧ e.performed check_9dc7230bb69a_17.basis check_9dc7230bb69a_17.action = .yes :=
  documented_iff check_9dc7230bb69a_17 e
example : tests check_9dc7230bb69a_17 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
