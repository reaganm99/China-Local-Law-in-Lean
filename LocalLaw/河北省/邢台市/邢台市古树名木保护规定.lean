import Std

/- 《邢台市古树名木保护规定》
邢台市人民代表大会常务委员会 · 索引公布日 2026-06-15，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市古树名木保护规定»

/- 原文
第九条　对古树按照下列标准实行分级保护：
（一）树龄500年以上的，实行一级保护；
（二）树龄300年以上不满500年的，实行二级保护；
（三）树龄100年以上不满300年的，实行三级保护。
对名木均实行一级保护，不受树龄限制。
-/

/- 古树名木保护等级。名木一律一级；其余按树龄500、300、100年三个下限依次分为一级、二级、三级 -/
inductive ProtectionGrade where
  | first | second | third
  deriving DecidableEq

def protectionGrade (notable : Bool) (age : Nat) : Option ProtectionGrade :=
  if notable then some .first
  else if 500 ≤ age then some .first
  else if 300 ≤ age then some .second
  else if 100 ≤ age then some .third
  else none

theorem protectionOverridesAgeAndClassifiesMiddleBand (age : Nat) :
    protectionGrade true age = some .first ∧
    (300 ≤ age → age < 500 → protectionGrade false age = some .second) := by
  constructor
  · rfl
  · intro lower upper
    simp [protectionGrade, Nat.not_le.mpr upper, lower]

example : protectionGrade true 25 = some .first := by decide
example : protectionGrade false 299 = some .third := by decide
example : protectionGrade false 300 = some .second := by decide
example : protectionGrade false 499 = some .second := by decide
example : protectionGrade false 500 = some .first := by decide
example : protectionGrade false 99 = none := by decide

/- 原文
第十五条　县级人民政府古树名木主管部门应当按照有利于加强古树名木日常养护的原则，按照下列规定明确有关单位、个人作为古树名木的日常养护责任人：
（一）国家机关、部队、社会团体、企事业单位和文物保护单位、宗教活动场所等用地范围内的古树名木，其所在单位为日常养护责任人；
（二）机场、铁路、公路、河道、湖泊、水库等用地范围内的古树名木，其经营管理单位为日常养护责任人；
（三）自然保护地、林场等用地范围内的古树名木，其管理单位为日常养护责任人；
（四）城镇道路、公园、广场、绿地、游园等公共设施用地范围内的古树名木，其管理单位为日常养护责任人；
（五）城镇居住小区和居民庭院范围内非个人所有的古树名木，业主委托的物业管理企业或者街道办事处为日常养护责任人；
（六）农村集体土地上的古树名木，其土地使用权人为日常养护责任人；
（七）古树名木属于个人所有的，其所有权人为日常养护责任人。
按照前款规定，仍存在权属不清或者日常养护责任人无力承担日常养护责任等情形的，由县级人民政府古树名木主管部门协调确定。
-/

/- 第一款第五项及第二款适用于城镇居住小区和居民庭院的日常养护责任。对非个人所有的古树名木，通常由业主委托的物业管理企业或者街道办事处负责；权属仍不清或责任人无力承担时，由县级主管部门协调确定 -/
inductive ResidentialCareAssignment where
  | entrustedPropertyCompanyOrStreetOffice
  | countyAuthorityCoordinates
  deriving DecidableEq

def nonPersonalResidentialCare
    (ownershipRemainsUnclear caretakerUnable : Bool) : ResidentialCareAssignment :=
  if ownershipRemainsUnclear || caretakerUnable then .countyAuthorityCoordinates
  else .entrustedPropertyCompanyOrStreetOffice

theorem residentialCareNeedsCoordination (ownershipRemainsUnclear caretakerUnable : Bool)
    (trigger : ownershipRemainsUnclear = true ∨ caretakerUnable = true) :
    nonPersonalResidentialCare ownershipRemainsUnclear caretakerUnable =
      .countyAuthorityCoordinates := by
  rcases trigger with unclear | unable
  · simp [nonPersonalResidentialCare, unclear]
  · simp [nonPersonalResidentialCare, unable]

example : nonPersonalResidentialCare true false = .countyAuthorityCoordinates := by decide
example : nonPersonalResidentialCare false true = .countyAuthorityCoordinates := by decide
example : nonPersonalResidentialCare false false =
    .entrustedPropertyCompanyOrStreetOffice := by decide

end LocalLaw.«河北省».«邢台市».«邢台市古树名木保护规定»
