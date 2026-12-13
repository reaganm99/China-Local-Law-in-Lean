import Std

/- 《沈阳市城市建设档案管理条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2021-12-03，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2ecdc29a7bcf
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市建设档案管理条例»

/- 原文
第十三条　下列城建档案应当向市城建档案馆或者区、县（市）城建档案馆（室）移交：
（一）工业、民用建筑工程，市政基础设施工程，公用基础设施工程，交通基础设施工程，园林建设、风景名胜建设工程，市容环境卫生设施建设工程，城市防洪、抗震、人防工程，城市体检工程，除军事禁区和军事管理区以外的穿越市区的地下管线走向及有关隐蔽工程的位置图等各类城市建设工程档案；
（二）建设系统各专业部门形成的业务管理和业务技术档案；
（三）有关城市国土空间规划、建设及其管理的方针、政策、法规、计划方面的文件、科学研究成果和城市历史、自然、经济等方面的基础资料；
（四）城市地下建（构）筑物、供水、排水、燃气、热力、电力、电信、有线电视等各类管线工程档案，以及地下管网普查、补测、补绘成果档案、地下专业管线图和地下管线信息系统动态数据；
（五）其他具有保存价值的城市建设资料。
-/

/- 城建档案行政移交义务的部分对象和接收机关。对明确纳入的民用建筑工程档案、建设专业部门业务档案、城市建设规划管理资料及其他具有保存价值的城市建设资料，适用向市或区县（市）城建档案馆（室）移交的要求。 -/
inductive CivilArchiveRecord where
  | civilianBuildingProject
  | constructionDepartmentBusiness
  | planningOrManagementMaterial
  | otherConstructionMaterial
  deriving DecidableEq

inductive CivilArchiveRecipient where
  | municipalArchive
  | districtOrCountyArchive
  | other
  deriving DecidableEq

def civilArchiveTransferRequired (record : CivilArchiveRecord)
    (hasPreservationValue : Bool) : Bool :=
  match record with
  | .otherConstructionMaterial => hasPreservationValue
  | _ => true

def civilArchiveTransferSatisfies (record : CivilArchiveRecord)
    (hasPreservationValue : Bool) (recipient : CivilArchiveRecipient) : Bool :=
  civilArchiveTransferRequired record hasPreservationValue &&
    decide (recipient = .municipalArchive ∨ recipient = .districtOrCountyArchive)

theorem departmentRecordMayGoToDistrictArchive :
    civilArchiveTransferSatisfies .constructionDepartmentBusiness false
      .districtOrCountyArchive = true := by decide

example : civilArchiveTransferSatisfies .otherConstructionMaterial true .municipalArchive = true := by decide
example : civilArchiveTransferSatisfies .civilianBuildingProject true .other = false := by decide
example : civilArchiveTransferRequired .otherConstructionMaterial false = false := rfl

/- 原文
第二十五条　市城建档案馆和区、县（市）城建档案馆（室）应当配置适宜安全保管档案的专门库房，配备恒温、恒湿、防盗、防火、防虫、防磁、防尘、防有害生物和防污染等必要设施，确保城建档案的安全。
-/

/- 城建档案专门库房和部分保管设施。城建档案馆（室）须配置适宜保管档案的专门库房，同时配备恒温、恒湿、防磁、防尘和防污染设施。 -/
def archiveEnvironmentalRequirementsMet
    (dedicatedSuitableStorage temperatureControl humidityControl
      magneticProtection dustProtection pollutionProtection : Bool) : Bool :=
  dedicatedSuitableStorage && temperatureControl && humidityControl &&
    magneticProtection && dustProtection && pollutionProtection

theorem missingHumidityControlFailsStorageRequirements :
    archiveEnvironmentalRequirementsMet true true false true true true = false := rfl

example : archiveEnvironmentalRequirementsMet true true true true true true = true := rfl
example : archiveEnvironmentalRequirementsMet false true true true true true = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市建设档案管理条例»
