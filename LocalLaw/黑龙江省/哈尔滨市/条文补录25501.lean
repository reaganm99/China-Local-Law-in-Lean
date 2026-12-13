import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第三十七条（节选）　城市轨道交通经营单位是城市轨道交通建设、运营安全的责任主体，应当按照有关规定
明示依据与义务适用事项
-/
def check_8bb90a4ad258_37 : Rule :=
  ⟨"城市轨道交通经营单位是城市轨道交通建设、运营安全的责任主体，", "有关规定", "应当按照", .direct⟩
theorem rule_8bb90a4ad258_37 (e : Evidence) :
    documented check_8bb90a4ad258_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_8bb90a4ad258_37.matter = .yes ∧
      e.identified check_8bb90a4ad258_37.basis = .yes ∧ e.fits check_8bb90a4ad258_37.matter check_8bb90a4ad258_37.basis = .yes ∧
      condition check_8bb90a4ad258_37.mode e = true ∧ e.performed check_8bb90a4ad258_37.basis check_8bb90a4ad258_37.action = .yes :=
  documented_iff check_8bb90a4ad258_37 e
example : tests check_8bb90a4ad258_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
