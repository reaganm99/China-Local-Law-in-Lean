import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《黄冈市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301661381887d0153
原文节选
第十二条（节选）　禁止占用广场、人行道等公共区域停放机动车，但依法施划的停车泊位除外。
禁止事项明示除外核对
-/
def check_4a8c5ce4c918_12 : Rule :=
  ⟨"", .ban, "占用广场、人行道等公共区域停放机动车", "依法施划的停车泊位"⟩
theorem rule_4a8c5ce4c918_12 (e : Evidence) :
    (review check_4a8c5ce4c918_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4a8c5ce4c918_12.exception = .yes) ∧
    (review check_4a8c5ce4c918_12 e = ordinary check_4a8c5ce4c918_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4a8c5ce4c918_12.exception = .no ∧ e.happened check_4a8c5ce4c918_12.action = .yes) :=
  ⟨exception_iff check_4a8c5ce4c918_12 e, main_iff check_4a8c5ce4c918_12 e⟩
example : tests check_4a8c5ce4c918_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
