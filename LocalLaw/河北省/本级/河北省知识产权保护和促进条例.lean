import Std

/- 《河北省知识产权保护和促进条例》
河北省人民代表大会常务委员会 · 索引公布日 2023-09-21，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
-/

namespace LocalLaw.«河北省».«本级».«河北省知识产权保护和促进条例»

/- 原文
第三十一条　企业、高等学校、科研机构应当建立健全以知识价值为导向的知识产权权益分配机制，除法律法规另有规定外，可以赋予职务科技成果、职务作品完成人知识产权客体的所有权或者长期使用权，并就收益分配方式、分配比例以及争议解决方法作出约定。
国有企业、高等学校、科研机构应当落实国家和本省规定的职务科技成果奖励和报酬制度，根据需要建立本单位的相关制度。
知识产权完成人署名应当限于实际完成人，禁止非直接贡献人署名。
-/

/- 第一款中的赋权及约定。企业、高等学校、科研机构在法律法规无另有规定时适用一般赋权条款。选择赋予所有权或长期使用权时，须约定收益分配方式、比例和争议解决方法。 -/
inductive GrantingEntity where
  | enterprise | university | researchInstitution | other
  deriving DecidableEq

inductive GrantedRight where
  | ownership | longTermUse
  deriving DecidableEq

structure GrantPlan where
  entity : GrantingEntity
  right : GrantedRight
  recipientIsCompleterOfServiceResultOrWork : Bool
  lawOrRegulationProvidesOtherwise : Bool
  allocationMethodAgreed : Bool
  allocationShareAgreed : Bool
  disputeResolutionAgreed : Bool

def satisfiesGeneralGrantClause (plan : GrantPlan) : Prop :=
  plan.entity ≠ .other ∧
    plan.recipientIsCompleterOfServiceResultOrWork = true ∧
    plan.lawOrRegulationProvidesOtherwise = false ∧
    plan.allocationMethodAgreed = true ∧
    plan.allocationShareAgreed = true ∧
    plan.disputeResolutionAgreed = true

theorem generalGrantRequiresAllAgreements (plan : GrantPlan)
    (h : satisfiesGeneralGrantClause plan) :
    plan.allocationMethodAgreed = true ∧
      plan.allocationShareAgreed = true ∧ plan.disputeResolutionAgreed = true :=
  h.2.2.2

example : satisfiesGeneralGrantClause ⟨.university, .longTermUse, true, false, true, true, true⟩ := by
  unfold satisfiesGeneralGrantClause
  decide

example : ¬ satisfiesGeneralGrantClause ⟨.enterprise, .ownership, true, false, true, false, true⟩ := by
  unfold satisfiesGeneralGrantClause
  decide

example : ¬ satisfiesGeneralGrantClause ⟨.researchInstitution, .ownership, true, true, true, true, true⟩ := by
  unfold satisfiesGeneralGrantClause
  decide

/- 原文
第五十二条　县级以上人民政府知识产权主管部门应当加强知识产权公共服务平台建设，发布知识产权政策和公共服务事项清单，提供信息检索查询和咨询服务，公告知识产权转移转化信息，涉及商业秘密的除外。鼓励和支持社会力量建设服务平台并开展相关业务。
-/

/- 第一句中的转移转化信息公告。县级以上人民政府知识产权主管部门应公告知识产权转移转化信息，商业秘密适用例外。 -/
def mustAnnounceTransferInformation
    (isCountyOrHigherIpDepartment isIpTransferOrTransformationInformation
      involvesTradeSecret : Bool) : Bool :=
  isCountyOrHigherIpDepartment && isIpTransferOrTransformationInformation && !involvesTradeSecret

theorem announcementRequiresCompetentDepartment
    (department information secret : Bool)
    (h : mustAnnounceTransferInformation department information secret = true) :
    department = true ∧ information = true ∧ secret = false := by
  cases department <;> cases information <;> cases secret <;>
    simp_all [mustAnnounceTransferInformation]

example : mustAnnounceTransferInformation true true false = true := rfl
example : mustAnnounceTransferInformation true true true = false := rfl
example : mustAnnounceTransferInformation false true false = false := rfl

end LocalLaw.«河北省».«本级».«河北省知识产权保护和促进条例»
