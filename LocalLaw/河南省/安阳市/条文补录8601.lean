import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第三十八条（节选）　除教学、科研以及其他特殊需要饲养的外，禁止在城市化管理区域内公共区域饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜。
禁止事项明示除外核对
-/
def check_9c84fe52b9f0_38 : Rule :=
  ⟨"", .ban, "在城市化管理区域内公共区域饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜", "教学、科研以及其他特殊需要饲养的"⟩
theorem rule_9c84fe52b9f0_38 (e : Evidence) :
    (review check_9c84fe52b9f0_38 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_9c84fe52b9f0_38.exception = .yes) ∧
    (review check_9c84fe52b9f0_38 e = ordinary check_9c84fe52b9f0_38.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_9c84fe52b9f0_38.exception = .no ∧ e.happened check_9c84fe52b9f0_38.action = .yes) :=
  ⟨exception_iff check_9c84fe52b9f0_38 e, main_iff check_9c84fe52b9f0_38 e⟩
example : tests check_9c84fe52b9f0_38 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《安阳市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d508f53830c27
原文节选
第四十一条（节选）　除法律、法规另有规定或者涉及国家秘密的情形外，政务服务事项应当按照规定纳入在线政务服务平台办理。
义务事项明示除外核对
-/
def check_d835a1b409e5_41 : Rule :=
  ⟨"政务服务事项", .duty, "按照规定纳入在线政务服务平台办理", "法律、法规另有规定或者涉及国家秘密的情形"⟩
theorem rule_d835a1b409e5_41 (e : Evidence) :
    (review check_d835a1b409e5_41 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d835a1b409e5_41.exception = .yes) ∧
    (review check_d835a1b409e5_41 e = ordinary check_d835a1b409e5_41.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d835a1b409e5_41.exception = .no ∧ e.happened check_d835a1b409e5_41.action = .yes) :=
  ⟨exception_iff check_d835a1b409e5_41 e, main_iff check_d835a1b409e5_41 e⟩
example : tests check_d835a1b409e5_41 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
