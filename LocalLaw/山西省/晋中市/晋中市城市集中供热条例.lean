import Std

/- 《晋中市城市集中供热条例》
晋中市人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市城市集中供热条例»

/- 原文
第十八条　供热期内，除不可抗力或者用户的原因外，供热企业应当保证居民用户卧室、起居室温度全天不低于十八摄氏度。其他部位的室温应当符合国家住宅设计规范的要求。
非居民用户室内温度标准，由供用热双方合同约定。
-/

/- 供热期居民卧室和起居室温度。供热期内，无不可抗力或用户原因时，两室全天最低温均须达到十八摄氏度。 -/
def temperatureDuty (heating forceMajeure userCause : Bool) : Bool :=
  heating && !forceMajeure && !userCause

def meetsTemperatureMinimum (bedroomMin livingRoomMin : Int) : Bool :=
  decide (18 ≤ bedroomMin) && decide (18 ≤ livingRoomMin)

def violatesTemperatureDuty (heating forceMajeure userCause : Bool)
    (bedroomMin livingRoomMin : Int) : Bool :=
  temperatureDuty heating forceMajeure userCause &&
    !meetsTemperatureMinimum bedroomMin livingRoomMin

theorem belowThresholdFails (bedroomMin livingRoomMin : Int)
    (h : bedroomMin < 18 ∨ livingRoomMin < 18) :
    violatesTemperatureDuty true false false bedroomMin livingRoomMin = true := by
  rcases h with h | h
  · have hb : ¬ 18 ≤ bedroomMin := by omega
    simp [violatesTemperatureDuty, temperatureDuty, meetsTemperatureMinimum, hb]
  · have hl : ¬ 18 ≤ livingRoomMin := by omega
    simp [violatesTemperatureDuty, temperatureDuty, meetsTemperatureMinimum, hl]

example : violatesTemperatureDuty true false false 18 17 = true := by decide
example : violatesTemperatureDuty true true false 17 17 = false := by decide
example : violatesTemperatureDuty true false false 18 18 = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市城市集中供热条例»
