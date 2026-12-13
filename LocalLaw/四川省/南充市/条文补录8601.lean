import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第十五条（节选）　城市建成区内禁止饲养鸡、鸭、鹅、羊、猪等畜禽。因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_421bb1e539e8_15 : Rule :=
  ⟨"城市建成区内", .ban, "饲养鸡、鸭、鹅、羊、猪等畜禽", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_421bb1e539e8_15 (e : Evidence) :
    (review check_421bb1e539e8_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_421bb1e539e8_15.exception = .yes) ∧
    (review check_421bb1e539e8_15 e = ordinary check_421bb1e539e8_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_421bb1e539e8_15.exception = .no ∧ e.happened check_421bb1e539e8_15.action = .yes) :=
  ⟨exception_iff check_421bb1e539e8_15 e, main_iff check_421bb1e539e8_15 e⟩
example : tests check_421bb1e539e8_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
