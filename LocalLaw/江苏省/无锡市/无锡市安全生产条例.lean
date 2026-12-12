import Std

/- 《无锡市安全生产条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-06-08，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市安全生产条例»

/- 原文
第五十一条　各级人民政府、相关部门和机构实行领导干部安全生产责任制，主要负责人负全面领导责任，分管负责人负综合监管领导责任，其他负责人对分管范围内安全生产工作负直接领导责任。
领导干部安全生产责任追究应当按照权责一致、尽职免责、失职追责的原则，根据领导干部的岗位职责、责任清单、履职情况、履职条件等因素确定相应责任。
-/

/- 第一款，领导责任的岗位分配。主要负责人负全面领导责任，分管负责人负综合监管领导责任，其他负责人负分管范围内的直接领导责任 -/
inductive SafetyLeadershipRole where
  | principal | supervising | other

inductive SafetyLeadershipDuty where
  | overall | integratedSupervision | direct
  deriving DecidableEq

def safetyLeadershipDuty (role : SafetyLeadershipRole) (withinPortfolio : Bool) :
    Option SafetyLeadershipDuty :=
  match role with
  | .principal => some .overall
  | .supervising => some .integratedSupervision
  | .other => if withinPortfolio then some .direct else none

theorem otherLeaderDirectDutyFollowsPortfolio (withinPortfolio : Bool) :
    safetyLeadershipDuty .other withinPortfolio = some .direct ↔ withinPortfolio = true := by
  cases withinPortfolio <;> decide

example : safetyLeadershipDuty .supervising false = some .integratedSupervision := by decide
example : safetyLeadershipDuty .other false ≠ some .direct := by decide

/- 原文
第五十三条　县级市、区、镇人民政府、街道办事处、开发区（园区）管理机构主要负责人，应当每季度向上一级人民政府或者设立派出机关（机构）的人民政府提交安全生产履职报告。
-/

/- 安全生产履职报告的频率和受报机关。条文所列机关、机构的主要负责人，应每季度向上一级人民政府或者设立派出机关（机构）的人民政府提交报告 -/
inductive SafetyReportRecipient where
  | higherGovernment | establishingGovernment | other

def quarterlySafetyReportSatisfied (eachQuarter : Bool) (recipient : SafetyReportRecipient) : Bool :=
  match recipient with
  | .higherGovernment | .establishingGovernment => eachQuarter
  | .other => false

theorem otherRecipientFailsQuarterlyReport (eachQuarter : Bool) :
    quarterlySafetyReportSatisfied eachQuarter .other = false := by
  rfl

example : quarterlySafetyReportSatisfied true .establishingGovernment = true := by decide
example : quarterlySafetyReportSatisfied false .higherGovernment = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市安全生产条例»
