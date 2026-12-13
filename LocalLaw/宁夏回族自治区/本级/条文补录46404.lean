import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区野生动物保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839c3647932
原文节选
第三十条（节选）　由发证部门吊销证件，没收违法所得，并处以三百至一千元的罚款。
证件违法并处项目与罚款范围
-/
-- 前句规定的违法事实须已认定。仅核对发证部门吊销证件、没收违法所得与并处罚款，金额以整元计。
def licencePenalty_0df778fd1941_30 (listedViolation revokedByIssuer incomeConfiscated : Bool) (yuan : Nat) : Bool :=
  listedViolation && revokedByIssuer && incomeConfiscated && decide (300 ≤ yuan ∧ yuan ≤ 1000)
theorem rule_0df778fd1941_30 : licencePenalty_0df778fd1941_30 true true true 300 = true ∧ licencePenalty_0df778fd1941_30 true true true 299 = false := by decide
example : licencePenalty_0df778fd1941_30 true true true 300 = true := by decide
example : licencePenalty_0df778fd1941_30 true true true 1000 = true := by decide
example : licencePenalty_0df778fd1941_30 true true true 299 = false := by decide
example : licencePenalty_0df778fd1941_30 true true true 1001 = false := by decide
example : licencePenalty_0df778fd1941_30 true false true 500 = false := by decide
example : licencePenalty_0df778fd1941_30 true true false 500 = false := by decide
example : licencePenalty_0df778fd1941_30 false true true 500 = false := by decide

end LocalLaw.Supplement
