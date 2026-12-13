import Std

/- 《海口市志愿服务条例》
海口市人民代表大会常务委员会 · 索引公布日 2019-06-06，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9d32f674292e
-/

namespace LocalLaw.«海南省».«海口市».«海口市志愿服务条例»

/- 原文
第二十三条　志愿服务活动的范围主要包括扶贫助困、帮孤助残、支教助学、医疗救护、应急救援、法律援助、生态保护、文化保护、治安防范、交通疏导、展会服务、赛事服务、旅游服务、文明宣传、普法宣传、健康宣传等社会公益服务活动。
-/

/- 志愿服务范围。条文例示扶贫助困至健康宣传等社会公益服务，模型按活动类别核对。 -/
inductive VolunteerService where
  | povertyAssistance | orphanAndDisabilitySupport | tutoring | medicalAid | emergencyRescue
  | legalAid | ecologicalProtection | culturalProtection | publicSafety | trafficGuidance
  | exhibitions | sportsEvents | tourism | civilityCampaign | legalCampaign | healthCampaign
  | otherPublicService | unrelated
  deriving DecidableEq
def volunteerScope (publicInterest : Bool) (service : VolunteerService) : Bool :=
  publicInterest && (service != .unrelated)
theorem ecologicalVolunteerScopeIff (publicInterest : Bool) :
    volunteerScope publicInterest .ecologicalProtection = true ↔ publicInterest = true := by
  cases publicInterest <;> decide
example : volunteerScope true .legalAid = true := by decide
example : volunteerScope false .legalAid = false := by decide

end LocalLaw.«海南省».«海口市».«海口市志愿服务条例»
