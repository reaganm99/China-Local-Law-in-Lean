import Std

/- 《浙江省实施《中华人民共和国体育法》办法》
浙江省人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
-/

namespace LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国体育法》办法»

/- 原文
第二十三条　学校对体育教师的待遇应当与其他学科教师同等对待，并保障其享受与工作特点相应的待遇。
-/

/- 学校体育教师待遇。学校同时承担同等待遇和保障与工作特点相应待遇两项义务。 -/
def schoolTeacherTreatment (equalTreatment jobSpecificTreatment : Bool) : Bool :=
  equalTreatment && jobSpecificTreatment

theorem equalTreatmentAloneInsufficient :
    schoolTeacherTreatment true false = false := rfl

example : schoolTeacherTreatment true true = true := by decide
example : schoolTeacherTreatment false true = false := by decide

/- 原文
第三十一条　体育竞赛实行公平、公正、有序竞争原则。
体育竞赛的组织者和运动员、教练员、裁判员应当遵守体育道德，不得弄虚作假、行贿受贿、营私舞弊。
在体育运动中禁止使用禁用的药物和方法。
体育行政部门应当加强对体育竞赛的监督管理。
-/

/- 体育竞赛监督管理。第四款由体育行政部门加强监督管理，第二款的竞赛行为义务另外由组织者、运动员、教练员和裁判员承担。 -/
inductive CompetitionRole where
  | sportsDepartment | organizer | athlete | coach | referee | other

def strengthensCompetitionOversight : CompetitionRole → Bool
  | .sportsDepartment => true
  | _ => false

def observesCompetitionEthics : CompetitionRole → Bool
  | .organizer | .athlete | .coach | .referee => true
  | _ => false

theorem competitionOrganizerAndDepartmentDuties :
    strengthensCompetitionOversight .sportsDepartment = true ∧
    observesCompetitionEthics .organizer = true := ⟨rfl, rfl⟩

example : observesCompetitionEthics .coach = true := by decide
example : strengthensCompetitionOversight .referee = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省实施《中华人民共和国体育法》办法»
