import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第三十四条（节选）　公路养护应当按照国家和自治区人民政府交通主管部门规定
明示依据与义务适用事项
-/
def check_e82a8b2dd0b1_34 : Rule :=
  ⟨"公路养护", "国家和自治区人民政府交通主管部门规定", "应当按照", .direct⟩
theorem rule_e82a8b2dd0b1_34 (e : Evidence) :
    documented check_e82a8b2dd0b1_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_e82a8b2dd0b1_34.matter = .yes ∧
      e.identified check_e82a8b2dd0b1_34.basis = .yes ∧ e.fits check_e82a8b2dd0b1_34.matter check_e82a8b2dd0b1_34.basis = .yes ∧
      condition check_e82a8b2dd0b1_34.mode e = true ∧ e.performed check_e82a8b2dd0b1_34.basis check_e82a8b2dd0b1_34.action = .yes :=
  documented_iff check_e82a8b2dd0b1_34 e
example : tests check_e82a8b2dd0b1_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第六十四条（节选）　群防群治组织应当严格按照各自职责
明示依据与义务适用事项
-/
def check_80f33d97f99c_64 : Rule :=
  ⟨"群防群治组织", "各自职责", "应当严格按照", .direct⟩
theorem rule_80f33d97f99c_64 (e : Evidence) :
    documented check_80f33d97f99c_64 e = true ↔ e.sameVersion = true ∧ e.inScope check_80f33d97f99c_64.matter = .yes ∧
      e.identified check_80f33d97f99c_64.basis = .yes ∧ e.fits check_80f33d97f99c_64.matter check_80f33d97f99c_64.basis = .yes ∧
      condition check_80f33d97f99c_64.mode e = true ∧ e.performed check_80f33d97f99c_64.basis check_80f33d97f99c_64.action = .yes :=
  documented_iff check_80f33d97f99c_64 e
example : tests check_80f33d97f99c_64 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
