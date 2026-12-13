import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第二十八条（节选）　所在楼层不得高于二层，但配置电梯和单独使用的除外。
禁止事项明示除外核对
-/
def check_c1de956f4ed7_28 : Rule :=
  ⟨"所在楼层", .ban, "高于二层", "配置电梯和单独使用的"⟩
theorem rule_c1de956f4ed7_28 (e : Evidence) :
    (review check_c1de956f4ed7_28 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c1de956f4ed7_28.exception = .yes) ∧
    (review check_c1de956f4ed7_28 e = ordinary check_c1de956f4ed7_28.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c1de956f4ed7_28.exception = .no ∧ e.happened check_c1de956f4ed7_28.action = .yes) :=
  ⟨exception_iff check_c1de956f4ed7_28 e, main_iff check_c1de956f4ed7_28 e⟩
example : tests check_c1de956f4ed7_28 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
