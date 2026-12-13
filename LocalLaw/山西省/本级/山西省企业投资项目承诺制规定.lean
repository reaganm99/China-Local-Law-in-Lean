import Std

/- 《山西省企业投资项目承诺制规定》
山西省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b6f2f8bb011f
-/

namespace LocalLaw.«山西省».«本级».«山西省企业投资项目承诺制规定»

/- 原文
第十七条　企业投资项目涉及的行政事业性收费和政府性基金实行清单管理，统一收费依据、收费项目、收费标准。
收费清单在在线政务服务平台、省投资项目在线审批监管平台实时发布，实行动态调整。
-/

/- 收费清单管理。行政事业性收费和政府性基金统一收费依据、项目和标准，并在两个平台实时发布、动态调整 -/
inductive ProjectCharge where
  | administrativeFee | governmentFund | other

def chargeRegisterRequired : ProjectCharge → Bool
  | .administrativeFee | .governmentFund => true
  | .other => false

def chargeRegisterCompliant (uniformBasis uniformItems uniformRates
    governmentPortalRealtime investmentPortalRealtime updated : Bool) : Bool :=
  uniformBasis && uniformItems && uniformRates &&
    governmentPortalRealtime && investmentPortalRealtime && updated

theorem covered_charge_requires_register :
    chargeRegisterRequired .administrativeFee = true ∧
    chargeRegisterRequired .governmentFund = true := by decide

example : chargeRegisterCompliant true true true true true true = true := by decide
example : chargeRegisterCompliant true true true true false true = false := by decide

/- 原文
第二十五条　在推进企业投资项目承诺制过程中出现工作失误，并符合下列条件的，对有关单位和个人不作负面评价，免除相关责任：
（一）符合国家和省确定的改革方向；
（二）决策程序合法；
（三）勤勉尽责且未牟取私利；
（四）及时校正工作失误，主动挽回损失、消除不良影响或者有效阻止危害结果发生。
-/

/- 工作失误的评价与责任。在推进承诺制中出现工作失误，符合改革方向、程序合法、勤勉且无私利并及时校正，且达到规定的补救条件之一 -/
def mistakeRelief (inImplementation mistake reformDirection lawfulProcedure diligent
    privateGain corrected recoveredLoss removedImpact preventedHarm : Bool) : Bool :=
  inImplementation && mistake && reformDirection && lawfulProcedure && diligent &&
    !privateGain && corrected && (recoveredLoss || removedImpact || preventedHarm)

theorem preventing_harm_completes_relief_conditions (recoveredLoss removedImpact : Bool) :
    mistakeRelief true true true true true false true recoveredLoss removedImpact true =
      true := by
  simp [mistakeRelief]

example : mistakeRelief true true true true true false true false true false = true := by decide
example : mistakeRelief true true true true true true true false true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省企业投资项目承诺制规定»
