import Std

/-
《北京市农村集体资产管理条例》 · 1993年5月7日通过，2010年12月23日第二次修正
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
-/

namespace LocalLaw.«北京市».«农村集体资产管理»

/- 原文
第十条　乡联社、村合作社的土地、企业和其它资产实行承包经营或者租赁经营的，资产的所有权不变。
-/

inductive OperationMode where
  | contract
  | lease
  | other

/- 资产已确认为乡联社或村合作社的集体资产。返回 false 表示本条未规定该方式。 -/
def ownershipPreservationApplies : OperationMode → Bool
  | .contract | .lease => true
  | .other => false

theorem contractAndLeasePreserveOwnership :
    ownershipPreservationApplies .contract = true ∧
      ownershipPreservationApplies .lease = true := by decide

example : ownershipPreservationApplies .contract = true := by decide
example : ownershipPreservationApplies .other = false := by decide

/- 原文
第十三条　集体资产实行承包经营或者租赁经营的，应当依法签订承包合同或者租赁合同。经营者的债务责任，按照合同规定承担；合同没有规定的，个人经营的，以个人财产承担，家庭经营的，以家庭财产承担。
-/

inductive Operator where
  | individual
  | household

inductive DebtBasis where
  | contractTerms
  | individualAssets
  | householdAssets
  deriving DecidableEq

/- 限集体资产承包或租赁经营中的个人经营与家庭经营。 -/
def debtBasis (hasDebtTerms : Bool) (operator : Operator) : DebtBasis :=
  if hasDebtTerms then .contractTerms
  else
    match operator with
    | .individual => .individualAssets
    | .household => .householdAssets

theorem contractTermsTakePrecedence (operator : Operator) :
    debtBasis true operator = .contractTerms := rfl

example : debtBasis false .household = .householdAssets := by decide
example : debtBasis true .household ≠ .householdAssets := by decide
example : debtBasis false .individual = .individualAssets := by decide

/- 原文
第二十一条　下列事项必须经同级社员大会或者社员代表大会讨论通过：

（一）乡联杜、村合作社年度财务预算、决算；

（二）集体资产经营方式的确定和重大变更；

（三）重大项目投资；

（四）年度收益分配方案；

（五）主要资产处置和其它重大事项。
-/

/- 调用方已确认事项属于本条清单。各输入表示相应的同级大会已讨论通过。 -/
def itemApproved (memberAssembly representativeAssembly : Bool) : Bool :=
  memberAssembly || representativeAssembly

theorem sameLevelAssemblyApproval (members representatives : Bool) :
    itemApproved members representatives = true ↔
      members = true ∨ representatives = true := by
  simp [itemApproved]

example : itemApproved false true = true := by decide
example : itemApproved false false = false := by decide

/- 原文
第三十条　乡联社、村合作社及其经营单位主要干部离任、年终收益分配、社员代表大会提出要求或者乡（镇）人民政府认为需要时，应当对集体资产进行审计。
-/

/- 适用于乡联社、村合作社及其经营单位。 -/
def auditRequired (principalCadreLeaves yearEndDistribution memberRepresentativesRequest
    townshipGovernmentDeemsNecessary : Bool) : Bool :=
  principalCadreLeaves || yearEndDistribution || memberRepresentativesRequest ||
    townshipGovernmentDeemsNecessary

theorem auditOnAnyListedTrigger (leaves distribution request government : Bool) :
    auditRequired leaves distribution request government = true ↔
      leaves = true ∨ distribution = true ∨ request = true ∨ government = true := by
  cases leaves <;> cases distribution <;> cases request <;> cases government <;> decide

example : auditRequired false false true false = true := by decide
example : auditRequired false false false false = false := by decide

end LocalLaw.«北京市».«农村集体资产管理»


/- 《北京市农村集体资产管理条例》
北京市人民代表大会常务委员会 · 索引公布日 2010-12-23，施行日 2010-12-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
-/

namespace LocalLaw.«北京市».«本级».«北京市农村集体资产管理条例».Extra6

/- 原文
第六条　农村集体资产可以按照所有权和经营权分离的原则，采取多种经营方式，实行有偿使用。
-/

/- 集体资产所有与经营分离。农村集体资产可所有权经营权分离并实行有偿使用 -/
def collectiveAssetManagementArrangement (ruralCollectiveAsset ownershipSeparatedFromOperation compensatedUse : Bool) : Bool :=
  ruralCollectiveAsset && ownershipSeparatedFromOperation && compensatedUse

theorem collectiveAssetManagementArrangementBoundary :
    collectiveAssetManagementArrangement true true true = true ∧ collectiveAssetManagementArrangement true true false = false := by decide

example : collectiveAssetManagementArrangement true true true = true := by decide
example : collectiveAssetManagementArrangement true true false = false := by decide

/- 原文
第八条　乡联社、村合作社的集体资产属于该合作社劳动群众集体所有。
社员大会或者社员代表大会选举产生的乡联社、村合作社管理委员会依法行使集体资产所有权。
-/

/- 合作社资产集体所有及行权程序。乡联社或村合作社资产归该劳动群众集体所有，由依法选举产生的管理委员会行使所有权 -/
def cooperativeAssetOwnershipExercise (townshipAssociation villageCooperative collectiveOwnership managementCommitteeElectedByMembersOrDelegates : Bool) : Bool :=
  (townshipAssociation || villageCooperative) && collectiveOwnership && managementCommitteeElectedByMembersOrDelegates

theorem cooperativeAssetOwnershipExerciseBoundary :
    cooperativeAssetOwnershipExercise true true true true = true ∧ cooperativeAssetOwnershipExercise true true true false = false := by decide

example : cooperativeAssetOwnershipExercise true true true true = true := by decide
example : cooperativeAssetOwnershipExercise true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市农村集体资产管理条例».Extra6
