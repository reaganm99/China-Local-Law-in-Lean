import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黄南藏族自治州平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01935343191a7af0
原文节选
第二十一条（节选）　学校、医院、商场、宗教场所等区域的管理或者运营单位，应当按照有关法律法规
明示依据与义务适用事项
-/
def check_f6c8d4063a37_21 : Rule :=
  ⟨"学校、医院、商场、宗教场所等区域的管理或者运营单位，", "有关法律法规", "应当按照", .direct⟩
theorem rule_f6c8d4063a37_21 (e : Evidence) :
    documented check_f6c8d4063a37_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_f6c8d4063a37_21.matter = .yes ∧
      e.identified check_f6c8d4063a37_21.basis = .yes ∧ e.fits check_f6c8d4063a37_21.matter check_f6c8d4063a37_21.basis = .yes ∧
      condition check_f6c8d4063a37_21.mode e = true ∧ e.performed check_f6c8d4063a37_21.basis check_f6c8d4063a37_21.action = .yes :=
  documented_iff check_f6c8d4063a37_21 e
example : tests check_f6c8d4063a37_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
