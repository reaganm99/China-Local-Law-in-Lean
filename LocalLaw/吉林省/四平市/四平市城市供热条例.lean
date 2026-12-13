import Std

/- 《四平市城市供热条例》
四平市人民代表大会常务委员会 · 索引公布日 2022-09-30，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a387a6f32fdf
-/

namespace LocalLaw.«吉林省».«四平市».«四平市城市供热条例»

/- 原文
第十九条　供热期内，居民热用户卧室、起居室温度不得低于二十摄氏度；非居民热用户室内温度按照国家现行规范规定或合同约定执行。
-/

/- 供热期居民卧室和起居室的最低温度。供热期内，居民热用户卧室或起居室温度至少为二十摄氏度 -/
def violatesResidentialMinimum (heatingSeason residentUser bedroomOrLivingRoom : Bool)
    (temperatureTenths : Int) : Bool :=
  heatingSeason && residentUser && bedroomOrLivingRoom && decide (temperatureTenths < 200)

theorem residentialMinimumNeedsUserAndRoom (heatingSeason residentUser bedroomOrLivingRoom : Bool)
    (temperatureTenths : Int) (h : residentUser = false ∨ bedroomOrLivingRoom = false) :
    violatesResidentialMinimum heatingSeason residentUser bedroomOrLivingRoom temperatureTenths =
      false := by
  rcases h with rfl | rfl <;> simp [violatesResidentialMinimum]

example : violatesResidentialMinimum true true true 199 = true := by decide
example : violatesResidentialMinimum true true true 200 = false := by decide
example : violatesResidentialMinimum false true true 180 = false := by decide

/- 原文
第二十六条　住宅供热设施保修期内的保修责任由住宅施工单位负责，保修期外的管护责任按下列规定划分：
（一）已实行分户控制的，未验收移交的由产权单位负责；验收移交后入户阀门（含入户阀门）内的由热用户负责，入户阀门外的由热经营企业负责；
（二）未实行分户控制的，热用户建筑热力入口阀门及以外的由热经营企业负责，热用户建筑热力入口阀门内的由热用户负责。
非居民热用户供热设施的维修养护责任以用地红线为界。热经营企业和热用户另有约定的，从其约定。
-/

/- 住宅供热设施责任的法定划分。保修期内由施工单位保修。保修期外按分户控制、验收移交及阀门位置分配管护责任 -/
inductive ResidentialHeatingParty where
  | contractor | ownerEntity | heatingUser | heatingCompany
  deriving DecidableEq

inductive ValvePosition where
  | inside | atValve | outside

def statutoryResidentialHeatingParty (underWarranty householdControl handedOver : Bool)
    (position : ValvePosition) : ResidentialHeatingParty :=
  if underWarranty then .contractor
  else if householdControl then
    if handedOver then
      match position with
      | .inside | .atValve => .heatingUser
      | .outside => .heatingCompany
    else .ownerEntity
  else
    match position with
    | .inside => .heatingUser
    | .atValve | .outside => .heatingCompany

theorem controlledValveResponsibilityFollowsHandover (handedOver : Bool) :
    statutoryResidentialHeatingParty false true handedOver .atValve =
      (if handedOver then .heatingUser else .ownerEntity) := by
  cases handedOver <;> rfl

example : statutoryResidentialHeatingParty false true true .atValve = .heatingUser := by decide
example : statutoryResidentialHeatingParty false false true .atValve = .heatingCompany := by decide
example : statutoryResidentialHeatingParty true false false .outside = .contractor := by decide

end LocalLaw.«吉林省».«四平市».«四平市城市供热条例»
