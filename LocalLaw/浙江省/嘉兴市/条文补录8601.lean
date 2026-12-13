import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《嘉兴市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d096e43017d0ccf16be04fc
原文节选
第六条（节选）　除辅助、导盲、导听等需要外，禁止个人在重点管理区内饲养大型犬。
禁止事项明示除外核对
-/
def check_9afbb6882797_6 : Rule :=
  ⟨"", .ban, "个人在重点管理区内饲养大型犬", "辅助、导盲、导听等需要"⟩
theorem rule_9afbb6882797_6 (e : Evidence) :
    (review check_9afbb6882797_6 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9afbb6882797_6.exception = .yes) ∧
    (review check_9afbb6882797_6 e = ordinary check_9afbb6882797_6.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9afbb6882797_6.exception = .no ∧ e.happened check_9afbb6882797_6.action = .yes) :=
  ⟨exception_iff check_9afbb6882797_6 e, main_iff check_9afbb6882797_6 e⟩
example : tests check_9afbb6882797_6 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
