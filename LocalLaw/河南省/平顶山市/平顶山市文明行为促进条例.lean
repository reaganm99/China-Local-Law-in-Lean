import Std

/- 《平顶山市文明行为促进条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市文明行为促进条例»

/- 原文
第十六条　公民应当文明就医，自觉遵守下列规范：
（一）文明就医，遵守诊疗服务制度；
（二）尊重医务人员，配合开展诊疗活动；
（三）尊重其他患者隐私；
（四）通过合法途径解决医疗纠纷；
（五）其他应当遵守的文明就医行为规范。
-/

/- 第三、四项。文明就医时应尊重其他患者隐私，发生医疗纠纷时应通过合法途径解决。 -/
def compliesWithPatientConduct (respectsOthersPrivacy hasDispute lawfulResolution : Bool) : Bool :=
  respectsOthersPrivacy && (!hasDispute || lawfulResolution)

theorem privacyStillRequiredWithoutDispute (respectsPrivacy lawfulResolution : Bool) :
    compliesWithPatientConduct respectsPrivacy false lawfulResolution = respectsPrivacy := by
  cases respectsPrivacy <;> rfl

example : compliesWithPatientConduct true true true = true := rfl
example : compliesWithPatientConduct true true false = false := rfl

/- 原文
第十七条　公民应当文明用网，自觉遵守下列规范：
（一）文明上网，诚信用网，理性表达，不侮辱、诽谤、骚扰他人，远离不良网站，维护网络安全和秩序；
（二）保守国家秘密、商业秘密；
（三）尊重他人隐私；
（四）不编造、发布、传播虚假、低俗、淫秽、暴力信息；
（五）提升自身网络素养，积极参与网络文明建设，争做新时代平顶山好网民；
（六）其他应当遵守的文明用网行为规范。
-/

/- 第四项。在网上编造、发布或传播本项列举的四类信息之一，即违反该项规范。 -/
def violatesOnlineContentRule (fabricates publishes distributes listedContent : Bool) : Bool :=
  (fabricates || publishes || distributes) && listedContent

theorem publicationAloneViolates (listedContent : Bool) :
    violatesOnlineContentRule false true false listedContent = listedContent := rfl

example : violatesOnlineContentRule false false true true = true := rfl
example : violatesOnlineContentRule true true true false = false := rfl

end LocalLaw.«河南省».«平顶山市».«平顶山市文明行为促进条例»


/- 《平顶山市文明行为促进条例》
平顶山市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
-/

namespace LocalLaw.«河南省».«平顶山市».«平顶山市文明行为促进条例».Extra24

/- 原文
第二十四条　鼓励和支持无偿献血，捐献造血干细胞、人体组织及器官等行为，尊重和保护捐献人的捐献意愿、捐献行为和人格尊严，依法保障捐献者的合法权益。
-/

/- 捐献行为的倡导及捐献者保护。鼓励和支持条文涵盖的捐献行为，尊重和保护捐献人的意愿、行为和人格尊严，依法保障捐献者的合法权益。以是否属于本条涵盖的捐献事项为前提。 -/
inductive DonationMeasure where
  | encourage
  | support
  | respectAndProtectWishes
  | respectAndProtectConduct
  | respectAndProtectDignity
  | safeguardRightsAccordingToLaw

def donationMeasureApplies (coveredByArticle : Bool)
    (measure : DonationMeasure) (rightIsLawful : Bool) : Bool :=
  match measure with
  | .safeguardRightsAccordingToLaw => coveredByArticle && rightIsLawful
  | _ => coveredByArticle

theorem coveredDonationReceivesStatutoryProtections (measure : DonationMeasure) :
    donationMeasureApplies true measure true = true := by
  cases measure <;> decide

example : donationMeasureApplies true .respectAndProtectWishes false = true := by decide

example : donationMeasureApplies true .safeguardRightsAccordingToLaw true = true := by decide

example : donationMeasureApplies true .safeguardRightsAccordingToLaw false = false := by decide

example : donationMeasureApplies false .support true = false := by decide

end LocalLaw.«河南省».«平顶山市».«平顶山市文明行为促进条例».Extra24
