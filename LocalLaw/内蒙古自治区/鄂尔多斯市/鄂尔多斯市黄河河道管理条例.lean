import Std

/- 《鄂尔多斯市黄河河道管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市黄河河道管理条例»

/- 原文
第五条　黄河河道管理实行流域管理与行政区域管理相结合的管理体制。市、旗区人民政府水行政主管部门，按照管理权限负责本行政区域内黄河河道的监督管理，配合流域管理机构做好本行政区域内黄河河道其他相关管理工作。
市、旗区人民政府发展改革、财政、公安、生态环境、自然资源、农牧、林业草原、住房城乡建设、交通运输、应急管理等有关部门，应当在各自职责范围内做好黄河河道管理工作。
-/

/- 市、旗区水行政监督管理。按权限监督本行政区域河道 -/
def waterSupervision (inJurisdiction withinAuthority : Bool) : Bool :=
  inJurisdiction && withinAuthority

theorem supervision_requires_local_authority (localArea authority : Bool) :
    waterSupervision localArea authority = true ↔
      localArea = true ∧ authority = true := by
  cases localArea <;> cases authority <;> decide

example : waterSupervision true true = true := by decide
example : waterSupervision true false = false := by decide

/- 原文
第三十五条　市、旗区人民政府应当建立由水行政、公安、生态环境、自然资源、农牧、林业草原、住房城乡建设、交通运输等部门共同参与、协同配合、信息共享的联合执法机制，定期组织开展联合巡查，按照各自职责协同查处影响堤防护岸安全、阻碍行洪排涝畅通、损害河道生态环境等违法行为。
-/

/- 政府层级及定期联合巡查。市、旗区政府应定期组织联合巡查 -/
inductive OrganizingBody where
  | cityGovernment | bannerOrDistrictGovernment | other
  deriving DecidableEq

def mustOrganizePeriodicJointInspections : OrganizingBody → Bool
  | .cityGovernment | .bannerOrDistrictGovernment => true
  | .other => false

theorem city_and_banner_joint_inspections (body : OrganizingBody) :
    mustOrganizePeriodicJointInspections body = true ↔
      body = .cityGovernment ∨ body = .bannerOrDistrictGovernment := by
  cases body <;> decide

example : mustOrganizePeriodicJointInspections .bannerOrDistrictGovernment = true := by decide
example : mustOrganizePeriodicJointInspections .other = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市黄河河道管理条例»


/- 《鄂尔多斯市黄河河道管理条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市黄河河道管理条例».Extra31

/- 原文
第三十一条　河长落实河道管理属地责任，负责组织领导相应河道的管理、保护、利用工作，对相关部门和下一级河长履职情况进行督导和考核。
-/

/- 督导考核职责。河长领导相应河道管理保护利用，并督导、考核相关部门及下一级河长。 -/
def riverChiefOversight31 (riverChief relevantDepartment lowerLevelRiverChief performanceAssessment : Bool) : Bool := riverChief && (relevantDepartment || lowerLevelRiverChief) && performanceAssessment
theorem riverChiefOversight31Positive : riverChiefOversight31 true false true true = true := rfl
example : riverChiefOversight31 true false true true = true := rfl
example : riverChiefOversight31 false true true true = false := rfl

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市黄河河道管理条例».Extra31
