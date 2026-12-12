import Std

/- 《连云港市残疾人保障条例》
连云港市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市残疾人保障条例»

/- 原文
第十八条　市、县（区）人民政府应当根据本区域残疾儿童的数量、分布状况和残疾类别积极开展多种形式的学前特殊教育。推动特殊教育学校和有条件的儿童福利机构、残疾儿童康复机构增设学前部或者附设幼儿园。
幼儿园应当创造条件，接收具有接受普通教育能力的学龄前残疾儿童入学，并为其提供融合教育。
-/

/- 幼儿园接收及融合教育。幼儿园应创造条件接收具有接受普通教育能力的学龄前残疾儿童，并为其提供融合教育。 -/
def inclusivePreschoolDuty (preschoolAge hasDisability canReceiveOrdinaryEducation : Bool) : Bool :=
  preschoolAge && hasDisability && canReceiveOrdinaryEducation

theorem inclusivePreschoolForEligibleChild :
    inclusivePreschoolDuty true true true = true := rfl

example : inclusivePreschoolDuty true true true = true := by decide
example : inclusivePreschoolDuty false true true = false := by decide

/- 原文
第三十一条　残疾人参加国际性、全国性、省级、市级残疾人文化、体育活动的集训、演出和比赛期间，所在学校应当保留其学籍，所在单位应当保障其福利待遇不变。
体育、人力资源和社会保障、教育、财政等行政部门和残疾人联合会应当完善残疾人运动员补贴、就学、退役、安置、就业等方面的保障措施。
-/

/- 参训、演出和比赛期间的保障。残疾人参加国际性、全国性、省级、市级残疾人文化或体育活动的集训、演出或比赛期间，学校保留学籍，单位保障福利待遇不变。 -/
inductive DisabilityActivityLevel where
  | international
  | national
  | provincial
  | municipal
  | other

inductive DisabilityActivityPhase where
  | intensiveTraining
  | performance
  | competition
  | other

def disabilityActivityProtection (participantHasDisability disabilityCultureOrSport : Bool)
    (level : DisabilityActivityLevel) (phase : DisabilityActivityPhase) : Bool :=
  participantHasDisability && disabilityCultureOrSport &&
    (match level with
     | .other => false
     | _ => true) &&
    (match phase with
     | .other => false
     | _ => true)

theorem cityCompetitionProtection :
    disabilityActivityProtection true true .municipal .competition = true := rfl

example : disabilityActivityProtection true true .national .intensiveTraining = true := by decide
example : disabilityActivityProtection true true .municipal .other = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市残疾人保障条例»
