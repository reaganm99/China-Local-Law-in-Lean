import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《怀化市促进快递业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
原文节选
第十条（节选）　已注明为保价、生鲜食品、贵重物品、易碎品、代收货款或者外包装出现破损的快件，不得投递至快递末端服务设施，但是与收件人另有约定的除外。
禁止事项明示除外核对
-/
def check_9aa399e23cf7_10 : Rule :=
  ⟨"已注明为保价、生鲜食品、贵重物品、易碎品、代收货款或者外包装出现破损的快件，", .ban, "投递至快递末端服务设施", "与收件人另有约定的"⟩
theorem rule_9aa399e23cf7_10 (e : Evidence) :
    (review check_9aa399e23cf7_10 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9aa399e23cf7_10.exception = .yes) ∧
    (review check_9aa399e23cf7_10 e = ordinary check_9aa399e23cf7_10.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9aa399e23cf7_10.exception = .no ∧ e.happened check_9aa399e23cf7_10.action = .yes) :=
  ⟨exception_iff check_9aa399e23cf7_10 e, main_iff check_9aa399e23cf7_10 e⟩
example : tests check_9aa399e23cf7_10 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
