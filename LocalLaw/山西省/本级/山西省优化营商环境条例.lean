import Std

/- 《山西省优化营商环境条例》
山西省人民代表大会 · 索引公布日 2020-01-18，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
-/

namespace LocalLaw.«山西省».«本级».«山西省优化营商环境条例»

/- 原文
第三十一条　全省一体化在线政务服务平台，应当为市场主体提供全流程一体化在线服务，实现网上咨询、申报、审查、办理、反馈。除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当纳入政务服务平台办理。
市场主体可以通过在线政务服务平台提交申请材料的，不再提交纸质申请材料。
国家统一电子印章系统制发的电子印章与实物印章具有同等法律效力。电子证照、电子证件、电子证明是市场主体取得相关资格的合法凭证，与纸质版本具有同等法律效力。
-/

/- 第三十一条第二款。市场主体能够在在线政务服务平台提交申请材料时，不再提交纸质申请材料。 -/
def paperRequestConflicts (platformAcceptsApplicationMaterials paperRequested : Bool) : Bool :=
  platformAcceptsApplicationMaterials && paperRequested

theorem paperRequestConflictsWhenPlatformAccepts (paperRequested : Bool) :
    paperRequestConflicts true paperRequested = paperRequested := rfl

example : paperRequestConflicts true true = true := rfl
example : paperRequestConflicts true false = false := rfl
example : paperRequestConflicts false true = false := rfl

/- 原文
第三十七条　县级以上人民政府应当通过加强信息集成共享，实现不动产登记、交易“一窗受理，并行办理”，实现不动产登记信息网上查询和现场自助查询，查封、抵押、注销登记即时办理，转移登记三日内办结，其他登记五日内办结；对企业间转让非住宅不动产转移登记设立绿色通道。
-/

/- 第三十七条登记办结期限。对本条列举的登记类别分别判断即时、三日内或五日内办结。 -/
inductive RegistrationKind where
  | seizure | mortgage | cancellation | transfer | other

def completionTimely (kind : RegistrationKind) (immediate : Bool) (days : Nat) : Bool :=
  match kind with
  | .seizure | .mortgage | .cancellation => immediate
  | .transfer => decide (days ≤ 3)
  | .other => decide (days ≤ 5)

theorem transferDeadlineBoundary (immediate : Bool) :
    completionTimely .transfer immediate 3 = true ∧
    completionTimely .transfer immediate 4 = false := by
  exact ⟨rfl, rfl⟩

example : completionTimely .mortgage true 0 = true := rfl
example : completionTimely .cancellation false 0 = false := rfl
example : completionTimely .other false 5 = true := by decide
example : completionTimely .other false 6 = false := by decide

end LocalLaw.«山西省».«本级».«山西省优化营商环境条例»
