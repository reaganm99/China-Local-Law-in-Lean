import Std

/- 《内蒙古自治区红十字会条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-01-07，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区红十字会条例»

/- 原文
第十条　旗县级以上红十字会理事会，由会员代表大会选举产生，向会员代表大会负责并报告工作，接受其监督。会长、副会长由理事会民主选举产生。
执行委员会是理事会的常设机构，人员组成由理事会决定，主持红十字会的日常工作，向理事会负责并报告工作。
旗县级以上红十字会可以设名誉会长和名誉副会长，名誉会长和名誉副会长由同级红十字会理事会聘请。
-/

/- 旗县级以上红十字会四类产生方式。理事会由会员代表大会选举产生，会长和副会长由理事会民主选举，执行委员会组成人员由理事会决定，已设置的名誉会长和名誉副会长由同级理事会聘请。 -/
inductive RedCrossPositionGroup where
  | council | presidentAndDeputies | executiveMembership | honoraryOfficers
  deriving DecidableEq

inductive RedCrossSelectingBody where
  | delegates | sameLevelCouncil
  deriving DecidableEq

inductive RedCrossFormationProcedure where
  | election | democraticElection | decision | appointment
  deriving DecidableEq

def redCrossFormation : RedCrossPositionGroup → RedCrossSelectingBody × RedCrossFormationProcedure
  | .council => (.delegates, .election)
  | .presidentAndDeputies => (.sameLevelCouncil, .democraticElection)
  | .executiveMembership => (.sameLevelCouncil, .decision)
  | .honoraryOfficers => (.sameLevelCouncil, .appointment)

theorem formationRequiresBodyAndProcedure (group : RedCrossPositionGroup)
    (body : RedCrossSelectingBody) (procedure : RedCrossFormationProcedure) :
    (body, procedure) = redCrossFormation group ↔
      body = (redCrossFormation group).1 ∧ procedure = (redCrossFormation group).2 := by
  cases group <;> simp [redCrossFormation]

example : (.sameLevelCouncil, .decision) = redCrossFormation .executiveMembership := rfl
example : (.delegates, .appointment) ≠ redCrossFormation .honoraryOfficers := by decide

/- 原文
第十一条　旗县级以上红十字会监事会，由会员代表大会选举产生，向会员代表大会负责并报告工作，接受其监督。监事长和副监事长由监事会民主推选产生，副监事长至少有一人为专职。
监事会依法对理事会、执行委员会执行相关法律、法规、规章和开展工作情况进行监督。
-/

/- 监事会民主推选及副监事长专职人数。监事长和副监事长由监事会民主推选，副监事长中至少一人专职。 -/
def supervisoryOfficerCriteria (chairSelected deputiesSelected : Bool)
    (fullTimeDeputies : Nat) : Bool :=
  chairSelected && deputiesSelected && decide (1 ≤ fullTimeDeputies)

theorem supervisoryOfficersRequireSelectionAndFullTimeDeputy
    (chairSelected deputiesSelected : Bool) (fullTimeDeputies : Nat) :
    supervisoryOfficerCriteria chairSelected deputiesSelected fullTimeDeputies = true ↔
      chairSelected = true ∧ deputiesSelected = true ∧ 1 ≤ fullTimeDeputies := by
  simp [supervisoryOfficerCriteria, and_assoc]

example : supervisoryOfficerCriteria true true 1 = true := rfl
example : supervisoryOfficerCriteria true true 0 = false := rfl
example : supervisoryOfficerCriteria true false 1 = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区红十字会条例»
