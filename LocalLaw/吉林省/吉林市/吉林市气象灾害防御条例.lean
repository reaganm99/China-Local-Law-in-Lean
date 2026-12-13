import Std

/- 《吉林市气象灾害防御条例》
吉林市人民代表大会常务委员会 · 索引公布日 2016-12-01，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市气象灾害防御条例»

/- 原文
第九条　市、县（市）气象主管机构根据气象灾害防御装备计划建设气象灾害监测预警、气象雷达、气象卫星综合应用、自动气象探测系统和闪电定位、气象信息传输网络等气象灾害信息监测设施。
-/

/- 气象灾害信息监测设施建设。市、县（市）气象主管机构根据气象灾害防御装备计划建设监测设施。 -/
inductive WeatherAuthority where
  | municipal | countyOrCountyLevelCity | other

def weatherMonitoringConstruction (authority : WeatherAuthority) (underEquipmentPlan : Bool) : Bool :=
  match authority with
  | .municipal | .countyOrCountyLevelCity => underEquipmentPlan
  | .other => false

theorem countyConstructionFollowsPlan :
    weatherMonitoringConstruction .countyOrCountyLevelCity true = true := by rfl

example : weatherMonitoringConstruction .municipal true = true := by decide
example : weatherMonitoringConstruction .municipal false = false := by decide
example : weatherMonitoringConstruction .other true = false := by decide

/- 原文
第二十六条　新建、扩建、改建的建（构）筑物和其他设施必须安装的雷电灾害防护装置（以下简称防雷装置），应当符合国务院气象主管机构规定的使用要求，并由具有防雷工程专业设计或施工资质的单位承担设计或施工。
-/

/- 依法必须安装的防雷装置。新建、扩建、改建项目依法必须安装的防雷装置须符合国务院气象主管机构的使用要求，由具有相应防雷工程专业资质的单位设计或施工。 -/
inductive ConstructionWork where
  | newBuild | extension | reconstruction | other

def lightningDeviceRequirements (work : ConstructionWork)
    (installationRequired meetsNationalUseRules professionallyQualified : Bool) : Bool :=
  match work with
  | .newBuild | .extension | .reconstruction =>
      !installationRequired || (meetsNationalUseRules && professionallyQualified)
  | .other => true

theorem requiredDeviceNeedsQualification :
    lightningDeviceRequirements .extension true true false = false := by rfl

example : lightningDeviceRequirements .reconstruction true true true = true := by decide
example : lightningDeviceRequirements .newBuild true false true = false := by decide

/- 原文
第三十八条　本条例下列用语的含义是：
气象灾害防御，是指对气象灾害的监测、预警、预报、预防和减灾活动。
气象灾害，主要是指因暴雨（雪）、寒潮、大风（沙尘暴）、低温、高温、干旱、雷电、冰雹、霜冻和大雾等所造成的灾害，以及由上述气象原因引起的农业灾害、森林火灾、城市火灾、洪涝、泥石流、山体滑坡、大气污染、交通事故和疫病传播等衍生灾害。
人工影响天气，是指为避免或减轻气象灾害，合理利用气候资源，在适当条件下通过科技手段对局部大气的物理、化学过程进行人工影响，实现增雨（雪）、防雹、消雨、消雾、防霜等目的的活动。
防雷装置，是指接闪器、引下线、接地装置、电涌保护器以及其他连接导体等防雷产品和设施的总称。
-/

/- 气象灾害条例用语。建模气象灾害防御活动、灾害的气象因果来源、人工影响天气的目的条件与防雷装置类别。 -/
inductive WeatherActivity where
  | monitoring | warning | forecasting | prevention | mitigation | other

def isWeatherDefense (activity : WeatherActivity) : Bool :=
  match activity with
  | .other => false
  | _ => true

def isWeatherDisaster (disaster fromMeteorologicalCause : Bool) : Bool :=
  disaster && fromMeteorologicalCause

def isWeatherModification (appropriateConditions scientificLocalIntervention
    avoidsOrMitigatesDisaster rationalClimateUse : Bool) : Bool :=
  appropriateConditions && scientificLocalIntervention &&
    (avoidsOrMitigatesDisaster || rationalClimateUse)

inductive LightningDeviceKind where
  | airTerminal | downConductor | groundingDevice | surgeProtector | otherConnectingConductor | other

def isLightningDevice (kind : LightningDeviceKind) : Bool :=
  match kind with
  | .other => false
  | _ => true

theorem weatherModificationToMitigate : isWeatherModification true true true false = true := by rfl

example : isWeatherDefense .mitigation = true := by decide
example : isWeatherDefense .other = false := by decide
example : isWeatherDisaster true true = true := by decide
example : isWeatherDisaster true false = false := by decide
example : isWeatherModification false true true true = false := by decide
example : isLightningDevice .groundingDevice = true := by decide
example : isLightningDevice .other = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市气象灾害防御条例»
