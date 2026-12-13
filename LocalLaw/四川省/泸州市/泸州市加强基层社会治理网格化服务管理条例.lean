import Std

/- 《泸州市加强基层社会治理网格化服务管理条例》
泸州市人民代表大会常务委员会 · 索引公布日 2024-08-19，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
-/

namespace LocalLaw.«四川省».«泸州市».«泸州市加强基层社会治理网格化服务管理条例»

/- 原文
第三条　基层社会治理网格化服务管理工作，坚持以人民为中心，遵循党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的原则。
-/

/- 工作原则。将以人民为中心和七项工作原则纳入同一核验 -/
structure GridPrinciples where
  peopleCentered : Bool
  partyLeadership : Bool
  governmentResponsibility : Bool
  democraticConsultation : Bool
  socialCoordination : Bool
  publicParticipation : Bool
  ruleOfLaw : Bool
  technologySupport : Bool
def gridPrinciplesMet (p : GridPrinciples) : Bool :=
  p.peopleCentered && p.partyLeadership && p.governmentResponsibility &&
  p.democraticConsultation && p.socialCoordination && p.publicParticipation &&
  p.ruleOfLaw && p.technologySupport
theorem public_participation_required (p : GridPrinciples) (h : p.publicParticipation = false) :
    gridPrinciplesMet p = false := by simp [gridPrinciplesMet, h]
example : gridPrinciplesMet ⟨true, true, true, true, true, true, true, true⟩ = true := rfl
example : gridPrinciplesMet ⟨true, true, true, true, true, false, true, true⟩ = false := rfl

/- 原文
第五条　市、县（区）、乡镇（街道）、村（社区）负责网格化服务管理工作的机构（以下简称网格化工作机构），在同级党组织领导下，具体组织实施本辖区基层社会治理网格化服务管理相关工作。
-/

/- 属地组织实施。各级网格化工作机构在同级党组织领导下组织实施本辖区工作 -/
inductive GridLevel where
  | city | countyOrDistrict | townshipOrSubdistrict | villageOrCommunity
  deriving DecidableEq
def gridOrganizesImplementation (agency leader : GridLevel) (inJurisdiction : Bool) : Prop :=
  agency = leader ∧ inJurisdiction = true
theorem local_implementation_requires_peer_leadership (agency leader : GridLevel) (localWork : Bool)
    (h : gridOrganizesImplementation agency leader localWork) : agency = leader := h.1
example : gridOrganizesImplementation .city .city true := ⟨rfl, rfl⟩
example : ¬ gridOrganizesImplementation .city .countyOrDistrict true := by
  unfold gridOrganizesImplementation
  decide

/- 原文
第六条　公安、民政、司法行政、人力资源社会保障、自然资源和规划、生态环境、农业农村、卫生健康、应急管理、城市管理、市场监管、信访、医疗保障、政务服务等有关部门（以下统称网格化联动部门），按照各自职责做好基层社会治理网格化服务管理工作。
-/

/- 联动部门职责。将条文所列部门确定为联动部门；对于等字涵盖的其他部门，以另经确定为有关部门为条件，并按各自职责划定任务 -/
inductive LinkedDepartment where
  | publicSecurity | civilAffairs | judicialAdministration | humanResourcesAndSocialSecurity
  | naturalResourcesAndPlanning | ecologicalEnvironment | agricultureAndRuralAffairs
  | health | emergencyManagement | cityManagement | marketRegulation
  | petitions | medicalInsurance | governmentServices
  | other (recognizedAsRelevant : Bool)
def gridDepartmentResponsible (department : LinkedDepartment) (withinRemit : Bool) : Bool :=
  let linked := match department with
    | .other relevant => relevant
    | _ => true
  linked && withinRemit
theorem civil_affairs_follows_its_remit (withinRemit : Bool) :
    gridDepartmentResponsible .civilAffairs withinRemit = withinRemit := rfl
example : gridDepartmentResponsible .governmentServices true = true := rfl
example : gridDepartmentResponsible (.other false) true = false := rfl

/- 原文
第十四条　网格化服务管理工作包括下列事项：
（一）宣传党和国家方针政策、法律法规、文明创建及安全防范等知识；
（二）协助职能部门依法采集、登记、核实网格内的标准地址、实有人口、房屋、单位等基础数据和动态信息；
（三）收集掌握社情民意，实时上报网格内动态情况，反映群众诉求；
（四）排查上报网格内社会治安、食品安全和生态环境保护等公共安全隐患，协助开展公共卫生等突发事件预防和处置、一般治安事件处置工作；
（五）排查网格内民间纠纷和其他影响社会稳定的矛盾问题，协助有关调解组织和部门开展调解处理；
（六）协助职能部门走访服务特殊人群和困难群体；
（七）需要通过网格开展的其他工作事项。
-/

/- 第五项纠纷调解协助。网格排查民间纠纷和其他影响社会稳定的矛盾问题，并协助有关调解组织和部门处理 -/
inductive MediationRecipient where
  | relevantMediationOrganization | relevantDepartment | unrelatedOrganization
def gridAssistsMediation (civilDispute otherStabilityConflict : Bool) : MediationRecipient → Bool
  | .relevantMediationOrganization | .relevantDepartment => civilDispute || otherStabilityConflict
  | .unrelatedOrganization => false
theorem civil_disputes_include_mediation_assistance :
    gridAssistsMediation true false .relevantMediationOrganization = true := rfl
example : gridAssistsMediation false true .relevantDepartment = true := rfl
example : gridAssistsMediation true false .unrelatedOrganization = false := rfl

/- 原文
第二十五条　网格化工作机构和网格化联动部门工作人员以及网格员在网格化服务管理中不履职或者不正确履职的，依法承担相应的法律责任。
-/

/- 履职责任。机构和联动部门工作人员及网格员在服务管理中未履职或履职不正确时，依法承担相应责任 -/
inductive GridPerformance where
  | correct | omitted | incorrect
def gridResponsibilityApplies (coveredStaff inGridWork : Bool) : GridPerformance → Bool
  | .correct => false
  | .omitted | .incorrect => coveredStaff && inGridWork
theorem incorrect_performance_triggers_responsibility :
    gridResponsibilityApplies true true .incorrect = true := rfl
example : gridResponsibilityApplies true true .omitted = true := rfl
example : gridResponsibilityApplies true false .incorrect = false := rfl

end LocalLaw.«四川省».«泸州市».«泸州市加强基层社会治理网格化服务管理条例»
