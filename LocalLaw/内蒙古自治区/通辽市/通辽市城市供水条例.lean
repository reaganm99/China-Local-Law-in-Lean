import Std

/- 《通辽市城市供水条例》
通辽市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3a10142526
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市城市供水条例»

/- 原文
第十一条　老旧住宅小区二次供水设施、供水管网以及户表工程的改造，由市、旗县级人民政府组织住房和城乡建设主管部门和其他相关部门划定改造范围、编制改造计划、明确资金筹措方式和来源并逐步组织实施。改造完成并经验收合格的，由物业服务人、业主委员会或者其他代表业主的组织与城市供水单位签订移交管理协议，城市供水单位负责运行、维护和管理。
-/

/- 老旧住宅小区改造项目的管理移交。相关改造项目完成并经验收合格后，由物业服务人、业主委员会或者其他代表业主的组织与城市供水单位签订移交管理协议。 -/
inductive OwnersRepresentative where
  | propertyServiceProvider | ownersCommittee | otherRepresentativeOrganization

def handoverAgreementDue (complete passedAcceptance : Bool) :
    Option OwnersRepresentative → Bool
  | some _ => complete && passedAcceptance
  | none => false

theorem completionAloneDoesNotTriggerHandover (representative : OwnersRepresentative) :
    handoverAgreementDue true false (some representative) = false := rfl

example : handoverAgreementDue true true (some .ownersCommittee) = true := rfl
example : handoverAgreementDue false true (some .propertyServiceProvider) = false := rfl
example : handoverAgreementDue true true none = false := rfl

/- 原文
第二十一条　除对水质水量有特殊要求的用户使用自备井，应当经有管理权限的水行政主管部门批准外，禁止新建自备井。未经批准的和公共供水管网覆盖范围内的自备井，应当由旗县级人民政府有计划地关闭。
-/

/- 自备井新建禁令的例外。对水质水量有特殊要求的用户须取得有管理权限的水行政主管部门批准，方可适用新建自备井禁令的例外。 -/
def withinNewWellException (specialWaterRequirements competentApproval : Bool) : Bool :=
  specialWaterRequirements && competentApproval

theorem newWellExceptionNeedsApproval (specialWaterRequirements competentApproval : Bool) :
    withinNewWellException specialWaterRequirements competentApproval = true ↔
      specialWaterRequirements = true ∧ competentApproval = true := by
  simp [withinNewWellException]

example : withinNewWellException true true = true := rfl
example : withinNewWellException true false = false := rfl
example : withinNewWellException false true = false := rfl

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市城市供水条例»
