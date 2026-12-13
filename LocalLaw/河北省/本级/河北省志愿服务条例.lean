import Std

/- 《河北省志愿服务条例》
河北省人民代表大会常务委员会 · 索引公布日 2021-09-29，施行日 2021-09-29
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
-/

namespace LocalLaw.«河北省».«本级».«河北省志愿服务条例»

/- 原文
第十一条　实行志愿者登记注册制度。
志愿者可以在志愿服务信息系统平台自行注册或者经本人同意，由其所属的志愿服务组织代为注册，成为注册志愿者。
志愿服务组织临时招募的个人，在当次志愿服务中享有与注册志愿者相同的权利，履行相同的义务。
-/

/- 志愿者登记注册及临时招募人员在当次服务中的待遇。通过信息系统平台自行注册或由所属组织经本人同意代为注册；组织临时招募的人员在当次服务中适用相同权利和义务。 -/
def qualifiesAsRegistered (selfRegistered organizationRegistered consented : Bool) : Bool :=
  selfRegistered || (organizationRegistered && consented)

def hasSameServiceRightsAndDuties (registered temporarilyRecruited inThatService : Bool) : Bool :=
  registered || (temporarilyRecruited && inThatService)

theorem registrationRoutes :
    qualifiesAsRegistered true false false = true ∧
    qualifiesAsRegistered false true true = true := by decide

example : qualifiesAsRegistered false true false = false := by decide
example : hasSameServiceRightsAndDuties false true true = true := by decide
example : hasSameServiceRightsAndDuties false true false = false := by decide

/- 原文
第四十四条　志愿服务基金应当用于：
（一）对志愿服务活动的资助；
（二）对因从事志愿服务活动遇到特殊困难的志愿者的救助；
（三）对开展志愿服务做出贡献的组织和志愿者的奖励；
（四）法律、法规和基金会章程规定的其他事项。
-/

/- 志愿服务基金用途。资助志愿服务活动，救助因从事志愿服务活动遇到特殊困难的志愿者，奖励作出贡献的组织和志愿者，以及法律、法规和基金会章程规定的其他事项。 -/
inductive VolunteerFundUse where
  | serviceFunding
  | relief (specialHardship causedByService : Bool)
  | reward (contributedToService : Bool)
  | other (prescribedUse : Bool)

def isPermittedFundUse (use : VolunteerFundUse) : Bool :=
  match use with
  | .serviceFunding => true
  | .relief specialHardship causedByService => specialHardship && causedByService
  | .reward contributedToService => contributedToService
  | .other prescribedUse => prescribedUse

theorem reliefRequiresCausalLink (specialHardship : Bool) :
    isPermittedFundUse (.relief specialHardship false) = false := by
  cases specialHardship <;> decide

example : isPermittedFundUse (.relief true true) = true := by decide
example : isPermittedFundUse (.relief false true) = false := by decide
example : isPermittedFundUse (.reward false) = false := by decide

end LocalLaw.«河北省».«本级».«河北省志愿服务条例»
