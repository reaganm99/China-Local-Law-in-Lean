import Std

/- 《滨州市优化营商环境条例》
滨州市人民代表大会常务委员会 · 索引公布日 2023-01-03，施行日 2023-01-03
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市优化营商环境条例»

/- 原文
第十五条　市、县（市、区）人民政府应当建立政务服务中心大厅进驻事项负面清单制度，除场地限制或者涉及国家秘密等情形外，依申请政务服务事项均应纳入政务服务中心大厅集中办理。
-/

/- 政务服务。依申请政务服务事项原则上集中办理，场地限制、国家秘密等情形除外。 -/
def centralProcessingRequired (onApplication spaceLimit stateSecret otherException : Bool) : Bool :=
  onApplication && !(spaceLimit || stateSecret || otherException)

theorem unexceptedApplicationServiceCentralized :
    centralProcessingRequired true false false false = true := rfl

example : centralProcessingRequired true true false false = false := by decide
example : centralProcessingRequired false false false false = false := by decide
example : centralProcessingRequired true false false false = true := by decide

/- 原文
第二十六条　市、县（市、区）人民政府应当公布免申即享惠企政策、静默认证民生政策等事项清单，并依法依规实行动态调整，符合条件的企业和群众免于申请、直接享受政策。
-/

/- 政务服务。对列入适用清单且符合条件的企业和群众，免于申请、直接享受政策。 -/
def directPolicyAccess (listed eligible : Bool) : Bool :=
  listed && eligible

theorem listedPolicyDirectAccessMatchesEligibility (eligible : Bool) :
    directPolicyAccess true eligible = eligible := rfl

example : directPolicyAccess true true = true := by decide
example : directPolicyAccess true false = false := by decide
example : directPolicyAccess false true = false := by decide

end LocalLaw.«山东省».«滨州市».«滨州市优化营商环境条例»
