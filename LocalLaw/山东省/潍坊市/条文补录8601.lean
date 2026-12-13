import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

/- 《潍坊市古树后备资源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195131a726b1dc7
原文节选
第九条（节选）　除法律法规规章规定的情形外，市、县（市、区）人民政府及其有关部门和镇人民政府、街道办事处不得组织砍伐古树后备资源。
禁止事项明示除外核对
-/
def check_a93356ec1a65_9 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门和镇人民政府、街道办事处", .ban, "组织砍伐古树后备资源", "法律法规规章规定的情形"⟩
theorem rule_a93356ec1a65_9 (e : Evidence) :
    (review check_a93356ec1a65_9 e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_a93356ec1a65_9.exception = .yes) ∧
    (review check_a93356ec1a65_9 e = ordinary check_a93356ec1a65_9.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_a93356ec1a65_9.exception = .no ∧ e.happened check_a93356ec1a65_9.action = .yes) :=
  ⟨exception_iff check_a93356ec1a65_9 e, main_iff check_a93356ec1a65_9 e⟩
example : tests check_a93356ec1a65_9 =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .prohibited, .clear, .pending] := by rfl

end LocalLaw.Supplement
