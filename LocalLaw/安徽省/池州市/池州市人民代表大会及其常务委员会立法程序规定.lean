import Std

/- 《池州市人民代表大会及其常务委员会立法程序规定》
池州市人民代表大会 · 施行日 2016-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9cd2d18b4
-/

namespace LocalLaw.«安徽省».«池州市».«池州市人民代表大会及其常务委员会立法程序规定»

/- 原文
第一条　根据《中华人民共和国立法法》和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本规定。
-/

/- 制定依据。以立法法及地方组织法为制定依据，并结合本市实际。 -/
def hasLegislativeBasis (legislationLaw organizationLaw localConditions : Bool) : Bool :=
  legislationLaw && organizationLaw && localConditions

theorem hasLegislativeBasisPositive : hasLegislativeBasis true true true = true := by decide

example : hasLegislativeBasis true true true = true := by decide
example : hasLegislativeBasis true false true = false := by decide

/- 原文
第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。
-/

/- 适用范围。市人大或其常委会制定、修改、解释或废止法规时适用。 -/
def appliesToMunicipalLegislation (congress standingCommittee enact amend interpret repeal : Bool) : Bool :=
  (congress || standingCommittee) && (enact || amend || interpret || repeal)

theorem appliesToMunicipalLegislationPositive : appliesToMunicipalLegislation false true false false true false = true := by decide

example : appliesToMunicipalLegislation false true false false true false = true := by decide
example : appliesToMunicipalLegislation false false true false false false = false := by decide

/- 原文
第十八条　常务委员会分组审议法规案时，应全文宣读法规草案或法规草案修改文本；提交常务委员会表决的法规草案表决稿，在表决前应在全体会议上全文宣读。
-/

/- 全文宣读。分组审议须全文宣读草案或修改文本，表决前另须在全体会议上全文宣读表决稿。 -/
def readingRequirementsMet (groupReview draftRead vote plenaryVoteDraftRead : Bool) : Bool :=
  (!groupReview || draftRead) && (!vote || plenaryVoteDraftRead)

theorem readingRequirementsMetPositive : readingRequirementsMet true true true true = true := by decide

example : readingRequirementsMet true true true true = true := by decide
example : readingRequirementsMet true true true false = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市人民代表大会及其常务委员会立法程序规定»
