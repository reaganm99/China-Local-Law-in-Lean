import Std

/- 《济南市气象灾害防御条例》
济南市人民代表大会常务委员会 · 索引公布日 2026-07-24，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02342f6b77467
-/

namespace LocalLaw.«山东省».«济南市».«济南市气象灾害防御条例»

/- 原文
第一条　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会高质量发展，根据《中华人民共和国气象法》《气象灾害防御条例》《山东省气象灾害防御条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 减轻灾害损失与保障生命财产立法目的。条文并列气象灾害减损和保障人民生命财产安全。 -/
def weatherDisasterPurposes (reducesDisasterLoss : Bool) (protectsLifeAndProperty : Bool) : Prop :=
  reducesDisasterLoss = true ∧ protectsLifeAndProperty = true

theorem weatherDisasterPurposesCharacterization (reducesDisasterLoss : Bool) (protectsLifeAndProperty : Bool) :
    weatherDisasterPurposes reducesDisasterLoss protectsLifeAndProperty ↔ reducesDisasterLoss = true ∧ protectsLifeAndProperty = true := by
  rfl

example : weatherDisasterPurposes true true := by
  unfold weatherDisasterPurposes
  decide

example : ¬ weatherDisasterPurposes true false := by
  unfold weatherDisasterPurposes
  decide

/- 原文
第二十二条　市、区县人民政府以及有关部门和单位应当根据本地气象灾害的特点，有针对性地采取下列气象灾害防御措施：
（一）建立健全农业气象监测预警系统，根据气象灾害演变趋势，采取有效抗旱、防洪排涝、抢收抢种等措施，避免或者减轻高温、干旱、干热风、暴雨、连阴雨等气象灾害对农业生产造成的损失；
（二）加强公路、铁路、机场、航道、低空航线等能见度监测设施建设，做好交通疏导、调度和防护等准备工作，减轻大雾、沙尘暴等气象灾害对交通安全的影响；
（三）加强电力、供水、供气、供暖、通信线路等设施的巡查保护，采取除冰融雪、保温加固等准备措施，避免或者减轻暴雪、结（积）冰、寒潮对生产生活的影响；
（四）加强防护林、避风避险设施等建设，规范高空作业管理，加固或者拆除户外广告牌匾、光伏板、脚手架等悬挂物、搁置物存在安全隐患的有关设施，做好防风、防沙工作。
-/

/- 农业灾害防御两项职责。第一项要求建立健全农业气象监测预警系统并根据趋势采取有效措施。 -/
def agriculturalWeatherDuties (maintainsMonitoringAndWarning : Bool) (actsOnDisasterTrend : Bool) : Prop :=
  maintainsMonitoringAndWarning = true ∧ actsOnDisasterTrend = true

theorem agriculturalWeatherDutiesCharacterization (maintainsMonitoringAndWarning : Bool) (actsOnDisasterTrend : Bool) :
    agriculturalWeatherDuties maintainsMonitoringAndWarning actsOnDisasterTrend ↔ maintainsMonitoringAndWarning = true ∧ actsOnDisasterTrend = true := by
  rfl

example : agriculturalWeatherDuties true true := by
  unfold agriculturalWeatherDuties
  decide

example : ¬ agriculturalWeatherDuties true false := by
  unfold agriculturalWeatherDuties
  decide

/- 原文
第三十四条　市、区县人民政府以及有关部门、气象灾害防御重点单位应当根据气象灾害预警信号级别，立即采取防灾避险、应急处置等措施。
-/

/- 按预警级别立即采取措施。以符合气象灾害预警信号级别和立即采取为条件。 -/
def immediateWarningResponse (matchesWarningLevel : Bool) (actsImmediately : Bool) : Prop :=
  matchesWarningLevel = true ∧ actsImmediately = true

theorem immediateWarningResponseCharacterization (matchesWarningLevel : Bool) (actsImmediately : Bool) :
    immediateWarningResponse matchesWarningLevel actsImmediately ↔ matchesWarningLevel = true ∧ actsImmediately = true := by
  rfl

example : immediateWarningResponse true true := by
  unfold immediateWarningResponse
  decide

example : ¬ immediateWarningResponse true false := by
  unfold immediateWarningResponse
  decide

/- 原文
第三十五条　市、区县人民政府以及有关部门根据气象灾害应急处置需要，依法采取下列一项或者多项应急处置措施：
（一）标明危险区域，关闭或者限制使用易受气象灾害危害的场所；
（二）组织营救和救治受害人员，转移、疏散、撤离受到灾害威胁的人员并予以妥善安置，对未成年人、老年人、残疾人、孕产期和哺乳期的妇女、需要及时就医的伤病人员等群体优先转移保护，保障基本生活必需品供应；
（三）实行交通管制、限制人员流动、封闭管理以及其他控制措施；
（四）决定临时停工、停业、停课；
（五）立即抢修被损坏的供水、排水、供电、供气、供热、交通、通信以及加油、充电等公共设施；
（六）启用应急物资储备和应急避难场所，实施医疗救助和卫生防疫；
（七）采取措施防止发生气象次生、衍生灾害；
（八）法律、法规规定的其他必要措施。
任何单位和个人应当支持和配合当地人民政府、有关部门采取的气象灾害应急处置措施，不得妨碍救助活动。
-/

/- 支持配合及不得妨碍救助。第二款同时要求支持配合应急措施和不得妨碍救助。 -/
def publicEmergencyCooperation (supportsAndCooperates : Bool) (doesNotObstructRescue : Bool) : Prop :=
  supportsAndCooperates = true ∧ doesNotObstructRescue = true

theorem publicEmergencyCooperationCharacterization (supportsAndCooperates : Bool) (doesNotObstructRescue : Bool) :
    publicEmergencyCooperation supportsAndCooperates doesNotObstructRescue ↔ supportsAndCooperates = true ∧ doesNotObstructRescue = true := by
  rfl

example : publicEmergencyCooperation true true := by
  unfold publicEmergencyCooperation
  decide

example : ¬ publicEmergencyCooperation true false := by
  unfold publicEmergencyCooperation
  decide

/- 原文
第三十六条　大风、台风、暴雨、暴雪、结（积）冰等红色预警信号生效期间，应当立即采取以下措施防灾避险：
（一）托育机构、幼儿园、学校等应当按照政府有关规定采取停课等措施；对已经到校的学生，可以在做好安全防护工作后，灵活安排教学活动；
（二）用人单位应当为在岗工作人员提供必要的避险措施；
（三）城市轨道交通、公共汽车等运营单位应当适时调整、暂停或者取消班次，妥善安置滞留乘客；
（四）除直接保障社会公众生产生活运行的单位外，其他单位可以采取临时停工、停产、停业等措施。
-/

/- 教育机构按规定采取停课等措施的触发条件。第一项以所列红色预警有效及属于该项所列机构为条件。 -/
def educationRedWarningTrigger (listedRedWarningActive : Bool) (coveredEducationInstitution : Bool) : Prop :=
  listedRedWarningActive = true ∧ coveredEducationInstitution = true

theorem educationRedWarningTriggerCharacterization (listedRedWarningActive : Bool) (coveredEducationInstitution : Bool) :
    educationRedWarningTrigger listedRedWarningActive coveredEducationInstitution ↔ listedRedWarningActive = true ∧ coveredEducationInstitution = true := by
  rfl

example : educationRedWarningTrigger true true := by
  unfold educationRedWarningTrigger
  decide

example : ¬ educationRedWarningTrigger true false := by
  unfold educationRedWarningTrigger
  decide

/- 原文
第三十七条　台风、大风预警信号生效期间，建筑物、构筑物以及户外广告牌匾、光伏板等室外设施设备的所有人、管理人或者使用人，应当加强安全检查，采取加固等措施，避免搁置物、悬挂物脱落、坠落；建筑工地应当加强防风安全管理，设置必要的警示标识，落实塔机、脚手架、围挡等设施设备安全防范措施。
-/

/- 室外设施相关主体的检查义务触发条件。台风或大风预警有效时，适用对象包括室外设施设备所有人、管理人或使用人。 -/
def outdoorInspectionTrigger (typhoonOrWindWarningActive : Bool) (responsibleForOutdoorFacility : Bool) : Prop :=
  typhoonOrWindWarningActive = true ∧ responsibleForOutdoorFacility = true

theorem outdoorInspectionTriggerCharacterization (typhoonOrWindWarningActive : Bool) (responsibleForOutdoorFacility : Bool) :
    outdoorInspectionTrigger typhoonOrWindWarningActive responsibleForOutdoorFacility ↔ typhoonOrWindWarningActive = true ∧ responsibleForOutdoorFacility = true := by
  rfl

example : outdoorInspectionTrigger true true := by
  unfold outdoorInspectionTrigger
  decide

example : ¬ outdoorInspectionTrigger true false := by
  unfold outdoorInspectionTrigger
  decide

/- 原文
第三十九条　市、区县人民政府以及有关部门应当根据灾害性天气发生、发展趋势信息以及灾情发展情况，适时调整气象灾害级别或者作出解除气象灾害应急措施的决定，并向社会公布。
-/

/- 须向社会公布的应急决定。调整灾害级别或解除气象灾害应急措施的决定均须公布。 -/
def publishWeatherDecision (adjustsDisasterLevel : Bool) (endsEmergencyMeasures : Bool) : Prop :=
  adjustsDisasterLevel = true ∨ endsEmergencyMeasures = true

theorem publishWeatherDecisionCharacterization (adjustsDisasterLevel : Bool) (endsEmergencyMeasures : Bool) :
    publishWeatherDecision adjustsDisasterLevel endsEmergencyMeasures ↔ adjustsDisasterLevel = true ∨ endsEmergencyMeasures = true := by
  rfl

example : publishWeatherDecision false true := by
  unfold publishWeatherDecision
  decide

example : ¬ publishWeatherDecision false false := by
  unfold publishWeatherDecision
  decide

end LocalLaw.«山东省».«济南市».«济南市气象灾害防御条例»
