import Std

/- 《江苏省实施《中华人民共和国森林法》办法》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
-/

namespace LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国森林法》办法»

/- 原文
第九条　森林资源属于国家所有，法律规定属于集体所有的除外。
林地和林地上的森林、林木的所有权、使用权，由县级以上地方人民政府不动产登记机构按照不动产登记法律、法规登记。
-/

/- 森林资源国家所有及法定集体所有例外。森林资源原则上为国家所有；法律规定属于集体所有时适用例外。 -/
inductive ForestResourceOwner where
  | state
  | collective
  deriving DecidableEq

def forestResourceOwner (statutoryCollectiveOwnership : Bool) : ForestResourceOwner :=
  if statutoryCollectiveOwnership then .collective else .state

theorem collectiveOwnershipFollowsStatutoryException :
    forestResourceOwner true = .collective := rfl

example : forestResourceOwner false = .state := rfl
example : forestResourceOwner true ≠ .state := by decide

/- 原文
第二十四条　森林、林木、林地依法转让、出租，作价入股或者作为合资、合作造林、经营林木的出资、合作条件的，应当进行森林资源资产评估。林业主管部门应当依法加强森林资源资产使用的监督管理工作。
对利用国有林场森林资源开发旅游项目的，项目审批机关在审批前应当征求林业主管部门的意见。
-/

/- 森林资源资产评估适用情形。森林、林木、林地依法转让、出租、作价入股或作为合资合作造林、经营林木的出资或合作条件，应进行森林资源资产评估。 -/
def requiresForestAssetValuation
    (lawfulTransfer lawfulLease equityContribution jointContributionOrCondition : Bool) :
    Bool :=
  lawfulTransfer || lawfulLease || equityContribution || jointContributionOrCondition

theorem lawfulLeaseRequiresForestAssetValuation (transfer equity joint : Bool) :
    requiresForestAssetValuation transfer true equity joint = true := by
  simp [requiresForestAssetValuation]

example : requiresForestAssetValuation false false true false = true := rfl
example : requiresForestAssetValuation false false false true = true := rfl
example : requiresForestAssetValuation false false false false = false := rfl

end LocalLaw.«江苏省».«本级».«江苏省实施《中华人民共和国森林法》办法»
