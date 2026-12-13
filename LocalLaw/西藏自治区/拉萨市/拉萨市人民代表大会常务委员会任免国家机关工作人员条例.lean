import Std

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2004-11-26
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市人民代表大会常务委员会任免国家机关工作人员条例»

/- 原文
第六条　市人大常委会任免本市国家审判机关下列人员：市中级人民法院副院长、庭长、副庭长、审判委员会委员、审判员。
-/

/- 市人大常委会任免本市国家审判机关人员。枚举市中级人民法院五类任免岗位。 -/
inductive StandingCommitteeAppointsCourtOfficerCase where
  | vicePresident
  | divisionChief
  | deputyDivisionChief
  | adjudicationCommitteeMember
  | judge
  | courtClerk

def standingCommitteeAppointsCourtOfficer : StandingCommitteeAppointsCourtOfficerCase → Bool
  | .vicePresident => true
  | .divisionChief => true
  | .deputyDivisionChief => true
  | .adjudicationCommitteeMember => true
  | .judge => true
  | .courtClerk => false

theorem standingCommitteeAppointsCourtOfficerIncludesVicePresident : standingCommitteeAppointsCourtOfficer .vicePresident = true := rfl

example : standingCommitteeAppointsCourtOfficer .judge = true := rfl
example : standingCommitteeAppointsCourtOfficer .courtClerk = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市人民代表大会常务委员会任免国家机关工作人员条例»
