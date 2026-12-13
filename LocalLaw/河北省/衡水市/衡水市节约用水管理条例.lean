import Std

/- 《衡水市节约用水管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市节约用水管理条例»

/- 原文
第三十五条　宾馆、饭店、医院、学校等用水量较大的单位，应当采用节水型器具和设备设施，逐步淘汰耗水量高的用水器具和设备设施；洗浴、洗车、游泳馆等高耗水用水行业，应当采用低耗水和循环用水等节水技术和设备设施。
-/

/- 高耗水用水行业。以洗车行业为例，检查是否采用节水技术和设备设施 -/
def meetsIndustryWaterSavingRequirement
    (highConsumptionIndustry savingTechnology savingEquipment : Bool) : Bool :=
  !highConsumptionIndustry || (savingTechnology && savingEquipment)

theorem carWash_requiresSavingEquipment (savingTechnology : Bool) :
    meetsIndustryWaterSavingRequirement true savingTechnology false = false := by
  cases savingTechnology <;> decide

example : meetsIndustryWaterSavingRequirement true true true = true := by decide
example : meetsIndustryWaterSavingRequirement true false true = false := by decide

/- 原文
第四十一条　城市建设应当结合城市雨水、污水管网等排水设施改造，采用下凹式绿地、渗透铺装、绿色屋顶、植草沟、雨水花园等措施，加强雨水收集利用。
新建城市基础设施、居住小区等建设项目，应当同步规划建设雨水收集利用设施，实行雨污分流，提高雨水利用率。
-/

/- 新建城市基础设施和居住小区等建设项目。检查雨水收集利用设施的同步规划、同步建设及雨污分流 -/
def meetsRainwaterRequirements
    (coveredNewProject plannedTogether builtTogether separatedDrainage : Bool) : Bool :=
  !coveredNewProject || (plannedTogether && builtTogether && separatedDrainage)

theorem newProject_requiresPlanningConstructionAndSeparation
    (plannedTogether builtTogether separatedDrainage : Bool) :
    meetsRainwaterRequirements true plannedTogether builtTogether separatedDrainage = true ↔
      plannedTogether = true ∧ builtTogether = true ∧ separatedDrainage = true := by
  cases plannedTogether <;> cases builtTogether <;> cases separatedDrainage <;> decide

example : meetsRainwaterRequirements true true true true = true := by decide
example : meetsRainwaterRequirements true true true false = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市节约用水管理条例»


/- 《衡水市节约用水管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2025-08-01，施行日 2025-08-01
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市节约用水管理条例».Extra27

/- 原文
第二十七条　市、县级人民政府在农业种植上大力推广节水灌溉、水肥一体化、集雨蓄水、覆盖保墒、抗旱抗逆等旱作节水技术；在农业养殖上大力推广使用节水型养殖技术和尾水处理再利用技术，提高水资源循环利用率。
-/

/- 市、县级人民政府农业节水推广职责。市、县级人民政府在农业种植与养殖领域推广条文所列节水措施，以提高水资源循环利用率。 -/
inductive GovernmentLevel where
  | city | county | other

inductive AgriculturalMeasure where
  | irrigation | waterFertilizerIntegration | rainwaterStorage
  | soilMoistureCover | droughtAndStressResistance
  | waterSavingFarming | tailwaterReuse | unlisted

def expresslyListedPromotion (level : GovernmentLevel) (measure : AgriculturalMeasure) : Bool :=
  match level with
  | .other => false
  | .city | .county =>
    match measure with
    | .unlisted => false
    | _ => true

theorem countyPromotesTailwaterReuse :
    expresslyListedPromotion .county .tailwaterReuse = true := by decide

example : expresslyListedPromotion .city .rainwaterStorage = true := by decide
example : expresslyListedPromotion .other .irrigation = false := by decide
example : expresslyListedPromotion .county .unlisted = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市节约用水管理条例».Extra27
