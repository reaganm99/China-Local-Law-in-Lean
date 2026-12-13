import Std

/- 《湘潭市韶山灌区工程管护条例》
湘潭市人民代表大会常务委员会 · 索引公布日 2026-11-06，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed6a30817848
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市韶山灌区工程管护条例»

/- 原文
第二十条　灌区内按照属地原则，建立市、受益县（市、区）、乡镇三级河长制，分级分段组织领导本行政区域内灌区的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、防护林剪修养护、执法监督等工作。
-/

/- 灌区河长制层级。灌区建立市、受益县级和乡镇三级河长制 -/
inductive RiverChiefLevel where
  | city | benefitingCountyLevel | township | other

def irrigationRiverChiefTier (level : RiverChiefLevel) : Bool :=
  match level with
  | .other => false
  | _ => true

theorem benefitingCountyIsRiverChiefTier :
    irrigationRiverChiefTier .benefitingCountyLevel = true := rfl

example : irrigationRiverChiefTier .township = true := by decide
example : irrigationRiverChiefTier .other = false := by decide

/- 原文
第二十五条　水府庙水库是灌区主水源，灌区内结瓜水库、河坝、塘堰、提灌站、泉井等向用水户提供的水源是灌区基础水源。
-/

/- 主水源与基础水源。水府庙水库为主水源，灌区内列举设施向用水户提供的水源属于基础水源 -/
inductive WaterSource where
  | shuifumiaoReservoir | jieguaReservoir | riverDam | pond | pumpingStation | springWell | other

def isMainSource (source : WaterSource) : Bool :=
  match source with
  | .shuifumiaoReservoir => true
  | _ => false

def isListedBasicSource (source : WaterSource) (insideDistrict suppliesUsers : Bool) : Bool :=
  match source with
  | .jieguaReservoir | .riverDam | .pond | .pumpingStation | .springWell =>
    insideDistrict && suppliesUsers
  | _ => false

theorem supplyingPondIsBasicSource : isListedBasicSource .pond true true = true := rfl

example : isMainSource .shuifumiaoReservoir = true := by decide
example : isListedBasicSource .pond true false = false := by decide

/- 原文
第二十六条　灌区内的取水工程应根据有关规定取得取水许可，依照国家技术标准安装取用水计量设施，保证计量设施正常运行，并按照规定填报取用水统计报表。
-/

/- 取水工程许可和报表。灌区内取水工程应取得许可、按标准配置计量设施并保证运行、按规定填报统计报表 -/
def withdrawalRequirementsMet (hasPermit standardMeterInstalled
    meterOperating reportsFiledAsRequired : Bool) : Bool :=
  hasPermit && standardMeterInstalled && meterOperating && reportsFiledAsRequired

theorem withdrawalRequirementsNeedPermit (installed running reported : Bool) :
    withdrawalRequirementsMet false installed running reported = false := rfl

example : withdrawalRequirementsMet true true true true = true := by decide
example : withdrawalRequirementsMet true true true false = false := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市韶山灌区工程管护条例»
