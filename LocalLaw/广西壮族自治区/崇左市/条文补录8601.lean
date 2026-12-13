import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第七条（节选）　除国家和自治区有相关规定外，不得增设开办旅游民宿限制性条件。
禁止事项明示除外核对
-/
def check_9d97705d184e_7 : Rule :=
  ⟨"", .ban, "增设开办旅游民宿限制性条件", "国家和自治区有相关规定"⟩
theorem rule_9d97705d184e_7 (e : Evidence) :
    (review check_9d97705d184e_7 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9d97705d184e_7.exception = .yes) ∧
    (review check_9d97705d184e_7 e = ordinary check_9d97705d184e_7.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9d97705d184e_7.exception = .no ∧ e.happened check_9d97705d184e_7.action = .yes) :=
  ⟨exception_iff check_9d97705d184e_7 e, main_iff check_9d97705d184e_7 e⟩
example : tests check_9d97705d184e_7 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
