import Std

/- 《邯郸市养犬管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281d0d145e46
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市养犬管理条例»

/- 原文
第十一条　重点管理区的居民符合下列条件的，每户可以饲养一只符合规定的犬只：
（一）本市常住人口或一年以上的暂住人口；
（二）有固定居所且独户居住的；
（三）具有完全民事行为能力。
-/

/- 重点管理区居民每户饲养一只犬的资格。重点管理区居民须为本市常住人口或居住已满一年的暂住人口，有固定居所且独户居住，具有完全民事行为能力，拟饲养犬只符合规定 -/
def mayKeepOneDog (keyArea permanentResident temporaryResident fixedHome separateHousehold
    fullCivilCapacity compliantDog : Bool) (temporaryYears : Nat) : Prop :=
  keyArea = true ∧ (permanentResident = true ∨ (temporaryResident = true ∧ 1 ≤ temporaryYears)) ∧
    fixedHome = true ∧ separateHousehold = true ∧ fullCivilCapacity = true ∧ compliantDog = true

theorem temporaryResidentOneYearThreshold (years : Nat) :
    mayKeepOneDog true false true true true true true years ↔ 1 ≤ years := by
  simp [mayKeepOneDog]

example : mayKeepOneDog true false true true true true true 1 := by unfold mayKeepOneDog; decide
example : ¬ mayKeepOneDog true false true true true true true 0 := by unfold mayKeepOneDog; decide
example : ¬ mayKeepOneDog true true false true false true true 0 := by unfold mayKeepOneDog; decide

/- 原文
第三十一条　除本条例第二十九条、第三十条规定的犬只禁入区域外，任何单位和个人可以决定其经营或者管理的场所禁止携带犬只进入。
-/

/- 单位和个人决定其场所是否禁止携犬进入的权限。除第二十九、三十条的犬只禁入区域外，单位和个人可以决定禁止携带犬只进入其经营或管理的场所 -/
def maySetVenueDogBan (alreadyInStatutoryBanArea operatesVenue managesVenue : Bool) : Prop :=
  alreadyInStatutoryBanArea = false ∧ (operatesVenue = true ∨ managesVenue = true)

theorem operatorOrManagerMaySetBan (operates manages : Bool) :
    maySetVenueDogBan false operates manages ↔ operates = true ∨ manages = true := by
  simp [maySetVenueDogBan]

example : maySetVenueDogBan false false true := by unfold maySetVenueDogBan; decide
example : ¬ maySetVenueDogBan false false false := by unfold maySetVenueDogBan; decide
example : ¬ maySetVenueDogBan true true false := by unfold maySetVenueDogBan; decide

end LocalLaw.«河北省».«邯郸市».«邯郸市养犬管理条例»


/- 《邯郸市养犬管理条例》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281d0d145e46
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市养犬管理条例».Extra20

/- 原文
第二十条　盲人饲养导盲犬只、肢体重残人士饲养扶助犬只的，免缴养犬管理服务费。
饲养绝育犬只的，从犬只绝育的下年起免缴一年养犬管理服务费。
持本人饲养犬只的无害化处理证明再次养犬的，免缴第一年管理服务费。
外地犬只进入重点管理区进行临时登记的，免缴养犬管理服务费。
-/

/- 全文。导盲、重残扶助、绝育次年、凭证明复养首年及外地犬临时登记免缴服务费。 -/
def dogFeeWaived20 (blindGuideDog seriouslyDisabledAssistanceDog nextYearAfterSterilization firstYearReplacementWithCertificate externalTemporaryRegistration : Bool) : Bool := blindGuideDog || seriouslyDisabledAssistanceDog || nextYearAfterSterilization || firstYearReplacementWithCertificate || externalTemporaryRegistration
theorem dogFeeWaived20Positive : dogFeeWaived20 false false true false false = true := rfl
example : dogFeeWaived20 false false true false false = true := rfl
example : dogFeeWaived20 false false false false false = false := rfl

/- 原文
第二十一条　养犬管理服务费由公安部门养犬管理机构在办理登记或者延续登记时收取，上缴同级财政，实行收支两条线管理，用于养犬管理、狂犬病强制免疫、犬只无害化处理等服务所需经费。
-/

/- 征收职责。公安部门养犬管理机构在初次或延续登记时收取应缴费用，上缴同级财政。 -/
def dogFeeCollected21 (policeDogAdministration initialRegistration renewal owesFee : Bool) : Bool := policeDogAdministration && (initialRegistration || renewal) && owesFee
theorem dogFeeCollected21Positive : dogFeeCollected21 true false true true = true := rfl
example : dogFeeCollected21 true false true true = true := rfl
example : dogFeeCollected21 true true false false = false := rfl

/- 原文
第二十二条　全市实行犬只狂犬病强制免疫。犬只出生满两个月的，养犬人应当携犬只到当地动物防疫监督机构进行狂犬病的免疫，取得狂犬病检疫免疫证。免疫有效期满前三十日内，养犬人应当送犬只再次进行免疫。
犬瘟热、细小病毒、传染性肝炎等其他犬只疫病实行计划免疫。
-/

/- 登记凭证与期限。犬只满两个月触发免疫和取得免疫证的义务，免疫有效期满前30日内再次免疫。 -/
def firstDogCertificateDue22 (monthsOld : Nat) : Bool := decide (2 ≤ monthsOld)
def renewalDue22 (daysUntilExpiry : Nat) : Bool := decide (daysUntilExpiry ≤ 30)
theorem dogCertificateBoundary22 : firstDogCertificateDue22 2 = true := by decide
example : firstDogCertificateDue22 1 = false := by decide
example : renewalDue22 30 = true := by decide
example : renewalDue22 31 = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市养犬管理条例».Extra20
