import Std

/- 《海北藏族自治州社会治理促进条例》
海北藏族自治州人民代表大会 · 索引公布日 2024-10-12，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101938bf63e934099
-/

namespace LocalLaw.«青海省».«海北藏族自治州».«海北藏族自治州社会治理促进条例»

/- 原文
第五条　自治州、县社会治理组织协调机构负责统一部署、组织协调、指导监督社会治理工作，负责制定本级人民政府职能机构社会治理权责清单。
-/

/- 州县社会治理组织协调机构职责。机构负责统一部署、组织协调、指导监督及制定本级权责清单。 -/
def governanceCoordination (deployed : Bool) (coordinated : Bool) (guidedAndSupervised : Bool) (dutiesListed : Bool) : Bool :=
  deployed && coordinated && guidedAndSupervised && dutiesListed

theorem governanceCoordinationRequiresDutiesListed (deployed : Bool) (coordinated : Bool) (guidedAndSupervised : Bool) (dutiesListed : Bool)
    (h : governanceCoordination deployed coordinated guidedAndSupervised dutiesListed = true) : dutiesListed = true := by
  simp [governanceCoordination, Bool.and_eq_true] at h
  grind

example : governanceCoordination true true true true = true := by decide
example : governanceCoordination true true true false = false := by decide

/- 原文
第十二条　自治州、县人民政府应当对食品药品开展安全风险评估，加强食品、药品安全监督管理，保障公民的生命安全和身体健康。
-/

/- 州县政府监管职责。政府对食品与药品开展风险评估并加强监督管理。 -/
def productOversight (foodRiskAssessed : Bool) (drugRiskAssessed : Bool) (supervisionStrengthened : Bool) : Bool :=
  foodRiskAssessed && drugRiskAssessed && supervisionStrengthened

theorem productOversightRequiresDrugRiskAssessed (foodRiskAssessed : Bool) (drugRiskAssessed : Bool) (supervisionStrengthened : Bool)
    (h : productOversight foodRiskAssessed drugRiskAssessed supervisionStrengthened = true) : drugRiskAssessed = true := by
  simp [productOversight, Bool.and_eq_true] at h
  grind

example : productOversight true true true = true := by decide
example : productOversight true false true = false := by decide

/- 原文
第十七条　社会治安防控工作应当坚持预防为主、打防并举、专群结合、群防群治的原则，形成城乡统筹布局、线下线上融合、人技物防结合、打防管控一体的防控格局。
-/

/- 城乡及线上线下统筹原则。所选布局原则要求城乡统筹和线上线下融合。 -/
def governanceLayout (urbanRuralCoordinated : Bool) (onlineOfflineIntegrated : Bool) : Bool :=
  urbanRuralCoordinated && onlineOfflineIntegrated

theorem governanceLayoutRequiresUrbanRuralCoordinated (urbanRuralCoordinated : Bool) (onlineOfflineIntegrated : Bool)
    (h : governanceLayout urbanRuralCoordinated onlineOfflineIntegrated = true) : urbanRuralCoordinated = true := by
  simp [governanceLayout, Bool.and_eq_true] at h
  grind

example : governanceLayout true true = true := by decide
example : governanceLayout false true = false := by decide

/- 原文
第十八条　自治州、县人民政府应当对社会治安风险进行预警提示，指导基层组织和社会公众开展治安防范工作。
-/

/- 州县政府的预警提示和指导职责。政府进行风险预警提示，并面向基层组织与社会公众开展指导。 -/
def publicRiskNotification (warningIssued : Bool) (localGroupsGuided : Bool) (publicGuided : Bool) : Bool :=
  warningIssued && localGroupsGuided && publicGuided

theorem publicRiskNotificationRequiresWarningIssued (warningIssued : Bool) (localGroupsGuided : Bool) (publicGuided : Bool)
    (h : publicRiskNotification warningIssued localGroupsGuided publicGuided = true) : warningIssued = true := by
  simp [publicRiskNotification, Bool.and_eq_true] at h
  grind

example : publicRiskNotification true true true = true := by decide
example : publicRiskNotification false true true = false := by decide

/- 原文
第二十一条　自治州、县人民政府及其相关部门应当健全完善基层社会治安防控体系。
乡（镇）人民政府应当整合村警、基干民兵、生态管护员、河湖长、林草长等社会力量参与治安巡防。
-/

/- 州县层级的体系建设分工。第一款将健全完善基层体系的职责赋予州县人民政府及其相关部门。 -/
def localSystemResponsibility (prefectureOrCounty : Bool) (governmentOrRelevantDepartment : Bool) : Bool :=
  prefectureOrCounty && governmentOrRelevantDepartment

theorem localSystemResponsibilityRequiresPrefectureOrCounty (prefectureOrCounty : Bool) (governmentOrRelevantDepartment : Bool)
    (h : localSystemResponsibility prefectureOrCounty governmentOrRelevantDepartment = true) : prefectureOrCounty = true := by
  simp [localSystemResponsibility, Bool.and_eq_true] at h
  grind

example : localSystemResponsibility true true = true := by decide
example : localSystemResponsibility false true = false := by decide

/- 原文
第三十六条　县、乡（镇）人民政府应当加强网格化管理，科学划分综合网格和专属网格，合理配置网格员，发挥网格化管理在采集基础信息、治安防范、实有人口和特殊人群服务管理、收集社情民意、整治安全隐患、排查化解矛盾纠纷、宣传法律法规政策、代办公共服务等社会治理工作中的基础性作用。
网格员应当做好日常走访巡查、意见收集、协助排查处置矛盾纠纷、上报社会治安问题和公共安全隐患等工作。
-/

/- 县乡网格化管理配置。政府划分综合网格和专属网格，并合理配置网格员。 -/
def gridAdministration (generalGrids : Bool) (specialGrids : Bool) (staffConfigured : Bool) : Bool :=
  generalGrids && specialGrids && staffConfigured

theorem gridAdministrationRequiresSpecialGrids (generalGrids : Bool) (specialGrids : Bool) (staffConfigured : Bool)
    (h : gridAdministration generalGrids specialGrids staffConfigured = true) : specialGrids = true := by
  simp [gridAdministration, Bool.and_eq_true] at h
  grind

example : gridAdministration true true true = true := by decide
example : gridAdministration true false true = false := by decide

/- 原文
第四十一条　自治州、县的监察委员会、人民法院、人民检察院、公安机关，应当对存在社会治理隐患的单位和个人，及时发出监察建议书、司法建议书、检察建议书和公安提示函。
-/

/- 监察、审判、检察及公安机关的书面处理。向存在社会治理隐患的对象及时发出与机关职责相应的建议书或提示函。 -/
def governanceNotice (hazardPresent : Bool) (timelyIssued : Bool) (matchingDocument : Bool) : Bool :=
  hazardPresent && timelyIssued && matchingDocument

theorem governanceNoticeRequiresMatchingDocument (hazardPresent : Bool) (timelyIssued : Bool) (matchingDocument : Bool)
    (h : governanceNotice hazardPresent timelyIssued matchingDocument = true) : matchingDocument = true := by
  simp [governanceNotice, Bool.and_eq_true] at h
  grind

example : governanceNotice true true true = true := by decide
example : governanceNotice true true false = false := by decide

/- 原文
第四十二条　鼓励和支持志愿服务组织、志愿者在纠纷化解、治安防控、紧急救援、精神文明建设、社会服务等方面开展志愿服务。
鼓励和支持企业事业单位、村（居）民委员会和其他组织为开展志愿服务提供场所和其他便利条件。
鼓励村（社区）、公共场所站点等设置相关设施，为志愿者开展志愿服务提供支持和帮助。
-/

/- 其他组织为志愿服务提供便利。鼓励和支持企业事业单位、村居民委员会和其他组织为志愿服务提供场所及其他便利条件。 -/
def volunteerVenueSupport (eligibleOrganization : Bool) (volunteerPurpose : Bool) (venueProvided : Bool) : Bool :=
  eligibleOrganization && volunteerPurpose && venueProvided

theorem volunteerVenueSupportRequiresVolunteerPurpose (eligibleOrganization : Bool) (volunteerPurpose : Bool) (venueProvided : Bool)
    (h : volunteerVenueSupport eligibleOrganization volunteerPurpose venueProvided = true) : volunteerPurpose = true := by
  simp [volunteerVenueSupport, Bool.and_eq_true] at h
  grind

example : volunteerVenueSupport true true true = true := by decide
example : volunteerVenueSupport true false true = false := by decide

/- 原文
第四十四条　弘扬见义勇为精神，鼓励、倡导见义勇为行为，依照相关规定给予见义勇为人员褒扬奖励，在医疗康复、就业扶持、教育保障等方面给予优待。
-/

/- 见义勇为褒扬奖励。依照相关规定给予见义勇为人员褒扬奖励。 -/
def meritoriousRecognition (recognizedConduct : Bool) (followsRules : Bool) (rewardGiven : Bool) : Bool :=
  recognizedConduct && followsRules && rewardGiven

theorem meritoriousRecognitionRequiresFollowsRules (recognizedConduct : Bool) (followsRules : Bool) (rewardGiven : Bool)
    (h : meritoriousRecognition recognizedConduct followsRules rewardGiven = true) : followsRules = true := by
  simp [meritoriousRecognition, Bool.and_eq_true] at h
  grind

example : meritoriousRecognition true true true = true := by decide
example : meritoriousRecognition true false true = false := by decide

end LocalLaw.«青海省».«海北藏族自治州».«海北藏族自治州社会治理促进条例»
