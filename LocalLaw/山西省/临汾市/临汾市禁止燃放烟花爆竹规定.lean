import Std

/- 《临汾市禁止燃放烟花爆竹规定》
临汾市人民代表大会常务委员会 · 索引公布日 2017-10-01，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市禁止燃放烟花爆竹规定»

/- 原文
第八条　市、县（市、区）人民政府应当加强对禁止燃放烟花爆竹工作的组织领导，统筹协调禁止燃放烟花爆竹工作中的重大事项。
市、县（市、区）人民政府公安部门是禁止燃放烟花爆竹工作的主管部门，安全生产监督管理、环境保护、质量技术监督、工商行政管理、住房保障和城乡建设等有关部门按照各自职责，做好相关工作。
居民委员会、村民委员会、物业服务机构等应当配合有关部门做好禁止燃放烟花爆竹工作。
-/

/- 居民委员会、村民委员会及物业服务机构。对属于本规定工作的事项，上述主体负有配合有关部门的义务 -/
inductive CommunityBody where
  | residentsCommittee | villagersCommittee | propertyService | individual

def owesCooperation (withinScope : Bool) (body : CommunityBody) : Bool :=
  withinScope && (match body with
  | .residentsCommittee | .villagersCommittee | .propertyService => true
  | .individual => false)

theorem listedCommunityBodiesCooperate (withinScope : Bool) :
    owesCooperation withinScope .residentsCommittee = withinScope ∧
    owesCooperation withinScope .villagersCommittee = withinScope ∧
    owesCooperation withinScope .propertyService = withinScope := by
  cases withinScope <;> decide

example : owesCooperation true .propertyService = true := by decide
example : owesCooperation false .villagersCommittee = false := by decide

/- 原文
第九条　本市各级人民政府及其有关部门应当开展禁止燃放烟花爆竹的宣传教育活动。
广播、电视、报刊、互联网等媒体单位应当开展禁止燃放烟花爆竹的公益宣传。
学校和未成年人的监护人应当对未成年人开展禁止燃放烟花爆竹的教育。
-/

/- 学校与未成年人监护人的教育义务。学校及未成年人监护人应对未成年人开展本条所指的教育 -/
inductive EducationActor where
  | school | guardian | media

def owesMinorEducation (audienceIsMinor : Bool) (actor : EducationActor) : Bool :=
  audienceIsMinor && (match actor with
  | .school | .guardian => true
  | .media => false)

theorem schoolAndGuardianEducateMinors (audienceIsMinor : Bool) :
    owesMinorEducation audienceIsMinor .school = audienceIsMinor ∧
    owesMinorEducation audienceIsMinor .guardian = audienceIsMinor := by
  cases audienceIsMinor <;> decide

example : owesMinorEducation true .guardian = true := by decide
example : owesMinorEducation false .school = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市禁止燃放烟花爆竹规定»
