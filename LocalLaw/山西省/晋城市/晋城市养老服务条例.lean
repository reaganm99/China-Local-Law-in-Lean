import Std

/- 《晋城市养老服务条例》
晋城市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市养老服务条例»

/- 原文
第十二条　养老服务设施应当按照国家、省、市规定的建设标准和技术规范进行建设，并符合无障碍环境、消防安全、环境保护、卫生防疫等要求。
-/

/- 养老服务设施建设的明列要求。建设须遵守国家、省、市的建设标准和技术规范，并符合无障碍环境、消防安全、环境保护及卫生防疫要求。 -/
def listedConstructionRequirements
    (national provincial municipal accessible fireSafe environmental sanitary : Bool) : Bool :=
  national && provincial && municipal && accessible && fireSafe && environmental && sanitary

theorem accessibility_required (national provincial municipal fireSafe environmental sanitary : Bool) :
    listedConstructionRequirements national provincial municipal false fireSafe environmental sanitary = false := by
  simp [listedConstructionRequirements]

example : listedConstructionRequirements true true true true true true true = true := by decide
example : listedConstructionRequirements true true false true true true true = false := by decide

/- 原文
第二十条　居家和社区养老服务组织应当配备与服务项目相适应的设施设备、场所和工作人员；制定服务细则，明确服务项目、服务内容以及收费标准等，并在显著位置公示，接受相关行政主管部门、服务对象和社会公众监督。
-/

/- 居家和社区养老服务组织的配备、公示及监督要求。组织须按服务项目配备设施设备、场所和工作人员，制定明确项目、内容及收费标准的服务细则并显著公示，接受条文所列各方监督。 -/
def listedOrganizationRequirements
    (equipment premises staff rules services content fees prominent regulator clients publicOversight : Bool) :
    Bool :=
  equipment && premises && staff && rules && services && content && fees &&
    prominent && regulator && clients && publicOversight

theorem prominent_notice_required :
    listedOrganizationRequirements true true true true true true true false true true true = false := by
  decide

example : listedOrganizationRequirements true true true true true true true true true true true = true := by decide
example : listedOrganizationRequirements true true true true true true true true true false true = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市养老服务条例»


/- 《晋城市养老服务条例》
晋城市人民代表大会常务委员会 · 索引公布日 2020-12-03，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc6c205c1727
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市养老服务条例».Extra23

/- 原文
第二十三条　鼓励、引导和规范企业和社会组织建设智慧居家养老服务平台，提供紧急呼叫、远程健康监护、紧急援助、居家安防、家政预约、助餐助浴、辅助出行、代缴代购等服务项目。
-/

/- 智慧居家养老平台的建设主体及部分服务。体现对企业和社会组织建设平台及其家政、助餐助浴、辅助出行、代缴代购服务的鼓励、引导和规范。 -/
inductive PlatformBuilder where
  | enterprise | socialOrganization | other
  deriving DecidableEq

inductive HomeService where
  | housekeeping | mealAndBathAssistance | mobilityAssistance | paymentAndPurchase
  | other
  deriving DecidableEq

def listedPlatformService (builder : PlatformBuilder) (service : HomeService) : Bool :=
  decide (builder ≠ .other) && decide (service ≠ .other)

theorem enterpriseHousekeepingCovered :
    listedPlatformService .enterprise .housekeeping = true := by decide

example : listedPlatformService .socialOrganization .mobilityAssistance = true := by decide
example : listedPlatformService .other .housekeeping = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市养老服务条例».Extra23
