import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第三十五条（节选）　城市建成区内禁止饲养家禽、家畜、食用鸽；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_82ed56df4de1_35 : Rule :=
  ⟨"城市建成区内", .ban, "饲养家禽、家畜、食用鸽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_82ed56df4de1_35 (e : Evidence) :
    (review check_82ed56df4de1_35 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_82ed56df4de1_35.exception = .yes) ∧
    (review check_82ed56df4de1_35 e = ordinary check_82ed56df4de1_35.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_82ed56df4de1_35.exception = .no ∧ e.happened check_82ed56df4de1_35.action = .yes) :=
  ⟨exception_iff check_82ed56df4de1_35 e, main_iff check_82ed56df4de1_35 e⟩
example : tests check_82ed56df4de1_35 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
