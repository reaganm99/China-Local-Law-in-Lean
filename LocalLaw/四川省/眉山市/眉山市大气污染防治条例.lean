import Std

/- 《眉山市大气污染防治条例》
眉山市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市大气污染防治条例»

/- 原文
第十二条　经济和信息化、公安、规划和自然资源、生态环境、住房城乡建设、交通运输、水行政、城市管理等主管部门对各自职责范围内的扬尘污染防治实施监督管理，具体办法由市人民政府另行制定。
-/

/- 扬尘监督管理。有关主管部门在各自职责范围内监督管理扬尘污染防治。 -/
def dustOversight (concernsDustControl withinMandate : Bool) : Bool :=
  concernsDustControl && withinMandate
theorem a12_dustWithinMandate : dustOversight true true = true := by decide
example : dustOversight true false = false := by decide
example : dustOversight false true = false := by decide

/- 原文
第十九条　在用机动车应当按照规定定期进行排放检验，排放检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
-/

/- 机动车检验标志。在用机动车排放检验不合格的，公安机关交通管理部门不得核发安全技术检验合格标志。 -/
def inspectionMarkBar (vehicleInUse failedEmissionsTest : Bool) : Bool :=
  vehicleInUse && failedEmissionsTest
theorem a19_failedEmissionTestBarsMark : inspectionMarkBar true true = true := by decide
example : inspectionMarkBar true false = false := by decide
example : inspectionMarkBar false true = false := by decide

/- 原文
第三十一条　本市建筑装饰装修、工业涂装行业推广使用符合环境标志产品技术要求的涂料及产品，减少挥发性有机物排放。
民用建筑的内墙、外墙涂料推广使用水性涂料，家庭装修倡导使用水性涂料。
-/

/- 水性涂料推广。民用建筑内墙、外墙涂料属于水性涂料推广范围。 -/
def waterBasedPaintPromotion (civilBuilding interiorWall exteriorWall : Bool) : Bool :=
  civilBuilding && (interiorWall || exteriorWall)
theorem a31_exteriorWallInPromotionScope : waterBasedPaintPromotion true false true = true := by decide
example : waterBasedPaintPromotion true true false = true := by decide
example : waterBasedPaintPromotion true false false = false := by decide

/- 原文
第四十条　推动建立成德眉资区域重大项目规划环评、区域空气质量监测、污染源监管、重污染天气预报预警、重（特）大污染事故应急处置以及大气污染防治经验做法等专项信息平台，推动区域内信息共享，持续改善成德眉资区域大气环境质量。
-/

/- 区域信息共享。成德眉资区域推动设立专项信息平台，包含空气质量监测、污染源监管等事项。 -/
inductive PlatformTopic where
  | planningAssessment | airMonitoring | pollutionSourceOversight | severeWeatherWarning
  | majorAccidentResponse | preventionPractices | unrelated
def listedPlatformTopic : PlatformTopic → Bool
  | .unrelated => false
  | _ => true
theorem a40_airMonitoringPlatformTopic : listedPlatformTopic .airMonitoring = true := by decide
example : listedPlatformTopic .pollutionSourceOversight = true := by decide
example : listedPlatformTopic .unrelated = false := by decide

end LocalLaw.«四川省».«眉山市».«眉山市大气污染防治条例»
