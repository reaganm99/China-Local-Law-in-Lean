import Std

/- 《朝阳市人民代表大会及其常务委员会立法条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2019-03-30，施行日 2019-03-30
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市人民代表大会及其常务委员会立法条例»

/- 原文
第十五条　拟订年度立法计划的同时，确定一定数量的立法论证项目。立法论证项目应当是拟订下一年度立法计划的基础，未经论证的项目一般不得列入下一年度立法计划。
-/

/- 下一年度立法计划的一般规则。以一般情形作为输入，核对未经论证即列入下一年度立法计划的情形。 -/
def legislativePlanRespectsReview (ordinary reviewed included : Bool) : Bool :=
  !(ordinary && !reviewed && included)

theorem ordinaryPlanBarsUndemonstratedProject :
    legislativePlanRespectsReview true false true = false := by decide

example : legislativePlanRespectsReview true true true = true := by decide
example : legislativePlanRespectsReview true false true = false := by decide

/- 原文
第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及起草、修改的说明向社会公布，征求意见，但是经主任会议决定不予公布的除外。公布征求意见的采纳情况以适当形式向社会反馈。
-/

/- 会后公开征求意见及主任会议例外。以列入议程、会议已结束且主任会议未决定不公布为公开义务的触发条件。 -/
def draftPublicationDue (onAgenda meetingEnded directorsWithhold : Bool) : Bool :=
  onAgenda && meetingEnded && !directorsWithhold

theorem directorsDecisionExceptsPublication (onAgenda meetingEnded : Bool) :
    draftPublicationDue onAgenda meetingEnded true = false := by
  simp [draftPublicationDue]

example : draftPublicationDue true true false = true := by decide
example : draftPublicationDue true false false = false := by decide

end LocalLaw.«辽宁省».«朝阳市».«朝阳市人民代表大会及其常务委员会立法条例»


/- 《朝阳市人民代表大会及其常务委员会立法条例》
朝阳市人民代表大会常务委员会 · 索引公布日 2019-03-30，施行日 2019-03-30
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
-/

namespace LocalLaw.«辽宁省».«朝阳市».«朝阳市人民代表大会及其常务委员会立法条例».Extra68

/- 原文
第六十八条　地方性法规的解释权属于市人民代表大会常务委员会。
-/

/- 朝阳市地方性法规的解释权归属。根据机关身份判断是否享有朝阳市地方性法规的解释权。 -/
inductive CityBody where
  | peoplesCongress
  | standingCommittee
  | peoplesGovernment
  | other
  deriving DecidableEq

def hasLocalRegulationInterpretationPower : CityBody → Bool
  | .standingCommittee => true
  | _ => false

theorem interpretationPowerIffStandingCommittee (body : CityBody) :
    hasLocalRegulationInterpretationPower body = true ↔ body = .standingCommittee := by
  cases body <;> simp [hasLocalRegulationInterpretationPower]

example : hasLocalRegulationInterpretationPower .standingCommittee = true := by decide

example : hasLocalRegulationInterpretationPower .peoplesCongress = false := by decide

end LocalLaw.«辽宁省».«朝阳市».«朝阳市人民代表大会及其常务委员会立法条例».Extra68
