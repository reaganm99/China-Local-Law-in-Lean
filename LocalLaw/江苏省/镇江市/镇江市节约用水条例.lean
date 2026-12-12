import Std

/-!
《镇江市节约用水条例》 · 2022年6月28日通过，2022年7月29日江苏省人大常委会批准
https://www.jsrd.gov.cn/qwfb/d_sjfg/202208/t20220803_1191643.shtml

第14条第二句　超计划用水百分之三十以上的计划用水户，应接受用水审计并就存在的问题限期整改。

以同期、同单位的计划量和实际量作比较，将“以上”按包含本数理解。实际量不足计划量时超出量计零。
这里只检验超计划用水审计条件，重点计划用水户的定期审计另行适用。
-/

namespace LocalLaw.«江苏省».«镇江市».«节约用水»

/- 原文 · 第十四条（全文）
第十四条　水行政主管部门应当对重点计划用水户定期进行用水审计。超计划用水百分之三十以上的计划用水户，应当接受水行政主管部门的用水审计，并对存在问题限期整改。
-/
def auditThreshold (planned actual : Nat) : Prop :=
  0 < planned ∧ 30 * planned ≤ 100 * (actual - planned)

theorem audit_iff (planned actual : Nat) (h : 0 < planned) :
    auditThreshold planned actual ↔ 130 * planned ≤ 100 * actual := by
  unfold auditThreshold
  omega

example : ¬ auditThreshold 100 129 ∧ auditThreshold 100 130 := by
  unfold auditThreshold
  decide
example : ¬ auditThreshold 100 50 := by unfold auditThreshold; decide

end LocalLaw.«江苏省».«镇江市».«节约用水»
