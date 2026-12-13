import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第十四条（节选）　除农村公路防护、养护需要外，任何单位和个人，禁止在农村公路建筑控制区新建、扩建建筑物和地面构筑物等。
禁止事项明示除外核对
-/
def check_561d2a8daa56_14 : Rule :=
  ⟨"任何单位和个人，", .ban, "在农村公路建筑控制区新建、扩建建筑物和地面构筑物等", "农村公路防护、养护需要"⟩
theorem rule_561d2a8daa56_14 (e : Evidence) :
    (review check_561d2a8daa56_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_561d2a8daa56_14.exception = .yes) ∧
    (review check_561d2a8daa56_14 e = ordinary check_561d2a8daa56_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_561d2a8daa56_14.exception = .no ∧ e.happened check_561d2a8daa56_14.action = .yes) :=
  ⟨exception_iff check_561d2a8daa56_14 e, main_iff check_561d2a8daa56_14 e⟩
example : tests check_561d2a8daa56_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
