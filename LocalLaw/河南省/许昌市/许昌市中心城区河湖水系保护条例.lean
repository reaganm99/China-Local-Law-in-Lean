import Std

/- 《许昌市中心城区河湖水系保护条例》
许昌市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f58626555d2
-/

namespace LocalLaw.«河南省».«许昌市».«许昌市中心城区河湖水系保护条例»

/- 原文
第十六条　在水系保护区域内进行下列活动的，应当报经有管辖权的水行政主管部门批准；涉及其他部门的，按照有关规定执行：
（一）河道改线、开挖人工湖泊、明河改暗河的；
（二）埋设线缆或者建设跨河、穿河、穿堤设施的。
-/

/- 水系保护区域内所列活动的水行政批准。保护区域内进行所列水系改造或敷建设施活动须报有管辖权的水行政主管部门批准。 -/
def waterApprovalRequired (inProtectedArea changesWatercourse excavatesLake enclosesOpenRiver
    laysCable buildsListedFacility : Bool) : Bool :=
  inProtectedArea && (changesWatercourse || excavatesLake || enclosesOpenRiver ||
    laysCable || buildsListedFacility)

theorem waterApprovalForListedWork (a b c d e : Bool)
    (listed : (a || b || c || d || e) = true) :
    waterApprovalRequired true a b c d e = true := by
  simp [waterApprovalRequired, listed]

example : waterApprovalRequired true false false false true false = true := by decide
example : waterApprovalRequired false true false false false false = false := by decide
example : waterApprovalRequired true false false false false false = false := by decide

/- 原文
第二十条　水资源的开发利用应当在满足居民生活用水的前提下，保障基本生态用水、粮食安全用水，并统筹农业、工业、生态修复用水以及航运等需要；促进雨水收集和再生水的利用，提高水资源循环利用率。
-/

/- 水资源开发利用的用水保障与统筹。用水方案须以满足居民生活用水为前提，保障基本生态与粮食安全用水，并统筹其他所列用水需要。 -/
def allocationMeetsWaterRequirements (household basicEcology foodSecurity
    coordinatesOtherNeeds : Bool) : Bool :=
  household && basicEcology && foodSecurity && coordinatesOtherNeeds

theorem householdWaterNecessary (basicEcology foodSecurity coordinatesOtherNeeds : Bool) :
    allocationMeetsWaterRequirements false basicEcology foodSecurity coordinatesOtherNeeds =
      false := by
  simp [allocationMeetsWaterRequirements]

example : allocationMeetsWaterRequirements true true true true = true := by decide
example : allocationMeetsWaterRequirements true true false true = false := by decide

end LocalLaw.«河南省».«许昌市».«许昌市中心城区河湖水系保护条例»
