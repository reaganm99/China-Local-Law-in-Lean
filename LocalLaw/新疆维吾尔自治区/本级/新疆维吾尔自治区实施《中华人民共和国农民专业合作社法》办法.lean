import Std

/- 《新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2019-09-20，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225927f004b7
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法»

/- 原文
第十三条　农民专业合作社成员可以按照章程转让其账户内记载的出资额和公积金份额。章程未作规定的，需经理事会提议，成员大会决定。
国家财政直接补助形成的财产量化到成员的份额，不得转让。
入社成员账户内记载的出资额和公积金份额可以依法继承*。
-/

/- 成员账户内记载的出资额、公积金份额转让。按照章程转让；章程未作规定时须经理事会提议和成员大会决定。直接财政补助量化份额不得转让。 -/
inductive CharterTransferRule where
  | followed
  | notFollowed
  | silent

def memberShareTransferPermitted
    (directFiscalSubsidy : Bool) (charter : CharterTransferRule)
    (boardProposal assemblyDecision : Bool) : Bool :=
  !directFiscalSubsidy &&
    (match charter with
    | .followed => true
    | .notFollowed => false
    | .silent => boardProposal && assemblyDecision)

theorem assemblyAloneInsufficientWithoutCharter (directFiscalSubsidy : Bool) :
    memberShareTransferPermitted directFiscalSubsidy .silent false true = false := by
  cases directFiscalSubsidy <;> rfl

example : memberShareTransferPermitted false .silent true true = true := by decide
example : memberShareTransferPermitted true .followed true true = false := by decide
example : memberShareTransferPermitted false .notFollowed true true = false := by decide

/- 原文
第十九条　县级以上人民政府市场监督管理部门应当自农民专业合作社设立、变更或者注销登记之日起20日内，将有关登记信息通过国家企业信用信息公示系统向社会公示，并将经营异常名录的农民专业合作社通报同级农业农村主管部门。
-/

/- 登记信息公示期限和经营异常名录通报。设立、变更和注销登记的信息须在登记之日起二十日内经国家企业信用信息公示系统向社会公示；列入经营异常名录的合作社须通报同级农业农村主管部门。 -/
inductive CooperativeRegistration where
  | establishment
  | modification
  | cancellation

def publicRegistrationNoticeOnTime (_registration : CooperativeRegistration)
    (elapsedDays : Nat) (throughNationalSystem : Bool) : Bool :=
  elapsedDays <= 20 && throughNationalSystem

def notifyPeerAgriculturalAuthorityRequired (onAbnormalOperationsList : Bool) : Bool :=
  onAbnormalOperationsList

theorem publicationDeadlineAppliesToEveryRegistration (kind : CooperativeRegistration) :
    publicRegistrationNoticeOnTime kind 20 true = true ∧
      publicRegistrationNoticeOnTime kind 21 true = false := by
  constructor <;> rfl

example : publicRegistrationNoticeOnTime .establishment 20 true = true := by decide
example : publicRegistrationNoticeOnTime .cancellation 1 false = false := by decide
example : notifyPeerAgriculturalAuthorityRequired true = true := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国农民专业合作社法》办法»
