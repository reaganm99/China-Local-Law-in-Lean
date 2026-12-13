import Std

/- 《太原市艾滋病性病防治条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2017-12-04
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f276c58f70e60
-/

namespace LocalLaw.«山西省».«太原市».«太原市艾滋病性病防治条例»

/- 原文
第三十九条　农业、民政、财政等有关部门以及工会、共青团、妇联等社会团体应当扶持有劳动能力的艾滋病病毒感染者和艾滋病病人，从事力所能及的生产劳动。
-/

/- 有关部门及社会团体的生产劳动扶持。条文所列部门及团体应扶持有劳动能力的艾滋病病毒感染者及病人从事力所能及的生产劳动 -/
def workSupportRequired
    (listedBody hasHiv hasAids canWork : Bool) : Bool :=
  listedBody && (hasHiv || hasAids) && canWork

theorem workSupportDutyApplies
    (listedBody hasHiv hasAids canWork : Bool)
    (body : listedBody = true) (status : (hasHiv || hasAids) = true)
    (ability : canWork = true) :
    workSupportRequired listedBody hasHiv hasAids canWork = true := by
  simp [workSupportRequired, body, status, ability]

example : workSupportRequired true false true true = true := by decide
example : workSupportRequired true true false false = false := by decide

/- 原文
第四十一条　任何单位和个人不得歧视艾滋病病毒感染者和艾滋病病人及其家属，不得侵犯艾滋病病毒感染者、艾滋病病人及其家属依法享有的医疗服务、劳动就业、学习和参加社会活动的权利。
-/

/- 依法享有的社会活动权利。任何单位和个人均不得侵犯艾滋病病毒感染者、病人或其家属依法享有的参加社会活动的权利 -/
def socialParticipationInfringementProhibited
    (hasHiv hasAids familyMember lawfulRight infringes : Bool) : Bool :=
  (hasHiv || hasAids || familyMember) && lawfulRight && infringes

theorem socialParticipationRightProtected
    (hasHiv hasAids familyMember lawfulRight infringes : Bool)
    (covered : (hasHiv || hasAids || familyMember) = true)
    (right : lawfulRight = true) (act : infringes = true) :
    socialParticipationInfringementProhibited
      hasHiv hasAids familyMember lawfulRight infringes = true := by
  simp [socialParticipationInfringementProhibited, covered, right, act]

example : socialParticipationInfringementProhibited false false true true true = true := by decide
example : socialParticipationInfringementProhibited false false true false true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市艾滋病性病防治条例»
