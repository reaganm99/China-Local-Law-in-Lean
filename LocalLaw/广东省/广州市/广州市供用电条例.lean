import Std

/- 《广州市供用电条例》
广州市人民代表大会常务委员会 · 索引公布日 2023-04-12，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
-/

namespace LocalLaw.«广东省».«广州市».«广州市供用电条例»

/- 原文
第一条　为了加强本市供电设施规划、建设、管理与保护，维护供用电秩序，保障供电企业和用户的合法权益，优化电力营商环境，推动本市经济社会高质量发展，依据《[中华人民共和国电力法](https://law.wkinfo.com.cn/document/show?collection=legislation&aid=MTAxMDAxMTQ2MDc=&language=中文)》《电力设施保护条例》《电力供应与使用条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 供用电条例的立法目的。列举条文明确提出的供用电治理目的。 -/
inductive PolicyObjective where
  | facilityGovernance | supplyOrder | rightsProtection | businessEnvironment | highQualityDevelopment | parkingManagement

def isStatedPurpose : PolicyObjective → Bool
  | .facilityGovernance | .supplyOrder | .rightsProtection | .businessEnvironment | .highQualityDevelopment => true
  | .parkingManagement => false

theorem statedPurposeBoundary :
    isStatedPurpose .facilityGovernance = true ∧ isStatedPurpose .parkingManagement = false := by decide

example : isStatedPurpose .supplyOrder = true := by decide
example : isStatedPurpose .parkingManagement = false := by decide

end LocalLaw.«广东省».«广州市».«广州市供用电条例»
