import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十三条（节选）　在传统村落核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_da5f5b2408cd_13 : Rule :=
  ⟨"在传统村落核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_da5f5b2408cd_13 (e : Evidence) :
    (review check_da5f5b2408cd_13 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_da5f5b2408cd_13.exception = .yes) ∧
    (review check_da5f5b2408cd_13 e = ordinary check_da5f5b2408cd_13.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_da5f5b2408cd_13.exception = .no ∧ e.happened check_da5f5b2408cd_13.action = .yes) :=
  ⟨exception_iff check_da5f5b2408cd_13 e, main_iff check_da5f5b2408cd_13 e⟩
example : tests check_da5f5b2408cd_13 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第十七条（节选）　禁止在珠玑古巷本体和传统村落核心保护范围内新建、扩建与保护无关的建筑物、构筑物。但是新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_53ddcadd0308_17 : Rule :=
  ⟨"", .ban, "在珠玑古巷本体和传统村落核心保护范围内新建、扩建与保护无关的建筑物、构筑物", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_53ddcadd0308_17 (e : Evidence) :
    (review check_53ddcadd0308_17 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_53ddcadd0308_17.exception = .yes) ∧
    (review check_53ddcadd0308_17 e = ordinary check_53ddcadd0308_17.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_53ddcadd0308_17.exception = .no ∧ e.happened check_53ddcadd0308_17.action = .yes) :=
  ⟨exception_iff check_53ddcadd0308_17 e, main_iff check_53ddcadd0308_17 e⟩
example : tests check_53ddcadd0308_17 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
