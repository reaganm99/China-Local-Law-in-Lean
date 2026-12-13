import Std

/- 《通辽市沙化土地治理条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市沙化土地治理条例»

/- 原文
第十一条　市、旗县级、苏木乡镇人民政府在沙化土地治理中应当按照适地适树适草原则，选择抗逆性强的优良树种、草种，科学造林种草，对已经栽植的大面积人工纯林逐步进行混交林改造。
-/

/- 沙化土地治理中的林分改造。适用人民政府在沙化土地治理中对已栽植的大面积人工纯林逐步进行混交林改造。 -/
def article11ConversionRequired
    (coveredGovernment desertificationTreatment planted large artificialPureStand : Bool) : Bool :=
  coveredGovernment && desertificationTreatment && planted && large && artificialPureStand

theorem existingLargePlantationNeedsConversion :
    article11ConversionRequired true true true true true = true := by decide

example : article11ConversionRequired true true true false true = false := by decide
example : article11ConversionRequired true false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市沙化土地治理条例»


/- 《通辽市沙化土地治理条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市沙化土地治理条例».Extra9

/- 原文
第九条　使用土地的单位和个人，有防止该土地沙化的义务。
使用已经沙化的土地的单位和个人，有治理该沙化土地的义务。
-/

/- 土地使用单位和个人的防沙治沙义务。使用土地即负有防止该土地沙化的义务。土地已经沙化的，使用者另有治理义务。 -/
structure LandDuties where
  preventDesertification : Bool
  restoreDesertifiedLand : Bool
  deriving DecidableEq

def landUseDuties (usesLand alreadyDesertified : Bool) : LandDuties :=
  ⟨usesLand, usesLand && alreadyDesertified⟩

theorem userOfDesertifiedLandHasBothDuties :
    landUseDuties true true = ⟨true, true⟩ := rfl

example : landUseDuties true false = ⟨true, false⟩ := by decide
example : landUseDuties false true = ⟨false, false⟩ := by decide

/- 原文
第十四条　市、旗县级人民政府林业草原主管部门在沙化土地治理中应当对松材线虫、美国白蛾等林木病虫害，草原鼠害，少花蒺藜草和刺萼龙葵等毒害草以及其他有害生物进行监测预警、调查、检验检疫和防治。
-/

/- 沙化土地治理职责的机构及适用场景。记录市和旗县级人民政府林业草原主管部门在沙化土地治理中承担有害生物治理职责这一行政分工。 -/
inductive GovernmentLevel where
  | city | bannerOrCounty | other
  deriving DecidableEq

def hasDesertificationGovernanceDuty
    (level : GovernmentLevel) (forestryGrasslandAuthority landGovernance : Bool) : Bool :=
  (decide (level = .city) || decide (level = .bannerOrCounty)) &&
    forestryGrasslandAuthority && landGovernance

theorem bannerCountyForestryAuthorityHasDuty :
    hasDesertificationGovernanceDuty .bannerOrCounty true true = true := rfl

example : hasDesertificationGovernanceDuty .city true true = true := by decide
example : hasDesertificationGovernanceDuty .city true false = false := by decide
example : hasDesertificationGovernanceDuty .other true true = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市沙化土地治理条例».Extra9
