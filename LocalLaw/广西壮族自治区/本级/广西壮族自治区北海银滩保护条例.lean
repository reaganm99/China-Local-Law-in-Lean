import Std

/- 《广西壮族自治区北海银滩保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2013-07-19
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de033a1cc7
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区北海银滩保护条例»

/- 原文
第十六条　报批的北海银滩保护范围内的建设项目，应当附有景观修复、植被保护、污染防治和水土保持方案。建设、施工单位在建设施工过程中，应当采取有效措施，保护好景观景物、水体、林木、植被和地形地貌，不得造成污染和破坏。项目竣工后，应当及时清理施工现场。
-/

/- 第一句，保护范围内报批的建设项目。报批时应附具景观修复、植被保护、污染防治及水土保持四项方案。 -/
def projectPlansComplete (landscape vegetation pollution soil : Bool) : Bool :=
  landscape && vegetation && pollution && soil

theorem projectPlansFailWithoutSoilConservation (landscape vegetation pollution : Bool) :
    projectPlansComplete landscape vegetation pollution false = false := by
  simp [projectPlansComplete]

example : projectPlansComplete true true true true = true := by decide
example : projectPlansComplete true false true true = false := by decide

/- 原文
第十九条　经批准的北海银滩保护范围内的建设项目，其绿化指标应当符合自治区的绿化标准要求，绿化工程应当与主体工程同时规划、同时设计、同时建设、同时验收。
-/

/- 经批准的保护范围内建设项目。绿化指标须符合自治区绿化标准，绿化工程须与主体工程同时规划、设计、建设及验收。 -/
def greeningRequirementsMet (meetsStandard planning design construction acceptance : Bool) :
    Bool :=
  meetsStandard && planning && design && construction && acceptance

theorem greeningFailsWithoutConcurrentAcceptance
    (meetsStandard planning design construction : Bool) :
    greeningRequirementsMet meetsStandard planning design construction false = false := by
  simp [greeningRequirementsMet]

example : greeningRequirementsMet true true true true true = true := by decide
example : greeningRequirementsMet false true true true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区北海银滩保护条例»
