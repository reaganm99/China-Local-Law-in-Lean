import Std

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
深圳市人民代表大会常务委员会 · 索引公布日 2007-08-15
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定»

/- 原文
第三条　常务委员会选举联络人事任免工作委员会（以下简称选联任工委），是常务委员会代表工作的具体工作机构，负责代表工作的组织、协调、检查和落实，帮助代表解决执行代表职务中遇到的困难和问题。
-/

/- 代表工作的具体职责。选联任工委负责组织、协调、检查、落实并帮助解决代表履职困难。 -/
inductive RepresentativeDuty where
  | organize | coordinate | inspect | implement | assistRepresentatives | decideAppointment
  deriving DecidableEq

def liaisonDuties : List RepresentativeDuty :=
  [.organize, .coordinate, .inspect, .implement, .assistRepresentatives]

theorem assistanceAmongDuties : .assistRepresentatives ∈ liaisonDuties := by decide
example : .coordinate ∈ liaisonDuties := by decide
example : .decideAppointment ∉ liaisonDuties := by decide

/- 原文
第四条　市人民代表大会各专门委员会（以下简称专门委员会）、常务委员会各工作机构（以下简称工作机构）应当把为代表服务作为重要职责，由主任委员（主任）或者一名副主任委员（副主任）负责代表工作。
-/

/- 专门委员会及工作机构的负责人员。由主任委员或主任负责，亦可由一名副主任委员或副主任负责。 -/
def representativeWorkAssigned (chairResponsible : Bool) (deputiesResponsible : Nat) : Bool :=
  (chairResponsible && decide (deputiesResponsible = 0)) ||
    (!chairResponsible && decide (deputiesResponsible = 1))

theorem oneDeputyCanLead : representativeWorkAssigned false 1 = true := by decide
example : representativeWorkAssigned true 0 = true := by decide
example : representativeWorkAssigned false 2 = false := by decide

/- 原文
第五条　本规定所称的代表执行职务，是指代表出席人民代表大会会议或者列席常务委员会会议；常务委员会组成人员出席常务委员会会议；专门委员会组成人员出席专门委员会会议；代表参加市人民代表大会及其常务委员会、各专门委员会、各工作机构组织的执法检查、视察、调查等活动以及代表根据法律、法规进行的其他执行代表职务的活动。
-/

/- 代表执行职务的范围。会议参与依类别及资格判断，另含规定机关组织活动和其他依法履职活动。 -/
inductive RepresentativeActivity where
  | congressMeeting | observeStanding | attendStanding | specializedMeeting
  | organizedActivity | otherActivity

def countsAsRepresentativeWork
    (activity : RepresentativeActivity)
    (representative standingMember specializedMember organizedByListedBody otherwiseLawful : Bool) :
    Bool :=
  match activity with
  | .congressMeeting | .observeStanding => representative
  | .attendStanding => standingMember
  | .specializedMeeting => specializedMember
  | .organizedActivity => representative && organizedByListedBody
  | .otherActivity => representative && otherwiseLawful

theorem standingAttendanceRequiresMembership (r s o l : Bool) :
    countsAsRepresentativeWork .attendStanding r false s o l = false := by rfl
example : countsAsRepresentativeWork .observeStanding true false false false false = true := by decide
example : countsAsRepresentativeWork .organizedActivity true false false false false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定»


/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
深圳市人民代表大会常务委员会 · 索引公布日 2007-08-15
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定».Extra18

/- 原文
第十八条　常务委员会要把组织代表学习和培训列入工作内容，定期举行报告会、法制讲座，组织代表学习法律、法规和执行代表职务的专业知识，提高代表的综合素质和执行代表职务的能力。
-/

/- 人大常委会组织学习培训职责。将代表学习列入工作，定期报告会和法制讲座、组织学习履职知识 -/
def deputyEducationDuty (standingCommittee inWorkProgram regularTraining legalAndProfessionalKnowledge : Bool) : Bool :=
  standingCommittee && inWorkProgram && regularTraining && legalAndProfessionalKnowledge

theorem deputyEducationDutyBoundary :
    deputyEducationDuty true true true true = true ∧ deputyEducationDuty true true true false = false := by decide

example : deputyEducationDuty true true true true = true := by decide
example : deputyEducationDuty true true true false = false := by decide

/- 原文
第二十二条　常务委员会为代表提供专用信封和信笺，设立代表"专线电话"，建立代表室，为代表履行职责提供方便。
-/

/- 履职便利责任。常委会向代表提供专用信封信笺、专线电话和代表室 -/
def deputyDutySupport (standingCommittee servingDeputies dedicatedCorrespondenceMaterials dedicatedTelephone deputyOffice : Bool) : Bool :=
  standingCommittee && servingDeputies && dedicatedCorrespondenceMaterials && dedicatedTelephone && deputyOffice

theorem deputyDutySupportBoundary :
    deputyDutySupport true true true true true = true ∧ deputyDutySupport true true true true false = false := by decide

example : deputyDutySupport true true true true true = true := by decide
example : deputyDutySupport true true true true false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定».Extra18
