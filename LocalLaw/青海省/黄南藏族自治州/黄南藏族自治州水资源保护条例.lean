import Std

/- 《黄南藏族自治州水资源保护条例》
黄南藏族自治州人民代表大会常务委员会 · 索引公布日 2022-09-06，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州水资源保护条例»

/- 原文
第二十四条　取水工程或设施应当安装符合国家技术标准的取水计量设施，并按规定进行定期检验，保证其正常运行。
未安装计量设施或者计量设施不能正常运行的，取水量按照取水设施最大取水能力计算。
-/

/- 取水设施计量。取水工程或设施未安装计量设施或者计量设施不能正常运行的，按设施最大取水能力计算取水量。 -/
def withdrawalVolume (meterReading : Option Nat) (maximumCapacity : Nat) : Nat :=
  meterReading.getD maximumCapacity

theorem withdrawalVolume_missingReading (maximumCapacity : Nat) :
    withdrawalVolume none maximumCapacity = maximumCapacity := rfl

example : withdrawalVolume none 120 = 120 := rfl
example : withdrawalVolume (some 80) 120 ≠ 120 := by decide

/- 原文
第二十五条　有下列情形之一的，禁止新建、扩建、改建地下水取水工程或者设施:
（一）地表水能够满足用水需要的;
（二）公共供水管网覆盖范围内能够满足用水需要的;
（三）地下水开采达到或者超过年度取水计划可采总量控制的;
（四）因开采地下水引起严重的地面沉降、地表裂缝的;
（五）地下水水位低于规定控制水位的。
-/

/- 地下水取水工程和设施的新增或改扩建。地表水能满足需要、覆盖地区公共管网能满足需要、年度可采总量已达上限、开采引起严重地面沉降或地表裂缝、地下水位低于控制水位，任一成立即禁止新建、扩建或改建。 -/
def groundwaterWorksProhibited
    (surfaceWaterSufficient networkSupplySufficient extractionDamage : Bool)
    (annualExtraction annualLimit groundwaterLevel controlLevel : Nat) : Bool :=
  surfaceWaterSufficient || networkSupplySufficient ||
    decide (annualLimit ≤ annualExtraction) || extractionDamage ||
    decide (groundwaterLevel < controlLevel)

theorem groundwaterWorksProhibited_atAnnualLimit (annualLimit groundwaterLevel controlLevel : Nat) :
    groundwaterWorksProhibited false false false annualLimit annualLimit groundwaterLevel controlLevel =
      true := by
  simp [groundwaterWorksProhibited]

example : groundwaterWorksProhibited false false false 100 100 20 20 = true := by decide
example : groundwaterWorksProhibited false false false 99 100 20 20 = false := by decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州水资源保护条例»


/- 《黄南藏族自治州水资源保护条例》
黄南藏族自治州人民代表大会常务委员会 · 索引公布日 2022-09-06，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818345d258018358ef4995303e
-/

namespace LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州水资源保护条例».Extra6

/- 原文
第六条　州、县（市）、乡（镇）设立总河长湖长，各河湖分级分段分片设立责任河长湖长，负责组织领导和统筹协调水资源保护、水域岸线管理保护、水污染防治、水环境治理、水生态修复和执法监管等工作。
-/

/- 河长湖长的设置及统筹职责。州县市乡镇设总河长湖长，分级分段分片设责任河长湖长协调涉水事务 -/
def riverLakeChiefAssignment (prefectureCountyCityOrTownship totalChiefAppointed segmentChiefsAppointed coordinatesWaterProtection : Bool) : Bool :=
  prefectureCountyCityOrTownship && totalChiefAppointed && segmentChiefsAppointed && coordinatesWaterProtection

theorem riverLakeChiefAssignmentBoundary :
    riverLakeChiefAssignment true true true true = true ∧ riverLakeChiefAssignment true true true false = false := by decide

example : riverLakeChiefAssignment true true true true = true := by decide
example : riverLakeChiefAssignment true true true false = false := by decide

end LocalLaw.«青海省».«黄南藏族自治州».«黄南藏族自治州水资源保护条例».Extra6
