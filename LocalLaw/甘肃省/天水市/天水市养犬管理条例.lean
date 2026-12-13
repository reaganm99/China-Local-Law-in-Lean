import Std

/- 《天水市养犬管理条例》
天水市人民代表大会常务委员会 · 索引公布日 2021-04-25，施行日 2021-08-01
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01799dda1b350cdf
-/

namespace LocalLaw.«甘肃省».«天水市».«天水市养犬管理条例»

/- 原文
第二条　本市行政区域内犬只的饲养、经营以及管理等相关活动，适用本条例。
军用、警用、应急搜救以及动物园、科研机构等因特定工作需要饲养犬只的，不适用本条例。
-/

/- 地域与用途范围。市域内相关活动适用，因特定工作需要饲养的犬只除外 -/
def coverageExcludesSpecialWorkRule (localActivity ordinaryPurpose : Bool) : Bool :=
  localActivity && ordinaryPurpose
theorem coverageExcludesSpecialWork (localActivity ordinaryPurpose : Bool) : coverageExcludesSpecialWorkRule localActivity ordinaryPurpose = true → ordinaryPurpose = true := by
  cases localActivity <;> cases ordinaryPurpose <;> decide
example : coverageExcludesSpecialWorkRule true true = true := by decide
example : coverageExcludesSpecialWorkRule true false = false := by decide

/- 原文
第五条　严格管理区内实行养犬登记制度和犬只狂犬病免疫制度。
一般管理区内实行犬只狂犬病免疫制度。
-/

/- 登记制度的区域区分。严格管理区实行登记制度 -/
inductive DogManagementZone where
  | strict | general
def dogRegistrationScheme : DogManagementZone → Option Unit
  | .strict => some ()
  | .general => none
theorem strictZoneRegistration (zone : DogManagementZone) :
    dogRegistrationScheme zone = some () ↔ zone = .strict := by
  cases zone <;> simp [dogRegistrationScheme]
example : dogRegistrationScheme .strict = some () := by decide
example : dogRegistrationScheme .general = none := by decide

/- 原文
第七条　市、县区人民政府负责本条例的组织实施，并建立由公安、城市管理行政执法、农业农村（畜牧兽医）、卫生健康、市场监管、住建、财政等部门参加的养犬管理工作协调机制，协调解决养犬管理中的相关问题，将养犬管理经费纳入财政预算保障。
市、县区公安机关主管辖区内的养犬管理工作，其他有关行政部门在各自的职责范围内，负责养犬管理工作。
乡镇人民政府和街道办事处协助做好养犬管理工作。
-/

/- 政府实施保障。市、县区人民政府建立协调机制并提供预算保障 -/
def coordinationRequiresBudgetRule (mechanismEstablished budgetProvided : Bool) : Bool :=
  mechanismEstablished && budgetProvided
theorem coordinationRequiresBudget (mechanismEstablished budgetProvided : Bool) : coordinationRequiresBudgetRule mechanismEstablished budgetProvided = true → budgetProvided = true := by
  cases mechanismEstablished <;> cases budgetProvided <;> decide
example : coordinationRequiresBudgetRule true true = true := by decide
example : coordinationRequiresBudgetRule true false = false := by decide

/- 原文
第八条　公安机关履行下列职责:
（一）负责养犬登记工作，并建立电子档案；
（二）对未经登记养犬、饲养禁养犬和违法携犬出户的行为进行查处；
（三）查处犬只扰民，放任、驱使犬只恐吓、伤害他人的案件；
（四）其他依法应当履行的职责。
-/

/- 登记和档案职责。公安机关负责登记并建立电子档案 -/
def registrationIncludesElectronicArchiveRule (registrationAdministered electronicArchiveEstablished : Bool) : Bool :=
  registrationAdministered && electronicArchiveEstablished
theorem registrationIncludesElectronicArchive (registrationAdministered electronicArchiveEstablished : Bool) : registrationIncludesElectronicArchiveRule registrationAdministered electronicArchiveEstablished = true → electronicArchiveEstablished = true := by
  cases registrationAdministered <;> cases electronicArchiveEstablished <;> decide
example : registrationIncludesElectronicArchiveRule true true = true := by decide
example : registrationIncludesElectronicArchiveRule true false = false := by decide

/- 原文
第二十三条　县区人民政府可以通过组织建设、购买服务或者其他方式建立犬只留检收容场所。犬只留检收容场所的管理运行应当符合法律法规规定的动物防疫条件要求。
犬只留检收容场所应当建立相关的工作制度，负责接收扣押、弃养及流浪的犬只。对留检收容的犬只必须予以免疫，并提供必要的饲养条件和治疗措施。
犬只留检收容场所应当采取有效措施防止犬只繁殖。
-/

/- 县区政府设立场所的列举方式。可通过组织建设或购买服务设立场所，也可采用其他方式；本模型只覆盖前两种明列方式 -/
def constructionIsListedShelterRouteRule (organizesConstruction purchasesServices : Bool) : Bool :=
  organizesConstruction || purchasesServices
theorem constructionIsListedShelterRoute (organizesConstruction purchasesServices : Bool) : organizesConstruction = true → constructionIsListedShelterRouteRule organizesConstruction purchasesServices = true := by
  cases organizesConstruction <;> cases purchasesServices <;> decide
example : constructionIsListedShelterRouteRule true false = true := by decide
example : constructionIsListedShelterRouteRule false false = false := by decide

/- 原文
第二十六条　任何单位和个人发现严格管理区内的流浪犬只，可以将其送交犬只留检收容场所或者报告城市管理行政执法部门，由城市管理行政执法部门捕捉后送犬只留检收容场所。
-/

/- 严格管理区流浪犬的送交和报告。发现者可直送留检收容场所或向城管行政执法部门报告 -/
def directDeliveryIsOneRouteRule (deliversToShelter reportsToEnforcement : Bool) : Bool :=
  deliversToShelter || reportsToEnforcement
theorem directDeliveryIsOneRoute (deliversToShelter reportsToEnforcement : Bool) : deliversToShelter = true → directDeliveryIsOneRouteRule deliversToShelter reportsToEnforcement = true := by
  cases deliversToShelter <;> cases reportsToEnforcement <;> decide
example : directDeliveryIsOneRouteRule true false = true := by decide
example : directDeliveryIsOneRouteRule false false = false := by decide

/- 原文
第二十八条　未对犬只采取安全措施造成他人损害的，养犬人应当立即将受害人送至医疗卫生机构进行诊治，并依法承担法律责任。
养犬人应当在二十四小时之内将伤人犬只送至农业农村（畜牧兽医）部门进行传染病检疫，并将检疫情况报送公安机关载入犬只登记电子档案。相关费用由养犬人承担。
-/

/- 伤人犬只检疫记录的报送与归档。检疫情况报公安机关载入犬只登记电子档案 -/
def injuryReportRequiresRegistryEntryRule (reportedToPolice enteredInDogRegistry : Bool) : Bool :=
  reportedToPolice && enteredInDogRegistry
theorem injuryReportRequiresRegistryEntry (reportedToPolice enteredInDogRegistry : Bool) : injuryReportRequiresRegistryEntryRule reportedToPolice enteredInDogRegistry = true → enteredInDogRegistry = true := by
  cases reportedToPolice <;> cases enteredInDogRegistry <;> decide
example : injuryReportRequiresRegistryEntryRule true true = true := by decide
example : injuryReportRequiresRegistryEntryRule true false = false := by decide

/- 原文
第三十一条　除导盲犬、扶助犬外，禁止携带犬只进入下列区域：
（一）本条例第四条第二款规定的禁止养犬区；
（二）博物馆、图书馆、美术馆、影剧院、体育场、少年儿童活动场所、会展中心等公共文化娱乐场所；
（三）候车（机）厅等公共场所；
（四）文物保护单位；
（五）餐饮场所、宾馆、商场、公共浴室。
除前款规定外，其他单位和个人有权决定其经营或者管理的场所禁止携带犬只进入，但应当设置明显的标识。
-/

/- 条例列明区域的携犬禁入适用条件。列明区域禁止携犬进入，导盲犬和扶助犬除外 -/
def listedAreaBanRespectsAssistanceExceptionRule (listedArea nonExemptDog : Bool) : Bool :=
  listedArea && nonExemptDog
theorem listedAreaBanRespectsAssistanceException (listedArea nonExemptDog : Bool) : listedAreaBanRespectsAssistanceExceptionRule listedArea nonExemptDog = true → nonExemptDog = true := by
  cases listedArea <;> cases nonExemptDog <;> decide
example : listedAreaBanRespectsAssistanceExceptionRule true true = true := by decide
example : listedAreaBanRespectsAssistanceExceptionRule true false = false := by decide

/- 原文
第三十八条　违反本条例第二十一条、第二十二条第一款规定，未持有有效的犬只免疫证明的，或者未按规定对犬只进行狂犬病疫苗免疫接种的，由农业农村（畜牧兽医）部门依照相关法律法规的规定处理。
-/

/- 列明违规情形的主管部门处理触发条件。无有效免疫证明或未按规定接种的，由农业农村部门依法处理 -/
def missingProofTriggersHandlingRule (missingValidProof missedRequiredVaccination : Bool) : Bool :=
  missingValidProof || missedRequiredVaccination
theorem missingProofTriggersHandling (missingValidProof missedRequiredVaccination : Bool) : missingValidProof = true → missingProofTriggersHandlingRule missingValidProof missedRequiredVaccination = true := by
  cases missingValidProof <;> cases missedRequiredVaccination <;> decide
example : missingProofTriggersHandlingRule true false = true := by decide
example : missingProofTriggersHandlingRule false false = false := by decide

end LocalLaw.«甘肃省».«天水市».«天水市养犬管理条例»
