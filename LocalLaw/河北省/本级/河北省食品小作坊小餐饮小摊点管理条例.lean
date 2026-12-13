import Std

/- 《河北省食品小作坊小餐饮小摊点管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-11-26，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
-/

namespace LocalLaw.«河北省».«本级».«河北省食品小作坊小餐饮小摊点管理条例»

/- 原文
第十条　任何单位和个人有权对小作坊、小餐饮、小摊点生产经营中的违法行为进行投诉或者举报，依法向市场监督管理等部门了解食品安全信息，对政府有关部门及其工作人员的执法行为和管理服务工作提出意见和建议。
-/

/- 投诉举报和执法监督权。经营违法时可以投诉或举报，依法了解食品安全信息和提出执法管理意见不以已认定经营违法为条件 -/
inductive PublicAction where
  | complain | report | requestInformation | offerFeedback

def publicActionAllowed (action : PublicAction)
    (businessViolation lawfulInformationRequest : Bool) : Bool :=
  match action with
  | .complain | .report => businessViolation
  | .requestInformation => lawfulInformationRequest
  | .offerFeedback => true

theorem informationAccessRegardlessOfViolation (violation : Bool) :
    publicActionAllowed .requestInformation violation true = true := rfl

example : publicActionAllowed .report true false = true := rfl
example : publicActionAllowed .complain false true = false := rfl

/- 原文
第六十三条　被吊销登记证的小作坊、小餐饮，经营者自处罚决定作出之日起三年内不得申请小作坊、小餐饮以及食品生产经营登记，不得从事食品生产经营管理工作、不得担任食品生产经营企业食品安全管理人员。
被取消备案卡的小摊点，经营者自处罚决定作出之日起一年内不得领取备案卡以及申请食品生产经营登记，不得从事食品生产经营管理工作、不得担任食品生产经营企业食品安全管理人员。
-/

/- 处罚后的共同从业限制。对登记证被吊销的小作坊和小餐饮经营者及备案卡被取消的小摊点经营者，食品生产经营管理工作和食品安全管理岗位的限制分别持续三年和一年 -/
inductive RegistrationSanction where
  | certificateRevoked | filingCardCanceled

def managementBar (sanction : RegistrationSanction) (completedYears : Nat) : Bool :=
  match sanction with
  | .certificateRevoked => decide (completedYears < 3)
  | .filingCardCanceled => decide (completedYears < 1)

theorem firstYearDistinguishesSanctions :
    managementBar .certificateRevoked 1 = true ∧
    managementBar .filingCardCanceled 1 = false := by decide

example : managementBar .filingCardCanceled 0 = true := by decide
example : managementBar .certificateRevoked 3 = false := by decide

end LocalLaw.«河北省».«本级».«河北省食品小作坊小餐饮小摊点管理条例»
