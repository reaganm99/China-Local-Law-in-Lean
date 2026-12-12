import Std

/- 《浙江省法律援助条例》
浙江省人民代表大会常务委员会 · 索引公布日 2016-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
-/

namespace LocalLaw.«浙江省».«本级».«浙江省法律援助条例»

/- 原文
第十条　有下列情形的刑事案件当事人，可以申请法律援助：
（一）犯罪嫌疑人在被侦查机关第一次讯问后或者采取强制措施之日起，因经济困难没有聘请律师的；
（二）公诉案件中的被害人及其法定代理人或者近亲属，自案件移送审查起诉之日起，因经济困难没有委托诉讼代理人的；
（三）自诉案件的自诉人及其法定代理人，自案件被人民法院受理之日起，因经济困难没有委托诉讼代理人的。
-/

/- 刑事案件犯罪嫌疑人。建模首次讯问或采取强制措施的时间门槛，以及因经济困难未聘请律师的条件 -/
def suspectMayApply (firstQuestioningOccurred coerciveMeasureTaken financiallyUnableToRetainCounsel : Bool) : Bool :=
  (firstQuestioningOccurred || coerciveMeasureTaken) && financiallyUnableToRetainCounsel

theorem coerciveMeasureSatisfiesTiming (firstQuestioningOccurred : Bool) :
    suspectMayApply firstQuestioningOccurred true true = true := by
  cases firstQuestioningOccurred <;> decide

example : suspectMayApply false true true = true := by decide
example : suspectMayApply true false false = false := by decide

/- 原文
第十五条　申请法律援助，应当向法律援助机构提出书面申请，并提交下列证明、材料：
（一）身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；
（二）申请人所在地的乡镇人民政府、街道办事处或者有关单位出具的申请人及其家庭成员经济状况的证明；
（三）申请法律援助的事项及相关的证明、证据材料。
申请人为无民事行为能力人、限制民事行为能力人的，由其监护人或者法定代理人代为申请。
-/

/- 申请材料。建模书面申请、身份证明、经济证明、事项及相关证明证据，以及代为申请时的代理权证明 -/
def filingComplete (written identityProof financesProof matterAndEvidence proxy authorityProof : Bool) : Bool :=
  written && identityProof && financesProof && matterAndEvidence && (!proxy || authorityProof)

theorem missingAuthorityDefeatsRepresentativeFiling
    (written identityProof financesProof matterAndEvidence : Bool) :
    filingComplete written identityProof financesProof matterAndEvidence true false = false := by
  simp [filingComplete]

example : filingComplete true true true true false false = true := by decide
example : filingComplete true true true true true false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省法律援助条例»
