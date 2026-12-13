import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《北海市涠洲岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
原文节选
第十六条（节选）　禁止在沙滩、岸滩上新建、改建、扩建建（构）筑物。但经依法批准建设的安全防护设施、生态环境保护设施、市政基础设施和其他公共、公益设施等除外。
禁止事项明示除外核对
-/
def check_f3bf2095b7ad_16 : Rule :=
  ⟨"", .ban, "在沙滩、岸滩上新建、改建、扩建建（构）筑物", "经依法批准建设的安全防护设施、生态环境保护设施、市政基础设施和其他公共、公益设施等"⟩
theorem rule_f3bf2095b7ad_16 (e : Evidence) :
    (review check_f3bf2095b7ad_16 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_f3bf2095b7ad_16.exception = .yes) ∧
    (review check_f3bf2095b7ad_16 e = ordinary check_f3bf2095b7ad_16.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_f3bf2095b7ad_16.exception = .no ∧ e.happened check_f3bf2095b7ad_16.action = .yes) :=
  ⟨exception_iff check_f3bf2095b7ad_16 e, main_iff check_f3bf2095b7ad_16 e⟩
example : tests check_f3bf2095b7ad_16 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
