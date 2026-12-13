import Std

/- 《济宁市大运河岸线保护管理条例》
济宁市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f4d66221117
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市大运河岸线保护管理条例»

/- 原文
第一条　为了加强大运河岸线保护管理，提高大运河岸线利用的综合效益，保障经济、社会、生态和文化高质量发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国港口法》、《山东省港口条例》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。加强岸线保护管理并提高综合利用效益是明示目的。 -/
inductive PolicyGoal where
  | shorelineProtection
  | combinedUseBenefits
  | qualityDevelopment
  | expandAdministrativeBoundaries

def statedPolicyGoal : PolicyGoal → Bool
  | .shorelineProtection => true
  | .combinedUseBenefits => true
  | .qualityDevelopment => true
  | .expandAdministrativeBoundaries => false

theorem statedPolicyGoalIncludes : statedPolicyGoal .combinedUseBenefits = true := by decide

example : statedPolicyGoal .combinedUseBenefits = true := by decide
example : statedPolicyGoal .expandAdministrativeBoundaries = false := by decide

/- 原文
第十二条　根据河道自然条件、岸线现状及岸线保护和利用要求，大运河岸线分为保护区、保留区、控制利用区和开发利用区，实施分区保护。
-/

/- 岸线分区。保护区、保留区、控制利用区、开发利用区实行分区保护。 -/
inductive ShorelineArea where
  | protection
  | reserve
  | controlledUse
  | development
  | unclassified

def zonedProtection : ShorelineArea → Bool
  | .protection => true
  | .reserve => true
  | .controlledUse => true
  | .development => true
  | .unclassified => false

theorem zonedProtectionIncludes : zonedProtection .reserve = true := by decide

example : zonedProtection .reserve = true := by decide
example : zonedProtection .unclassified = false := by decide

/- 原文
第十八条　饮用水水源保护区、水产种质资源保护区、自然保护区、风景名胜区等区域纳入大运河岸线分区保护区域的，法律、法规作出更为严格保护规定的，从其规定。
-/

/- 更严格保护规定的适用。区域纳入大运河岸线分区保护且法律法规有更严格规定时，从其规定。 -/
def stricterProtections (included stricterLegalRule : Bool) : Bool :=
  included && stricterLegalRule

theorem StricterProtectionsApplies : stricterProtections true true = true := by decide

example : stricterProtections true true = true := by decide
example : stricterProtections true false = false := by decide

/- 原文
第三十二条　加强大运河岸线智慧监管系统建设，建立跨行业、跨地区的岸线资源信息整合与共享机制，运用大数据、物联网等先进技术，实现岸线保护的实时监测监控、科学精准研判和远程调度管理。
-/

/- 岸线资源信息共享机制。建设跨行业且跨地区的岸线资源信息整合与共享机制。 -/
def informationSharingCoverage (crossIndustry crossRegion : Bool) : Bool :=
  crossIndustry && crossRegion

theorem InformationSharingCoverageApplies : informationSharingCoverage true true = true := by decide

example : informationSharingCoverage true true = true := by decide
example : informationSharingCoverage true false = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市大运河岸线保护管理条例»
