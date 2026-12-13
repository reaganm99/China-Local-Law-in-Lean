import Std

/- 《淮安国家历史文化名城保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安国家历史文化名城保护条例»

/- 原文
第九条　淮安国家历史文化名城保护名录应当按照保护对象分类载明名称、位置、形成时间、保护责任人等内容。国务院、省、市人民政府批准公布的保护对象，直接列入保护名录。
-/

/- 名录直接列入义务。国务院、省人民政府或市人民政府批准公布的保护对象直接列入保护名录 -/
def directListingRequired (stateCouncil provincial municipal : Bool) : Bool :=
  stateCouncil || (provincial || municipal)

theorem directListingRequired_iff (stateCouncil provincial municipal : Bool) :
    directListingRequired stateCouncil provincial municipal = true ↔
      stateCouncil = true ∨ provincial = true ∨ municipal = true := by
  simp [directListingRequired, Bool.or_eq_true]

example : directListingRequired false true false = true := by decide
example : directListingRequired false false false = false := by decide

/- 原文
第十七条　历史建筑所有权人应当按照保护规划的要求负责历史建筑的维护和修缮，淮安区人民政府可以按照规定给予补助。
历史建筑所有权人有权从自然资源和规划、住房和城乡建设、文化广电和旅游（文物）等部门获得保护、修缮、利用等方面的信息和技术指导。
历史建筑有损毁危险，所有权人不具备维护和修缮能力的，淮安区人民政府应当采取措施进行保护和抢修。
-/

/- 第三款区政府保护和抢修。历史建筑有损毁危险且所有权人不具备维护和修缮能力时，淮安区人民政府须采取措施保护和抢修 -/
def emergencyProtectionRequired (atRisk ownerHasMaintenanceAndRepairCapacity : Bool) : Bool :=
  atRisk && !ownerHasMaintenanceAndRepairCapacity

theorem emergencyProtectionRequired_iff (atRisk ownerHasMaintenanceAndRepairCapacity : Bool) :
    emergencyProtectionRequired atRisk ownerHasMaintenanceAndRepairCapacity = true ↔
      atRisk = true ∧ ownerHasMaintenanceAndRepairCapacity = false := by
  cases atRisk <;> cases ownerHasMaintenanceAndRepairCapacity <;> decide

example : emergencyProtectionRequired true false = true := by decide
example : emergencyProtectionRequired true true = false := by decide
example : emergencyProtectionRequired false false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安国家历史文化名城保护条例»


/- 《淮安国家历史文化名城保护条例》
淮安市人民代表大会常务委员会 · 索引公布日 2025-12-01，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安国家历史文化名城保护条例».Extra7

/- 原文
第七条　经市人民政府批准，淮安区人民政府会同市住房和城乡建设等部门建立专家咨询工作机制，遴选有关城市规划、建设、文化、文物、水利、交通、园林、消防以及法律等方面的专家组成国家历史文化名城保护专家咨询委员会，参与保护规划、保护名录、建设管理等重大议题和重要项目的评估论证，并提供相关工作建议。
-/

/- 专家咨询机制的设立主体及参与事项。以市政府批准为设立前提，由淮安区政府会同市住建等部门设立；委员会参与重大议题和重要项目的评估论证并提出建议。 -/
def consultationMechanismComplies
    (cityApproved districtLed municipalDepartmentsParticipate : Bool) : Bool :=
  cityApproved && districtLed && municipalDepartmentsParticipate
inductive ConsultationMatter where
  | majorIssue | importantProject | otherMatter
def assignedExpertReview : ConsultationMatter → Bool
  | .majorIssue | .importantProject => true
  | .otherMatter => false
theorem approvalRequiredForConsultationMechanism (lead joint : Bool) :
    consultationMechanismComplies false lead joint = false := rfl
example : consultationMechanismComplies true true true = true := rfl
example : consultationMechanismComplies true true false = false := rfl

/- 原文
第二十六条　本市其他县（区）人民政府，参照本条例规定的淮安区人民政府具体保护职责，做好本行政区域内的历史文化保护工作。
-/

/- 其他县区政府参照履职的地域范围。其他县区政府在本行政区域内参照淮安区政府的具体保护职责开展历史文化保护。 -/
def refersToHuaianDuties (isOtherCountyOrDistrict inOwnArea : Bool) : Bool :=
  isOtherCountyOrDistrict && inOwnArea
theorem otherGovernmentRefersWithinOwnArea :
    refersToHuaianDuties true true = true := rfl
example : refersToHuaianDuties true true = true := rfl
example : refersToHuaianDuties true false = false := rfl

end LocalLaw.«江苏省».«淮安市».«淮安国家历史文化名城保护条例».Extra7
