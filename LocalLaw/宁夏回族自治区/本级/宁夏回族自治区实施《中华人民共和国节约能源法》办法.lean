import Std

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-09-27
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国节约能源法》办法»

/- 原文
第二十七条　重点用能单位应当设立能源管理岗位，指定能源管理负责人，并报节能行政主管部门和有关部门备案。
年综合能源消费总量十万吨标准煤以上的重点用能单位，应当有专门负责用能管理的机构，并报自治区节能行政主管部门及有关部门备案。
-/

/- 第二款。年综合能源消费总量达到十万吨标准煤的重点用能单位须设专门机构，向自治区节能行政主管部门及有关部门备案。 -/
def requiresDedicatedManagement (keyUser : Prop) (annualCoalEquivalentTonnes : Nat) : Prop :=
  keyUser ∧ 100000 ≤ annualCoalEquivalentTonnes

def meetsDedicatedManagementRules (keyUser dedicatedOffice filedWithRegionalAuthority
    filedWithRelevantDepartments : Prop) (annualCoalEquivalentTonnes : Nat) : Prop :=
  requiresDedicatedManagement keyUser annualCoalEquivalentTonnes →
    dedicatedOffice ∧ filedWithRegionalAuthority ∧ filedWithRelevantDepartments

theorem atThresholdRequiresDedicatedManagement (keyUser : Prop) (h : keyUser) :
    requiresDedicatedManagement keyUser 100000 :=
  ⟨h, Nat.le_refl _⟩

example : meetsDedicatedManagementRules True False False False 99999 :=
  fun h => (by decide : ¬ (100000 ≤ 99999)) h.2 |>.elim
example : ¬ meetsDedicatedManagementRules True True True False 100000 :=
  fun h => (h (atThresholdRequiresDedicatedManagement True True.intro)).2.2

/- 原文
第五十一条　违反本办法规定，重点用能单位未按规定报送能源利用状况报告或者报告内容不实的，由县级以上人民政府节能行政主管部门责令限期改正；逾期不改正的，处以一万元以上五万元以下罚款。
-/

/- 重点用能单位能源利用状况报告处罚。未按规定报送或报告内容不实触发限期改正，逾期未改正触发一万元至五万元罚款。 -/
def reportViolation (keyUser filedAsRequired reportAccurate : Prop) : Prop :=
  keyUser ∧ (¬ filedAsRequired ∨ ¬ reportAccurate)

def reportFineAllowed (keyUser filedAsRequired reportAccurate overdueUncorrected : Prop)
    (yuan : Nat) : Prop :=
  reportViolation keyUser filedAsRequired reportAccurate ∧ overdueUncorrected ∧
    10000 ≤ yuan ∧ yuan ≤ 50000

theorem properAccurateReportExcludesFine (keyUser filed accurate overdue : Prop) (yuan : Nat)
    (hf : filed) (ha : accurate) : ¬ reportFineAllowed keyUser filed accurate overdue yuan :=
  fun h => h.1.2.elim (fun missing => missing hf) (fun falseContent => falseContent ha)

example : reportFineAllowed True True False True 50000 := by
  unfold reportFineAllowed reportViolation
  decide
example : ¬ reportFineAllowed True False True False 10000 := by
  unfold reportFineAllowed reportViolation
  decide
example : ¬ reportFineAllowed True True False True 50001 := by
  unfold reportFineAllowed reportViolation
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国节约能源法》办法»
