import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《莆田市城乡环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
原文节选
第二十一条（节选）　禁养区范围内，禁止饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_eed03bb2e2ef_21 : Rule :=
  ⟨"禁养区范围内，", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家畜家禽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_eed03bb2e2ef_21 (e : Evidence) :
    (review check_eed03bb2e2ef_21 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_eed03bb2e2ef_21.exception = .yes) ∧
    (review check_eed03bb2e2ef_21 e = ordinary check_eed03bb2e2ef_21.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_eed03bb2e2ef_21.exception = .no ∧ e.happened check_eed03bb2e2ef_21.action = .yes) :=
  ⟨exception_iff check_eed03bb2e2ef_21 e, main_iff check_eed03bb2e2ef_21 e⟩
example : tests check_eed03bb2e2ef_21 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
