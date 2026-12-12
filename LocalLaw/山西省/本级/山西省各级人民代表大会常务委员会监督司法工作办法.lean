import Std

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
山西省人民代表大会常务委员会 · 索引公布日 2016-05-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
-/

namespace LocalLaw.«山西省».«本级».«山西省各级人民代表大会常务委员会监督司法工作办法»

/- 原文
第八条　各级人民代表大会内务司法委员会或者常务委员会有关工作机构应当在常务委员会听取和审议司法专项工作报告二十日前就有关事项组织调研，调研报告印发常务委员会会议。
调研可以采取听取专项汇报、召开座谈会、个别走访、随机抽查、实地察看、专家论证等多种形式进行。
-/

/- 司法专项工作报告听取审议前的调研时限。以内务司法委员会或有关工作机构为适用主体，调研须在报告听取审议至少二十日前组织。 -/
def researchLeadTime (daysBefore : Nat) : Bool := decide (20 ≤ daysBefore)

theorem research_lead_time_short (daysBefore : Nat) (h : daysBefore < 20) :
    researchLeadTime daysBefore = false := by
  simp [researchLeadTime, Nat.not_le.mpr h]

example : researchLeadTime 20 = true := by decide
example : researchLeadTime 19 = false := by decide

/- 原文
第九条　常务委员会听取和审议司法专项工作报告后，主任会议可以决定进行满意度测评。
常务委员会全体组成人员过半数对司法专项工作报告不满意的，常务委员会责成报告机关限期整改并重新报告。
-/

/- 满意度测评后限期整改并重新报告的触发条件。对司法专项工作报告不满意的人数超过常务委员会全体组成人员的一半。 -/
def rectificationRequired (dissatisfied total : Nat) : Bool :=
  decide (total < 2 * dissatisfied)

theorem half_does_not_trigger_rectification (dissatisfied total : Nat)
    (h : total = 2 * dissatisfied) : rectificationRequired dissatisfied total = false := by
  simp [rectificationRequired, h]

example : rectificationRequired 11 20 = true := by decide
example : rectificationRequired 10 20 = false := by decide
example : rectificationRequired 10 19 = true := by decide

/- 原文
第十一条　常务委员会对属于其职权范围内涉及司法工作的重大事项，需要作出决定、决议，但有关重大事实不清的，可以依据有关法律、法规的规定组织特定问题调查委员会。
特定问题调查委员会应当向常务委员会提出调查报告，作为常务委员会作出相应决议、决定和处理意见的依据。
-/

/- 组成特定问题调查委员会的条内情形。涉及司法工作的重大事项属于常委会职权范围，需要作出决定或决议，且有关重大事实不清。 -/
def investigationCondition (withinPowers majorJudicialMatter decisionNeeded factsUnclear : Bool) :
    Bool := withinPowers && majorJudicialMatter && decisionNeeded && factsUnclear

theorem investigation_requires_unclear_material_facts
    (withinPowers majorJudicialMatter decisionNeeded : Bool) :
    investigationCondition withinPowers majorJudicialMatter decisionNeeded false = false := by
  simp [investigationCondition]

example : investigationCondition true true true true = true := by decide
example : investigationCondition false true true true = false := by decide
example : investigationCondition true true true false = false := by decide

/- 原文
第十八条　常务委员会监督司法工作情况应当通过公报、网络、报刊、广播、电视、新闻发布会等途径向社会公开，接受人大代表和社会各界的监督，但涉及国家机密、商业秘密、个人隐私和其他不宜公开的事项除外。
-/

/- 司法工作监督情况的公开义务与例外。公开义务排除涉及国家机密、商业秘密、个人隐私和其他不宜公开的事项。 -/
def disclosureRequired (stateSecret tradeSecret privacy otherwiseUnsuitable : Bool) : Bool :=
  !(stateSecret || tradeSecret || privacy || otherwiseUnsuitable)

theorem disclosure_exceptions_remove_duty (stateSecret tradeSecret privacy otherwiseUnsuitable : Bool)
    (h : (stateSecret || tradeSecret || privacy || otherwiseUnsuitable) = true) :
    disclosureRequired stateSecret tradeSecret privacy otherwiseUnsuitable = false := by
  simp [disclosureRequired, h]

example : disclosureRequired false false false false = true := by decide
example : disclosureRequired false true false false = false := by decide
example : disclosureRequired false false false true = false := by decide

end LocalLaw.«山西省».«本级».«山西省各级人民代表大会常务委员会监督司法工作办法»
