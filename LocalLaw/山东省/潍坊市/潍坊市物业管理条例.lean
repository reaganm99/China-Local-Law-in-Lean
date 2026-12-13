import Std

/- 《潍坊市物业管理条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市物业管理条例»

/- 原文
第二十八条　业主在物业管理活动中，享有法律法规规定的选举权、被选举权、监督权、知情权、收益权等权利。业主应当按照法律法规以及临时管理规约、管理规约和业主大会议事规则等规定的程序行使业主权利，业主行使权利不得危及物业的安全，不得损害其他业主的合法权益。
-/

/- 业主行使权利的限制。业主应按规定程序行使权利，且不得危及物业安全或损害其他业主的合法权益。 -/
def ownerExerciseRequirements (followsProcedure endangersProperty harmsOtherOwnersRights : Bool) : Bool :=
  followsProcedure && !endangersProperty && !harmsOtherOwnersRights

theorem procedural_compliance_does_not_excuse_harm :
    ownerExerciseRequirements true false true = false := rfl

example : ownerExerciseRequirements true false false = true := rfl
example : ownerExerciseRequirements true true false = false := rfl
example : ownerExerciseRequirements false false false = false := rfl

/- 原文
第六十一条　因特殊情况，需要将住宅、车库或者其他附属设施改变为经营性用房的，除遵守法律法规以及管理规约外，应当经有利害关系的业主一致同意。
-/

/- 特殊情形下改作经营性用房。特殊情形下住宅、车库或其他附属设施改作经营性用房，须遵守法律法规和管理规约，并取得有利害关系的业主一致同意。 -/
def commercialConversionRequirements
    (compliesWithLaw compliesWithManagementRules unanimousConsent : Bool) : Bool :=
  compliesWithLaw && compliesWithManagementRules && unanimousConsent

theorem conversion_requires_unanimous_consent :
    commercialConversionRequirements true true false = false := rfl

example : commercialConversionRequirements true true true = true := rfl
example : commercialConversionRequirements true false true = false := rfl
example : commercialConversionRequirements false true true = false := rfl

end LocalLaw.«山东省».«潍坊市».«潍坊市物业管理条例»


/- 《潍坊市物业管理条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市物业管理条例».Extra78

/- 原文
第七十八条　村民委员会的物业管理职责参照本条例规定的居民委员会职责执行。
-/

/- 村民委员会的物业管理职责参照。对村民委员会处理的物业管理职责，采用本条例居民委员会职责作为参照依据。 -/
inductive Committee where
  | villagers | residents

inductive DutyReference where
  | residentsCommitteeProvisions
  deriving DecidableEq

def dutyReferenceUnderArticle78 (committee : Committee)
    (propertyManagement : Bool) : Option DutyReference :=
  match committee, propertyManagement with
  | .villagers, true => some .residentsCommitteeProvisions
  | _, _ => none

theorem villagePropertyDutyUsesResidentsRules :
    dutyReferenceUnderArticle78 .villagers true = some .residentsCommitteeProvisions :=
  rfl

example : dutyReferenceUnderArticle78 .villagers false = none := rfl
example : dutyReferenceUnderArticle78 .residents true = none := rfl
example : (dutyReferenceUnderArticle78 .villagers true).isSome = true := rfl

end LocalLaw.«山东省».«潍坊市».«潍坊市物业管理条例».Extra78
