import Std

/- 《辽宁省农村集体资产条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612860cc5b1ff0
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860cc5b1ff0
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省农村集体资产条例»

/- 原文
第八条　集体资产所有权发生争议，当事人应当协商解决；协商不成的，除法律、法规另有规定外，可申请主管机关处理，也可以直接向人民法院起诉。
-/

/- 协商未果后的默认途径。在集体资产所有权争议协商未果且法律法规没有另行规定时，可以申请主管机关处理，也可以直接起诉 -/
inductive DisputeRoute where
  | competentAuthority | directSuit
  deriving DecidableEq

def defaultRouteAvailable (negotiationFailed specialProvision : Bool)
    (_route : DisputeRoute) : Bool :=
  negotiationFailed && !specialProvision

theorem unsuccessful_negotiation_allows_either_route (route : DisputeRoute) :
    defaultRouteAvailable true false route = true := by rfl

example : defaultRouteAvailable true false .directSuit = true := by decide
example : defaultRouteAvailable true true .competentAuthority = false := by decide

/- 原文
第二十三条　农村集体经济组织及其经营单位的主要负责人离任和年终收益分配，应当事先经农村集体经济审计机构审计。
-/

/- 审计发生在离任或年终分配之前。农村集体经济组织及其经营单位主要负责人离任或年终收益分配触发事前审计 -/
def priorAuditSatisfied (principalLeaves yearEndDistribution auditedBefore : Bool) : Bool :=
  !(principalLeaves || yearEndDistribution) || auditedBefore

theorem either_event_requires_prior_audit
    (principalLeaves yearEndDistribution auditedBefore : Bool)
    (trigger : (principalLeaves || yearEndDistribution) = true) :
    priorAuditSatisfied principalLeaves yearEndDistribution auditedBefore = auditedBefore := by
  unfold priorAuditSatisfied
  rw [trigger]
  rfl

example : priorAuditSatisfied false true true = true := by decide
example : priorAuditSatisfied true false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省农村集体资产条例»
