import Std

/- 《定西市马家窑辛店寺洼遗址保护条例》
定西市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
-/

namespace LocalLaw.«甘肃省».«定西市».«定西市马家窑辛店寺洼遗址保护条例»

/- 原文
第三条　马家窑遗址、辛店遗址、寺洼遗址分别位于临洮县洮阳镇、辛店镇、衙下集镇。保护范围按照省人民政府划定并公布的保护范围执行；建设控制地带按照省人民政府批准，经依法划定并公布后执行。
-/

/- 建设控制地带执行程序。建设控制地带须经省政府批准并依法划定和公布后执行。 -/
def constructionZoneEffectRule (provincialApproval designatedLawfully published : Bool) : Bool :=
  provincialApproval && designatedLawfully && published

theorem constructionZoneEffect : constructionZoneEffectRule true true true = true := by decide

example : constructionZoneEffectRule true true true = true := by decide
example : constructionZoneEffectRule true true false = false := by decide

/- 原文
第十条　在马家窑遗址、辛店遗址和寺洼遗址保护范围内，不得建设与遗址保护无关的项目或者工程；不得擅自进行爆破、钻探、挖掘等作业。因特殊情况需要在马家窑遗址、辛店遗址和寺洼遗址保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，应当进行环境影响评价和遗址文物安全风险评估，并依法办理批准手续。
-/

/- 特殊工程的行政前置程序。保护范围内因特殊情况确需进行的其他建设工程，应进行环境影响评价和遗址文物安全风险评估，并依法办理批准手续。 -/
def exceptionalConstructionReviewRule (environmentalAssessment heritageAssessment approval : Bool) : Bool :=
  environmentalAssessment && heritageAssessment && approval

theorem exceptionalConstructionReview : exceptionalConstructionReviewRule true true true = true := by decide

example : exceptionalConstructionReviewRule true true true = true := by decide
example : exceptionalConstructionReviewRule false true true = false := by decide

/- 原文
第十二条　在马家窑遗址、辛店遗址和寺洼遗址建设控制地带内禁止从事下列活动：
（一）生产或者储存易燃、易爆、放射性、腐蚀性危险物品和其他危险物品；
（二）排放污染物，或者倾倒、焚烧垃圾和其他物品；
（三）法律、法规禁止的其他活动。
经依法批准在马家窑遗址、辛店遗址和寺洼遗址建设控制地带内进行建设工程或者开展其他活动，不得破坏遗址历史风貌。
-/

/- 经批准活动的历史风貌约束。在建设控制地带内经批准的活动仍受保护遗址历史风貌的约束。 -/
def historicalCharacterConstraintRule (approved damagesCharacter : Bool) : Bool :=
  approved && !damagesCharacter

theorem historicalCharacterConstraint : historicalCharacterConstraintRule true false = true := by decide

example : historicalCharacterConstraintRule true false = true := by decide
example : historicalCharacterConstraintRule true true = false := by decide

/- 原文
第十六条　临洮县自然资源、气象、生态环境、水务、林草、应急等部门应当将马家窑遗址、辛店遗址和寺洼遗址作为气象、地质灾害防护重点，实施灾害险情动态监测，预防和治理暴雨、洪水、山体滑坡、泥石流、土地沉陷崩塌等可能危及遗址安全的气象、地质灾害。
-/

/- 气象和地质灾害防护职责。临洮县有关部门应将三处遗址作为防护重点，实施动态监测并预防治理可能危及遗址的灾害。 -/
def siteDisasterPreventionRule (priority dynamicMonitoring preventionAndTreatment : Bool) : Bool :=
  priority && dynamicMonitoring && preventionAndTreatment

theorem siteDisasterPrevention : siteDisasterPreventionRule true true true = true := by decide

example : siteDisasterPreventionRule true true true = true := by decide
example : siteDisasterPreventionRule true false true = false := by decide

end LocalLaw.«甘肃省».«定西市».«定西市马家窑辛店寺洼遗址保护条例»
