import Std

/- 《青岛市地下空间开发利用管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2020-06-12，施行日 2020-07-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市地下空间开发利用管理条例»

/- 原文
第二条　本市行政区域内地下空间的开发利用以及相关管理活动，适用本条例。
法律、法规对国防、人民防空、防灾减灾、文物保护、矿产资源、地下管线、轨道交通等涉及的地下空间开发利用另有规定的，从其规定。
-/

/- 属地适用及特别规定。本市区域内地下空间开发利用及相关管理适用本条例；法律法规另有规定的从其规定。 -/
inductive UndergroundRule where
  | outsideScope | municipalOrdinance | specificProvision
  deriving DecidableEq

def undergroundRule (inCity coveredActivity otherProvision : Bool) : UndergroundRule :=
  if inCity && coveredActivity then
    if otherProvision then .specificProvision else .municipalOrdinance
  else .outsideScope

theorem specificProvisionTakesPriority :
    undergroundRule true true true = .specificProvision := rfl

example : undergroundRule true true false = .municipalOrdinance := by decide
example : undergroundRule false true true = .outsideScope := by decide

/- 原文
第二十一条　地下空间建设项目的工程设计、施工图设计，应当满足人民防空、消防、抗震、防渗漏、防洪排涝、防止地质灾害、防治环境污染以及设施运行、维护等方面的要求，使用功能与出入口设计应当与地上建设相衔接。
-/

/- 设计衔接。地下空间使用功能与出入口设计应和地上建设衔接。 -/
def undergroundDesignLinked (functionLinked entranceDesignLinked : Bool) : Bool :=
  functionLinked && entranceDesignLinked

theorem missingEntranceLinkFails : undergroundDesignLinked true false = false := by decide

example : undergroundDesignLinked true true = true := by decide
example : undergroundDesignLinked false true = false := by decide

/- 原文
第二十九条　地下空间的产权人、使用人以及其他负有管理维护责任的单位和个人（以下统称地下空间管理维护人），应当按照规定对地下空间进行日常管理和维护，保障公共连通通道及出入口的畅通，保持消防、报警、通风、照明、监控、通信、无障碍、人民防空等设施正常运行，规范设置地下空间的标识和指引，并配合城市基础设施维护单位对相关设施进行日常维护保养。
-/

/- 管理维护与标识。产权人、使用人和其他负管理维护责任者应规范设置地下空间的标识和指引。 -/
def signageDuty (owner user otherwiseResponsible : Bool) : Bool :=
  owner || user || otherwiseResponsible

theorem ownershipTriggersSignageDuty : signageDuty true false false = true := by decide

example : signageDuty false false true = true := by decide
example : signageDuty false false false = false := by decide

/- 原文
第三十四条　对违反本条例规定的行为，有关规划、土地、消防、人民防空、建设工程等法律、法规已规定法律责任的，适用其规定。
-/

/- 适用既有法律责任。行为违反本条例且相关法律、法规已经规定法律责任时，适用其规定。 -/
def appliesExistingLiability (violatesOrdinance liabilityAlreadySpecified : Bool) : Bool :=
  violatesOrdinance && liabilityAlreadySpecified

theorem absenceOfExistingLiability :
    appliesExistingLiability true false = false := by decide

example : appliesExistingLiability true true = true := by decide
example : appliesExistingLiability false true = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市地下空间开发利用管理条例»
