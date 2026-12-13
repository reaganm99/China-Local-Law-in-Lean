import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《自贡市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1538d190a35fc
原文节选
第三十四条（节选）　建设、施工、工程监理单位应当按照法律、法规的规定
明示依据与义务适用事项
-/
def check_873902405857_34 : Rule :=
  ⟨"建设、施工、工程监理单位", "法律、法规的规定", "应当按照", .direct⟩
theorem rule_873902405857_34 (e : Evidence) :
    documented check_873902405857_34 e = true ↔ e.sameVersion = true ∧ e.inScope check_873902405857_34.matter = .yes ∧
      e.identified check_873902405857_34.basis = .yes ∧ e.fits check_873902405857_34.matter check_873902405857_34.basis = .yes ∧
      condition check_873902405857_34.mode e = true ∧ e.performed check_873902405857_34.basis check_873902405857_34.action = .yes :=
  documented_iff check_873902405857_34 e
example : tests check_873902405857_34 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
