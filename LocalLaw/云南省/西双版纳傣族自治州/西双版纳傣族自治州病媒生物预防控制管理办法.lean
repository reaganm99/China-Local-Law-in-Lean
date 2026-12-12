import Std

/- 《西双版纳傣族自治州病媒生物预防控制管理办法》
西双版纳傣族自治州人民代表大会常务委员会 · 索引公布日 2025-03-31，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195fa5f0a9a6c0d
-/

namespace LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州病媒生物预防控制管理办法»

/- 原文
第五条　自治州、县（市）人民政府应当加强病媒生物预防控制工作领导，组织制定病媒生物预防控制规划，加强环境卫生综合治理和基础设施建设，将病媒生物预防控制工作经费列入本级财政预算。
-/

/- 自治州和县（市）财政预算。自治州及县（市）人民政府应将本级相关工作经费列入本级财政预算。 -/
def bothBudgetsIncludeFunds (prefectureIncluded countyIncluded : Bool) : Bool :=
  prefectureIncluded && countyIncluded

theorem eachGovernmentIncludesFundsInOwnBudget (prefectureIncluded countyIncluded : Bool) :
    bothBudgetsIncludeFunds prefectureIncluded countyIncluded = true ↔
      prefectureIncluded = true ∧ countyIncluded = true := by
  cases prefectureIncluded <;> cases countyIncluded <;> decide

example : bothBudgetsIncludeFunds true true = true := by decide
example : bothBudgetsIncludeFunds true false = false := by decide

/- 原文
第二十条　任何单位和个人有权投诉、举报影响病媒生物预防控制的行为。
县（市）爱卫会应当建立病媒生物预防控制投诉举报制度，设立公布举报信箱、投诉电话，依法核实、处理举报投诉，并以适当形式及时答复处理情况。
-/

/- 县（市）投诉举报的行政处理。县（市）爱卫会应建立制度，设立公布举报信箱和投诉电话，依法核实、处理并及时以适当形式答复。 -/
def complaintProcedureSatisfied
    (system mailbox phone verified handled replied : Bool) : Bool :=
  system && mailbox && phone && verified && handled && replied

theorem completedHandlingRequiresTimelyReply (replied : Bool) :
    complaintProcedureSatisfied true true true true true replied = true ↔
      replied = true := by
  cases replied <;> decide

example : complaintProcedureSatisfied true true true true true true = true := by decide
example : complaintProcedureSatisfied true true true true true false = false := by decide

end LocalLaw.«云南省».«西双版纳傣族自治州».«西双版纳傣族自治州病媒生物预防控制管理办法»
