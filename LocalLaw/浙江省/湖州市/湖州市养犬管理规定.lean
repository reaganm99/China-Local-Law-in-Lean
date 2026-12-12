import Std

/- 《湖州市养犬管理规定》
湖州市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de15ab09b0e61
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市养犬管理规定»

/- 原文
第二条　本市行政区域内的养犬行为以及相关管理活动，适用本规定。
养犬实行重点管理区和一般管理区管理。重点管理区为城市、镇建成区和开发区（园区）等实行城市化管理的区域以及区县人民政府划定并公布的其他区域。一般管理区为重点管理区以外的区域。
军用、警用等特种犬只以及动物园、专业表演团体、科研机构等单位饲养的特定用途犬只的管理，按照国家有关规定执行。
-/

/- 第二条第二款、第三款，限本市行政区域。城市化管理区域或区县人民政府划定并公布的其他区域属于重点管理区。特种犬及单位特定用途犬按国家有关规定管理 -/
def keyDogManagementArea (urbanized designated published : Bool) : Bool :=
  urbanized || (designated && published)

def ordinaryLocalDogManagement (specialDog institutionalSpecialPurposeDog : Bool) : Bool :=
  !(specialDog || institutionalSpecialPurposeDog)

theorem nonUrbanKeyAreaAndSpecialDog (designated published specialPurpose : Bool) :
    keyDogManagementArea false designated published = (designated && published) ∧
      ordinaryLocalDogManagement true specialPurpose = false := by
  exact ⟨rfl, rfl⟩

example : keyDogManagementArea false true true = true ∧
    ordinaryLocalDogManagement false false = true := by decide
example : keyDogManagementArea false true false = false ∧
    ordinaryLocalDogManagement false true = false := by decide

/- 原文
第五条　综合行政执法部门是养犬管理工作的主管部门，应当建立养犬管理信息平台，负责犬只准养登记、重点管理区的流浪犬捕捉收容等工作，依法查处不文明养犬等行为。
公安机关负责烈性犬和大型犬认定、狂犬捕杀，配合流浪犬收容等工作，依法查处犬只扰民、伤人等行为。
农业农村部门负责犬只防疫、犬只诊疗活动的监督管理，指导死亡犬只无害化处理工作。
教育、财政、自然资源和规划、建设、商务、卫生健康、市场监督管理等部门，应当按照各自职责做好养犬管理相关工作。
-/

/- 第五条第一款，综合行政执法部门所列工作。建立信息平台、准养登记和依法查处不文明养犬行为未附加重点管理区限制，流浪犬捕捉收容任务明确限于重点管理区 -/
inductive DogAdministrationWork where
  | informationPlatform
  | keepingRegistration
  | uncivilizedKeepingEnforcement
  | strayDogCaptureAndShelter
  deriving DecidableEq

def listedDogAdministrationWork (keyArea : Bool) : List DogAdministrationWork :=
  [.informationPlatform, .keepingRegistration, .uncivilizedKeepingEnforcement] ++
    (if keyArea then [.strayDogCaptureAndShelter] else [])

theorem keyAreaAddsStrayDogWork :
    listedDogAdministrationWork true =
      listedDogAdministrationWork false ++ [.strayDogCaptureAndShelter] := by
  rfl

example : DogAdministrationWork.keepingRegistration ∈ listedDogAdministrationWork false := by
  decide
example : DogAdministrationWork.strayDogCaptureAndShelter ∉ listedDogAdministrationWork false := by
  decide

end LocalLaw.«浙江省».«湖州市».«湖州市养犬管理规定»
