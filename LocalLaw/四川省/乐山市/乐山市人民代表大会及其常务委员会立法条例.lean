import Std

/- 《乐山市人民代表大会及其常务委员会立法条例》
乐山市人民代表大会 · 索引公布日 2017-04-06
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
-/

namespace LocalLaw.«四川省».«乐山市».«乐山市人民代表大会及其常务委员会立法条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止和报批地方性法规，对市人民政府规章的备案审查，适用本条例。
-/

/- 地方性法规与政府规章备案审查。地方性法规制定、修改、废止和报批，以及市政府规章备案审查适用本条例。 -/
def art2Rule (localLawAction municipalRuleFilingReview : Bool) : Bool :=
  localLawAction || municipalRuleFilingReview

theorem localLegislativeProcedureCovered (localLawAction municipalRuleFilingReview : Bool)
    (h : (localLawAction || municipalRuleFilingReview) = true) : art2Rule localLawAction municipalRuleFilingReview = true := by
  exact h

example : art2Rule false true = true := by decide
example : art2Rule false false = false := by decide

/- 原文
第五十一条　市人民代表大会及其常务委员会制定、修改和废止地方性法规，应当在本级人民代表大会会议或者常务委员会会议审议表决一个月前，将地方性法规草案送省人民代表大会法制委员会和常务委员会法制工作机构征询意见。
-/

/- 地方性法规草案报送征询。制定、修改或废止地方性法规时，须在审议表决至少一个月前送省人大法制委员会及其常委会法制工作机构征求意见。 -/
def art51Rule (lawAction sentToCommittee sentToWorkingBody atLeastOneMonthBefore : Bool) : Bool :=
  lawAction && sentToCommittee && sentToWorkingBody && atLeastOneMonthBefore

theorem bothProvincialBodiesConsultedInTime (lawAction sentToCommittee sentToWorkingBody atLeastOneMonthBefore : Bool)
    (h : (lawAction && sentToCommittee && sentToWorkingBody && atLeastOneMonthBefore) = true) : art51Rule lawAction sentToCommittee sentToWorkingBody atLeastOneMonthBefore = true := by
  exact h

example : art51Rule true true true true = true := by decide
example : art51Rule true true true false = false := by decide

end LocalLaw.«四川省».«乐山市».«乐山市人民代表大会及其常务委员会立法条例»
