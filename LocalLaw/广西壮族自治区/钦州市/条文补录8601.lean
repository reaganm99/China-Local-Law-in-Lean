import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第十四条（节选）　在历史文化街区核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_c2d1111a3d47_14 : Rule :=
  ⟨"在历史文化街区核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_c2d1111a3d47_14 (e : Evidence) :
    (review check_c2d1111a3d47_14 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c2d1111a3d47_14.exception = .yes) ∧
    (review check_c2d1111a3d47_14 e = ordinary check_c2d1111a3d47_14.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c2d1111a3d47_14.exception = .no ∧ e.happened check_c2d1111a3d47_14.action = .yes) :=
  ⟨exception_iff check_c2d1111a3d47_14 e, main_iff check_c2d1111a3d47_14 e⟩
example : tests check_c2d1111a3d47_14 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
