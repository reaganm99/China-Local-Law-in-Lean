import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第十六条（节选）　禁止在噪声敏感建筑物集中区域使用高音广播喇叭，但紧急情况以及地方人民政府规定的特殊情形除外。
禁止事项明示除外核对
-/
def check_8a2ee72a6d2a_16 : Rule :=
  ⟨"", .ban, "在噪声敏感建筑物集中区域使用高音广播喇叭", "紧急情况以及地方人民政府规定的特殊情形"⟩
theorem rule_8a2ee72a6d2a_16 (e : Evidence) :
    (review check_8a2ee72a6d2a_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_8a2ee72a6d2a_16.exception = .yes) ∧
    (review check_8a2ee72a6d2a_16 e = ordinary check_8a2ee72a6d2a_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_8a2ee72a6d2a_16.exception = .no ∧ e.happened check_8a2ee72a6d2a_16.action = .yes) :=
  ⟨exception_iff check_8a2ee72a6d2a_16 e, main_iff check_8a2ee72a6d2a_16 e⟩
example : tests check_8a2ee72a6d2a_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
