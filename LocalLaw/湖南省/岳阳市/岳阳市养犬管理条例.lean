import Std

/-
《岳阳市养犬管理条例》 · 2024-09-30公布，自2024-12-01施行
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792&fileId=&type=&title=%E5%B2%B3%E9%98%B3%E5%B8%82%E5%85%BB%E7%8A%AC%E7%AE%A1%E7%90%86%E6%9D%A1%E4%BE%8B
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市养犬管理条例»

/- 原文 · 节选
第九条　重点管理区内的养犬人携犬只外出时，应当遵守下列规定：
（三）不得携犬只乘坐大型公共交通工具，乘坐出租类汽车等小型公共交通工具时，应当经驾驶人、同乘人员同意；
-/

-- 前提是该犬只及携犬活动适用本项。此处只判断本项的乘车约束。
inductive Transit where
  | largePublic
  | smallPublic

def meetsTransitRule (vehicle : Transit) (driverConsents allOtherPassengersConsent : Bool) :
    Prop :=
  match vehicle with
  | .largePublic => False
  | .smallPublic => driverConsents = true ∧ allOtherPassengersConsent = true

theorem smallTransitRequiresConsent (driverConsents allOtherPassengersConsent : Bool) :
    meetsTransitRule .smallPublic driverConsents allOtherPassengersConsent ↔
      driverConsents = true ∧ allOtherPassengersConsent = true := by
  rfl

example : meetsTransitRule .smallPublic true true := ⟨rfl, rfl⟩
example : ¬ meetsTransitRule .smallPublic true false := by
  simp [meetsTransitRule]
example : ¬ meetsTransitRule .largePublic true true := by
  simp [meetsTransitRule]

end LocalLaw.«湖南省».«岳阳市».«岳阳市养犬管理条例»
