import Std

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2023-11-17，施行日 2023-11-17
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国体育法》若干规定»

/- 原文
第三条　省、市、县（含县级市、区，下同）人民政府体育行政部门或者本级人民政府授权的机构（以下简称体育行政部门）主管本行政区域内的体育工作。其他有关部门和组织在各自的职权范围内管理体育工作。
-/

/- 体育工作的主管机关与属地。体育行政部门或本级政府授权机构主管其本行政区域内体育工作。 -/
inductive SportsOffice where
  | sportsAdministration
  | otherBody (authorizedBySameLevelGovernment : Bool)

def leadsSportsWork (office : SportsOffice) (inOwnRegion : Bool) : Bool :=
  inOwnRegion && match office with
    | .sportsAdministration => true
    | .otherBody authorized => authorized

theorem authorizedBodyLeadsLocally :
    leadsSportsWork (.otherBody true) true = true := rfl

example : leadsSportsWork .sportsAdministration true = true := rfl
example : leadsSportsWork (.otherBody true) false = false := rfl
example : leadsSportsWork (.otherBody false) true = false := rfl

/- 原文
第十条　发挥各级体育总会联系、团结各单项体育协会、运动员和体育工作者的作用。各单项体育协会管理该项运动的普及与提高工作，管理该项体育竞赛、训练；受各级体育行政部门委托，组队参加国内外体育比赛。
-/

/- 单项体育协会管理与受委托组队。单项体育协会负责该项运动普及提高、竞赛和训练管理，受体育行政部门委托组队参加国内外体育比赛。 -/
inductive AssociationTask where
  | promoteAndImprove | manageCompetition | manageTraining
  | organizeDomesticTeam | organizeInternationalTeam

def assignedAssociationTask (task : AssociationTask)
    (ownSport sportsAdministrationEntrustment : Bool) : Bool :=
  match task with
  | .promoteAndImprove | .manageCompetition | .manageTraining => ownSport
  | .organizeDomesticTeam | .organizeInternationalTeam => sportsAdministrationEntrustment

theorem noTeamMandateWithoutEntrustment (ownSport : Bool) :
    assignedAssociationTask .organizeDomesticTeam ownSport false = false ∧
    assignedAssociationTask .organizeInternationalTeam ownSport false = false :=
  ⟨rfl, rfl⟩

example : assignedAssociationTask .organizeInternationalTeam true true = true := rfl
example : assignedAssociationTask .manageCompetition false true = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国体育法》若干规定»
