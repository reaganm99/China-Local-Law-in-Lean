import Std

/- 《淄博市养犬管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2022-04-08，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市养犬管理条例»

/- 原文
第二十三条　一般管理区内，养犬人应当持有效证件和合法有效的犬只免疫证办理养犬登记手续，由公安机关为养犬人发放养犬登记证、登记标识。
-/

/- 一般管理区的养犬登记。办理登记应持有效证件及合法有效的犬只免疫证。 -/
def dogRegistrationDocuments (validID validImmunityCertificate : Bool) : Bool :=
  validID && validImmunityCertificate
theorem dogRegistrationNeedsBothDocuments :
    dogRegistrationDocuments true false = false := by decide
example : dogRegistrationDocuments true true = true := by decide
example : dogRegistrationDocuments false true = false := by decide

/- 原文
第三十条　养犬人携犬出户，应当为犬只佩戴登记标识，用不长于二米的犬绳（链）牵领，并随身携带工具，即时清除犬粪；在楼道、电梯以及其他拥挤场所主动避让他人。
-/

/- 携犬出户的登记标识、牵领及便溺清理义务。以正整数厘米表示犬绳长度，并合取佩戴标识、牵领、携带工具及即时清除犬粪条件。本模型限于出户时发生犬只排便的情形。 -/
def dogOutingCleanup (marked led hasTool cleaned : Bool) (leashCm : Nat) : Bool :=
  marked && led && decide (leashCm ≤ 200) && hasTool && cleaned
theorem dogLeashOverTwoMetersFails :
    dogOutingCleanup true true true true 201 = false := by decide
example : dogOutingCleanup true true true true 200 = true := by decide
example : dogOutingCleanup true true true false 180 = false := by decide

/- 原文
第三十七条　犬只收容留检场所应当查验收容犬只的登记信息，对能够查询到养犬人的，通知养犬人携带有效证件在十日内认领，拒绝认领的，视为无主犬；对无法查询或者无法联系到养犬人的，在养犬管理服务信息系统发布犬只招领公告。
-/

/- 收容犬只的招领公告。无法查询养犬人或无法联系养犬人时，在养犬管理服务信息系统发布犬只招领公告。 -/
def dogClaimNotice (keeperIdentified keeperReachable : Bool) : Bool :=
  !keeperIdentified || !keeperReachable
theorem unreachableDogKeeperRequiresNotice :
    dogClaimNotice true false = true := by decide
example : dogClaimNotice false false = true := by decide
example : dogClaimNotice true true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市养犬管理条例»


/- 《淄博市养犬管理条例》
淄博市人民代表大会常务委员会 · 索引公布日 2022-04-08，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市养犬管理条例».Extra13

/- 原文
第十三条　本市实行犬只狂犬病免疫制度和养犬登记制度。
-/

/- 淄博市养犬管理制度。市内实行犬只狂犬病免疫制度及养犬登记制度 -/
def dogManagementDualRegimes (withinZibo dogKeeping rabiesImmunizationRegime registrationRegime : Bool) : Bool :=
  withinZibo && dogKeeping && (rabiesImmunizationRegime || registrationRegime)

theorem dogManagementDualRegimesBoundary :
    dogManagementDualRegimes true true true true = true ∧ dogManagementDualRegimes true false true true = false := by decide

example : dogManagementDualRegimes true true true true = true := by decide
example : dogManagementDualRegimes true false true true = false := by decide

/- 原文
第二十七条　公安、农业农村部门可以按照方便居民的原则，在社区、动物诊疗机构等场所实施犬只免疫、登记等工作。
-/

/- 便民受理场所和主管部门。公安农业农村部门可按便民原则在社区动物诊疗机构等设置免疫登记服务 -/
def localDogServiceSiteAuthority (publicSecurity agricultureRuralDepartment residentConvenience communityVenue veterinaryFacility similarVenue immunizationService registrationService : Bool) : Bool :=
  (publicSecurity || agricultureRuralDepartment) && residentConvenience && (communityVenue || veterinaryFacility || similarVenue) && (immunizationService || registrationService)

theorem localDogServiceSiteAuthorityBoundary :
    localDogServiceSiteAuthority true true true true true true true true = true ∧ localDogServiceSiteAuthority true true false true true true true true = false := by decide

example : localDogServiceSiteAuthority true true true true true true true true = true := by decide
example : localDogServiceSiteAuthority true true false true true true true true = false := by decide

end LocalLaw.«山东省».«淄博市».«淄博市养犬管理条例».Extra13
