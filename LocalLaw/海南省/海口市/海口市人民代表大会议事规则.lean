import Std

/- 《海口市人民代表大会议事规则》
海口市人民代表大会 · 索引公布日 2024-03-26，施行日 2024-03-26
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eeee414760f85
-/

namespace LocalLaw.«海南省».«海口市».«海口市人民代表大会议事规则»

/- 原文
第一条　根据《中华人民共和国宪法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律规定，结合市人民代表大会的实践经验，制定本规则。
-/

/- 所列行政规则。制定依据包括宪法及有关法律，并结合大会实践经验 -/
def rulesBasisRecorded (constitution relevantLaws assemblyExperience : Bool) : Bool := constitution && relevantLaws && assemblyExperience

theorem rulesBasisRecordedDecision (constitution relevantLaws assemblyExperience : Bool) :
    rulesBasisRecorded constitution relevantLaws assemblyExperience = (constitution && relevantLaws && assemblyExperience) := rfl

example : rulesBasisRecorded true true true = true := by decide
example : rulesBasisRecorded true true false = false := by decide

/- 原文
第二条　市人民代表大会坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，实行民主集中制原则，依法集体行使职权。
-/

/- 所列行政规则。依法集体行使职权，实行民主集中制，坚持三者有机统一 -/
def exerciseOfAssemblyPowers (unifiedPrinciples democraticCentralism lawful collective : Bool) : Bool := unifiedPrinciples && democraticCentralism && lawful && collective

theorem exerciseOfAssemblyPowersDecision (unifiedPrinciples democraticCentralism lawful collective : Bool) :
    exerciseOfAssemblyPowers unifiedPrinciples democraticCentralism lawful collective = (unifiedPrinciples && democraticCentralism && lawful && collective) := rfl

example : exerciseOfAssemblyPowers true true true true = true := by decide
example : exerciseOfAssemblyPowers true true true false = false := by decide

/- 原文
第三条　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
-/

/- 所列行政规则。大会坚持全过程人民民主，联系群众、听取意见、服务人民、对人民负责并受监督 -/
def assemblyPublicAccountability (wholeProcess contact listens serves accountable supervised : Bool) : Bool := wholeProcess && contact && listens && serves && accountable && supervised

theorem assemblyPublicAccountabilityDecision (wholeProcess contact listens serves accountable supervised : Bool) :
    assemblyPublicAccountability wholeProcess contact listens serves accountable supervised = (wholeProcess && contact && listens && serves && accountable && supervised) := rfl

example : assemblyPublicAccountability true true true true true true = true := by decide
example : assemblyPublicAccountability true true true true true false = false := by decide

/- 原文
第三十七条　审议和票决民生实事项目办法，另行规定。
-/

/- 所列行政规则。民生实事项目的审议及票决办法均另行规定 -/
def livelihoodMethodsSeparate (separateDeliberation separateVoting : Bool) : Bool := separateDeliberation && separateVoting

theorem livelihoodMethodsSeparateDecision (separateDeliberation separateVoting : Bool) :
    livelihoodMethodsSeparate separateDeliberation separateVoting = (separateDeliberation && separateVoting) := rfl

example : livelihoodMethodsSeparate true true = true := by decide
example : livelihoodMethodsSeparate true false = false := by decide

/- 原文
第四十三条　罢免案由主席团交各代表团审议后，提请全体会议表决；或者由主席团提议，经全体会议决定，组织调查委员会调查，由市人民代表大会下次会议根据调查委员会的报告审议决定。
-/

/- 所列行政规则。罢免案可经各代表团审议后提交全体会议表决，或依主席团提议和全体会议决定调查并由下次会议依据报告审议决定 -/
def removalMotionRoute (referredToDelegations plenaryVote presidiumProposes plenaryDecides investigated nextMeetingUsesReport : Bool) : Bool := (referredToDelegations && plenaryVote) || (presidiumProposes && plenaryDecides && investigated && nextMeetingUsesReport)

theorem removalMotionRouteDecision (referredToDelegations plenaryVote presidiumProposes plenaryDecides investigated nextMeetingUsesReport : Bool) :
    removalMotionRoute referredToDelegations plenaryVote presidiumProposes plenaryDecides investigated nextMeetingUsesReport = ((referredToDelegations && plenaryVote) || (presidiumProposes && plenaryDecides && investigated && nextMeetingUsesReport)) := rfl

example : removalMotionRoute false false true true true true = true := by decide
example : removalMotionRoute false false true true true false = false := by decide

/- 原文
第五十三条　在主席团对质询案作出处理决定前，提案人要求撤回的，对该质询案的审议即行终止。
-/

/- 所列行政规则。提案人在主席团作出处理决定前要求撤回质询案，审议即行终止 -/
def endsInquiryDeliberation (beforeDecision proposerRequestsWithdrawal : Bool) : Bool := beforeDecision && proposerRequestsWithdrawal

theorem endsInquiryDeliberationDecision (beforeDecision proposerRequestsWithdrawal : Bool) :
    endsInquiryDeliberation beforeDecision proposerRequestsWithdrawal = (beforeDecision && proposerRequestsWithdrawal) := rfl

example : endsInquiryDeliberation true true = true := by decide
example : endsInquiryDeliberation false true = false := by decide

/- 原文
第五十八条　市人民代表大会或者常务委员会认为必要时，可以不公布调查情况和材料。
-/

/- 所列行政规则。市人代会或者常委会认为必要时，可以不公布调查情况和材料 -/
def mayWithholdInvestigationMaterial (assemblyFindsNecessary committeeFindsNecessary : Bool) : Bool := assemblyFindsNecessary || committeeFindsNecessary

theorem mayWithholdInvestigationMaterialDecision (assemblyFindsNecessary committeeFindsNecessary : Bool) :
    mayWithholdInvestigationMaterial assemblyFindsNecessary committeeFindsNecessary = (assemblyFindsNecessary || committeeFindsNecessary) := rfl

example : mayWithholdInvestigationMaterial false true = true := by decide
example : mayWithholdInvestigationMaterial false false = false := by decide

end LocalLaw.«海南省».«海口市».«海口市人民代表大会议事规则»
