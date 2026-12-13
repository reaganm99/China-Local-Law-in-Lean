import Std

/- 《大连市知识产权保护与促进条例》
大连市人民代表大会常务委员会 · 索引公布日 2025-10-12，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市知识产权保护与促进条例»

/- 原文
第五条　市及区（市）县人民政府知识产权主管部门负责统筹协调本行政区域内知识产权保护与促进工作，依法承担专利、商标、地理标志、商业秘密等保护与促进的具体工作。
市及区（市）县著作权主管部门依法承担著作权的保护与促进的具体工作。
市及区（市）县人民政府农业农村、自然资源主管部门依法承担植物新品种的保护与促进的具体工作。
市及区（市）县人民政府发展改革、教育、科技、工业和信息化、公安、司法行政、财政、人力资源和社会保障、海洋发展、商务、文化和旅游等其他有关主管部门按照职责分工，负责知识产权保护与促进相关工作。
本条第二款、第三款规定的部门以下统称知识产权管理部门。
-/

/- 第二款、第三款和第五款。著作权、农业农村、自然资源主管部门属于本条例统称的知识产权管理部门，具体职责依主题区分 -/
inductive IPDepartment where
  | copyright | agriculture | naturalResources | other
  deriving DecidableEq

inductive IPSubject where
  | copyright | plantVarieties
  deriving DecidableEq

def ipManagementDepartment (department : IPDepartment) : Prop :=
  department = .copyright ∨ department = .agriculture ∨ department = .naturalResources

def managesListedSubject (department : IPDepartment) (subject : IPSubject) : Prop :=
  (department = .copyright ∧ subject = .copyright) ∨
    ((department = .agriculture ∨ department = .naturalResources) ∧ subject = .plantVarieties)

theorem agricultureManagementRole :
    ipManagementDepartment .agriculture ∧ managesListedSubject .agriculture .plantVarieties := by
  unfold ipManagementDepartment managesListedSubject
  decide

example : managesListedSubject .copyright .copyright := by
  unfold managesListedSubject
  decide

example : ¬ managesListedSubject .naturalResources .copyright := by
  unfold managesListedSubject
  decide

/- 原文
第十五条　市及区（市）县人民政府知识产权主管部门、知识产权管理部门应当会同公安机关及有管辖权的人民法院、人民检察院建立健全知识产权行政保护与司法保护衔接机制，加强行政机关和司法机关在案件移送、线索通报、信息共享等方面的协作联动。
-/

/- 行政保护与司法保护衔接机制。应会同公安机关和有管辖权的法院、检察院建立衔接机制，并加强三项列举的协作 -/
def ipCoordinationParticipants (police competentCourt competentProcuratorate : Bool) : Prop :=
  police = true ∧ competentCourt = true ∧ competentProcuratorate = true

def ipCoordinationPractices (caseTransfers leadNotices informationSharing : Bool) : Prop :=
  caseTransfers = true ∧ leadNotices = true ∧ informationSharing = true

theorem coordinationRequiresCompetentCourt (police competentProcuratorate : Bool) :
    ¬ ipCoordinationParticipants police false competentProcuratorate := by
  intro participants
  cases participants.2.1

example : ipCoordinationParticipants true true true ∧ ipCoordinationPractices true true true := by
  unfold ipCoordinationParticipants ipCoordinationPractices
  decide

example : ¬ ipCoordinationPractices true false true := by
  unfold ipCoordinationPractices
  decide

end LocalLaw.«辽宁省».«大连市».«大连市知识产权保护与促进条例»
