import Std

/- 《辽宁省养老服务条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省养老服务条例»

/- 原文
第五十七条　省、市、县人民政府及其有关部门应当根据本行政区域人文、地理、气候和生态环境特征以及资源承载能力，依托森林、湿地、滨海、温泉、中医药、民族、文化等地方特色资源，合理开发旅居康养、森林康养、滨海康养、中医药康养、温泉康养、运动康养等康养项目，逐步建立覆盖全生命周期、内涵丰富、形式多样、结构合理的康养服务体系。
-/

/- 省、市、县人民政府及其有关部门利用地方特色资源开发康养项目。将五类地方特征和资源承载能力作为开发依据，并依托地方特色资源。 -/
def developmentBasisComplete
    (humanities geography climate ecology capacity localResources : Bool) : Bool :=
  humanities && geography && climate && ecology && capacity && localResources

theorem developmentBasisRequiresCapacity (h g c e r : Bool) :
    developmentBasisComplete h g c e false r = false := by
  simp [developmentBasisComplete]

example : developmentBasisComplete true true true true true true = true := rfl
example : developmentBasisComplete true true true false true true = false := rfl

/- 原文
第六十二条　省、市、县人民政府应当在政府购买养老服务时，重点安排与老年人生活照料、康复护理、安宁疗护等密切相关的政府购买服务项目。
-/

/- 省、市、县人民政府购买养老服务时的重点安排。以生活照料、康复护理、安宁疗护等事项的密切相关性作为重点安排条件。 -/
def purchasePriority (governmentElderCarePurchase dailyCare rehabCare hospiceCare otherRelated : Bool) :
    Bool :=
  governmentElderCarePurchase && (dailyCare || rehabCare || hospiceCare || otherRelated)

theorem priorityRequiresGovernmentPurchase (p d r h o : Bool)
    (priority : purchasePriority p d r h o = true) : p = true := by
  cases p
  · contradiction
  · rfl

example : purchasePriority true true false false false = true := rfl
example : purchasePriority true false false false true = true := rfl
example : purchasePriority false true false false false = false := rfl
example : purchasePriority true false false false false = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省养老服务条例»
