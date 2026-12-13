import Std

/- 《成都市志愿服务条例》
成都市人民代表大会常务委员会 · 施行日 2005-06-06
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128229ae26490
-/

namespace LocalLaw.«四川省».«成都市».«成都市志愿服务条例»

/- 原文
第十七条　志愿服务的范围包括扶贫济困、帮残助老、扶幼助弱、抢险救灾、环境保护、社区服务、大型社会活动等社会公益活动。
-/

/- 志愿服务公益事项。扶贫关老扶幼、救灾环保、社区和大型公益活动等属志愿服务范围 -/
def voluntaryServiceScope (volunteerActivity helpingDisadvantaged disasterRelief environmentalProtection communityService publicEvent : Bool) : Bool :=
  volunteerActivity && (helpingDisadvantaged || disasterRelief || environmentalProtection || communityService || publicEvent)

theorem voluntaryServiceScopeBoundary :
    voluntaryServiceScope true true true true true true = true ∧ voluntaryServiceScope false true true true true true = false := by decide

example : voluntaryServiceScope true true true true true true = true := by decide
example : voluntaryServiceScope false true true true true true = false := by decide

/- 原文
第十八条　志愿服务的主要对象是有特殊困难需要帮助的社会成员和大型社会公益活动。
-/

/- 志愿服务主要对象。具有特殊困难需要帮助的人及大型社会公益活动为主要对象 -/
def volunteerPrimaryRecipients (socialMember specialDifficulty needsHelp largePublicWelfareActivity : Bool) : Bool :=
  (socialMember && specialDifficulty && needsHelp) || largePublicWelfareActivity

theorem volunteerPrimaryRecipientsBoundary :
    volunteerPrimaryRecipients true true true true = true ∧ volunteerPrimaryRecipients true true false false = false := by decide

example : volunteerPrimaryRecipients true true true true = true := by decide
example : volunteerPrimaryRecipients true true false false = false := by decide

/- 原文
第二十条　志愿者组织和志愿者与服务对象之间是自愿、平等和互相尊重的服务与被服务关系。
-/

/- 志愿者与服务对象关系。志愿组织及志愿者与服务对象之间须自愿平等互相尊重 -/
def volunteerServiceRelationshipPrinciples (volunteerOrganization volunteer recipientRelationship voluntary equal mutualRespect : Bool) : Bool :=
  (volunteerOrganization || volunteer) && recipientRelationship && voluntary && equal && mutualRespect

theorem volunteerServiceRelationshipPrinciplesBoundary :
    volunteerServiceRelationshipPrinciples true true true true true true = true ∧ volunteerServiceRelationshipPrinciples true true true true true false = false := by decide

example : volunteerServiceRelationshipPrinciples true true true true true true = true := by decide
example : volunteerServiceRelationshipPrinciples true true true true true false = false := by decide

/- 原文
第三十条　对非法利用志愿者组织名义、标志的行为，依法追究行为人法律责任。
-/

/- 志愿组织名称标志非法使用的责任。非法利用志愿组织名义或标志应追究法律责任 -/
def volunteerOrganizationIdentityMisuse (unlawful usesVolunteerOrganizationName usesVolunteerOrganizationLogo : Bool) : Bool :=
  unlawful && (usesVolunteerOrganizationName || usesVolunteerOrganizationLogo)

theorem volunteerOrganizationIdentityMisuseBoundary :
    volunteerOrganizationIdentityMisuse true true true = true ∧ volunteerOrganizationIdentityMisuse false true true = false := by decide

example : volunteerOrganizationIdentityMisuse true true true = true := by decide
example : volunteerOrganizationIdentityMisuse false true true = false := by decide

end LocalLaw.«四川省».«成都市».«成都市志愿服务条例»
