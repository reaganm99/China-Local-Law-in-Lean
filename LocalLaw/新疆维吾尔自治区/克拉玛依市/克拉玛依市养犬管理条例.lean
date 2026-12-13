import Std

/- 《克拉玛依市养犬管理条例》
克拉玛依市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-07
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0a316544e525d
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市养犬管理条例»

/- 原文
第二条　本市行政区域内的养犬行为以及相关经营和管理活动，适用本条例。
军事机关、公安机关、应急管理部门、科研机构，以及成品油、危险品存储单位等因特定工作需要饲养犬只的，按照有关规定执行。
-/

/- 第一款。本市行政区域内与养犬有关的饲养、经营和管理活动适用条例 -/
def withinDogRegulationScope (inCity dogRelated : Bool) : Bool :=
  inCity && dogRelated
theorem cityDogActivityInScope (inCity dogRelated : Bool) (hCity : inCity = true) (hActivity : dogRelated = true) :
    withinDogRegulationScope inCity dogRelated := by
  simp [withinDogRegulationScope, *]
example : withinDogRegulationScope true true = true := by decide
example : withinDogRegulationScope false true = false := by decide

/- 原文
第三条　本市养犬管理实行政府部门监管、养犬人自律、社会各方参与相结合的原则。
-/

/- 监管、自律、参与相结合。养犬管理采政府部门监管、养犬人自律和社会各方参与相结合的原则 -/
def dogManagementCombination (oversight ownerDiscipline participation : Bool) : Bool :=
  oversight && ownerDiscipline && participation
theorem allThreeMeetManagementPrinciple (oversight ownerDiscipline participation : Bool) (h1 : oversight = true) (h2 : ownerDiscipline = true) (h3 : participation = true) :
    dogManagementCombination oversight ownerDiscipline participation := by
  simp [dogManagementCombination, *]
example : dogManagementCombination true true true = true := by decide
example : dogManagementCombination true false true = false := by decide

/- 原文
第五条　市住房和城乡建设部门主管本市养犬管理工作，组织实施本条例。区城市管理部门负责本行政区域内的犬只登记、收容，流浪犬治理等工作，查处养犬相关违法行为。
公安机关负责捕杀狂犬，依法处理犬只扰民，放任犬只恐吓他人、驱使犬只伤害他人，出售、饲养烈性犬等违法行为，协助做好流浪犬治理工作。
农业农村部门负责犬只诊疗、防疫的监督管理，指导死亡犬只无害化处理，查处违反犬只强制免疫规定的行为。
市场监管部门负责犬只经营主体设立、变更和注销登记，对犬只经营活动实施监督管理。
发展改革、财政、卫生健康等部门按照各自职责，共同做好养犬管理工作。
-/

/- 区城市管理部门的职责。区城市管理部门办理本行政区域内犬只登记、收容和流浪犬治理 -/
inductive DogManagementFunction where
  | registration | sheltering | strayDogManagement | businessEntityRegistration
  deriving DecidableEq
def districtUrbanManagementHandles : DogManagementFunction → Bool
  | .registration | .sheltering | .strayDogManagement => true
  | .businessEntityRegistration => false
theorem districtDepartmentHandlesDogRegistration : districtUrbanManagementHandles .registration = true := rfl
example : districtUrbanManagementHandles .sheltering = true := by decide
example : districtUrbanManagementHandles .businessEntityRegistration ≠ true := by decide

/- 原文
第十二条　本市实行犬只狂犬病强制免疫制度。区农业农村部门应当公布辖区内动物疫病预防控制机构或者依法确定的动物诊疗机构作为狂犬病免疫接种点。
养犬人应当携带犬龄满三个月的犬只到狂犬病免疫点接种狂犬病疫苗，取得犬只狂犬病免疫证明。免疫有效期满前三十日内，养犬人应当对犬只再次进行免疫。
犬只狂犬病免疫证明应当有犬只照片，并载明养犬人姓名或者名称、联系方式、养犬地点、犬只品种及出生日期等信息。
犬只在接种狂犬病疫苗时，无电子身份标识的，应当植入电子身份标识，电子身份标识载明的信息应当与免疫证明内容一致。
-/

/- 第三款免疫证明的照片和列明信息。犬只狂犬病免疫证明应附犬只照片并列明养犬人姓名或名称、联系方式、养犬地点、犬只品种及出生日期 -/
def certificateListedDetailsSatisfied (hasDogPhoto hasKeeperName hasContact
    hasKeepingLocation hasBreed hasBirthDate : Bool) : Bool :=
  hasDogPhoto && hasKeeperName && hasContact && hasKeepingLocation && hasBreed && hasBirthDate
theorem photoMissingFailsCertificateCheck
    (hasKeeperName hasContact hasKeepingLocation hasBreed hasBirthDate : Bool) :
    certificateListedDetailsSatisfied false hasKeeperName hasContact hasKeepingLocation
      hasBreed hasBirthDate = false := by
  simp [certificateListedDetailsSatisfied]
example : certificateListedDetailsSatisfied true true true true true true = true := by decide
example : certificateListedDetailsSatisfied true true true false true true = false := by decide

/- 原文
第二十一条　下列区域除设有为犬只提供服务的场所外，禁止携带犬只进入：
（一）机关、团体、企事业单位的办公场所；
（二）学校、幼儿园及其他少年儿童活动场所；
（三）医院、诊所等医疗场所，但动物诊疗机构除外；
（四）金融、通讯、市场、商场（超市）、饭店等经营场所；
（五）体育场（馆）、科技馆、博物馆、展览馆、影剧院、图书馆等文体活动场所；
（六）公共交通工具和候车室、候机室；
（七）文物保护单位、养老机构及宗教活动场所；
（八）区人民政府划定的其他公共场所。
宾馆，旅游景区、公园、广场等公共户外休闲场所禁止携带犬只进入的，应当设置明显的禁入标志。
盲人携带导盲犬、残疾人携带扶助犬的，以及出租车驾驶人同意养犬人或者养犬关系人携带犬只搭乘的，不受前款规定限制。
-/

/- 第二款禁入标志。宾馆和所列公共户外休闲场所禁止携犬进入时应设明显禁入标志 -/
def prominentDogEntrySignRequired (specifiedPlace entryProhibited : Bool) : Bool :=
  specifiedPlace && entryProhibited
theorem prohibitedEntryAtSpecifiedPlaceRequiresSign (specifiedPlace entryProhibited : Bool) (hPlace : specifiedPlace = true) (hBan : entryProhibited = true) :
    prominentDogEntrySignRequired specifiedPlace entryProhibited := by
  simp [prominentDogEntrySignRequired, *]
example : prominentDogEntrySignRequired true true = true := by decide
example : prominentDogEntrySignRequired true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市养犬管理条例»
