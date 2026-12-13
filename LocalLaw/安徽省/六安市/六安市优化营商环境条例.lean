import Std

/- 《六安市优化营商环境条例》
六安市人民代表大会常务委员会 · 索引公布日 2024-12-03，施行日 2024-12-03
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1917c26598
-/

namespace LocalLaw.«安徽省».«六安市».«六安市优化营商环境条例»

/- 原文
第二十八条　建立营商环境投诉维权机制，任何单位和个人可以通过“12345”市长热线、创优营商环境为企服务平台、涉企服务窗口等，对营商环境方面的问题进行投诉举报。
接到投诉举报后，实行按责交办、限时办结、闭环管理，保障市场主体合理、合法诉求得到及时响应和处置。
-/

/- 收到营商环境投诉举报后的办理。接到营商环境投诉举报后按责交办、限时办结并闭环管理 -/
inductive ComplaintStep where
  | assignByResponsibility | resolveWithinTimeLimit | manageThroughClosure
  deriving DecidableEq

def businessComplaintSteps (received concernsBusinessEnvironment : Bool) : List ComplaintStep :=
  if received && concernsBusinessEnvironment then
    [.assignByResponsibility, .resolveWithinTimeLimit, .manageThroughClosure]
  else []

theorem receivedBusinessComplaintTriggersHandling (received businessIssue : Bool)
    (receivedProof : received = true) (businessProof : businessIssue = true) :
    businessComplaintSteps received businessIssue =
      [.assignByResponsibility, .resolveWithinTimeLimit, .manageThroughClosure] := by
  simp [businessComplaintSteps, receivedProof, businessProof]

example : businessComplaintSteps true true =
    [.assignByResponsibility, .resolveWithinTimeLimit, .manageThroughClosure] := rfl
example : businessComplaintSteps true false = [] := rfl

/- 原文
第三十条　有关单位和个人在优化营商环境工作中推进改革、探索试验，但未能实现预期目标或者出现偏差失误，其工作未违反法律、法规中的禁止性规定，符合国家和省、市确定的改革方向，决策程序符合规定，未谋取私利的，可以免除或者减轻责任。
-/

/- 改革试验的免除或减轻责任资格。改革试验未达预期或出现失误，且符合守法、方向、程序与无私利四项条件时，可以免责或减责 -/
def mayExemptOrReduce (businessReform missedGoal deviation noProhibition
    alignsWithReform properProcedure privateGain : Bool) : Bool :=
  businessReform && (missedGoal || deviation) && noProhibition &&
    alignsWithReform && properProcedure && !privateGain

theorem privateGainBarsReformRelief (reform missed deviation lawful aligned procedure gain : Bool)
    (soughtPrivateGain : gain = true) :
    mayExemptOrReduce reform missed deviation lawful aligned procedure gain = false := by
  simp [mayExemptOrReduce, soughtPrivateGain]

example : mayExemptOrReduce true false true true true true false = true := rfl
example : mayExemptOrReduce true true false true true false false = false := rfl

end LocalLaw.«安徽省».«六安市».«六安市优化营商环境条例»
