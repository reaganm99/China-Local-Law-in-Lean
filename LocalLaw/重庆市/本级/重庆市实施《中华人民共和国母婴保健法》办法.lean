import Std

/- 《重庆市实施《中华人民共和国母婴保健法》办法》
重庆市人民代表大会常务委员会 · 索引公布日 2018-07-26，施行日 2018-07-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5e002208d5
-/

namespace LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国母婴保健法》办法»

/- 原文
第二条　母婴保健工作以保健为中心，以保障生殖健康为目的，实行保健和临床相结合，面向基层和预防为主的方针。
母婴保健事业的投入以国家为主，集体、个人共同参与。
-/

/- 母婴保健事业的投入主体。投入以国家为主，集体和个人共同参与。 -/
def fundingPattern (statePrimary collectiveParticipates individualParticipates : Bool) : Bool :=
  statePrimary && collectiveParticipates && individualParticipates

theorem individual_participation_required (state collective : Bool) :
    fundingPattern state collective false = false := by
  cases state <;> cases collective <;> rfl

example : fundingPattern true true true = true := rfl
example : fundingPattern true false true = false := rfl

/- 原文
第十五条　医疗保健机构应当在卫生行政部门划定的服务区域内，为孕妇、产妇、围产儿提供孕产期系统保健服务，其主要服务内容包括：
（一）为育龄妇女和孕产期提供孕育健康后代和防治遗传性疾病、地方病的医学指导与咨询；
（二）为孕产妇建立孕产妇系统保健手册（卡），定期为孕产妇进行产前检查，记录检查结果；
（三）为孕产妇提供卫生、营养、心理等方面的咨询和指导；
（四）筛查高危孕妇并对其进行重点监护；
（五）做好科学接生和新生儿复苏，以及产时、产后保健，降低孕产妇、围产儿的发病率和死亡率；
（六）为产妇进行定期产后访视；
（七）提供避孕、科学育儿等方面的咨询和指导；
（八）市以上卫生行政部门规定的其他服务内容。
-/

/- 服务地域和服务对象。卫生行政部门划定区域内的孕妇、产妇和围产儿属于机构服务对象。 -/
inductive Recipient where
  | pregnant | postpartum | perinatalInfant | other

def coveredRecipient (inAssignedArea : Bool) : Recipient → Bool
  | .pregnant | .postpartum | .perinatalInfant => inAssignedArea
  | .other => false

theorem outside_area_excluded (recipient : Recipient) :
    coveredRecipient false recipient = false := by
  cases recipient <;> rfl

example : coveredRecipient true .perinatalInfant = true := rfl
example : coveredRecipient true .other = false := rfl

/- 原文
第十七条　生育过严重缺陷患儿的妇女，或者夫妻一方属遗传性疾病可疑者，妊娠前应当到市卫生行政部门审批的医疗保健机构进行医学检查和咨询。
-/

/- 机构审批与时间条件。条文指定由市卫生行政部门审批的医疗保健机构，并规定妊娠前的时间要求。 -/
def timingAndInstitution (beforePregnancy cityHealthApproved : Bool) : Bool :=
  beforePregnancy && cityHealthApproved

theorem prior_timing_without_approval_insufficient :
    timingAndInstitution true false = false := rfl

example : timingAndInstitution true true = true := rfl
example : timingAndInstitution false true = false := rfl

/- 原文
第二十六条　卫生行政部门应逐步建立新生儿疾病筛查制度，医疗保健机构应逐步开展新生儿疾病筛查服务工作。
-/

/- 筛查制度建设与服务开展的行政分工。卫生行政部门逐步建立制度，医疗保健机构逐步开展服务。 -/
inductive Actor where
  | healthAdministration | careInstitution
inductive Duty where
  | establishSystem | provideServices

def gradualDuty : Actor → Duty
  | .healthAdministration => .establishSystem
  | .careInstitution => .provideServices

theorem different_rollout_roles :
    gradualDuty .healthAdministration ≠ gradualDuty .careInstitution := by
  intro h
  cases h

example : gradualDuty .healthAdministration = .establishSystem := rfl
example : gradualDuty .careInstitution ≠ .establishSystem := by
  intro h
  cases h

end LocalLaw.«重庆市».«本级».«重庆市实施《中华人民共和国母婴保健法》办法»
