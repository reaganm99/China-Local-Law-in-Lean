import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三十一条（节选）　公安机关、交通运输、市场监管等部门应当按照各自职责
明示依据与义务适用事项
-/
def check_0919c8706069_31 : Rule :=
  ⟨"公安机关、交通运输、市场监管等部门", "各自职责", "应当按照", .direct⟩
theorem rule_0919c8706069_31 (e : Evidence) :
    documented check_0919c8706069_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_0919c8706069_31.matter = .yes ∧
      e.identified check_0919c8706069_31.basis = .yes ∧ e.fits check_0919c8706069_31.matter check_0919c8706069_31.basis = .yes ∧
      condition check_0919c8706069_31.mode e = true ∧ e.performed check_0919c8706069_31.basis check_0919c8706069_31.action = .yes :=
  documented_iff check_0919c8706069_31 e
example : tests check_0919c8706069_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement
