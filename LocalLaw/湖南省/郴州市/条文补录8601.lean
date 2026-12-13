import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《郴州市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe704171299
原文节选
第二十条（节选）　在历史文化街区、名镇、名村核心保护范围内，不得进行新建、扩建活动。但是，新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_4b5aa0d8d87f_20 : Rule :=
  ⟨"在历史文化街区、名镇、名村核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_4b5aa0d8d87f_20 (e : Evidence) :
    (review check_4b5aa0d8d87f_20 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_4b5aa0d8d87f_20.exception = .yes) ∧
    (review check_4b5aa0d8d87f_20 e = ordinary check_4b5aa0d8d87f_20.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_4b5aa0d8d87f_20.exception = .no ∧ e.happened check_4b5aa0d8d87f_20.action = .yes) :=
  ⟨exception_iff check_4b5aa0d8d87f_20 e, main_iff check_4b5aa0d8d87f_20 e⟩
example : tests check_4b5aa0d8d87f_20 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
