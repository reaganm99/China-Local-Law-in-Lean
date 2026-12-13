import Std

/- 《福州市私营企业工会若干规定》
福州市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612802378e43ce
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
-/

namespace LocalLaw.«福建省».«福州市».«福州市私营企业工会若干规定»

/- 原文
第八条　 
私营企业工会代表职工与企业签订集体合同，指导和帮助职工与企业签订劳动合同，并监督劳动合同的履行，协同有关方面纠正违反劳动合同的行为。
私营企业工会代表职工就企业内部工资分配制度、工资分配形式、工资收入水平等事项与企业法定代表人进行平等协商，签订工资协议。
-/

/- 私营企业工会的劳动合同和工资协商职责。工会代表职工签订集体合同，协助签订劳动合同并监督其履行，协同纠正违约行为，并通过平等协商签订工资协议。 -/
def unionDutiesFulfilled
    (collectiveContract guidesSigning supervisesPerformance coordinatesCorrection
      equalWageNegotiation wageAgreement : Bool) : Bool :=
  collectiveContract && guidesSigning && supervisesPerformance &&
    coordinatesCorrection && equalWageNegotiation && wageAgreement

theorem wage_agreement_does_not_replace_contract_supervision :
    unionDutiesFulfilled true true false true true true = false := by decide

example : unionDutiesFulfilled true true true true true true = true := by decide
example : unionDutiesFulfilled true true true true false true = false := by decide

end LocalLaw.«福建省».«福州市».«福州市私营企业工会若干规定»
