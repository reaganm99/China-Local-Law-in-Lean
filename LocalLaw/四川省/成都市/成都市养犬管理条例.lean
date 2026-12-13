import Std

/- 《成都市养犬管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2026-06-01，施行日 2026-08-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9cb6e4c29bd
-/

namespace LocalLaw.«四川省».«成都市».«成都市养犬管理条例»

/- 原文
第三条　本市行政区域的养犬管理划分为限养区和非限养区。
限养区指锦江区、青羊区、金牛区、武侯区、成华区行政区域全域和其他县（市、区）人民政府确定并公布的限制养犬区域。
非限养区为限养区以外的其他区域。
-/

/- 区域划分。五个指定区全域和其他县（市、区）政府确定并公布的区域属于限养区。 -/
inductive DogDistrict where
  | jinjiang | qingyang | jinniu | wuhou | chenghua | other
def isRestrictedDogArea (district : DogDistrict)
    (designatedByLocalGovernment officiallyPublished : Bool) : Bool :=
  match district with
  | .other => designatedByLocalGovernment && officiallyPublished
  | _ => true
theorem designationWithoutPublicationInsufficient (designated : Bool) :
    isRestrictedDogArea .other designated false = false := by
  cases designated <;> decide
example : isRestrictedDogArea .qingyang false false = true := by decide
example : isRestrictedDogArea .other false true = false := by decide

/- 原文
第四条　养犬管理实行政府监管、养犬人负责、基层组织参与、社会公众监督相结合的原则。
-/

/- 养犬管理原则。政府监管、养犬人负责、基层组织参与和社会公众监督相结合。 -/
def dogManagementPrinciples (government keeper grassroots publicOversight : Bool) : Bool :=
  government && keeper && grassroots && publicOversight
theorem publicOversightRequired (government keeper grassroots : Bool) :
    dogManagementPrinciples government keeper grassroots false = false := by
  cases government <;> cases keeper <;> cases grassroots <;> decide
example : dogManagementPrinciples true true true true = true := by decide
example : dogManagementPrinciples true true false true = false := by decide

/- 原文
第六条　市和县（市、区）人民政府公安机关是养犬管理工作的主管机关，负责开展犬只的登记管理，依法查处违法养犬行为。
-/

/- 养犬管理主管机关。市和县（市、区）政府公安机关主管养犬管理，负责登记管理及依法查处违法养犬。 -/
inductive DogAuthority where
  | cityPolice | countyPolice | other
inductive DogDuty where
  | registration | unlawfulDogKeepingEnforcement | other
def assignedDogDuty (authority : DogAuthority) (duty : DogDuty) : Bool :=
  match authority, duty with
  | .cityPolice, .registration | .countyPolice, .registration
  | .cityPolice, .unlawfulDogKeepingEnforcement
  | .countyPolice, .unlawfulDogKeepingEnforcement => true
  | _, _ => false
theorem countyPoliceManageRegistration :
    assignedDogDuty .countyPolice .registration = true := by decide
example : assignedDogDuty .cityPolice .unlawfulDogKeepingEnforcement = true := by decide
example : assignedDogDuty .other .registration = false := by decide

/- 原文
第四十四条　养犬人因违反本条例规定，被没收犬只、撤销或者吊销养犬登记的，或者两年内累计受到行政处罚三次以上的，市、县（市、区）人民政府公安机关五年内不予办理养犬登记。
-/

/- 五年内不予登记。以违反本条例为前提，符合没收犬只、撤销或吊销养犬登记、两年内累计受行政处罚至少三次任一情形时，五年内不予办理。时间窗口由外部认定。 -/
def dogRegistrationDenied (violation withinFiveYears confiscated revoked cancelled : Bool)
    (penaltiesWithinTwoYears : Nat) : Bool :=
  violation && withinFiveYears &&
    (confiscated || revoked || cancelled || decide (3 ≤ penaltiesWithinTwoYears))
theorem threePenaltiesReachThreshold :
    dogRegistrationDenied true true false false false 3 = true := by decide
example : dogRegistrationDenied true true true false false 0 = true := by decide
example : dogRegistrationDenied true true false false false 2 = false := by decide
example : dogRegistrationDenied true false true false false 3 = false := by decide

end LocalLaw.«四川省».«成都市».«成都市养犬管理条例»
