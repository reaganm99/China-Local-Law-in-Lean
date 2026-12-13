import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《乐山市三江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eafcd88458e
原文节选
第十二条（节选）　禁止在三江岸线一公里范围内新建、改建、扩建尾矿库；但是以提升安全、生态环境保护水平目的的改建除外。
禁止事项明示除外核对
-/
def check_c5a493458b75_12 : Rule :=
  ⟨"", .ban, "在三江岸线一公里范围内新建、改建、扩建尾矿库", "以提升安全、生态环境保护水平目的的改建"⟩
theorem rule_c5a493458b75_12 (e : Evidence) :
    (review check_c5a493458b75_12 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_c5a493458b75_12.exception = .yes) ∧
    (review check_c5a493458b75_12 e = ordinary check_c5a493458b75_12.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_c5a493458b75_12.exception = .no ∧ e.happened check_c5a493458b75_12.action = .yes) :=
  ⟨exception_iff check_c5a493458b75_12 e, main_iff check_c5a493458b75_12 e⟩
example : tests check_c5a493458b75_12 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
