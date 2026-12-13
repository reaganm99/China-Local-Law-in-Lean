import Std

/- 《河北省地方金融监督管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
-/

namespace LocalLaw.«河北省».«本级».«河北省地方金融监督管理条例»

/- 原文
第十九条　各类交易场所发生注册资本变更、合并、分立、股权变更以及业务范围变更等重大事项，应当按照设立审批流程办理相关变更手续。
小额贷款公司等其他地方金融组织发生前款规定重大事项和高级管理人员任职、营业场所变更等重大事项，应当向批准的地方金融监管机构备案。
-/

/- 重大事项变更手续。将共有重大事项与其他地方金融组织的高管任职、营业场所变更区分 -/
inductive MajorChange where
  | common
  | seniorAppointment
  | businessLocation

inductive ChangeProcedure where
  | establishmentApprovalProcess
  | fileWithApprovingRegulator
  deriving DecidableEq

def requiredChangeProcedure (tradingVenue : Bool) (change : MajorChange) :
    Option ChangeProcedure :=
  match tradingVenue, change with
  | true, .common => some .establishmentApprovalProcess
  | true, _ => none
  | false, _ => some .fileWithApprovingRegulator

theorem otherOfficeChangeNeedsFiling :
    requiredChangeProcedure false .businessLocation = some .fileWithApprovingRegulator := rfl

example : requiredChangeProcedure true .common = some .establishmentApprovalProcess := rfl
example : requiredChangeProcedure false .seniorAppointment ≠ some .establishmentApprovalProcess := by
  decide

/- 原文
第二十一条　地方资产管理公司在本省行政区域内开展对金融企业的不良资产批量收购、处置业务，应当符合国务院银行业监管机构规定的条件，经省地方金融监管机构进行资格审查后报国务院银行业监管机构备案。
-/

/- 不良资产批量收购和处置的备案顺序。就本省地方资产管理公司从事本条所列业务，核对国家规定条件并要求省级资格审查在向国务院银行业监管机构备案之前 -/
def meetsBulkAssetProcedure (nationalConditionsMet : Bool) (review filing : Nat) : Prop :=
  nationalConditionsMet = true ∧ review < filing

theorem filingRequiresPriorReview (nationalConditionsMet : Bool) (review filing : Nat)
    (completed : meetsBulkAssetProcedure nationalConditionsMet review filing) : review < filing :=
  completed.2

example : meetsBulkAssetProcedure true 1 2 := by
  unfold meetsBulkAssetProcedure
  decide

example : ¬ meetsBulkAssetProcedure true 2 2 := by
  unfold meetsBulkAssetProcedure
  decide

end LocalLaw.«河北省».«本级».«河北省地方金融监督管理条例»
