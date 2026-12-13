import Std

/- 《衡水市养老服务条例》
衡水市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市养老服务条例»

/- 原文
第十三条　居家社区养老服务应当以家庭为基础，以社区为依托，以信息化为手段，由政府提供基本公共服务，企业、社会组织提供专业化服务，基层群众性自治组织和志愿者提供互助和公益服务，以满足老年人居家社区养老服务需求。
-/

/- 居家社区养老服务的供给分工。以家庭和社区为基础并以信息化为手段，分别由政府、企业及社会组织、基层群众性自治组织及志愿者提供三类服务 -/
def homeCareModel (familyBased communityBased usesIT governmentBasic businessAndSocialProfessional communityAndVolunteerSupport : Bool) : Bool :=
  familyBased && communityBased && usesIT && governmentBasic &&
    businessAndSocialProfessional && communityAndVolunteerSupport

theorem homeCareRequiresAllProviderRoles (basic professional support : Bool) :
    homeCareModel true true true basic professional support = true ↔
      basic = true ∧ professional = true ∧ support = true := by
  cases basic <;> cases professional <;> cases support <;> decide

example : homeCareModel true true true true true true = true := rfl
example : homeCareModel true true true true true false = false := rfl
example : homeCareModel true true false true true true = false := rfl

/- 原文
第三十条　鼓励和支持有条件的集体经济组织、村民委员会，通过法定程序将集体收益按照一定比例用于为老年人提供养老服务，支持建设农村互助幸福院、邻里互助点等互助养老服务设施。
-/

/- 使用集体收益提供养老服务的鼓励条件。鼓励支持有条件的集体经济组织或村民委员会经法定程序按一定比例使用集体收益为老年人提供养老服务 -/
inductive RuralElderCareProvider where
  | collectiveEconomicOrganization
  | villageCommittee
  | other

def supportedCollectiveElderCare (provider : RuralElderCareProvider)
    (hasConditions legalProcedure proportionalUse : Bool) : Bool :=
  match provider with
  | .collectiveEconomicOrganization | .villageCommittee =>
    hasConditions && legalProcedure && proportionalUse
  | .other => false

theorem collectiveElderCareRequiresLegalProcedure (provider : RuralElderCareProvider)
    (hasConditions proportionalUse : Bool) :
    supportedCollectiveElderCare provider hasConditions false proportionalUse = false := by
  cases provider <;> cases hasConditions <;> rfl

example : supportedCollectiveElderCare .villageCommittee true true true = true := rfl
example : supportedCollectiveElderCare .collectiveEconomicOrganization true true true = true := rfl
example : supportedCollectiveElderCare .villageCommittee true false true = false := rfl
example : supportedCollectiveElderCare .other true true true = false := rfl

end LocalLaw.«河北省».«衡水市».«衡水市养老服务条例»
