import Std

/- 《德州市养老服务条例》
德州市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-09-27
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
-/

namespace LocalLaw.«山东省».«德州市».«德州市养老服务条例»

/- 原文
第十三条　配套建设的社区养老服务设施应当与基本公共服务设施统筹规划，相对集中设置，不得安排在建筑物的地下层、半地下层和夹层，安排在建筑物的二层以上的，应当设置无障碍电梯。
养老服务设施应当满足消防安全、紧急救援、应急救护、卫生防疫、通风采光等要求，按照国家标准配备无障碍设施，并在建筑物明显位置设置标识。
-/

/- 配套建设的社区养老服务设施的选层与电梯条件。排除地下层、半地下层及夹层，二层及以上须设置无障碍电梯 -/
inductive ElderCareFloor where
  | basement | semiBasement | mezzanine | firstFloor | secondOrHigher

def permittedElderCareFloor (floor : ElderCareFloor) (accessibleLift : Bool) : Bool :=
  match floor with
  | .basement | .semiBasement | .mezzanine => false
  | .firstFloor => true
  | .secondOrHigher => accessibleLift

theorem upperFloorRequiresAccessibleLift (accessibleLift : Bool)
    (h : permittedElderCareFloor .secondOrHigher accessibleLift = true) :
    accessibleLift = true := h

example : permittedElderCareFloor .secondOrHigher true = true := by decide
example : permittedElderCareFloor .secondOrHigher false = false := by decide
example : permittedElderCareFloor .mezzanine true = false := by decide

/- 原文
第十七条　社区居家养老服务应当以家庭为基础，以社区为依托，以信息化为手段，由政府提供基本公共服务，企业、社会组织提供专业化服务，基层群众性自治组织和志愿者提供互助和公益服务，以满足老年人社区居家养老服务需求。
-/

/- 社区居家养老服务的提供主体与服务分工。政府提供基本公共服务，企业与社会组织提供专业化服务，自治组织与志愿者提供互助和公益服务 -/
inductive HomeCareProvider where
  | government | enterprise | socialOrganization | grassrootsSelfGovernance | volunteer
  deriving DecidableEq

inductive HomeCareService where
  | basicPublic | professional | mutualAidAndPublicInterest
  deriving DecidableEq

def homeCareAssignment : HomeCareProvider → HomeCareService
  | .government => .basicPublic
  | .enterprise | .socialOrganization => .professional
  | .grassrootsSelfGovernance | .volunteer => .mutualAidAndPublicInterest

theorem professionalCareAssignedToEnterpriseOrSocialOrganization
    (provider : HomeCareProvider) (h : homeCareAssignment provider = .professional) :
    provider = .enterprise ∨ provider = .socialOrganization := by
  cases provider <;> simp_all [homeCareAssignment]

example : homeCareAssignment .socialOrganization = .professional := by decide
example : homeCareAssignment .volunteer ≠ .professional := by decide

/- 原文
第四十四条　卫生健康部门应当支持、鼓励、指导基层医疗卫生机构为居家老年人提供下列服务：
（一）建立老年人健康档案，提供健康管理、慢性病管理等基本公共卫生服务；
（二）提供常见病和多发病的诊治、用药指导和转诊预约等基本医疗服务；
（三）根据需要提供上门出诊、健康体检、家庭病床、社区护理等延伸性医疗服务和康复保健服务；
（四）落实家庭医生签约服务制度，为老年人提供医疗、护理、康复指导等服务；
（五）根据与社区居家养老服务组织的合作协议，为老年人提供医疗卫生服务。
-/

/- 卫生健康部门对基层医疗卫生机构提供居家养老服务的行政职责范围。按承接主体和服务对象限定本条中的支持、鼓励和指导职责 -/
def homeHealthSupportScope (primaryHealthInstitution olderHomeRecipient : Bool) : Bool :=
  primaryHealthInstitution && olderHomeRecipient

theorem homeHealthSupportRequiresOlderHomeRecipient (primaryHealthInstitution : Bool) :
    homeHealthSupportScope primaryHealthInstitution false = false := by
  simp [homeHealthSupportScope]

example : homeHealthSupportScope true true = true := by decide
example : homeHealthSupportScope true false = false := by decide
example : homeHealthSupportScope false true = false := by decide

/- 原文
第七十条　本章规定的行政处罚，按照相对集中行政处罚权的有关规定，应当由综合行政执法部门处罚的，依照其规定。
-/

/- 本章处罚适用相对集中行政处罚权规定。本章处罚事项依相关规定应由综合行政执法部门处罚时，依规定执行 -/
def applyConcentratedPenaltyRule (penaltyInChapter assignedByConcentrationRules : Bool) : Bool :=
  penaltyInChapter && assignedByConcentrationRules

theorem concentratedPenaltyRequiresAssignment (penaltyInChapter : Bool) :
    applyConcentratedPenaltyRule penaltyInChapter false = false := by
  simp [applyConcentratedPenaltyRule]

example : applyConcentratedPenaltyRule true true = true := by decide
example : applyConcentratedPenaltyRule true false = false := by decide
example : applyConcentratedPenaltyRule false true = false := by decide

end LocalLaw.«山东省».«德州市».«德州市养老服务条例»
