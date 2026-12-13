import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第十五条（节选）　禁止单位饲养犬只，但是因必要护卫需要的除外。
禁止事项明示除外核对
-/
def check_839a5fcdf7d8_15 : Rule :=
  ⟨"", .ban, "单位饲养犬只", "因必要护卫需要的"⟩
theorem rule_839a5fcdf7d8_15 (e : Evidence) :
    (review check_839a5fcdf7d8_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_839a5fcdf7d8_15.exception = .yes) ∧
    (review check_839a5fcdf7d8_15 e = ordinary check_839a5fcdf7d8_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_839a5fcdf7d8_15.exception = .no ∧ e.happened check_839a5fcdf7d8_15.action = .yes) :=
  ⟨exception_iff check_839a5fcdf7d8_15 e, main_iff check_839a5fcdf7d8_15 e⟩
example : tests check_839a5fcdf7d8_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
