import Std

/- 《江苏省知识产权促进和保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2022-01-14，施行日 2022-04-26
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
-/

namespace LocalLaw.«江苏省».«本级».«江苏省知识产权促进和保护条例»

/- 原文
第三十五条　推行调查令制度。在知识产权诉讼和执行案件中，当事人因客观原因不能自行收集证据，经申请，人民法院可以签发调查令。被调查人应当根据调查令指定的调查内容及时提供有关证据。
-/

/- 调查令签发条件。在知识产权诉讼或执行案件中，当事人因客观原因不能自行收集证据并提出申请时，人民法院可以签发调查令。 -/
def mayIssueInvestigationOrder
    (ipLitigation ipEnforcement objectiveInability applied : Bool) : Bool :=
  (ipLitigation || ipEnforcement) && objectiveInability && applied

theorem investigationOrderRequiresApplication (litigation enforcement inability applied : Bool)
    (h : mayIssueInvestigationOrder litigation enforcement inability applied = true) :
    applied = true := by
  cases litigation <;> cases enforcement <;> cases inability <;> cases applied <;>
    simp_all [mayIssueInvestigationOrder]

example : mayIssueInvestigationOrder false true true true = true := by rfl
example : mayIssueInvestigationOrder true false true false = false := by rfl
example : mayIssueInvestigationOrder true false false true = false := by rfl

/- 原文
第四十六条　禁止下列行为：
不以保护创新为目的的非正常专利申请；
不以使用为目的的恶意商标注册；
（三）违反诚信原则的作品登记申请。
知识产权代理机构知道或者应当知道委托人存在前款规定情形的，不得接受委托。
-/

/- 知识产权代理委托限制。委托人存在条文列举的任一禁止行为，且代理机构知道或应当知道时，不得接受委托。 -/
def representationProhibited
    (abnormalPatentWithoutInnovationPurpose maliciousTrademarkWithoutUsePurpose
      dishonestWorkRegistration actualKnowledge constructiveKnowledge : Bool) : Bool :=
  (abnormalPatentWithoutInnovationPurpose || maliciousTrademarkWithoutUsePurpose ||
    dishonestWorkRegistration) && (actualKnowledge || constructiveKnowledge)

theorem constructiveKnowledgeTriggersRefusal (patent trademark workRegistration knows : Bool)
    (h : (patent || trademark || workRegistration) = true) :
    representationProhibited patent trademark workRegistration knows true = true := by
  simp [representationProhibited, h]

example : representationProhibited false true false false true = true := by rfl
example : representationProhibited false true false false false = false := by rfl
example : representationProhibited false false false true true = false := by rfl

end LocalLaw.«江苏省».«本级».«江苏省知识产权促进和保护条例»
