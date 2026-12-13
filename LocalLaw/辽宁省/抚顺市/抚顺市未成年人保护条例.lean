import Std

/- 《抚顺市未成年人保护条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127f6e5f43754
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市未成年人保护条例»

/- 原文
第二十五条　对侵害未成年人合法权益的行为，有关执法部门应当及时、优先立案调查，未成年人保护工作机构有权要求有关部门依法查处；对严重侵害未成年人的行为或者造成严重社会影响的侵害未成年人权益的事件，未成年人保护工作机构可以督促有关部门十五个工作日内依法处理并作出书面答复：逾期不作出答复也不处理的，未成年人保护工作机构有权建议同级人民政府或者上级组织责令其改正，并追究相关单位和责任人的责任。
-/

/- 严重侵害未成年人或造成严重社会影响的侵害权益事件。模型采用工作日计时，表达保护机构行使督促后，超过十五个工作日且既未答复又未处理时的建议权。 -/
def mayRecommendMinorProtectionCorrection (seriousHarm seriousSocialImpact urged : Bool)
    (elapsedWorkdays : Nat) (writtenReply handled : Bool) : Bool :=
  (seriousHarm || seriousSocialImpact) && urged && decide (15 < elapsedWorkdays) &&
    !writtenReply && !handled

theorem overdueUnansweredRecommendationIffUnprocessed (days : Nat) (handled : Bool)
    (overdue : 15 < days) :
    mayRecommendMinorProtectionCorrection true false true days false handled = !handled := by
  simp [mayRecommendMinorProtectionCorrection, overdue]

example : mayRecommendMinorProtectionCorrection false true true 16 false false = true := by decide
example : mayRecommendMinorProtectionCorrection true false true 15 false false = false := by decide
example : mayRecommendMinorProtectionCorrection true false true 16 false true = false := by decide

/- 原文
第二十七条　违反本条例的规定，法律、法规已规定行政处罚的，从其规定：法律、法规没有处罚规定，人民政府应当依据管理职责责令其改正，视情节对有关责任人员给予行政处分。
-/

/- 违反条例后的行政责任分流。法律、法规已有行政处罚规定的从其规定，无处罚规定时人民政府依管理职责责令改正。 -/
inductive MinorProtectionResponse where
  | followExistingPenalty
  | orderCorrection
  | neitherBranch
  deriving DecidableEq

def minorProtectionResponse (violation existingPenalty withinGovernmentDuties : Bool) :
    MinorProtectionResponse :=
  if violation then
    if existingPenalty then .followExistingPenalty
    else if withinGovernmentDuties then .orderCorrection
    else .neitherBranch
  else .neitherBranch

theorem existingPenaltyTakesPrecedence (withinGovernmentDuties : Bool) :
    minorProtectionResponse true true withinGovernmentDuties = .followExistingPenalty := by
  rfl

example : minorProtectionResponse true false true = .orderCorrection := by decide
example : minorProtectionResponse false true true = .neitherBranch := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市未成年人保护条例»
