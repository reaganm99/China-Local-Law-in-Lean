import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《芜湖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07ea7494d78
原文节选
第二十三条（节选）　禁止在人行道上停放机动车，但是依法施划的停车泊位除外。
禁止事项明示除外核对
-/
def check_f4b7ae0af577_23 : Rule :=
  ⟨"", .ban, "在人行道上停放机动车", "依法施划的停车泊位"⟩
theorem rule_f4b7ae0af577_23 (e : Evidence) :
    (review check_f4b7ae0af577_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f4b7ae0af577_23.exception = .yes) ∧
    (review check_f4b7ae0af577_23 e = ordinary check_f4b7ae0af577_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f4b7ae0af577_23.exception = .no ∧ e.happened check_f4b7ae0af577_23.action = .yes) :=
  ⟨exception_iff check_f4b7ae0af577_23 e, main_iff check_f4b7ae0af577_23 e⟩
example : tests check_f4b7ae0af577_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
