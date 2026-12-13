import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第二十六条（节选）　禁止在城市建成区内饲养家禽家畜。因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_0d5594b6f57e_26 : Rule :=
  ⟨"", .ban, "在城市建成区内饲养家禽家畜", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_0d5594b6f57e_26 (e : Evidence) :
    (review check_0d5594b6f57e_26 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_0d5594b6f57e_26.exception = .yes) ∧
    (review check_0d5594b6f57e_26 e = ordinary check_0d5594b6f57e_26.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_0d5594b6f57e_26.exception = .no ∧ e.happened check_0d5594b6f57e_26.action = .yes) :=
  ⟨exception_iff check_0d5594b6f57e_26 e, main_iff check_0d5594b6f57e_26 e⟩
example : tests check_0d5594b6f57e_26 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
