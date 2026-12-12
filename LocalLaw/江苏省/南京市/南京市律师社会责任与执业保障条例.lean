import Std

/- 《南京市律师社会责任与执业保障条例》
南京市人民代表大会常务委员会 · 索引公布日 2024-10-11，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2fc16647365
-/

namespace LocalLaw.«江苏省».«南京市».«南京市律师社会责任与执业保障条例»

/- 原文
第二十八条　司法行政部门、律师协会应当出台政策措施推动中小型律师事务所的发展。
本市出台关于中小微企业的扶持政策，可以规定符合条件的中小型律师事务所参照适用。
-/

/- 第二款。本市中小微企业扶持政策可规定符合条件的中小型律师事务所参照适用。模型将政策是否明定参照适用与事务所是否符合条件分别作为输入。 -/
def canApplySupportPolicyByReference (policyProvides firmEligible : Bool) : Bool :=
  policyProvides && firmEligible

theorem eligibilityRequiredForSupportPolicy (policyProvides : Bool) :
    canApplySupportPolicyByReference policyProvides false = false := by
  simp [canApplySupportPolicyByReference]

example : canApplySupportPolicyByReference true true = true := by decide
example : canApplySupportPolicyByReference false true = false := by decide

/- 原文
第四十三条　律师在执业过程中受到侮辱、诽谤，或者人身、财产安全受到不法侵害的，司法行政部门、律师协会应当协调有关部门和单位依法维护、保障律师的合法权益。
-/

/- 全条。律师在执业过程中受到侮辱、诽谤或人身、财产安全受到不法侵害，触发司法行政部门、律师协会依法协调维护和保障其合法权益的义务。 -/
def coordinationRequired
    (duringPractice insult defamation unlawfulPersonalHarm unlawfulPropertyHarm : Bool) :
    Bool :=
  duringPractice && (insult || defamation || unlawfulPersonalHarm || unlawfulPropertyHarm)

theorem unlawfulPropertyHarmTriggersCoordination
    (insult defamation unlawfulPersonalHarm : Bool) :
    coordinationRequired true insult defamation unlawfulPersonalHarm true = true := by
  simp [coordinationRequired]

example : coordinationRequired true false true false false = true := by decide
example : coordinationRequired true false false false false = false := by decide
example : coordinationRequired false true true true true = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市律师社会责任与执业保障条例»
