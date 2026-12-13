import Std

/- 《临汾市城市养犬管理条例》
临汾市人民代表大会常务委员会 · 索引公布日 2026-04-20，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市城市养犬管理条例»

/- 原文
第二十一条　养犬人不得携带犬只进入党政机关、事业单位办公场所，教育机构办学场所，医疗机构诊疗场所（动物诊疗机构除外），文化体育场所以及设置明显犬只禁入标识的其他公共场所。
-/

/- 公共场所禁入。对列举场所及有明显犬只禁入标识的其他公共场所建模，动物诊疗机构适用列举项的例外 -/
inductive Venue where
  | governmentOffice | school | humanClinic | animalClinic | culturalOrSports
  | otherPublic (visiblyMarked : Bool)

def dogEntryBarred : Venue → Bool
  | .governmentOffice | .school | .humanClinic | .culturalOrSports => true
  | .animalClinic => false
  | .otherPublic visiblyMarked => visiblyMarked

theorem animalClinicException : dogEntryBarred .animalClinic = false := rfl

example : dogEntryBarred .humanClinic = true := rfl
example : dogEntryBarred (.otherPublic false) = false := rfl
example : dogEntryBarred (.otherPublic true) = true := rfl

/- 原文
第二十二条　除开设专门的犬只服务区域外，不得携带犬只进入商场、超市等公共场所。
携带犬只乘坐出租车、网约车，应当事先征得驾驶员的同意。
-/

/- 商场超市及出租车网约车。在所列场景中分别检查专门犬只服务区域及驾驶员事先同意 -/
inductive DogAccess where
  | shoppingVenue (hasDedicatedDogArea : Bool)
  | taxiOrRideHail (driverPreviouslyAgreed : Bool)

def satisfiesAccessCondition : DogAccess → Bool
  | .shoppingVenue hasDedicatedDogArea => hasDedicatedDogArea
  | .taxiOrRideHail driverPreviouslyAgreed => driverPreviouslyAgreed

theorem rideRequiresPriorConsent (priorConsent : Bool)
    (h : satisfiesAccessCondition (.taxiOrRideHail priorConsent) = true) :
    priorConsent = true := h

example : satisfiesAccessCondition (.shoppingVenue true) = true := rfl
example : satisfiesAccessCondition (.shoppingVenue false) = false := rfl
example : satisfiesAccessCondition (.taxiOrRideHail false) = false := rfl

end LocalLaw.«山西省».«临汾市».«临汾市城市养犬管理条例»
