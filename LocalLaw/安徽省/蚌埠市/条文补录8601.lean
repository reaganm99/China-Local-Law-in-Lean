import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《蚌埠市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
原文节选
第二十八条（节选）　禁止携带大型犬、烈性犬进入限养区，但盲人携带导盲犬和肢体重度残疾人携带扶助犬的除外。
禁止事项明示除外核对
-/
def check_43cdc5e12ee2_28 : Rule :=
  ⟨"", .ban, "携带大型犬、烈性犬进入限养区", "盲人携带导盲犬和肢体重度残疾人携带扶助犬的"⟩
theorem rule_43cdc5e12ee2_28 (e : Evidence) :
    (review check_43cdc5e12ee2_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_43cdc5e12ee2_28.exception = .yes) ∧
    (review check_43cdc5e12ee2_28 e = ordinary check_43cdc5e12ee2_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_43cdc5e12ee2_28.exception = .no ∧ e.happened check_43cdc5e12ee2_28.action = .yes) :=
  ⟨exception_iff check_43cdc5e12ee2_28 e, main_iff check_43cdc5e12ee2_28 e⟩
example : tests check_43cdc5e12ee2_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
