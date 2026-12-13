import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《柳州市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172cc4e2c000bee
原文节选
第二十五条（节选）　传统村落核心保护区内不得进行新建、扩建活动，但是新建、扩建必要的基础设施和公共服务设施除外；
禁止事项明示除外核对
-/
def check_26db3c0682d0_25 : Rule :=
  ⟨"传统村落核心保护区内", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_26db3c0682d0_25 (e : Evidence) :
    (review check_26db3c0682d0_25 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_26db3c0682d0_25.exception = .yes) ∧
    (review check_26db3c0682d0_25 e = ordinary check_26db3c0682d0_25.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_26db3c0682d0_25.exception = .no ∧ e.happened check_26db3c0682d0_25.action = .yes) :=
  ⟨exception_iff check_26db3c0682d0_25 e, main_iff check_26db3c0682d0_25 e⟩
example : tests check_26db3c0682d0_25 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
