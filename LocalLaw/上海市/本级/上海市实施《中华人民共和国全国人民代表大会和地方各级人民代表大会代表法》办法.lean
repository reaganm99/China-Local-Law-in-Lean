import Std

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2025-09-25，施行日 2025-09-26
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
-/

namespace LocalLaw.«上海市».«上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第十六条　市、区人民代表大会代表十人以上联名，乡、镇人民代表大会代表五人以上联名，有权向本级人民代表大会提出属于本级人民代表大会职权范围内的议案。代表提出的议案按照相关规定处理。
-/

/- 市、区、乡、镇人大代表向本级人大提出议案。市、区代表联名至少十人，乡、镇代表联名至少五人，且议案属于本级人大职权范围。 -/
def proposalEligible (cityOrDistrict : Bool) (signers : Nat) (withinAuthority : Bool) : Bool :=
  decide ((if cityOrDistrict then 10 else 5) ≤ signers) && withinAuthority

theorem proposalEligibleOfThresholdAndScope (cityOrDistrict : Bool) (signers : Nat)
    (h : (if cityOrDistrict then 10 else 5) ≤ signers) :
    proposalEligible cityOrDistrict signers true = true := by
  simp [proposalEligible, h]

example : proposalEligible true 10 true = true := by decide
example : proposalEligible true 9 true = false := by decide
example : proposalEligible false 5 true = true := by decide
example : proposalEligible false 5 false = false := by decide

/- 原文
第二十一条　代表在审议议案和报告时，可以口头或者书面向本级有关国家机关提出询问。有关国家机关应当派负责人或者由其委托的负责人员在会议期间回答代表的询问。如果询问涉及的问题比较复杂，由受询问机关提出申请，经主席团或者有关的代表团同意，可以在闭会后两个月内作出答复。
-/

/- 审议议案和报告时代表询问的闭会后答复。询问问题较复杂、受询问机关提出申请并获主席团或者有关代表团同意时，可在闭会后两个月内答复。 -/
def deferredReplyPermitted (complex applied presidiumConsent delegationConsent : Bool)
    (monthsAfterClose : Nat) : Bool :=
  complex && applied && (presidiumConsent || delegationConsent) &&
    decide (monthsAfterClose ≤ 2)

theorem deferredReplyPermittedOfDelegationConsent (presidiumConsent : Bool)
    (monthsAfterClose : Nat) (h : monthsAfterClose ≤ 2) :
    deferredReplyPermitted true true presidiumConsent true monthsAfterClose = true := by
  simp [deferredReplyPermitted, h]

example : deferredReplyPermitted true true true false 2 = true := by decide
example : deferredReplyPermitted true false true false 2 = false := by decide
example : deferredReplyPermitted true true false false 2 = false := by decide
example : deferredReplyPermitted true true true false 3 = false := by decide

end LocalLaw.«上海市».«上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»
