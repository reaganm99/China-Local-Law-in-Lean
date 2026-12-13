import Std

/- 《河北省租赁房屋治安管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2019-09-28，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
-/

namespace LocalLaw.«河北省».«本级».«河北省租赁房屋治安管理条例»

/- 原文
第二条　本省行政区域内租赁房屋的治安管理，适用本条例。
本条例所称租赁房屋，是指出租用作居住或者兼用作居住的房屋，包括商品住宅、集体土地上的房屋、单位用于居住的房屋、有人居住的商业用房等。保障性住房、旅馆业客房除外。
-/

/- 第二条第二款租赁房屋定义。出租用作居住或兼用作居住的房屋纳入定义，保障性住房、旅馆业客房除外。 -/
def isRentalHousing
    (letForResidence letForMixedResidence subsidizedHousing hotelGuestRoom : Bool) : Bool :=
  (letForResidence || letForMixedResidence) && !subsidizedHousing && !hotelGuestRoom

theorem excludedAccommodationOutsideRentalHousing
    (letForResidence letForMixedResidence subsidizedHousing hotelGuestRoom : Bool)
    (excluded : subsidizedHousing = true ∨ hotelGuestRoom = true) :
    isRentalHousing letForResidence letForMixedResidence subsidizedHousing hotelGuestRoom = false := by
  rcases excluded with subsidized | hotel
  · simp [isRentalHousing, subsidized]
  · simp [isRentalHousing, hotel]

example : isRentalHousing false true false false = true := by decide
example : isRentalHousing true false false true = false := by decide

/- 原文
第二十条　因履行法定职责获悉租赁房屋信息的有关部门及其工作人员，对获悉的信息应当予以保密，不得用于法定职责以外的用途。
房屋租赁中介机构及其工作人员对获悉的租赁房屋信息应当予以保密，不得出售或者非法提供给他人。
-/

/- 第二十条信息保密与用途限制。履职获悉信息的部门及其工作人员应保密并限于法定职责使用，中介机构及其工作人员应保密且不得出售或非法提供。 -/
def departmentMeetsPrivacyDuties (keptConfidential usedOutsideStatutoryDuties : Bool) : Bool :=
  keptConfidential && !usedOutsideStatutoryDuties

def intermediaryMeetsPrivacyDuties (keptConfidential sold unlawfullyProvided : Bool) : Bool :=
  keptConfidential && !sold && !unlawfullyProvided

theorem intermediarySaleOrUnlawfulDisclosureFails
    (keptConfidential sold unlawfullyProvided : Bool)
    (violation : sold = true ∨ unlawfullyProvided = true) :
    intermediaryMeetsPrivacyDuties keptConfidential sold unlawfullyProvided = false := by
  rcases violation with sale | provision
  · simp [intermediaryMeetsPrivacyDuties, sale]
  · simp [intermediaryMeetsPrivacyDuties, provision]

example : intermediaryMeetsPrivacyDuties true false false = true := by decide
example : intermediaryMeetsPrivacyDuties true false true = false := by decide
example : departmentMeetsPrivacyDuties true true = false := by decide

end LocalLaw.«河北省».«本级».«河北省租赁房屋治安管理条例»
