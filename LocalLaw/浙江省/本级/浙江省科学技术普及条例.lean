import Std

/- 《浙江省科学技术普及条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-05-26，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
-/

namespace LocalLaw.«浙江省».«本级».«浙江省科学技术普及条例»

/- 原文
第二十五条　利用财政性资金建设的科技馆等科普设施应当向公众免费开放。
利用财政性资金或者国有资本建设的重大科学工程、重点实验室、工程（技术）中心等科技创新基地，应当结合自身特色开发相应的科普功能，面向公众开展多种形式的科普活动。
鼓励社会力量投资兴办的实验室等科技设施向公众开放，为科普活动提供服务；免费或者优惠开放的，县（市、区）人民政府可以给予适当补贴。
-/

/- 第一款。财政性资金建设的科普设施须向公众免费开放 -/
def facilityOpeningSatisfied (scienceFacility fiscalConstruction publicOpening freeAdmission : Bool) : Bool :=
  !(scienceFacility && fiscalConstruction) || (publicOpening && freeAdmission)

theorem chargedAdmissionFails (publicOpening : Bool) :
    facilityOpeningSatisfied true true publicOpening false = false := by
  cases publicOpening <;> decide

example : facilityOpeningSatisfied true true true true = true := by decide
example : facilityOpeningSatisfied true true true false = false := by decide
example : facilityOpeningSatisfied true true false true = false := by decide

/- 原文
第三十九条　开展科普活动的组织、单位和个人应当对活动内容的科学性负责。
科普作品涉及尚未形成学术共识或者没有定论的科学类内容和观点的，创作主体应当声明其最新研究状态。
-/

/- 第二款。科普作品涉及未有学术共识或未有定论的科学内容或观点时，创作主体须声明最新研究状态 -/
def workDisclosureSatisfied (scienceContent noConsensus unsettled disclosedLatestStatus : Bool) : Bool :=
  !(scienceContent && (noConsensus || unsettled)) || disclosedLatestStatus

theorem unresolvedWithConsensusStillRequiresDisclosure (disclosed : Bool) :
    workDisclosureSatisfied true false true disclosed = disclosed := by
  cases disclosed <;> decide

example : workDisclosureSatisfied true true false true = true := by decide
example : workDisclosureSatisfied true true false false = false := by decide
example : workDisclosureSatisfied true false false false = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省科学技术普及条例»
