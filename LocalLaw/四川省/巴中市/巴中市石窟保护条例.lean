import Std

/- 《巴中市石窟保护条例》
巴中市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2019-08-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
-/

namespace LocalLaw.«四川省».«巴中市».«巴中市石窟保护条例»

/- 原文
第十八条　建设石窟保护设施和公共服务设施所需用地，由市、县级人民政府无偿划拨供给。
-/

/- 设施建设所需用地的划拨。建设石窟保护设施或公共服务设施所需用地，由市、县级人民政府无偿划拨。 -/
def requiredFacilityLandAllocatedFreeRule (required conservationFacility publicServiceFacility : Bool) : Bool :=
  required && (conservationFacility || publicServiceFacility)

theorem requiredFacilityLandAllocatedFree (conservationFacility : Bool) : requiredFacilityLandAllocatedFreeRule true conservationFacility true = true := by
  simp [requiredFacilityLandAllocatedFreeRule, *]

example : requiredFacilityLandAllocatedFreeRule true true false = true := by decide
example : requiredFacilityLandAllocatedFreeRule false true false = false := by decide

/- 原文
第二十条　石窟所在景区、公园、宗教活动场所的管理人，应当依照法律法规和石窟保护具体规定，承担石窟的安全保护责任，完整配备安全防护设施设备，落实防火、防盗、防水、防损毁等措施，及时报告安全状况，整治和消除安全隐患，并服从文物、公安、应急管理、消防等相关行政主管部门的监督、检查和指导。
-/

/- 石窟所在地管理人的监督义务。石窟所在景区、公园或宗教活动场所的管理人应服从相关行政主管部门的监督、检查和指导。 -/
def grottoSiteManagerSubjectToOversightRule (manager scenicArea park religiousVenue : Bool) : Bool :=
  manager && (scenicArea || park || religiousVenue)

theorem grottoSiteManagerSubjectToOversight (religiousVenue : Bool) : grottoSiteManagerSubjectToOversightRule true false true religiousVenue = true := by
  simp [grottoSiteManagerSubjectToOversightRule, *]

example : grottoSiteManagerSubjectToOversightRule true false false true = true := by decide
example : grottoSiteManagerSubjectToOversightRule false true true true = false := by decide

end LocalLaw.«四川省».«巴中市».«巴中市石窟保护条例»
