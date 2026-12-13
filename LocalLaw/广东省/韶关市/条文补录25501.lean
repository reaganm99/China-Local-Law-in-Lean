import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《韶关市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcac7b1585aa1
原文节选
第二十一条（节选）　因城市绿地建设引进国（境）外植物品种的，应当按照国家有关规定
明示依据与义务适用事项
-/
def check_381d4f5ef043_21 : Rule :=
  ⟨"因城市绿地建设引进国（境）外植物品种的，", "国家有关规定", "应当按照", .direct⟩
theorem rule_381d4f5ef043_21 (e : Evidence) :
    documented check_381d4f5ef043_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_381d4f5ef043_21.matter = .yes ∧
      e.identified check_381d4f5ef043_21.basis = .yes ∧ e.fits check_381d4f5ef043_21.matter check_381d4f5ef043_21.basis = .yes ∧
      condition check_381d4f5ef043_21.mode e = true ∧ e.performed check_381d4f5ef043_21.basis check_381d4f5ef043_21.action = .yes :=
  documented_iff check_381d4f5ef043_21 e
example : tests check_381d4f5ef043_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
