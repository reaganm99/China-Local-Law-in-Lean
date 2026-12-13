import Std

/- 《呼伦贝尔市大气污染防治条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市大气污染防治条例»

/- 原文
第十一条　市、旗（市、区）人民政府应当严格控制新建、改建、扩建排放工业废气或者有毒有害大气污染物的工业类建设项目。
-/

/- 严格控制的工业类建设项目。严格控制新建、改建或扩建且排放工业废气或有毒有害大气污染物的工业类建设项目。 -/
inductive ConstructionActivity where
  | newBuild | renovation | expansion | other
  deriving DecidableEq

def isNewRenovatedOrExpanded : ConstructionActivity → Bool
  | .newBuild | .renovation | .expansion => true
  | .other => false

def fallsUnderStrictControl (industrial : Bool) (activity : ConstructionActivity)
    (emitsIndustrialExhaust emitsToxicPollutants : Bool) : Bool :=
  industrial && isNewRenovatedOrExpanded activity &&
    (emitsIndustrialExhaust || emitsToxicPollutants)

theorem toxicEmissionTriggersStrictControl (activity : ConstructionActivity) (exhaust : Bool)
    (h : isNewRenovatedOrExpanded activity = true) :
    fallsUnderStrictControl true activity exhaust true = true := by
  simp [fallsUnderStrictControl, h]

example : fallsUnderStrictControl true .renovation true false = true := by decide
example : fallsUnderStrictControl true .other true true = false := by decide

/- 原文
第二十九条　城市道路清扫保洁推行机械化作业方式，新增和更新的环卫车辆使用新能源或者清洁能源汽车，合理配备人机作业比例，规范清扫保洁作业程序，综合使用冲、刷、吸、扫等手段，提高城市道路保洁质量和效率，有效控制道路扬尘污染。
-/

/- 新增和更新环卫车辆。城市道路清扫保洁的新增和更新环卫车辆使用新能源或者清洁能源汽车。 -/
inductive SanitationFleetChange where
  | addition | replacement | retained
  deriving DecidableEq

def meetsFleetEnergyRequirement (change : SanitationFleetChange) (newEnergy cleanEnergy : Bool) : Bool :=
  match change with
  | .addition | .replacement => newEnergy || cleanEnergy
  | .retained => true

theorem fleetChangeNeedsOneQualifyingEnergySource (change : SanitationFleetChange)
    (changed : change = .addition ∨ change = .replacement) :
    meetsFleetEnergyRequirement change false false = false := by
  rcases changed with rfl | rfl <;> rfl

example : meetsFleetEnergyRequirement .replacement false true = true := by decide
example : meetsFleetEnergyRequirement .addition false false = false := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市大气污染防治条例»
