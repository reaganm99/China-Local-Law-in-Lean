import Std

/- 《宁夏回族自治区发展中医条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2002-03-28，施行日 2002-09-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c60d2006da
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区发展中医条例»

/- 原文
第六条　县级以上人民政府卫生行政部门主管本行政区域内的中医工作。
自治区、设区的市人民政府卫生行政部门内应当设置中医管理机构。县（市、市辖区）人民政府卫生行政部门应当配备中医专职管理人员。
县级以上人民政府计划、财政、人事、劳动和社会保障、教育、科技、药品监督管理等部门，按照职责分工共同做好发展中医工作。
-/

/- 自治区、设区的市和县级人民政府卫生行政部门内部管理配置。自治区、设区的市设置中医管理机构，县（市、市辖区）配备中医专职管理人员。 -/
inductive AdministrationLevel where
  | autonomousRegion
  | cityWithDistricts
  | countyLevel

def staffingCompliant (level : AdministrationLevel)
    (hasManagementOffice hasDedicatedStaff : Bool) : Bool :=
  match level with
  | .autonomousRegion | .cityWithDistricts => hasManagementOffice
  | .countyLevel => hasDedicatedStaff

theorem regionalAndCityInstitution (hasManagementOffice hasDedicatedStaff : Bool) :
    staffingCompliant .autonomousRegion hasManagementOffice hasDedicatedStaff =
      staffingCompliant .cityWithDistricts hasManagementOffice hasDedicatedStaff := by
  rfl

example : staffingCompliant .countyLevel false true = true := by decide
example : staffingCompliant .cityWithDistricts false true = false := by decide

/- 原文
第十三条　各级人民政府卫生行政部门和财政部门应当加强中医经费的管理。中医事业费和中医专项经费实行专款专用，不得挪用、克扣、截留。
-/

/- 中医事业费与中医专项经费的用途管理。两类经费均须专款专用，并禁止挪用、克扣和截留。 -/
inductive TcmFunds where
  | operating
  | special

def fundsUseCompliant (_funds : TcmFunds)
    (earmarked diverted deducted withheld : Bool) : Bool :=
  earmarked && !diverted && !deducted && !withheld

theorem withholdingFailsEarmarking (funds : TcmFunds)
    (earmarked diverted deducted : Bool) :
    fundsUseCompliant funds earmarked diverted deducted true = false := by
  cases earmarked <;> cases diverted <;> cases deducted <;> rfl

example : fundsUseCompliant .operating true false false false = true := by decide
example : fundsUseCompliant .special true false true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区发展中医条例»
