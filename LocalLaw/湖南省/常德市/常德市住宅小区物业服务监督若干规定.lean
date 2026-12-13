import Std

/- 《常德市住宅小区物业服务监督若干规定》
常德市人民代表大会常务委员会 · 索引公布日 2025-04-23，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196a4765291575a
-/

namespace LocalLaw.«湖南省».«常德市».«常德市住宅小区物业服务监督若干规定»

/- 原文
第十条　违反本规定，有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分。构成犯罪的，依法追究其刑事责任：
（一）未在规定时限内组织成立物业管理委员会、首次业主大会会议筹备组、业主委员会换届选举筹备组，造成严重后果的；
（二）发现住宅小区内的违法行为，或者接到违法行为报告、投诉，未依法作出处理，造成严重后果的；
（三）利用参与住宅小区物业服务监督管理的便利获取不正当利益的；
（四）其他滥用职权、玩忽职守、徇私舞弊的行为。
-/

/- 住宅小区物业服务监督的责任条件。逾期组织成立或未依法处理违法行为须造成严重后果才触发该款处分。不当获利及其他滥用职权、玩忽职守、徇私舞弊行为单独触发。处分适用于负有责任的领导人员和直接责任人员，构成犯罪的依法追究刑事责任。 -/
def disciplinaryGround (lateOrganization seriousFromDelay
    awareOfViolation failedLawfulHandling seriousFromHandling
    improperGainFromSupervision otherAbuseNeglectOrFavoritism : Bool) : Bool :=
  (lateOrganization && seriousFromDelay) ||
    (awareOfViolation && failedLawfulHandling && seriousFromHandling) ||
    improperGainFromSupervision || otherAbuseNeglectOrFavoritism

def disciplineRequired (responsibleLeader directlyResponsible ground : Bool) : Bool :=
  (responsibleLeader || directlyResponsible) && ground

theorem seriousFailureToHandleTriggersDiscipline
    (lateOrganization seriousFromDelay improperGain otherMisconduct : Bool) :
    disciplineRequired false true
      (disciplinaryGround lateOrganization seriousFromDelay true true true
        improperGain otherMisconduct) = true := by
  cases lateOrganization <;> cases seriousFromDelay <;> rfl

example : disciplineRequired true false
    (disciplinaryGround false false false false false true false) = true := by decide
example : disciplineRequired false true
    (disciplinaryGround true false true true false false false) = false := by decide

end LocalLaw.«湖南省».«常德市».«常德市住宅小区物业服务监督若干规定»
