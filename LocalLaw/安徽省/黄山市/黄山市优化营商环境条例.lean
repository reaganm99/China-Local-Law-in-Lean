import Std

/- 《黄山市优化营商环境条例》
黄山市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b849b30484182
-/

namespace LocalLaw.«安徽省».«黄山市».«黄山市优化营商环境条例»

/- 原文
第二十七条　对市场主体违法行为轻微并及时改正，没有造成危害后果的，不予行政处罚。初次违法且危害后果轻微并及时改正的，可以不予行政处罚。
-/

/- 市场主体不予行政处罚的两类条件。轻微违法及时改正且无危害后果的，应不予处罚。初次违法、危害后果轻微且及时改正的，可以不予处罚。 -/
def mandatoryNonPenalty (minorViolation correctedPromptly noHarm : Bool) : Bool :=
  minorViolation && correctedPromptly && noHarm

def discretionaryNonPenalty (firstViolation minorHarm correctedPromptly : Bool) : Bool :=
  firstViolation && minorHarm && correctedPromptly

theorem minorCorrectedViolationRequiresNoPenalty (minorViolation correctedPromptly noHarm : Bool)
    (minor : minorViolation = true) (corrected : correctedPromptly = true)
    (harmless : noHarm = true) :
    mandatoryNonPenalty minorViolation correctedPromptly noHarm = true := by
  simp [mandatoryNonPenalty, minor, corrected, harmless]

example : mandatoryNonPenalty true true true = true := by decide
example : mandatoryNonPenalty true true false = false := by decide
example : discretionaryNonPenalty true true true = true := by decide
example : discretionaryNonPenalty false true true = false := by decide

/- 原文
第三十四条　有关单位和个人在法治框架内探索营商环境改革创新中出现失误或者偏差，具备下列情形的，可以按照规定免除或者减轻责任：
（一）符合国家和省确定的改革方向和政策取向，有利于改革创新和高质量发展；
（二）决策及其执行程序符合法律、法规规定；
（三）相关人员履行了勤勉尽责义务且未谋取非法利益；
（四）未恶意串通损害公共利益和他人合法权益；
（五）未造成严重后果，并主动挽回损失、消除不良影响。
-/

/- 营商环境改革创新失误或偏差的责任免除或减轻。在法治框架内探索改革创新出现失误或者偏差，并满足列举的五项条件时，可以依规定免除或减轻责任。 -/
def responsibilityReliefAvailable
    (reformErrorWithinLegalFramework policyAlignedAndBeneficial lawfulProcedure
     diligentWithoutIllegalGain noMaliciousCollusion noSeriousImpactAndRemedied : Bool) : Bool :=
  reformErrorWithinLegalFramework && policyAlignedAndBeneficial && lawfulProcedure &&
    diligentWithoutIllegalGain && noMaliciousCollusion && noSeriousImpactAndRemedied

theorem unlawfulProcedureBlocksArticleRelief
    (reformErrorWithinLegalFramework policyAlignedAndBeneficial diligentWithoutIllegalGain
     noMaliciousCollusion noSeriousImpactAndRemedied : Bool) :
    responsibilityReliefAvailable reformErrorWithinLegalFramework policyAlignedAndBeneficial false
      diligentWithoutIllegalGain noMaliciousCollusion noSeriousImpactAndRemedied = false := by
  simp [responsibilityReliefAvailable]

example : responsibilityReliefAvailable true true true true true true = true := by decide
example : responsibilityReliefAvailable true true false true true true = false := by decide

end LocalLaw.«安徽省».«黄山市».«黄山市优化营商环境条例»
