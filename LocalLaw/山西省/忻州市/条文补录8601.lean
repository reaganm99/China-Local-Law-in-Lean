import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《忻州市代县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01781f2c488b3913
原文节选
第十六条（节选）　在核心保护范围内，不得进行新建、扩建活动。新建、扩建必要的基础设施和公共服务设施除外。
禁止事项明示除外核对
-/
def check_726f3aaf580b_16 : Rule :=
  ⟨"在核心保护范围内，", .ban, "进行新建、扩建活动", "新建、扩建必要的基础设施和公共服务设施"⟩
theorem rule_726f3aaf580b_16 (e : Evidence) :
    (review check_726f3aaf580b_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_726f3aaf580b_16.exception = .yes) ∧
    (review check_726f3aaf580b_16 e = ordinary check_726f3aaf580b_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_726f3aaf580b_16.exception = .no ∧ e.happened check_726f3aaf580b_16.action = .yes) :=
  ⟨exception_iff check_726f3aaf580b_16 e, main_iff check_726f3aaf580b_16 e⟩
example : tests check_726f3aaf580b_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
