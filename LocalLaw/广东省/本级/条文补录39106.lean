import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十六条（节选）　企业的资本划分为股份，每一股的金额相等。
同一企业每股金额相等
-/
-- 同一企业每股金额相等。任取该企业两股按同一计价单位比较。
def shareValue_6cddcc966663_16 (sameCompany : Bool) (amountA amountB : Nat) : Bool :=
  sameCompany && amountA == amountB
theorem rule_6cddcc966663_16 : shareValue_6cddcc966663_16 true 100 100 = true ∧ shareValue_6cddcc966663_16 true 100 101 = false := by decide
example : shareValue_6cddcc966663_16 true 100 100 = true := by decide
example : shareValue_6cddcc966663_16 true 100 101 = false := by decide
example : shareValue_6cddcc966663_16 false 100 100 = false := by decide

end LocalLaw.Supplement
