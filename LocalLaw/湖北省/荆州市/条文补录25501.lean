import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《荆州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0475974670378
原文节选
第二十七条（节选）　饲养犬只的单位和个人，应当依照国家和省、市相关规定
明示依据与义务适用事项
-/
def check_7050ce6b1e91_27 : Rule :=
  ⟨"饲养犬只的单位和个人，", "国家和省、市相关规定", "应当依照", .direct⟩
theorem rule_7050ce6b1e91_27 (e : Evidence) :
    documented check_7050ce6b1e91_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_7050ce6b1e91_27.matter = .yes ∧
      e.identified check_7050ce6b1e91_27.basis = .yes ∧ e.fits check_7050ce6b1e91_27.matter check_7050ce6b1e91_27.basis = .yes ∧
      condition check_7050ce6b1e91_27.mode e = true ∧ e.performed check_7050ce6b1e91_27.basis check_7050ce6b1e91_27.action = .yes :=
  documented_iff check_7050ce6b1e91_27 e
example : tests check_7050ce6b1e91_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
