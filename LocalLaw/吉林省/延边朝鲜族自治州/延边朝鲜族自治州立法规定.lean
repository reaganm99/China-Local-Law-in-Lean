import Std

/- 《延边朝鲜族自治州立法规定》
延边朝鲜族自治州人民代表大会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
-/

namespace LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州立法规定»

/- 原文
第七条　代表大会根据下列情况可以制定自治条例和单行条例：
（一）国家法律、行政法规或者吉林省地方性法规原则规定，根据自治州实际需要作出具体规定的；
（二）除国家专属立法权外，国家法律、行政法规及吉林省地方性法规没有规定，而根据自治州政治、经济、文化等各项事业发展情况需要制定的；
（三）根据自治州民族特点对国家法律、行政法规或者吉林省地方性法规的规定需要作出变通规定的；
（四）代表大会认为有必要制定的。
-/

/- 自治条例和单行条例的制定事由。代表大会可因需具体化上位规范原则规定、填补非国家专属立法的规范空白、按民族特点变通或自行认定必要而制定 -/
def mayEnactAutonomousRule
    (needsLocalSpecification exclusiveNationalPower noNationalOrProvincialRule
     developmentNeedsRule needsEthnicAdaptation congressDeemsNecessary : Bool) : Bool :=
  needsLocalSpecification ||
    (!exclusiveNationalPower && noNationalOrProvincialRule && developmentNeedsRule) ||
    needsEthnicAdaptation || congressDeemsNecessary

theorem exclusivePowerBlocksGapGround :
    mayEnactAutonomousRule false true true true false false = false := by decide

example : mayEnactAutonomousRule false false true true false false = true := by decide
example : mayEnactAutonomousRule false false true false false false = false := by decide

/- 原文
第八条　代表大会及其常务委员会可以依照立法法的规定，行使设区的市制定地方性法规的职权，根据下列情况可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规：
（一）为执行法律、行政法规和吉林省地方性法规的规定，需要根据自治州实际情况作出具体规定的；
（二）属于地方性事务，需要制定地方性法规的；
（三）除国家专属立法权外，国家尚未制定法律、行政法规的。
-/

/- 地方性法规的事项范围和制定事由。按本条属于设区的市立法职权范围的事项，还须符合三项制定事由之一 -/
def mayEnactLocalRegulation
    (withinSubjectCompetence needsLocalImplementation localMatterNeedsRegulation
     exclusiveNationalPower noNationalLawOrAdministrativeRegulation : Bool) : Bool :=
  withinSubjectCompetence &&
    (needsLocalImplementation || localMatterNeedsRegulation ||
      (!exclusiveNationalPower && noNationalLawOrAdministrativeRegulation))

theorem absenceOfNationalRuleWithinCompetence :
    mayEnactLocalRegulation true false false false true = true := by decide

example : mayEnactLocalRegulation true false true true false = true := by decide
example : mayEnactLocalRegulation false true true false true = false := by decide

/- 原文
第二十三条　法规案经过常务委员会会议两次审议，各方面意见比较一致时，可以就法规草案和关于提请审议法规草案的议案进行表决，决定是否列入代表大会会议议程。
调整事项较为单一或者部分修改的法规案，各方面意见比较一致，或者遇有紧急情形的，也可以经常务委员会会议一次审议即交付表决，决定是否列入代表大会会议议程。
不列入代表大会会议议程的法规案，常务委员会应当向提案人说明。
-/

/- 交付表决决定是否列入代表大会会议议程。两次审议且意见比较一致时可以交付表决；一次审议时，事项较单一或部分修改且意见比较一致，或者有紧急情形的，也可以交付表决 -/
def mayVoteOnCongressAgenda
    (readings : Nat) (singleIssue partialAmendment broadAgreement urgent : Bool) : Bool :=
  (decide (readings = 2) && broadAgreement) ||
    (decide (readings = 1) && (((singleIssue || partialAmendment) && broadAgreement) || urgent))

theorem urgencyRequiresOneReadingForExpeditedVote :
    mayVoteOnCongressAgenda 0 false false false true = false := by decide

example : mayVoteOnCongressAgenda 1 false false false true = true := by decide
example : mayVoteOnCongressAgenda 1 true false false false = false := by decide
example : mayVoteOnCongressAgenda 2 false false true false = true := by decide

/- 原文
第三十五条　未付表决需要进一步修改的法规草案，由主任会议交有关专门委员会同有关部门根据审议意见进行修改，并在下次或者以后的常务委员会会议审议之前作修改意见的报告。
交付代表大会或者常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定法规，可以按照规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程。
-/

/- 未获通过后的重新提案。法规案经代表大会或者常务委员会全体会议表决未获通过，提案人认为必须制定的，可以按规定程序重新提出 -/
def mayResubmitRejectedBill
    (putToPlenaryVote passed proposerDeemsNecessary : Bool) : Bool :=
  putToPlenaryVote && !passed && proposerDeemsNecessary

theorem rejectedBillMayBeResubmittedIfNecessary :
    mayResubmitRejectedBill true false true = true := by decide

example : mayResubmitRejectedBill true false true = true := by decide
example : mayResubmitRejectedBill false false true = false := by decide
example : mayResubmitRejectedBill true false false = false := by decide

end LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州立法规定»


/- 《延边朝鲜族自治州立法规定》
延边朝鲜族自治州人民代表大会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
-/

namespace LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州立法规定».Extra6

/- 原文
第六条　法规的规定应当明确、具体，结构严谨，条理清楚，语言文字符合规范，具有针对性和可行性，一般不作重复性规定，并与自治州制定的有关法规相衔接。
-/

/- 法规规定的起草要求。明确具体、结构严谨、条理清楚、语言文字符合规范、具有针对性和可行性并与州内有关法规衔接；重复性规定通常不作，单列通常情形。 -/
structure DraftQualities where
  clearAndSpecific : Bool
  rigorousStructure : Bool
  orderly : Bool
  standardLanguage : Bool
  targeted : Bool
  feasible : Bool
  coordinatedWithPrefectureLaw : Bool

def meetsDraftingRequirements (q : DraftQualities)
    (ordinaryCase duplicatesRules : Bool) : Bool :=
  q.clearAndSpecific && q.rigorousStructure && q.orderly &&
  q.standardLanguage && q.targeted && q.feasible &&
  q.coordinatedWithPrefectureLaw && (!ordinaryCase || !duplicatesRules)

theorem ordinaryDraftExcludesDuplication (q : DraftQualities) :
    meetsDraftingRequirements q true true = false := by
  simp [meetsDraftingRequirements]

example : meetsDraftingRequirements ⟨true, true, true, true, true, true, true⟩ true false = true := by decide
example : meetsDraftingRequirements ⟨true, true, true, true, true, true, false⟩ true false = false := by decide

end LocalLaw.«吉林省».«延边朝鲜族自治州».«延边朝鲜族自治州立法规定».Extra6
