import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《沧州市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac822c1c21987
原文节选
第七条（节选）　应急管理、生态环境、市场监管、城市管理、行政审批、民政、气象、住建、教育等部门应当依照各自职责
明示依据与义务适用事项
-/
def check_5e5745a157e6_7 : Rule :=
  ⟨"应急管理、生态环境、市场监管、城市管理、行政审批、民政、气象、住建、教育等部门", "各自职责", "应当依照", .direct⟩
theorem rule_5e5745a157e6_7 (e : Evidence) :
    documented check_5e5745a157e6_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_5e5745a157e6_7.matter = .yes ∧
      e.identified check_5e5745a157e6_7.basis = .yes ∧ e.fits check_5e5745a157e6_7.matter check_5e5745a157e6_7.basis = .yes ∧
      condition check_5e5745a157e6_7.mode e = true ∧ e.performed check_5e5745a157e6_7.basis check_5e5745a157e6_7.action = .yes :=
  documented_iff check_5e5745a157e6_7 e
example : tests check_5e5745a157e6_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
