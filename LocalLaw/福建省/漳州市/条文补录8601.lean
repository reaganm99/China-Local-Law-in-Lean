import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第十五条（节选）　漳州古城核心保护范围内不得进行新建、扩建活动；但涉及必要的基础设施和公共服务设施的新建、扩建除外。
禁止事项明示除外核对
-/
def check_ee2e672cd247_15 : Rule :=
  ⟨"漳州古城核心保护范围内", .ban, "进行新建、扩建活动", "涉及必要的基础设施和公共服务设施的新建、扩建"⟩
theorem rule_ee2e672cd247_15 (e : Evidence) :
    (review check_ee2e672cd247_15 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_ee2e672cd247_15.exception = .yes) ∧
    (review check_ee2e672cd247_15 e = ordinary check_ee2e672cd247_15.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_ee2e672cd247_15.exception = .no ∧ e.happened check_ee2e672cd247_15.action = .yes) :=
  ⟨exception_iff check_ee2e672cd247_15 e, main_iff check_ee2e672cd247_15 e⟩
example : tests check_ee2e672cd247_15 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
