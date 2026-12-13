import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《湘西土家族苗族自治州边城历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692d48b201692e37ae3500d9
原文节选
第十九条（节选）　花垣县人民政府应当按照有关法律法规
明示依据与义务适用事项
-/
def check_175780ba3bc3_19 : Rule :=
  ⟨"花垣县人民政府", "有关法律法规", "应当按照", .direct⟩
theorem rule_175780ba3bc3_19 (e : Evidence) :
    documented check_175780ba3bc3_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_175780ba3bc3_19.matter = .yes ∧
      e.identified check_175780ba3bc3_19.basis = .yes ∧ e.fits check_175780ba3bc3_19.matter check_175780ba3bc3_19.basis = .yes ∧
      condition check_175780ba3bc3_19.mode e = true ∧ e.performed check_175780ba3bc3_19.basis check_175780ba3bc3_19.action = .yes :=
  documented_iff check_175780ba3bc3_19 e
example : tests check_175780ba3bc3_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
