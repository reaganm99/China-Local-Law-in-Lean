import Std

/- 《鄂尔多斯市平安建设条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市平安建设条例»

/- 原文
第二十二条　国家机关、人民团体、企业事业单位、社会组织、基层群众性自治组织、学校、家庭应当各负其责、相互配合，依法做好未成年人保护工作，建立健全家庭保护、学校保护、社会保护、网络保护、政府保护、司法保护相结合的综合保护体系，对未成年人的不良行为和严重不良行为及时进行分级预防、干预和矫治。
-/

/- 保护主体及协作。列举主体共同承担依法配合的未成年人保护工作 -/
inductive Participant where
  | stateOrgan | peoplesOrganization | enterpriseOrInstitution | socialOrganization
  | grassrootsAutonomousOrganization | school | family | other
  deriving DecidableEq

def listedParticipant : Participant → Bool
  | .other => false
  | _ => true

def coordinationApplies (first second : Participant) (minorProtectionWork : Bool) : Bool :=
  listedParticipant first && listedParticipant second && minorProtectionWork

theorem coordination_applies_to_listed_participants
    (first second : Participant)
    (hFirst : listedParticipant first = true)
    (hSecond : listedParticipant second = true) :
    coordinationApplies first second true = true := by
  simp [coordinationApplies, hFirst, hSecond]

example : coordinationApplies .school .family true = true := by decide
example : coordinationApplies .school .family false = false := by decide

/- 原文
第四十五条　行政复议机关、监察委员会、人民法院、人民检察院、公安机关发现有关部门和单位在平安建设工作中存在突出问题或者重大风险隐患的，应当依法提出行政复议建议书、监察建议、司法建议、检察建议、公安提示函，有关部门和单位应当及时研究处理并反馈处理情况。
-/

/- 接到意见后的处理及反馈。收到依法提出的所列文书后，有关部门和单位应当及时研究处理并反馈处理情况 -/
def recommendationFollowup (issuedToRelevantBody : Bool)
    (timelyConsideredAndHandled feedbackProvided : Bool) : Bool :=
  !issuedToRelevantBody || (timelyConsideredAndHandled && feedbackProvided)

theorem written_recommendation_requires_handling_and_feedback
    (timelyConsideredAndHandled feedbackProvided : Bool) :
    recommendationFollowup true timelyConsideredAndHandled feedbackProvided = true ↔
      timelyConsideredAndHandled = true ∧ feedbackProvided = true := by
  cases timelyConsideredAndHandled <;> cases feedbackProvided <;>
    decide

example : recommendationFollowup true true true = true := by decide
example : recommendationFollowup true true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市平安建设条例»


/- 《鄂尔多斯市平安建设条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市平安建设条例».Extra18

/- 原文
第十八条　本市推进政治安全体系和能力建设，维护国家政权安全、制度安全和意识形态安全，防范、制止和依法惩治各种渗透颠覆破坏活动、暴力恐怖活动、民族分裂活动、宗教极端活动、邪教活动以及其他危害国家安全的违法犯罪行为，开展意识形态领域斗争，防范化解政治安全风险。
-/

/- 行政目的和职责。本市推进相关治理体系和能力建设，目的包括维护政权、制度、意识形态安全并防范化解风险。 -/
def politicalSafetyAdministration18 (municipalAction systemCapacity publicAuthoritySafety institutionalSafety ideologySafety riskPrevention : Bool) : Bool := municipalAction && systemCapacity && publicAuthoritySafety && institutionalSafety && ideologySafety && riskPrevention
theorem politicalSafetyAdministration18Positive : politicalSafetyAdministration18 true true true true true true = true := rfl
example : politicalSafetyAdministration18 true true true true true true = true := rfl
example : politicalSafetyAdministration18 true true true true true false = false := rfl

/- 原文
第十九条　学校、幼儿园、养老和儿童福利机构、医院、公园、文化娱乐场所、大型商业中心、工业园区、机场、车站、加油站、公交、铁路沿线等重点区域、重要场所的管理或者运营单位，应当按照有关法律、法规和技术标准配备安防人员和设施设备，制定突发事件应急预案，定期组织应急演练，提高风险防控能力。
-/

/- 预案与定期演练义务。重点场所的管理或运营单位应制定应急预案并定期开展演练。 -/
def venueEmergencyDuty19 (keyPlace managementUnit operatorUnit emergencyPlan regularDrill : Bool) : Bool := keyPlace && (managementUnit || operatorUnit) && emergencyPlan && regularDrill
theorem venueEmergencyDuty19Positive : venueEmergencyDuty19 true false true true true = true := rfl
example : venueEmergencyDuty19 true false true true true = true := rfl
example : venueEmergencyDuty19 true false true true false = false := rfl

/- 原文
第二十六条　市、旗区人民政府公安机关、应急管理、生态环境、市场监督管理、交通运输、工业和信息化等部门，应当依法加强对枪支弹药、民用爆炸物品、烟花爆竹、管制器具、剧毒、易制爆化学品等危险物品安全管理的监督检查工作，对相关违法行为依法及时处理。
-/

/- 执法职责。市或旗区所列部门依法监督检查危险物品管理，并及时依法处理违法行为。 -/
def hazardOversightDuty26 (cityOrBannerDistrict listedDepartment coveredDangerousGoods unlawfulConduct : Bool) : Bool := cityOrBannerDistrict && listedDepartment && coveredDangerousGoods && unlawfulConduct
theorem hazardOversightDuty26Positive : hazardOversightDuty26 true true true true = true := rfl
example : hazardOversightDuty26 true true true true = true := rfl
example : hazardOversightDuty26 true false true true = false := rfl
def requiresHazardOversight26 (cityOrBannerDistrict listedDepartment coveredDangerousGoods : Bool) : Bool :=
  cityOrBannerDistrict && listedDepartment && coveredDangerousGoods
example : requiresHazardOversight26 true true true = true := rfl
example : requiresHazardOversight26 false true true = false := rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市平安建设条例».Extra18
