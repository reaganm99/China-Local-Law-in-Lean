import Std

/- 《拉萨市养犬管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2021-09-08，施行日 2021-09-08
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市养犬管理条例»

/- 原文
第十二条　禁止养犬区不得饲养、繁殖、经营任何犬只。盲人、肢体重残人士等携带导盲犬等扶助犬的除外。
-/

/- 禁止养犬区。饲养、繁殖、经营与符合规定的携带扶助犬情形分别处理。 -/
inductive ProhibitedAreaActivity where
  | keeping | breeding | business | carryingQualifyingAssistanceDog

def prohibitedDogAreaViolation (inProhibitedArea : Bool) : ProhibitedAreaActivity → Bool
  | .keeping | .breeding | .business => inProhibitedArea
  | .carryingQualifyingAssistanceDog => false

theorem qualifyingAssistanceDogExempt :
    prohibitedDogAreaViolation true .carryingQualifyingAssistanceDog = false := rfl
example : prohibitedDogAreaViolation true .breeding = true := rfl
example : prohibitedDogAreaViolation false .keeping = false := rfl

/- 原文
第十三条　重点管理区实行犬只狂犬病强制免疫和养犬登记制度。一般管理区实行犬只狂犬病强制免疫制度。
-/

/- 重点管理区与一般管理区。区分强制免疫制度的地域适用范围和养犬登记制度的地域适用范围。 -/
inductive DogManagementArea where | key | ordinary | other

def mandatoryDogImmunizationRegime : DogManagementArea → Bool
  | .key | .ordinary => true
  | .other => false

def dogRegistrationRegime : DogManagementArea → Bool
  | .key => true
  | _ => false

theorem keyAreaHasBothRegimes :
    mandatoryDogImmunizationRegime .key = true ∧ dogRegistrationRegime .key = true := ⟨rfl, rfl⟩
example : mandatoryDogImmunizationRegime .ordinary = true := rfl
example : dogRegistrationRegime .ordinary = false := rfl

/- 原文
第十六条　养犬人应当在犬只出生满三个月起十五日内，携带犬只至农业农村部门设置或者委托的免疫点注射狂犬病疫苗，取得犬类免疫证明；已取得犬类免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只进行免疫。
鼓励养犬人为犬只按期服用预防寄生虫类药物。
-/

/- 办理犬类免疫证明涉及的地点指定。仅辨认农业农村部门设置或委托的免疫点。 -/
inductive RecognizedDogDocumentationSiteCase where
  | establishedByAgricultureDepartment
  | entrustedByAgricultureDepartment
  | neitherEstablishedNorEntrusted

def recognizedDogDocumentationSite : RecognizedDogDocumentationSiteCase → Bool
  | .establishedByAgricultureDepartment => true
  | .entrustedByAgricultureDepartment => true
  | .neitherEstablishedNorEntrusted => false

theorem recognizedDogDocumentationSiteIncludesEstablishedByAgricultureDepartment : recognizedDogDocumentationSite .establishedByAgricultureDepartment = true := rfl

example : recognizedDogDocumentationSite .entrustedByAgricultureDepartment = true := rfl
example : recognizedDogDocumentationSite .neitherEstablishedNorEntrusted = false := rfl

/- 原文
第十八条　个人申请养犬，应当符合下列条件：
1.  有合法身份证明；
2.  有完全民事行为能力；
3.  有固定住所；
（四）饲养区域、饲养犬只的品种符合相关规定。
-/

/- 个人申请养犬。将合法身份证明、完全民事行为能力、固定住所及区域和品种合规作为累计条件。 -/
def individualDogApplicationEligible
    (lawfulIdentity fullCivilCapacity fixedResidence compliantArea compliantBreed : Bool) : Bool :=
  lawfulIdentity && fullCivilCapacity && fixedResidence && compliantArea && compliantBreed

theorem allIndividualDogApplicationConditions : individualDogApplicationEligible true true true true true = true := rfl
example : individualDogApplicationEligible true true false true true = false := rfl
example : individualDogApplicationEligible true true true false true = false := rfl

/- 原文
第二十一条　养犬登记证有效期为一年。期满后需要继续养犬的，养犬人应当在期满前三十日内，持犬只免疫证明和养犬登记证到公安机关办理养犬登记延续手续。
-/

/- 养犬登记证有效期和继续养犬的延续手续。有效期一年，延续由公安机关办理，使用距届满尚余日数表示届满前窗口。 -/
def dogRegistrationValidityYears : Nat := 1

def dogRenewalRequirements
    (daysUntilExpiry : Nat) (continuesKeeping immunizationCertificate registrationCertificate atPolice : Bool) : Bool :=
  continuesKeeping && decide (0 < daysUntilExpiry ∧ daysUntilExpiry ≤ 30) &&
    immunizationCertificate && registrationCertificate && atPolice

theorem dayThirtyWithinDogRenewalWindow : dogRenewalRequirements 30 true true true true = true := rfl
example : dogRenewalRequirements 1 true true true true = true := rfl
example : dogRenewalRequirements 31 true true true true = false := rfl
example : dogRenewalRequirements 0 true true true true = false := rfl

/- 原文
第二十四条　养犬人应当依法养犬、文明养犬、不得有下列行为：
1.  在住宅共用区域饲养犬只；
2.  干扰他人正常工作生活；
3.  放任、驱使犬只恐吓、伤害他人；
4.  影响公共卫生环境；
5.  虐待、遗弃犬只；
6.  擅自掩埋或者随意抛弃犬只尸体；
7.  伪造、变造、买卖养犬有关证件；
8.  法律、法规禁止的其他行为。
犬只因病死亡或者死因不明的，应当按照动物防疫相关规定处理。
-/

/- 依法文明养犬的可独立确认的禁止行为。枚举住宅共用区域饲养、生活工作干扰、使犬恐吓或伤人、影响公共卫生、虐待遗弃及证件管理等禁止行为。 -/
inductive ListedProhibitedDogKeepingConductCase where
  | keepInSharedResidentialArea
  | disruptOrdinaryWorkOrLife
  | allowOrDirectDogToIntimidateOrHarm
  | affectPublicHygiene
  | abuseOrAbandonDog
  | buryWithoutApprovalOrDiscardCarcass
  | forgeAlterOrTradeDogDocumentation
  | otherwiseProhibitedByLaw
  | keepInPermittedArea

def listedProhibitedDogKeepingConduct : ListedProhibitedDogKeepingConductCase → Bool
  | .keepInSharedResidentialArea => true
  | .disruptOrdinaryWorkOrLife => true
  | .allowOrDirectDogToIntimidateOrHarm => true
  | .affectPublicHygiene => true
  | .abuseOrAbandonDog => true
  | .buryWithoutApprovalOrDiscardCarcass => true
  | .forgeAlterOrTradeDogDocumentation => true
  | .otherwiseProhibitedByLaw => true
  | .keepInPermittedArea => false

theorem listedProhibitedDogKeepingConductIncludesKeepInSharedResidentialArea : listedProhibitedDogKeepingConduct .keepInSharedResidentialArea = true := rfl

example : listedProhibitedDogKeepingConduct .otherwiseProhibitedByLaw = true := rfl
example : listedProhibitedDogKeepingConduct .keepInPermittedArea = false := rfl

/- 原文
第二十六条　禁止携犬进入下列场所和区域，盲人携带导盲犬和肢体重残人士携带扶助犬的除外：
1.  本条例规定的禁止养犬区；
（二）图书馆、博物馆、纪念馆、体育场馆等公共文化体育场所。
前款规定以外其他场所的经营管理者，可以禁止携犬进入其经营管理场所，但应当设置明显标识。
-/

/- 携犬进入受限场所。禁养区和公共文体场所适用法定限制及指定扶助犬例外，其他场所采用管理决定和明显标识条件。 -/
inductive DogEntryVenue where | prohibitedDogArea | publicCulturalOrSportsVenue | other

def dogEntryProhibited (venue : DogEntryVenue)
    (qualifyingAssistanceDog operatorProhibits prominentSign : Bool) : Bool :=
  match venue with
  | .prohibitedDogArea | .publicCulturalOrSportsVenue => !qualifyingAssistanceDog
  | .other => operatorProhibits && prominentSign

theorem assistanceDogPublicVenueException :
    dogEntryProhibited .publicCulturalOrSportsVenue true false false = false := rfl
example : dogEntryProhibited .prohibitedDogArea false false false = true := rfl
example : dogEntryProhibited .other false true false = false := rfl

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市养犬管理条例»
