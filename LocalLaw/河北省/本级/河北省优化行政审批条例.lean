import Std

/- 《河北省优化行政审批条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
-/

namespace LocalLaw.«河北省».«本级».«河北省优化行政审批条例»

/- 原文
第二十七条　对实行告知承诺制的行政许可事项,申请人可以自主选择是否采用告知承诺方式办理。
申请人申请办理实行告知承诺制的行政许可事项,自愿签署告知承诺书并且提交的其他材料符合要求的,行政审批部门、承担行政审批的行业主管部门应当当场作出行政许可决定。
申请人有较严重的不良信用记录或者存在曾作出虚假承诺等情形的,在信用修复前不适用告知承诺制。
-/

/- 告知承诺办理的当场决定。适用告知承诺且未受未修复信用障碍限制时，自愿签署并提交合格的其他材料触发当场决定 -/
def mustDecideOnSpotByCommitment (commitmentAvailable voluntarilySigned
    otherMaterialsConform creditImpediment repaired : Bool) : Bool :=
  commitmentAvailable && voluntarilySigned && otherMaterialsConform &&
    (!creditImpediment || repaired)

theorem unrepairedCreditBarsCommitmentRoute (voluntary materials : Bool) :
    mustDecideOnSpotByCommitment true voluntary materials true false = false := by
  unfold mustDecideOnSpotByCommitment
  simp

example : mustDecideOnSpotByCommitment true true true true true = true := by decide
example : mustDecideOnSpotByCommitment true true false false false = false := by decide

/- 原文
第四十四条　申请人可以委托代理人申请办理行政许可事项,法律法规规定应当由本人亲自申请办理的除外。
申请人委托代理人申请办理行政许可事项的,代理人应当提交载明委托事项和代理人权限的授权委托书,并出示身份证明。
-/

/- 委托代理申请。本人申请例外排除代理路径，本路径所需文件为载明委托事项与权限的授权书和出示的身份证明 -/
def authorizedAgentSubmission (personalApplicationRequired entrusted
    documentStatesMatter documentStatesAuthority idPresented : Bool) : Bool :=
  !personalApplicationRequired && entrusted && documentStatesMatter &&
    documentStatesAuthority && idPresented

theorem personalApplicationExceptionControls (entrusted matter authority identity : Bool) :
    authorizedAgentSubmission true entrusted matter authority identity = false := by
  rfl

example : authorizedAgentSubmission false true true true true = true := by decide
example : authorizedAgentSubmission false true true false true = false := by decide

end LocalLaw.«河北省».«本级».«河北省优化行政审批条例»
