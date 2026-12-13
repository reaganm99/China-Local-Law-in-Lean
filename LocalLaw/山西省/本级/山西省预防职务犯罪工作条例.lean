import Std

/- 《山西省预防职务犯罪工作条例》
山西省人民代表大会常务委员会 · 索引公布日 2008-07-31
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815c4da5688
-/

namespace LocalLaw.«山西省».«本级».«山西省预防职务犯罪工作条例»

/- 原文
第九条　对在预防职务犯罪工作中做出突出贡献的单位和个人应当予以表彰。
-/

/- 预防职务犯罪工作的表彰条件。突出贡献和单位或个人身份共同构成本条表彰条件 -/
inductive CommendationRecipient where
  | unit | individual | other

def workContributionCommendation (recipient : CommendationRecipient)
    (outstandingContributionToPrevention : Bool) : Bool :=
  outstandingContributionToPrevention && match recipient with
  | .unit | .individual => true
  | .other => false

theorem individualWithoutOutstandingContributionNotCovered :
    workContributionCommendation .individual false = false := rfl

example : workContributionCommendation .unit true = true := rfl
example : workContributionCommendation .individual true = true := rfl
example : workContributionCommendation .other true = false := rfl

/- 原文
第十六条　国家机关应当采取下列措施预防职务犯罪:
（一）建立健全市场准入退出制度，促进信用体系建设;
（二）公开办事程序，公开投诉渠道，公开工作纪律;
（三）推进电子政务建设，建立健全网上审批、网上招标、网上招生等技术系统;
（四）完善行政执法责任制和执法过错责任追究制;
（五）其他预防职务犯罪措施。
-/

/- 第二项规定的国家机关公开义务。公开办事程序、投诉渠道和工作纪律三项要求须分别满足 -/
def preventionDisclosures
    (proceduresPublished complaintChannelsPublished workDisciplinePublished : Bool) : Bool :=
  proceduresPublished && complaintChannelsPublished && workDisciplinePublished

theorem missingComplaintChannelsFailsDisclosure (proceduresPublished workDisciplinePublished : Bool) :
    preventionDisclosures proceduresPublished false workDisciplinePublished = false := by
  simp [preventionDisclosures]

example : preventionDisclosures true true true = true := rfl
example : preventionDisclosures true false true = false := rfl
example : preventionDisclosures false true true = false := rfl

end LocalLaw.«山西省».«本级».«山西省预防职务犯罪工作条例»
