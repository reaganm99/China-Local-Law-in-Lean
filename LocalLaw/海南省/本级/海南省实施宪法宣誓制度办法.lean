import Std

/- 《海南省实施宪法宣誓制度办法》
海南省人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-03-31
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d4d7f6fd310c1
-/

namespace LocalLaw.«海南省».«本级».«海南省实施宪法宣誓制度办法»

/- 原文
第五条　县级以上人民代表大会闭会期间，本级人民代表大会常务委员会任命的本级人民代表大会专门委员会个别副主任委员和部分委员，决定任命的本级人民政府个别副省长、副市长、副县长、副区长，在依照法定程序产生后，进行宪法宣誓。宣誓仪式由本级人民代表大会常务委员会主任会议组织。
-/

/- 人大闭会期间的有关任命。县级以上本级人大闭会期间，常委会任命专门委员会个别副主任委员、部分委员或者决定任命本级政府个别副职，依法定程序产生后宣誓，仪式由本级人大常委会主任会议组织。 -/
inductive RecessAppointment where
  | individualSpecialCommitteeDeputyChair | selectSpecialCommitteeMember
  | individualDeputyGovernor | individualDeputyMayor | individualDeputyCountyHead
  | individualDeputyDistrictHead

def RecessOathByChairpersonsMeeting (_role : RecessAppointment)
    (countyLevelOrAbove sameLevel congressInRecess standingCommitteeAction lawfullyAppointed : Bool) : Prop :=
  countyLevelOrAbove = true ∧ sameLevel = true ∧ congressInRecess = true ∧
    standingCommitteeAction = true ∧ lawfullyAppointed = true

theorem recessAppointmentOathOrganizer :
    RecessOathByChairpersonsMeeting .individualSpecialCommitteeDeputyChair true true true true true := by
  unfold RecessOathByChairpersonsMeeting
  decide

example : RecessOathByChairpersonsMeeting .individualDeputyCountyHead true true true true true := by
  unfold RecessOathByChairpersonsMeeting
  decide
example : ¬ RecessOathByChairpersonsMeeting .selectSpecialCommitteeMember true true false true true := by
  unfold RecessOathByChairpersonsMeeting
  decide

/- 原文
第七条　县级以上人民代表大会常务委员会任命的本级人民法院审判委员会委员、庭长、副庭长、审判员，本级人民检察院检察委员会委员、检察员，在依照法定程序产生后，进行宪法宣誓。宣誓仪式由本级人民法院、人民检察院分别组织。
-/

/- 法院与检察院有关任命的宣誓组织。县级以上人大常委会任命本级法院及检察院所列人员，依法定程序产生后宣誓，分别由本级法院和检察院组织。 -/
inductive JudicialPost where
  | adjudicationCommitteeMember | divisionChief | deputyDivisionChief | judge
  | procuratorialCommitteeMember | procurator

inductive JudicialOrganizer where
  | court | procuratorate
  deriving DecidableEq

def judicialOathOrganizer : JudicialPost → JudicialOrganizer
  | .adjudicationCommitteeMember | .divisionChief | .deputyDivisionChief | .judge => .court
  | .procuratorialCommitteeMember | .procurator => .procuratorate

def JudicialOathOrganizedBy (post : JudicialPost) (organizer : JudicialOrganizer)
    (countyLevelOrAbove sameLevel standingCommitteeAppointment lawfullyAppointed : Bool) : Prop :=
  countyLevelOrAbove = true ∧ sameLevel = true ∧ standingCommitteeAppointment = true ∧
    lawfullyAppointed = true ∧ judicialOathOrganizer post = organizer

theorem judgeOathOrganizedByCourt :
    JudicialOathOrganizedBy .judge .court true true true true := by
  unfold JudicialOathOrganizedBy
  decide

example : JudicialOathOrganizedBy .procurator .procuratorate true true true true := by
  unfold JudicialOathOrganizedBy
  decide
example : ¬ JudicialOathOrganizedBy .procurator .court true true true true := by
  unfold JudicialOathOrganizedBy
  decide
example : ¬ JudicialOathOrganizedBy .judge .court true true true false := by
  unfold JudicialOathOrganizedBy
  decide

end LocalLaw.«海南省».«本级».«海南省实施宪法宣誓制度办法»
