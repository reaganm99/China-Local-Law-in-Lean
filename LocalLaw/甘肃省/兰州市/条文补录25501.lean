import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《兰州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03dbcef3c49a3
原文节选
第四十八条（节选）　燃放烟花爆竹应当符合国家及省市的相关规定
明确适用的标准或规范
-/
def check_50618bb65177_48 : Rule :=
  ⟨"燃放烟花爆竹", "国家及省市的相关规定", "应当符合", .direct⟩
theorem rule_50618bb65177_48 (e : Evidence) :
    documented check_50618bb65177_48 e = true ↔ e.sameVersion = true ∧ e.inScope check_50618bb65177_48.matter = .yes ∧
      e.identified check_50618bb65177_48.basis = .yes ∧ e.fits check_50618bb65177_48.matter check_50618bb65177_48.basis = .yes ∧
      condition check_50618bb65177_48.mode e = true ∧ e.performed check_50618bb65177_48.basis check_50618bb65177_48.action = .yes :=
  documented_iff check_50618bb65177_48 e
example : tests check_50618bb65177_48 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《兰州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180b5cd9ce51c70
原文节选
第四十三条（节选）　轨道交通建设单位、运营单位应当按照消防管理、事故救援的有关规定
明示依据与义务适用事项
-/
def check_2472ad7ec116_43 : Rule :=
  ⟨"轨道交通建设单位、运营单位", "消防管理、事故救援的有关规定", "应当按照", .direct⟩
theorem rule_2472ad7ec116_43 (e : Evidence) :
    documented check_2472ad7ec116_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_2472ad7ec116_43.matter = .yes ∧
      e.identified check_2472ad7ec116_43.basis = .yes ∧ e.fits check_2472ad7ec116_43.matter check_2472ad7ec116_43.basis = .yes ∧
      condition check_2472ad7ec116_43.mode e = true ∧ e.performed check_2472ad7ec116_43.basis check_2472ad7ec116_43.action = .yes :=
  documented_iff check_2472ad7ec116_43 e
example : tests check_2472ad7ec116_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
