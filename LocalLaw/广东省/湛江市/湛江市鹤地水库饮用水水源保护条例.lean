import Std

/- 《湛江市鹤地水库饮用水水源保护条例》
湛江市人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市鹤地水库饮用水水源保护条例»

/- 原文
第九条　鹤地水库饮用水水源保护区的范围，包括经省人民政府批准的鹤地水库饮用水水源一级保护区、二级保护区和准保护区。
一级保护区的范围，包括南起雷州青年运河供水渠首，北至东风坡–红湖农场八队断面，东起良塘大队专业队与大马岭间高压线下断面，西至水库西岸所包含的水域，以及水库湖心亭湖水域和一级保护区水域42.87米校核水位线向陆纵深200米内不超过集雨区范围的陆域。
二级保护区的范围，包括从雷州青年运河供水渠首起，向北至九州江石角桥下除一级保护区外的水域，以及二级保护区水域42.87米校核水位线向陆纵深2000米内不超过集雨区范围的除一级保护区外的陆域。
准保护区的范围，包括从石角桥下，向北至文官大坝之全部水域和文官大坝以南，二级保护区外沿至库区流域分水线之间广东省属的不超过集雨区范围的陆域。
-/

/- 一级保护区陆域。一级水域校核水位线向陆二百米以内的陆域还须位于集雨区，保护区范围经省政府批准。 -/
def primaryLand (provinciallyApproved withinTwoHundredMetres withinCatchment : Bool) : Bool :=
  provinciallyApproved && withinTwoHundredMetres && withinCatchment

theorem primaryLand_requires_withinCatchment (provinciallyApproved withinTwoHundredMetres withinCatchment : Bool)
    (h : primaryLand provinciallyApproved withinTwoHundredMetres withinCatchment = true) : withinCatchment = true := by
  cases withinCatchment <;> simp_all [primaryLand]

example : primaryLand true true true = true := by decide
example : primaryLand true true false = false := by decide

/- 原文
第十六条　开发利用鹤地水库饮用水水源保护区的自然资源，应当保护生物多样性，保障生态安全，依法制定有关生态保护和恢复治理方案并予以实施。
-/

/- 自然资源开发利用。须保护生物多样性并保障生态安全，依法制定并实施生态保护和恢复治理方案。 -/
def resourceDevelopment (biodiversityProtected ecologicalSafety planLawfullyMade planImplemented : Bool) : Bool :=
  biodiversityProtected && ecologicalSafety && planLawfullyMade && planImplemented

theorem resourceDevelopment_requires_planImplemented (biodiversityProtected ecologicalSafety planLawfullyMade planImplemented : Bool)
    (h : resourceDevelopment biodiversityProtected ecologicalSafety planLawfullyMade planImplemented = true) : planImplemented = true := by
  cases planImplemented <;> simp_all [resourceDevelopment]

example : resourceDevelopment true true true true = true := by decide
example : resourceDevelopment true true true false = false := by decide

/- 原文
第十八条　鹤地水库饮用水水源一级保护区内禁止下列活动：
新建、改建、扩建与供水设施和保护水源无关的建设项目；
停泊与保护水源无关的船舶、木排、竹排；
从事旅游、游泳、垂钓、放养畜禽活动；
其他可能污染饮用水水体的活动。
-/

/- 一级保护区活动禁止。一级保护区禁止与供水设施和水源保护无关的建设、与水源保护无关的停泊，及所列可能污染活动。 -/
def primaryBan (unrelatedConstruction unrelatedMooring listedActivity otherPollutingActivity primaryZone : Bool) : Bool :=
  (unrelatedConstruction || unrelatedMooring || listedActivity || otherPollutingActivity) && primaryZone

theorem primaryBan_requires_zone (unrelatedConstruction unrelatedMooring listedActivity otherPollutingActivity primaryZone : Bool)
    (h : primaryBan unrelatedConstruction unrelatedMooring listedActivity otherPollutingActivity primaryZone = true) : primaryZone = true := by
  cases primaryZone <;> simp_all [primaryBan]

example : primaryBan false true false false true = true := by decide
example : primaryBan true false false false false = false := by decide

/- 原文
第二十条　鹤地水库饮用水水源准保护区内禁止下列活动：
设置排污口；
新建、扩建化工、印染、化学制浆、农药、化肥、电镀等对水体污染严重的建设项目；改建建设项目，增加排污量；
设置油类及其他有毒有害物品的储存罐、仓库、堆栈和废弃物回收场、加工场；
排放、倾倒、堆放、处置剧毒物品、放射性物质以及油类、酸碱类物质、工业废渣、生活垃圾、医疗废物及其他废弃物；
从事船舶制造、修理、拆解作业；
利用码头等设施或者船舶装卸油类、垃圾、粪便、煤、有毒有害物品；
利用船舶运输剧毒物品、危险废物以及国家规定禁止运输的其他危险化学品；
运输剧毒物品的车辆通行；
（九）建设畜禽养殖场、养殖小区；
（十）使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞；
（十一）使用小于最小网目尺寸的网具进行捕捞；
（十二）使用农药；
（十三）其他污染饮用水水源的活动。
鹤地水库饮用水水源准保护区内禁止的活动，在鹤地水库饮用水水源一、二级保护区内同时禁止。
-/

/- 三区共通禁止活动。排污口设置禁令同时适用于准保护区、一级保护区和二级保护区。 -/
def outletBan (primaryZone secondaryZone quasiZone outletSet : Bool) : Bool :=
  (primaryZone || secondaryZone || quasiZone) && outletSet

theorem outletBan_requires_outlet (primaryZone secondaryZone quasiZone outletSet : Bool)
    (h : outletBan primaryZone secondaryZone quasiZone outletSet = true) : outletSet = true := by
  cases outletSet <;> simp_all [outletBan]

example : outletBan true false false true = true := by decide
example : outletBan false false false true = false := by decide

/- 原文
第二十二条　在鹤地水库饮用水水源保护区内使用化肥，应当遵守国家和省的有关规定，符合保护区内的使用标准。鼓励使用生物肥料、有机肥料，减少化肥的施用量。
农业农村主管部门负责指导化肥、农膜等的使用，推广农作物病虫害绿色防控等先进农业生产技术，推广建设生态沟渠、污水净化塘、地表径流集蓄池等设施，引导农民施用有机肥料，减少种植业水污染物排放。
生态环境主管部门应当会同农业农村、自然资源等主管部门定期监测土壤中的重金属含量，监测化肥等农用化学物质的使用量，并根据监测数据提出治理意见和措施，报本级人民政府同意后组织实施。
-/

/- 监测治理措施实施。生态环境主管部门会同有关部门定期监测，依据数据提出处理措施，报同级政府同意后实施。 -/
def monitoredTreatment (jointPeriodicMonitoring proposalsBasedOnData sameLevelGovernmentConsent : Bool) : Bool :=
  jointPeriodicMonitoring && proposalsBasedOnData && sameLevelGovernmentConsent

theorem monitoredTreatment_requires_sameLevelGovernmentConsent (jointPeriodicMonitoring proposalsBasedOnData sameLevelGovernmentConsent : Bool)
    (h : monitoredTreatment jointPeriodicMonitoring proposalsBasedOnData sameLevelGovernmentConsent = true) : sameLevelGovernmentConsent = true := by
  cases sameLevelGovernmentConsent <;> simp_all [monitoredTreatment]

example : monitoredTreatment true true true = true := by decide
example : monitoredTreatment true true false = false := by decide

/- 原文
第三十五条　本条例规定由有关主管部门实施的行政处罚，有关主管部门可以依法委托鹤地水库管理机构实施。
-/

/- 行政处罚委托。有关主管部门对本条例规定由其实施的处罚，可以依法委托鹤地水库管理机构实施。 -/
def penaltyDelegation (assignedToDepartment reservoirManagementRecipient lawfulDelegation : Bool) : Bool :=
  assignedToDepartment && reservoirManagementRecipient && lawfulDelegation

theorem penaltyDelegation_requires_lawfulDelegation (assignedToDepartment reservoirManagementRecipient lawfulDelegation : Bool)
    (h : penaltyDelegation assignedToDepartment reservoirManagementRecipient lawfulDelegation = true) : lawfulDelegation = true := by
  cases lawfulDelegation <;> simp_all [penaltyDelegation]

example : penaltyDelegation true true true = true := by decide
example : penaltyDelegation true false true = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市鹤地水库饮用水水源保护条例»
