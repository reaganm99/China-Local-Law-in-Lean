import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《湘潭市韶山灌区工程管护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
原文节选
第十条（节选）　除法定情形外，经批准的灌区专项规划不得擅自修改；
禁止事项明示除外核对
-/
def check_21aae30947d7_10 : Rule :=
  ⟨"经批准的灌区专项规划", .ban, "擅自修改", "法定情形"⟩
theorem rule_21aae30947d7_10 (e : Evidence) :
    (review check_21aae30947d7_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_21aae30947d7_10.exception = .yes) ∧
    (review check_21aae30947d7_10 e = ordinary check_21aae30947d7_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_21aae30947d7_10.exception = .no ∧ e.happened check_21aae30947d7_10.action = .yes) :=
  ⟨exception_iff check_21aae30947d7_10 e, main_iff check_21aae30947d7_10 e⟩
example : tests check_21aae30947d7_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
