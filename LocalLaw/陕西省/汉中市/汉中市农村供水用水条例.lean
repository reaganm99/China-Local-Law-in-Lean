import Std

/- 《汉中市农村供水用水条例》
汉中市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市农村供水用水条例»

/- 原文
第三条　本条例所称农村供水，是指向城市建成区以外的镇人民政府、街道办事处、村庄供应生活生产用水（不包括灌溉用水）的活动。
农村供水工程包括集中式供水工程和分散式供水工程。
-/

/- 农村供水定义。城市建成区以外向规定对象供应生活或生产用水，且排除灌溉用水。 -/
def ruralWaterSupply (outsideBuiltArea eligibleRecipient domesticOrProduction irrigation : Bool) : Bool :=
  outsideBuiltArea && eligibleRecipient && domesticOrProduction && !irrigation

theorem eligibleDomesticSupplyQualifies : ruralWaterSupply true true true false = true := by decide

example : ruralWaterSupply true true true false = true := eligibleDomesticSupplyQualifies
example : ruralWaterSupply true true true true = false := by decide

/- 原文
第九条　农村供水工程建设以政府投资为主，鼓励社会资本和受益群众投资、投劳、捐资建设农村供水工程。农村集中式供水工程入户设施，由用水户筹资建设、维护管理。
-/

/- 集中供水工程入户设施。农村集中式供水工程入户设施由用水户筹资建设、维护管理。 -/
def householdFacilityUserDuty (ruralCentralized householdFacility : Bool) : Bool :=
  ruralCentralized && householdFacility

theorem centralizedHouseholdFacilityUserDuty : householdFacilityUserDuty true true = true := by decide

example : householdFacilityUserDuty true true = true := centralizedHouseholdFacilityUserDuty
example : householdFacilityUserDuty true false = false := by decide

/- 原文
第十七条　市、县（区）人民政府水行政主管部门应当按照国家和省、市有关规定，划定农村供水工程保护范围。
在农村供水工程保护范围内，禁止下列活动：
（一）修建建筑物、构筑物；
（二）开沟挖渠、挖沙取土、采石、爆破；
（三）打桩、顶进作业；
（四）其他影响供水工程运行和危害供水工程安全的活动。
-/

/- 保护范围划定职责。市、县（区）人民政府水行政主管部门依法划定农村供水工程保护范围。 -/
def delineationResponsibility (cityAuthority countyAuthority ruralSupplyProject : Bool) : Bool :=
  (cityAuthority || countyAuthority) && ruralSupplyProject

theorem countyWaterAuthorityDelineates : delineationResponsibility false true true = true := by decide

example : delineationResponsibility false true true = true := countyWaterAuthorityDelineates
example : delineationResponsibility false false true = false := by decide

/- 原文
第三十八条　本条例中下列用语的含义：
（一）集中式供水工程，是指从水源集中取水，经必要的净化消毒后，通过配水管网输送到用户或集中供水点的供水工程，供水人口大于等于100人；
（二）分散式供水工程，是指使用和采用简易设施及工具直接从水源取水，或者供水人口100人以下的供水工程。
-/

/- 集中式工程人口条件。集中式供水工程的供水人口门槛为至少一百人。 -/
def centralSupplyPopulationThreshold (population : Nat) : Bool :=
  decide (100 ≤ population)

theorem hundredMeetsPopulationThreshold : centralSupplyPopulationThreshold 100 = true := by decide

example : centralSupplyPopulationThreshold 100 = true := hundredMeetsPopulationThreshold
example : centralSupplyPopulationThreshold 99 = false := by decide

end LocalLaw.«陕西省».«汉中市».«汉中市农村供水用水条例»
