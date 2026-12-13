import Std

/- 《重庆市实施《中华人民共和国民族区域自治法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2007-07-29，施行日 2007-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f41b5f3428
-/

namespace LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国民族区域自治法》办法»

/- 原文
第四十二条　黔江区比照民族自治地方适用本办法有关优惠政策的规定。
-/

/- 优惠政策的参照适用。黔江区比照民族自治地方适用本办法优惠政策。 -/
def qianjiangPreferentialPolicyScope (inQianjiang concernsApplicablePreferentialPolicy : Bool) : Bool :=
  inQianjiang && concernsApplicablePreferentialPolicy

theorem qianjiangPreferentialPolicyScopeIff (inQianjiang concernsApplicablePreferentialPolicy : Bool) :
    qianjiangPreferentialPolicyScope inQianjiang concernsApplicablePreferentialPolicy = true ↔ inQianjiang = true ∧ concernsApplicablePreferentialPolicy = true := by
  simp [qianjiangPreferentialPolicyScope, Bool.and_eq_true]

example : qianjiangPreferentialPolicyScope true true = true := by decide
example : qianjiangPreferentialPolicyScope false true = false := by decide
example : qianjiangPreferentialPolicyScope true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国民族区域自治法》办法»
