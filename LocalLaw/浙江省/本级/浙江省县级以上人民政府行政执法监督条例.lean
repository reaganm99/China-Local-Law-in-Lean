import Std

/- 《浙江省县级以上人民政府行政执法监督条例》
浙江省人民代表大会常务委员会 · 索引公布日 2022-09-29，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
-/

namespace LocalLaw.«浙江省».«本级».«浙江省县级以上人民政府行政执法监督条例»

/- 原文
第二条　本条例所称行政执法监督，是指本省行政区域内县级以上人民政府对所属工作部门（含直属机构，下同）和下级人民政府行政执法情况实施的监督活动。
对法律、法规授权的具有管理公共事务职能的组织和依法受行政机关委托的组织行政执法活动的监督，适用本条例。
行政复议、审计监督、规章和行政规范性文件备案审查等监督工作，依照法律、法规和省人民政府有关规定开展。
-/

/- 本条例适用的行政执法监督范围。省内县级以上政府对所属工作部门、下级政府实施行政执法监督。对法定授权组织和依法受委托组织的行政执法监督适用本条例。行政复议等监督事项按相关规定开展。 -/
inductive Subject where
  | affiliatedDepartment
  | lowerGovernment
  | legallyAuthorizedPublicAffairsOrganization
  | lawfullyEntrustedOrganization
  | other

inductive OversightKind where
  | enforcementOversight
  | reconsideration
  | audit
  | filingReview

def appliesToOversight (inProvince countyOrHigher : Bool)
    (subject : Subject) (kind : OversightKind) : Bool :=
  inProvince && match kind with
    | .enforcementOversight =>
        match subject with
        | .affiliatedDepartment | .lowerGovernment => countyOrHigher
        | .legallyAuthorizedPublicAffairsOrganization | .lawfullyEntrustedOrganization => true
        | .other => false
    | .reconsideration | .audit | .filingReview => false

theorem reconsiderationFollowsSeparateRules (inProvince countyOrHigher : Bool) (subject : Subject) :
    appliesToOversight inProvince countyOrHigher subject .reconsideration = false := by
  simp [appliesToOversight]

example : appliesToOversight true true .lowerGovernment .enforcementOversight = true := by
  decide

example : appliesToOversight true true .affiliatedDepartment .audit = false := by decide

/- 原文
第九条　县级以上人民政府应当对所属工作部门和下级人民政府作出的下列行政处罚决定，定期进行信息汇集、分析，针对性地开展执法监督：
（一）对公民处以一万元以上、对法人和其他组织处以十万元以上罚款或者没收价值相当的违法所得、非法财物；
（二）吊销许可证件、降低资质等级或者限制开展生产经营活动、责令停产停业、责令关闭、限制从业；
（三）行政拘留。
-/

/- 重点行政处罚决定的信息汇集、分析与执法监督。县级以上人民政府对所属部门和下级政府的指定处罚决定定期汇集、分析信息，并针对性监督。金额类按公民一万元和法人或其他组织十万元的含本数标准判断。 -/
inductive PenaltyRecipient where
  | citizen
  | legalPersonOrOtherOrganization

inductive Penalty where
  | fineOrConfiscation (amount : Nat)
  | revokeLicense
  | reduceQualification
  | restrictOperations
  | suspendOperations
  | orderClosure
  | restrictOccupation
  | detention
  | other

def amountThreshold : PenaltyRecipient → Nat
  | .citizen => 10000
  | .legalPersonOrOtherOrganization => 100000

def penaltyCovered (recipient : PenaltyRecipient) : Penalty → Bool
  | .fineOrConfiscation amount => decide (amountThreshold recipient ≤ amount)
  | .revokeLicense | .reduceQualification | .restrictOperations | .suspendOperations
  | .orderClosure | .restrictOccupation | .detention => true
  | .other => false

def requiresPeriodicReview (countyOrHigher affiliatedOrLower : Bool)
    (recipient : PenaltyRecipient) (penalty : Penalty) : Bool :=
  countyOrHigher && affiliatedOrLower && penaltyCovered recipient penalty

theorem citizenFineAtThresholdIsCovered :
    requiresPeriodicReview true true .citizen (.fineOrConfiscation 10000) = true := by
  decide

example : requiresPeriodicReview true true .legalPersonOrOtherOrganization
    (.fineOrConfiscation 99999) = false := by decide

example : requiresPeriodicReview true true .citizen .detention = true := by decide

example : requiresPeriodicReview true false .citizen .detention = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省县级以上人民政府行政执法监督条例»
