import Std

/- 《珠海市律师执业保障条例》
珠海市人民代表大会常务委员会 · 索引公布日 2003-12-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市律师执业保障条例»

/- 原文
第六条　律师有依法参与管理国家和社会事务的权利，为地方立法、政府决策和社会事务的管理提出意见和建议。
-/

/- 地方治理建议。律师可依法为地方立法、政府决策或社会事务管理提出建议。 -/
def mayAdvise (lawyer lawful legislation governmentDecision socialManagement : Bool) : Bool :=
  lawyer && lawful && (legislation || governmentDecision || socialManagement)

theorem lawyerMayAdviseOnLegislation (governmentDecision socialManagement : Bool) :
    mayAdvise true true true governmentDecision socialManagement = true := rfl

example : mayAdvise true true false false true = true := rfl
example : mayAdvise true true false false false = false := rfl

/- 原文
第十条　律师办理诉讼、仲裁代理或者非诉讼业务，可以向工商、公安、国土、建设、税务、海关、劳动和社会保障、卫生、技术监督等部门以及房产、车辆等管理单位调查与所承办业务有关的情况，查阅、摘抄、复制与所承办业务有关的材料，有关单位和经办人员应当给予配合和协助，但涉及法律、法规、规章规定的个人隐私、商业秘密、国家秘密、国家安全等不宜公开的材料除外。对获取的材料，律师不得在该委托业务之外使用。
律师要求确认所复制的材料来源的，有关单位应当予以确认。
-/

/- 材料调查与用途。承办业务范围内的调查和资料请求触发协助义务，但依法不宜公开的材料除外。获取的材料不得在该委托之外使用。 -/
def mustAssist (coveredBusiness relevant legallyNonpublic : Bool) : Bool :=
  coveredBusiness && relevant && !legallyNonpublic

def outsideMandateProhibited (obtainedForCase withinEntrustment : Bool) : Bool :=
  obtainedForCase && !withinEntrustment

theorem restrictedMaterialExcluded : mustAssist true true true = false := rfl

example : mustAssist true true false = true := rfl
example : outsideMandateProhibited true false = true := rfl
example : outsideMandateProhibited true true = false := rfl

/- 原文
第十一条　律师向有关单位调查时只需出示下列证件：
（一）授权委托书；
（二）律师执业证书；
（三）律师事务所介绍信。
-/

/- 调查证件。证件须包括授权委托书、律师执业证书及律师事务所介绍信。 -/
def investigationDocuments (authorization license introduction : Bool) : Bool :=
  authorization && license && introduction

theorem missingIntroductionFails (authorization license : Bool) :
    investigationDocuments authorization license false = false := by
  simp [investigationDocuments]

example : investigationDocuments true true true = true := rfl
example : investigationDocuments true false true = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市律师执业保障条例»
