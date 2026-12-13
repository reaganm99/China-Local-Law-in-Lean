import Std

/- 《山西省气候资源开发利用和保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d414401145
-/

namespace LocalLaw.«山西省».«本级».«山西省气候资源开发利用和保护条例»

/- 原文
第十六条　列入国家可再生能源产业发展指导目录、公共基础设施项目企业所得税优惠目录等符合条件的太阳能、风能开发利用项目，享受国家规定的税收优惠政策;符合信贷条件的，享受国家规定的财政贴息优惠贷款政策。
-/

/- 太阳能、风能开发利用项目的优惠。符合目录等税收优惠条件与符合信贷条件分别对应两种优惠 -/
inductive EnergySource where
  | solar | wind | other

def coveredEnergySource : EnergySource → Bool
  | .solar | .wind => true
  | .other => false

def energyProjectBenefits (source : EnergySource)
    (taxConditionsMet creditConditionsMet : Bool) : Bool × Bool :=
  (coveredEnergySource source && taxConditionsMet,
   coveredEnergySource source && creditConditionsMet)

theorem eligibleEnergyProjectGetsBothBenefits (source : EnergySource)
    (h : coveredEnergySource source = true) :
    energyProjectBenefits source true true = (true, true) := by
  simp [energyProjectBenefits, h]

example : energyProjectBenefits .solar true true = (true, true) := by decide
example : energyProjectBenefits .wind true false = (true, false) := by decide
example : energyProjectBenefits .other true true = (false, false) := by decide

/- 原文
第十八条　公共建筑和其他民用建筑应当配套设计、安装雨（雪）水回收利用设施。有条件的地区和单位应当兴建蓄水设施，拦蓄雨（雪）、洪（沥）水。
-/

/- 雨雪水利用设施和蓄水设施。公共及其他民用建筑有配套设计安装义务，具备条件的地区和单位有蓄水设施兴建义务 -/
inductive BuildingUse where
  | publicBuilding | otherCivilBuilding | nonCivilBuilding

def requiresRecoveryDesignAndInstallation : BuildingUse → Bool
  | .publicBuilding | .otherCivilBuilding => true
  | .nonCivilBuilding => false

def waterFacilityDuties (building : BuildingUse)
    (regionOrEntityCanBuildStorage : Bool) : Bool × Bool :=
  (requiresRecoveryDesignAndInstallation building, regionOrEntityCanBuildStorage)

theorem publicBuildingAndEligibleEntityTriggerBothDuties :
    waterFacilityDuties .publicBuilding true = (true, true) := by decide

example : waterFacilityDuties .otherCivilBuilding false = (true, false) := by decide
example : waterFacilityDuties .nonCivilBuilding true = (false, true) := by decide

end LocalLaw.«山西省».«本级».«山西省气候资源开发利用和保护条例»
