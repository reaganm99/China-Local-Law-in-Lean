import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《乌鲁木齐市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a3346613fdc
原文节选
第二十七条（节选）　进入管廊施工、巡检、维修的从业人员应当严格遵守安全生产规章
明示的遵守事项与依据
-/
def check_34e5a026d9a4_27 : Rule :=
  ⟨"进入管廊施工、巡检、维修的从业人员", "安全生产规章", "应当严格遵守", .direct⟩
theorem rule_34e5a026d9a4_27 (e : Evidence) :
    documented check_34e5a026d9a4_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_34e5a026d9a4_27.matter = .yes ∧
      e.identified check_34e5a026d9a4_27.basis = .yes ∧ e.fits check_34e5a026d9a4_27.matter check_34e5a026d9a4_27.basis = .yes ∧
      condition check_34e5a026d9a4_27.mode e = true ∧ e.performed check_34e5a026d9a4_27.basis check_34e5a026d9a4_27.action = .yes :=
  documented_iff check_34e5a026d9a4_27 e
example : tests check_34e5a026d9a4_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
