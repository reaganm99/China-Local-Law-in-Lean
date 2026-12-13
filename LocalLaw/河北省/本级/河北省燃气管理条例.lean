import Std

/- 《河北省燃气管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2019-11-29，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
-/

namespace LocalLaw.«河北省».«本级».«河北省燃气管理条例»

/- 原文
第十九条　有下列情形之一的，燃气管理部门应当采取措施，保障燃气用户的正常用气：
（一）管道燃气经营者临时调整供气量或者暂停供气未及时恢复正常供气的；
（二）管道燃气经营者因突发事件影响供气未采取紧急措施的；
（三）燃气经营者擅自停业、歇业的；
（四）燃气经营者被依法撤回、撤销、注销、吊销燃气经营许可的。
4.  　经营服务
-/

/- 正常用气保障职责。管道燃气经营者未及时恢复临时调整或暂停的供气，或者突发事件影响供气而未采取紧急措施，以及经营者擅自停业、歇业或者经营许可依法失效时，燃气管理部门应采取正常用气保障措施。 -/
inductive GasPermitStatus where
  | effective | withdrawn | revoked | cancelled | rescinded

def gasPermitLegallyEnded : GasPermitStatus → Bool
  | .effective => false
  | .withdrawn | .revoked | .cancelled | .rescinded => true

def gasSupplySupportRequired
    (pipelineOperator temporarilyAdjusted suspended timelyRestored emergencyAffectedSupply
      emergencyMeasuresTaken unauthorizedClosure : Bool) (permit : GasPermitStatus) : Bool :=
  (pipelineOperator && (temporarilyAdjusted || suspended) && !timelyRestored) ||
  (pipelineOperator && emergencyAffectedSupply && !emergencyMeasuresTaken) ||
  unauthorizedClosure || gasPermitLegallyEnded permit

theorem unrestoredPipelineSuspensionRequiresSupport :
    gasSupplySupportRequired true false true false false false false .effective = true :=
  by decide

example : gasSupplySupportRequired true true false true false false false .effective = false :=
  by decide
example : gasSupplySupportRequired false false false false false false false .cancelled = true :=
  by decide

/- 原文
第四十一条　提倡燃气经营者和燃气用户投保相关责任保险。任何单位和个人不得强制燃气经营者和燃气用户投保。
6.  　安全管理
-/

/- 相关责任保险的自愿投保。条例提倡燃气经营者和燃气用户投保相关责任保险，任何单位和个人均不得强制这两类主体投保。 -/
inductive GasInsuranceSubject where
  | operator | user | other

def gasLiabilityInsuranceEncouraged : GasInsuranceSubject → Bool
  | .operator | .user => true
  | .other => false

def gasLiabilityInsuranceProhibited (subject : GasInsuranceSubject) (compulsory : Bool) :
    Bool :=
  gasLiabilityInsuranceEncouraged subject && compulsory

theorem compulsoryUserInsuranceProhibited :
    gasLiabilityInsuranceProhibited .user true = true := by decide

example : gasLiabilityInsuranceEncouraged .operator = true := by decide
example : gasLiabilityInsuranceProhibited .operator false = false := by decide

end LocalLaw.«河北省».«本级».«河北省燃气管理条例»
