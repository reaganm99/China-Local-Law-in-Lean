import Std

/- 《无锡市数字化转型促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-06-08，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市数字化转型促进条例»

/- 原文
第二十五条　市、县级市、区人民政府及其有关部门应当在风险可控前提下推动发展数字金融，提升移动支付、资产交易、支付清算、登记托管、交易监管等关键环节智能化水平，充分发挥产业、金融、数据优势。推动建设城市级小微金融平台和供应链金融体系。
-/

/- 第一句数字金融发展职责。市、县级市、区人民政府及其有关部门在风险可控前提下推动发展数字金融 -/
def mustPromoteDigitalFinance
    (listedGovernment relevantDepartment controllableRisk : Bool) : Bool :=
  (listedGovernment || relevantDepartment) && controllableRisk

theorem listedActorTriggersDigitalFinanceDutyWithControlledRisk
    (listedGovernment relevantDepartment : Bool)
    (listed : (listedGovernment || relevantDepartment) = true) :
    mustPromoteDigitalFinance listedGovernment relevantDepartment true = true := by
  simp [mustPromoteDigitalFinance, listed]

example : mustPromoteDigitalFinance false true true = true := by decide
example : mustPromoteDigitalFinance true false false = false := by decide

/- 原文
第五十一条　市、县级市、区人民政府应当创新监管理念和方式，提升监管技术手段，建立数字化转型创新创业容错免责机制，对数字化转型领域的新产业、新技术、新业态、新模式实行包容审慎监管；对在数字化转型促进工作中出现失误或者偏差的有关部门及其工作人员，符合规定条件且勤勉尽责、未牟取私利的，不作负面评价。
-/

/- 末句评价例外。数字化转型促进工作中的有关部门及其工作人员发生失误或偏差，符合规定条件、勤勉尽责且未牟取私利的，不作负面评价 -/
def noNegativeEvaluation
    (coveredWorkError meetsPrescribedConditions diligent soughtPrivateGain : Bool) : Bool :=
  coveredWorkError && meetsPrescribedConditions && diligent && !soughtPrivateGain

theorem noNegativeEvaluationRequiresAllSafeguards
    (meetsPrescribedConditions diligent soughtPrivateGain : Bool) :
    noNegativeEvaluation true meetsPrescribedConditions diligent soughtPrivateGain = true ↔
      meetsPrescribedConditions = true ∧ diligent = true ∧ soughtPrivateGain = false := by
  cases meetsPrescribedConditions <;> cases diligent <;> cases soughtPrivateGain <;> decide

example : noNegativeEvaluation true true true false = true := by decide
example : noNegativeEvaluation true true true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市数字化转型促进条例»
