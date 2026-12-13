import Std

/- 《湛江市红树林湿地保护条例》
湛江市人民代表大会常务委员会 · 索引公布日 2024-01-05，施行日 2024-01-10
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市红树林湿地保护条例»

/- 原文
第十条　红树林自然保护区划分为核心区、缓冲区和实验区三个功能区，依法分别采取相应的保护和管理措施。各功能区的具体范围、面积及界线由批准建立自然保护区的人民政府确定，予以公告。
-/

/- 功能区范围公告。由批准建立保护区的人民政府确定功能区范围、面积和界线并公告。 -/
def article10Applies (approvalAuthority scopeFixed areaFixed boundaryFixed published : Bool) : Bool :=
  approvalAuthority && scopeFixed && areaFixed && boundaryFixed && published

theorem a10_zoneAnnouncement (approvalAuthority scopeFixed areaFixed boundaryFixed published : Bool) (h_approvalAuthority : approvalAuthority = true) (h_scopeFixed : scopeFixed = true) (h_areaFixed : areaFixed = true) (h_boundaryFixed : boundaryFixed = true) (h_published : published = true) :
    article10Applies approvalAuthority scopeFixed areaFixed boundaryFixed published = true := by
  simp [article10Applies, h_approvalAuthority, h_scopeFixed, h_areaFixed, h_boundaryFixed, h_published]

example : article10Applies true true true true true = true := by decide
example : article10Applies false true true true true = false := by decide

/- 原文
第十六条　人民检察院在履行职责中发现破坏红树林湿地行为损害国家利益或者社会公共利益的，依法提出检察建议、支持起诉或者提起公益诉讼。
-/

/- 检察机关公益保护程序。履职发现破坏湿地损害国家利益或社会公共利益，进入依法履行检察职责程序。 -/
def article16Applies (discoveredInDuty wetlandDamage stateInterestHarm publicInterestHarm : Bool) : Bool :=
  discoveredInDuty && wetlandDamage && (stateInterestHarm || publicInterestHarm)

theorem a16_publicInterestAction (discoveredInDuty wetlandDamage stateInterestHarm publicInterestHarm : Bool) (h_discoveredInDuty : discoveredInDuty = true) (h_wetlandDamage : wetlandDamage = true) (h_publicInterestHarm : publicInterestHarm = true) :
    article16Applies discoveredInDuty wetlandDamage stateInterestHarm publicInterestHarm = true := by
  simp [article16Applies, h_discoveredInDuty, h_wetlandDamage, h_publicInterestHarm]

example : article16Applies true true false true = true := by decide
example : article16Applies true true false false = false := by decide

/- 原文
第十八条　违反本条例其他规定，法律、行政法规已经设定处罚规定的，生态环境、自然资源、农业农村、水务、公安、海洋综合执法等有关部门应当按照相关法律法规的规定对其进行处罚。
-/

/- 援引上位法处罚。违反条例其他规定且法律或行政法规已有处罚规定时，相关部门依该规定处罚。 -/
def article18Applies (otherViolation statutoryPenalty regulatoryPenalty : Bool) : Bool :=
  otherViolation && (statutoryPenalty || regulatoryPenalty)

theorem a18_existingPenaltyRule (otherViolation statutoryPenalty regulatoryPenalty : Bool) (h_otherViolation : otherViolation = true) (h_regulatoryPenalty : regulatoryPenalty = true) :
    article18Applies otherViolation statutoryPenalty regulatoryPenalty = true := by
  simp [article18Applies, h_otherViolation, h_regulatoryPenalty]

example : article18Applies true false true = true := by decide
example : article18Applies true false false = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市红树林湿地保护条例»
