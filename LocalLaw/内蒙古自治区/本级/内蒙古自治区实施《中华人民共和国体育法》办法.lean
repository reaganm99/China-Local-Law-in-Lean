import Std

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国体育法》办法»

/- 原文
第三十二条　鼓励有条件的企业事业单位、高等院校、社会团体等组建高水平运动队，旗县级以上人民政府体育行政部门在其训练、竞赛、保障等方面给予支持。
-/

/- 高水平运动队的训练和竞赛支持。将符合条件并组建高水平运动队的列举组织纳入训练和竞赛支持，支持主体限于旗县级以上人民政府体育行政部门。 -/
def trainingOrCompetitionSupport (countyOrAbove sportsAuthority eligible listedOrganizer highLevelTeam training competition : Bool) : Bool :=
  countyOrAbove && sportsAuthority && eligible && listedOrganizer && highLevelTeam &&
    (training || competition)

theorem teamSupportRequiresSportsAuthority (level eligible organizer team training competition : Bool) :
    trainingOrCompetitionSupport level false eligible organizer team training competition = false := by
  simp [trainingOrCompetitionSupport]

example : trainingOrCompetitionSupport true true true true true false true = true := by decide
example : trainingOrCompetitionSupport true true false true true true false = false := by decide

/- 原文
第五十一条　旗县级以上人民政府体育行政部门推动建立体育纠纷多元化解机制，通过体育组织内部纠纷解决机制以及调解、仲裁等方式化解体育纠纷。
-/

/- 体育纠纷列举的化解方式。仅识别体育组织内部机制、调解、仲裁三种列举方式，且仅对体育纠纷适用。 -/
def usesListedDisputeRoute (sportsDispute internalMechanism mediation arbitration : Bool) : Bool :=
  sportsDispute && (internalMechanism || mediation || arbitration)

theorem arbitrationIsListedForSportsDisputes (internalMechanism mediation : Bool) :
    usesListedDisputeRoute true internalMechanism mediation true = true := by
  simp [usesListedDisputeRoute]

example : usesListedDisputeRoute true true false false = true := by decide
example : usesListedDisputeRoute false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区实施《中华人民共和国体育法》办法»
