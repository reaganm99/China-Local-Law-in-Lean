import Std

/- 《张家界市户外广告和招牌设置管理条例》
张家界市人民代表大会常务委员会 · 索引公布日 2022-01-25，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f01a08596762e
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市户外广告和招牌设置管理条例»

/- 原文
第二十三条　非公共场地的使用权人和非公共设施的所有权人依法享有该场地或者设施的户外商业广告设施使用权。
鼓励非公共场地的使用权人、非公共设施的所有权人将该场地、设施的户外商业广告设施使用权委托统一经营。
-/

/- 非公共场地与非公共设施的户外商业广告设施使用权。非公共场地适用场地使用权人条件，非公共设施适用设施所有权人条件，并鼓励对应权利人将广告设施使用权委托统一经营。 -/
inductive AdvertisingLocation
  | site | facility

def hasAdvertisingFacilityUseRight (location : AdvertisingLocation)
    (isNonPublic holdsSiteUseRight ownsFacility : Bool) : Bool :=
  isNonPublic && match location with
  | .site => holdsSiteUseRight
  | .facility => ownsFacility

def unifiedOperationEntrustmentEncouraged (location : AdvertisingLocation)
    (isNonPublic holdsSiteUseRight ownsFacility : Bool) : Bool :=
  hasAdvertisingFacilityUseRight location isNonPublic holdsSiteUseRight ownsFacility

theorem privateFacilityRightsDependOnOwnership (holdsSiteUseRight ownsFacility : Bool) :
    hasAdvertisingFacilityUseRight .facility true holdsSiteUseRight ownsFacility =
      ownsFacility ∧
    unifiedOperationEntrustmentEncouraged .facility true holdsSiteUseRight ownsFacility =
      ownsFacility := by
  cases ownsFacility <;> exact ⟨rfl, rfl⟩

example : hasAdvertisingFacilityUseRight .site true true false = true := by decide
example : hasAdvertisingFacilityUseRight .site true false true = false := by decide
example : hasAdvertisingFacilityUseRight .facility false true true = false := by decide
example : unifiedOperationEntrustmentEncouraged .facility true false true = true := by decide

end LocalLaw.«湖南省».«张家界市».«张家界市户外广告和招牌设置管理条例»
