import Std

/- 《重庆市工会条例》
重庆市人民代表大会常务委员会 · 索引公布日 2011-11-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
-/

namespace LocalLaw.«重庆市».«重庆市工会条例»

/- 原文
第七条　本市的单位应当依法建立工会。单位建立的工会为基层工会。
上级工会应当对下级工会的建立予以帮助、指导。新建单位应当在成立一年内依法建立工会。逾期未建立工会的，上一级工会应当发出建立工会意见书。
单位应当为建立工会提供必要的条件。
-/

/- 新建单位逾期未建立工会。新建单位成立一年内应依法建立工会，逾期仍未建立时，上一级工会应发出建立工会意见书。 -/
def establishmentOpinionRequired (pastOneYear unionEstablished : Bool) : Bool :=
  pastOneYear && !unionEstablished

theorem opinion_required_after_deadline :
    establishmentOpinionRequired true false = true := by decide

example : establishmentOpinionRequired false false = false := by decide
example : establishmentOpinionRequired true true = false := by decide

/- 原文
第十三条　市和区县（自治县）总工会及其产业工会或工作委员会的专职工作人员，参照公务员制度管理，其编制由地方总工会与编制主管部门协商确定。
单位有职工二百人以上的，应当配备专职工会工作人员；不足二百人的，可以配备专职或兼职工会工作人员。
-/

/- 单位职工人数与专职工会工作人员配备。职工达到二百人的单位应配备专职工会工作人员。 -/
def fullTimeUnionStaffRequired (employeeCount : Nat) : Prop :=
  200 ≤ employeeCount

theorem full_time_threshold (originalCount newCount : Nat)
    (originalRequirement : fullTimeUnionStaffRequired originalCount)
    (increased : originalCount ≤ newCount) : fullTimeUnionStaffRequired newCount := by
  exact Nat.le_trans originalRequirement increased

example : fullTimeUnionStaffRequired 200 := by unfold fullTimeUnionStaffRequired; decide
example : ¬ fullTimeUnionStaffRequired 199 := by unfold fullTimeUnionStaffRequired; decide

/- 原文
第十四条　工会主席、副主席和经费审查委员会主任以及女职工委员会主任任期未满时，非因工作需要不得调动其工作。确需调动的，应当征得本级工会委员会和上一级工会的同意。罢免工会主席、副主席必须召开会员大会或者会员代表大会讨论，非经会员大会全体会员或者会员代表大会全体代表过半数通过，不得罢免。
-/

/- 工会主席、副主席罢免的会议程序与表决。罢免须在会员大会或会员代表大会讨论并取得全体会员或全体代表过半数同意。 -/
def removalVoteSatisfiesRequirements (discussedAtAssembly : Bool)
    (totalMembers affirmativeVotes : Nat) : Prop :=
  discussedAtAssembly = true ∧ totalMembers < 2 * affirmativeVotes

theorem half_votes_not_enough (votes : Nat) :
    ¬ removalVoteSatisfiesRequirements true (2 * votes) votes := by
  intro requirements
  exact (Nat.lt_irrefl _) requirements.2

example : removalVoteSatisfiesRequirements true 50 26 := by
  unfold removalVoteSatisfiesRequirements
  decide
example : ¬ removalVoteSatisfiesRequirements false 50 26 := by
  unfold removalVoteSatisfiesRequirements
  decide

/- 原文
第十六条　基层工会专职主席、副主席或者委员自任职之日起，其劳动（聘用）合同期限自动延长，延长期限相当于其任职期限。其任期届满，不再担任工会职务时，其劳动（聘用）合同剩余期限继续履行，单位应当安排其从事原工作，或安排与原工作相当的工作。但达到法定退休年龄，或本人提出不延长合同期限除外。
非专职主席、副主席或者委员自任职之日起，其尚未履行的劳动（聘用）合同期限短于任期的，劳动（聘用）合同期限自动延长至任期期满。
-/

/- 基层工会非专职主席、副主席及委员的劳动（聘用）合同。自任职起，尚未履行的合同期限短于任期时，合同自动延长至任期期满。 -/
def partTimeOfficerContractDuration (remainingContractDuration termDuration : Nat) : Nat :=
  max remainingContractDuration termDuration

theorem short_contract_extended_to_term (remainingContractDuration termDuration : Nat)
    (shorter : remainingContractDuration < termDuration) :
    partTimeOfficerContractDuration remainingContractDuration termDuration = termDuration := by
  unfold partTimeOfficerContractDuration
  exact Nat.max_eq_right (Nat.le_of_lt shorter)

example : partTimeOfficerContractDuration 6 36 = 36 := by decide
example : partTimeOfficerContractDuration 40 36 = 40 := by decide

/- 原文
第四十五条　单位逾期未交、少交工会经费或工会筹备金的，所在单位工会或者上一级工会应当向其发出催交通知书，限期拨缴。逾期未缴纳的，按欠缴金额每日千分之五加收滞纳金，但滞纳金不得超过欠款本金。单位仍不缴纳的，基层工会或者上一级工会可以依法向人民法院申请支付令；单位在法定期限内不提出书面异议又拒不执行支付令的，工会可以依法申请人民法院强制执行。
-/

/- 欠缴工会经费或筹备金的滞纳金上限。催交通知书指定的期限届满仍未缴纳的，按欠缴金额每日千分之五加收滞纳金，最高为欠款本金。 -/
def lateFeeInThousandths (principal overdueDays : Nat) : Nat :=
  min (principal * overdueDays * 5) (principal * 1000)

theorem late_fee_capped_at_principal (principal overdueDays : Nat) :
    lateFeeInThousandths principal overdueDays ≤ principal * 1000 := by
  unfold lateFeeInThousandths
  exact Nat.min_le_right _ _

example : lateFeeInThousandths 100 3 = 1500 := by decide
example : lateFeeInThousandths 100 250 = 100000 := by decide

end LocalLaw.«重庆市».«重庆市工会条例»


/- 《重庆市工会条例》
重庆市人民代表大会常务委员会 · 索引公布日 2011-11-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876d2a934be
-/

namespace LocalLaw.«重庆市».«本级».«重庆市工会条例».Extra42

/- 原文
第四十二条　工会合并，其经费、财产归合并后的工会所有；工会分立，其经费、财产按建会职工人数比例分割；工会撤销，其经费、财产由上一级工会处置。
-/

/- 工会财产处分。合并归新工会，分立按建会职工人数比例分割，撤销由上级处置。用乘积相等检验整数单位份额，不擅自规定舍入。 -/
inductive UnionReorganization where
  | merger | division | dissolution
inductive UnionPropertyDisposition where
  | vestsInMergedUnion | byFoundingWorkforceProportion | handledBySuperiorUnion
  deriving DecidableEq
def unionPropertyDisposition : UnionReorganization → UnionPropertyDisposition
  | .merger => .vestsInMergedUnion
  | .division => .byFoundingWorkforceProportion
  | .dissolution => .handledBySuperiorUnion
def exactUnionDivisionShare (totalProperty allWorkers thisUnionWorkers proposedShare : Nat) : Bool :=
  decide (0 < allWorkers ∧ thisUnionWorkers ≤ allWorkers ∧
    proposedShare * allWorkers = totalProperty * thisUnionWorkers)
theorem unionDivisionShareIff (totalProperty allWorkers thisUnionWorkers proposedShare : Nat) :
    exactUnionDivisionShare totalProperty allWorkers thisUnionWorkers proposedShare = true ↔
    0 < allWorkers ∧ thisUnionWorkers ≤ allWorkers ∧
      proposedShare * allWorkers = totalProperty * thisUnionWorkers := by
  simp [exactUnionDivisionShare]
example : exactUnionDivisionShare 300 12 4 100 = true := by decide
example : exactUnionDivisionShare 300 12 4 150 = false := by decide
example : unionPropertyDisposition .merger = .vestsInMergedUnion := by decide
example : unionPropertyDisposition .dissolution = .handledBySuperiorUnion := by decide

end LocalLaw.«重庆市».«本级».«重庆市工会条例».Extra42
