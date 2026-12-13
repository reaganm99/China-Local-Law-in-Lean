import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《焦作市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c178d804a3cfa
原文节选
第二十三条（节选）　公园应当免费向公众开放，但经依法批准收费的除外。
义务事项明示除外核对
-/
def check_d5c8356ed507_23 : Rule :=
  ⟨"公园", .duty, "免费向公众开放", "经依法批准收费的"⟩
theorem rule_d5c8356ed507_23 (e : Evidence) :
    (review check_d5c8356ed507_23 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_d5c8356ed507_23.exception = .yes) ∧
    (review check_d5c8356ed507_23 e = ordinary check_d5c8356ed507_23.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_d5c8356ed507_23.exception = .no ∧ e.happened check_d5c8356ed507_23.action = .yes) :=
  ⟨exception_iff check_d5c8356ed507_23 e, main_iff check_d5c8356ed507_23 e⟩
example : tests check_d5c8356ed507_23 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《焦作市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f346edf2361
原文节选
第四十一条（节选）　禁止饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜；因教学、科研以及其他特殊需要饲养的除外。
禁止事项明示除外核对
-/
def check_207f9aafe634_41 : Rule :=
  ⟨"", .ban, "饲养鸡、鸭、鹅、兔、羊、猪等家禽家畜", "因教学、科研以及其他特殊需要饲养的"⟩
theorem rule_207f9aafe634_41 (e : Evidence) :
    (review check_207f9aafe634_41 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_207f9aafe634_41.exception = .yes) ∧
    (review check_207f9aafe634_41 e = ordinary check_207f9aafe634_41.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_207f9aafe634_41.exception = .no ∧ e.happened check_207f9aafe634_41.action = .yes) :=
  ⟨exception_iff check_207f9aafe634_41 e, main_iff check_207f9aafe634_41 e⟩
example : tests check_207f9aafe634_41 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
