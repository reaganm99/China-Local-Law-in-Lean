import Std

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2026-06-05，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国农业技术推广法》办法»

/- 原文
第二十条　农业技术推广活动应当按照试验、示范、培训、推广、反馈的规范程序进行，执行相应的技术标准或者规程，保证推广工作的质量。
-/

/- 推广活动程序及质量义务。按试验、示范、培训、推广、反馈的顺序建模，并同时要求执行相应标准或规程及保证工作质量 -/
inductive PromotionStage where
  | trial | demonstration | training | dissemination | feedback
  deriving DecidableEq

def promotionProcessCompliant (stages : List PromotionStage)
    (followsStandardOrProcedure ensuresQuality : Prop) : Prop :=
  stages = [.trial, .demonstration, .training, .dissemination, .feedback] ∧
    followsStandardOrProcedure ∧ ensuresQuality

theorem promotionWithoutFeedbackNoncompliant (standards quality : Prop) :
    ¬ promotionProcessCompliant [.trial, .demonstration, .training, .dissemination]
      standards quality := by
  intro compliant
  exact (by decide : ([.trial, .demonstration, .training, .dissemination] :
    List PromotionStage) ≠ [.trial, .demonstration, .training, .dissemination, .feedback])
    compliant.1

example : promotionProcessCompliant [.trial, .demonstration, .training, .dissemination, .feedback]
    True True := by
  unfold promotionProcessCompliant
  decide

example : ¬ promotionProcessCompliant
    [.trial, .training, .demonstration, .dissemination, .feedback] True True := by
  unfold promotionProcessCompliant
  decide

/- 原文
第二十一条　各类农业技术推广主体可以通过技术培训、现场观摩、实地指导、信息推送等方式，向农业劳动者和农业生产经营组织推广农业技术。
向农业劳动者和农业生产经营组织推广的农业技术，应当在推广地区或者与其自然生态条件相似的地区进行试验，证明其具有先进性、适用性和安全性。
-/

/- 推广前试验的区域及证明要求。向农业劳动者和农业生产经营组织推广的技术须在推广地区或与其自然生态条件相似的地区试验，且证明先进性、适用性和安全性 -/
def promotionTrialSufficient (trialInTargetRegion trialInSimilarEcologyRegion
    provesAdvancement provesApplicability provesSafety : Prop) : Prop :=
  (trialInTargetRegion ∨ trialInSimilarEcologyRegion) ∧
    provesAdvancement ∧ provesApplicability ∧ provesSafety

theorem trialOutsideTargetRequiresSimilarEcology
    {inTarget similar advanced applicable safe : Prop}
    (sufficient : promotionTrialSufficient inTarget similar advanced applicable safe)
    (outsideTarget : ¬ inTarget) : similar :=
  sufficient.1.resolve_left outsideTarget

example : promotionTrialSufficient False True True True True := by
  unfold promotionTrialSufficient
  decide

example : ¬ promotionTrialSufficient True False True True False := by
  unfold promotionTrialSufficient
  decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国农业技术推广法》办法»
