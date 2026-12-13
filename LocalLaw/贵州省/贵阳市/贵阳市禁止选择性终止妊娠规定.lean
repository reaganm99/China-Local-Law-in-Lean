import Std

/- 《贵阳市禁止选择性终止妊娠规定》
贵阳市人民代表大会常务委员会 · 索引公布日 2017-06-29，施行日 2017-06-29
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市禁止选择性终止妊娠规定»

/- 原文
第八条　怀疑胎儿可能为伴性遗传病的，必须经按规定组成的专家组审核并出具医学意见，方能进行胎儿性别鉴定。
-/

/- 专家组审核及意见的行政前置程序。对该条所指事项，由按规定组成的专家组审核并出具医学意见 -/
def completesExpertReview (properlyConstituted reviewed opinionIssued : Bool) : Bool :=
  properlyConstituted && reviewed && opinionIssued
theorem reviewWithoutOpinionIsIncomplete (properlyConstituted : Bool) :
    completesExpertReview properlyConstituted true false = false := by
  cases properlyConstituted <;> rfl
example : completesExpertReview true true true = true := rfl
example : completesExpertReview false true true = false := rfl

/- 原文
第九条　符合法定生育条件、已领取计划生育证明、妊娠14周以上的妇女，除下列情形之一外，不得人工终止妊娠：
（一）胎儿患严重遗传性疾病的；
（二）胎儿有严重缺陷的；
（三）患严重疾病，继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的；
（四）其他特殊情形需要人工终止妊娠的。
-/

/- 条文适用范围和例外的行政判定。以法定生育条件、计划生育证明和规定的孕周范围确定本条适用对象，将列举的例外作为外部认定 -/
def restrictionApplies
    (meetsStatutoryBirthConditions hasFamilyPlanningCertificate meetsGestationalThreshold
      recognizedException : Bool) : Bool :=
  meetsStatutoryBirthConditions && hasFamilyPlanningCertificate &&
    meetsGestationalThreshold && !recognizedException
theorem recognizedExceptionExcludesThisProhibition (eligible certified threshold : Bool) :
    restrictionApplies eligible certified threshold true = false := by
  simp [restrictionApplies]
example : restrictionApplies true true true false = true := rfl
example : restrictionApplies true false true false = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市禁止选择性终止妊娠规定»
