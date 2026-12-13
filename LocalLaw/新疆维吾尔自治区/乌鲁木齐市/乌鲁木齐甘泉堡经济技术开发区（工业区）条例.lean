import Std

/- 《乌鲁木齐甘泉堡经济技术开发区（工业区）条例》
乌鲁木齐市人民代表大会常务委员会 · 索引公布日 2022-06-14，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818abeb43a5d3b
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐甘泉堡经济技术开发区（工业区）条例»

/- 原文
第二条　经国务院批准设立的乌鲁木齐甘泉堡经济技术开发区和经自治区人民政府批准设立的乌鲁木齐市甘泉堡工业区（乌鲁木齐市行政区域范围内）的开发、建设和管理，适用本条例。
-/

/- 适用范围。国务院批准设立的经开区和自治区政府批准设立且在乌鲁木齐市行政区内的工业区，其开发、建设和管理适用条例。 -/
inductive ZoneActivity where
  | develop | construct | manage | unrelated

def zoneCovered (economicZone nationalApproval regionalApproval inCity : Bool)
    (activity : ZoneActivity) : Bool :=
  let approved := if economicZone then nationalApproval else regionalApproval && inCity
  match activity with
  | .develop | .construct | .manage => approved
  | .unrelated => false

theorem industrialZoneNeedsCityLocation (inCity : Bool) : zoneCovered false false true inCity .manage = inCity := by
  rfl

example : zoneCovered true true false true .construct = true := by decide
example : zoneCovered false false true false .develop = false := by decide

/- 原文
第四条　开发区管委会是自治区人民政府的派出机构，受市人民政府委托，行使市一级经济管理权限和行政管理职能。
-/

/- 管委会职能。管委会是自治区人民政府派出机构，受市政府委托行使市一级经济管理权限和行政管理职能。 -/
inductive DelegatedPower where
  | cityEconomy | cityAdministration | regionalAdministration

inductive AppointingGovernment where
  | region | city
  deriving DecidableEq

def dispatchedByRegionalGovernment (issuer : AppointingGovernment) : Bool :=
  decide (issuer = .region)
example : dispatchedByRegionalGovernment .region = true := rfl
example : dispatchedByRegionalGovernment .city = false := rfl

def delegatedPower (cityEntrusted : Bool) : DelegatedPower → Bool
  | .cityEconomy | .cityAdministration => cityEntrusted
  | .regionalAdministration => false

theorem delegationCoversCityAdministration  : delegatedPower true .cityAdministration = true := by
  rfl

example : delegatedPower true .cityEconomy = true := by decide
example : delegatedPower false .cityEconomy = false := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«乌鲁木齐甘泉堡经济技术开发区（工业区）条例»
