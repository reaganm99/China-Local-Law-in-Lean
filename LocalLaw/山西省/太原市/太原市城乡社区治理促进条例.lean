import Std

/- 《太原市城乡社区治理促进条例》
太原市人民代表大会常务委员会 · 索引公布日 2021-04-13，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff808181799df6140179b22f45623856
-/

namespace LocalLaw.«山西省».«太原市».«太原市城乡社区治理促进条例»

/- 原文
第二十四条　市、县（市、区）人民政府及其部门应当采取措施减轻居（村）民委员会工作负担，严格落实不应由基层群众性自治组织出具证明事项清单，对居（村）民委员会提出的本社区的意见建议，应当及时办理，不得转交居（村）民委员会办理。
-/

/- 本社区意见建议办理。市、县（市、区）人民政府及其部门应当及时办理居（村）民委员会提出的本社区意见建议，不得转交该委员会办理 -/
def communitySuggestionCompliant
    (coveredAuthority committeeSubmitted ownCommunity timely transferredToCommittee : Bool) : Bool :=
  !(coveredAuthority && committeeSubmitted && ownCommunity) ||
    (timely && !transferredToCommittee)

theorem timelyTransferStillFails :
    communitySuggestionCompliant true true true true true = false := by decide

example : communitySuggestionCompliant true true true true false = true := by decide
example : communitySuggestionCompliant true true true false false = false := by decide

/- 原文
第二十五条　县（市、区）人民政府及其有关部门应当指导建立由城乡社区党组织、居（村）民委员会牵头，居民参与的议事协商机制，引导居（村）民委员会开展灵活多样的协商活动。对涉及城乡社区公共利益的重大决策事项、关乎居民群众切身利益的实际困难问题以及矛盾纠纷等，一般由城乡社区协商解决。\
鼓励城乡社区居民积极参与需求表达、协商议事、问题解决，集聚群众力量化解矛盾纠纷。
-/

/- 社区议事协商机制。县（市、区）人民政府及其有关部门应当指导建立由城乡社区党组织和居（村）民委员会牵头、居民参与的机制，并引导委员会开展协商活动 -/
def consultationMechanismCompliant
    (partyOrganizationLeads committeeLeads residentsParticipate guidesActivities : Bool) : Bool :=
  partyOrganizationLeads && committeeLeads && residentsParticipate && guidesActivities

theorem missingResidentParticipation :
    consultationMechanismCompliant true true false true = false := by decide

example : consultationMechanismCompliant true true true true = true := by decide
example : consultationMechanismCompliant true false true true = false := by decide

end LocalLaw.«山西省».«太原市».«太原市城乡社区治理促进条例»
