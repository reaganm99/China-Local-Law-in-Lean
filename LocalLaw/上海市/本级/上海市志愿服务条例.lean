import Std

/- 《上海市志愿服务条例》
上海市人民代表大会常务委员会 · 索引公布日 2019-11-15，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703717e8ff4f20
-/

namespace LocalLaw.«上海市».«上海市志愿服务条例»

/- 原文
第十七条　志愿服务组织向社会招募志愿者时，应当将志愿服务活动项目的相关内容予以公布，并告知在志愿服务过程中可能出现的风险。
-/

/- 向社会招募志愿者。向社会招募时，应公布项目相关内容并告知可能出现的风险。 -/
def recruitmentCompliant (publicRecruitment contentsPublished risksDisclosed : Bool) : Bool :=
  !publicRecruitment || (contentsPublished && risksDisclosed)

theorem riskNoticeRequiredAfterPublication (risksDisclosed : Bool) :
    recruitmentCompliant true true risksDisclosed = risksDisclosed := rfl

example : recruitmentCompliant true true true = true := rfl
example : recruitmentCompliant true false true = false := rfl
example : recruitmentCompliant true true false = false := rfl

/- 原文
第二十一条　志愿服务组织安排志愿者参与志愿服务活动，应当按照国家有关规定，如实记录和录入志愿者个人基本信息、志愿服务情况、培训情况、表彰奖励情况、评价情况等信息，并为有需要的志愿者无偿、如实出具志愿服务记录证明。
-/

/- 志愿服务记录证明。组织安排参加活动，且志愿者需要证明时，应无偿、如实出具证明。 -/
def recordCertificateCompliant
    (participationArranged certificateNeeded issued freeOfCharge truthful : Bool) : Bool :=
  !(participationArranged && certificateNeeded) || (issued && freeOfCharge && truthful)

theorem chargedRecordFailsDuty (truthful : Bool) :
    recordCertificateCompliant true true true false truthful = false := rfl

example : recordCertificateCompliant true true true true true = true := rfl
example : recordCertificateCompliant true true true false true = false := rfl
example : recordCertificateCompliant true true true true false = false := rfl

/- 原文
第三十二条　本市建立志愿服务领域信用信息归集机制，有关部门应当将有良好志愿服务记录或者受到表彰、奖励的志愿者和志愿服务组织信息向市公共信用信息服务平台归集，依法给予信用激励。
-/

/- 向市公共信用信息服务平台归集。有良好志愿服务记录，或者受到表彰、奖励，均触发有关部门归集志愿者或志愿服务组织信息的义务。 -/
def creditCollectionRequired (goodRecord commended rewarded : Bool) : Bool :=
  goodRecord || (commended || rewarded)

theorem recognitionSufficesForCollection (goodRecord rewarded : Bool) :
    creditCollectionRequired goodRecord true rewarded = true := by
  cases goodRecord <;> rfl

example : creditCollectionRequired false false true = true := rfl
example : creditCollectionRequired true false false = true := rfl
example : creditCollectionRequired false false false = false := rfl

end LocalLaw.«上海市».«上海市志愿服务条例»
