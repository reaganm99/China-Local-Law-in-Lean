import Std

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区生活饮用水卫生监督管理条例»

/- 原文
第四条　县级以上人民政府领导本行政区域内生活饮用水卫生安全工作，建立健全生活饮用水卫生监督管理工作协调保障机制和信息共享机制。
县级以上人民政府应当将生活饮用水卫生安全工作纳入国民经济和社会发展计划，将生活饮用水卫生监督管理工作所需经费纳入本级财政预算。
-/

/- 县级以上人民政府的规划和预算义务。生活饮用水卫生安全工作纳入国民经济和社会发展计划，监督管理经费纳入本级财政预算。 -/
def planningAndBudget (inDevelopmentPlan inOwnBudget : Bool) : Bool :=
  inDevelopmentPlan && inOwnBudget

theorem planningAndBudgetRequiresBoth (plan budget : Bool) :
    planningAndBudget plan budget = true ↔ plan = true ∧ budget = true := by
  simp [planningAndBudget]

example : planningAndBudget true true = true := rfl
example : planningAndBudget true false = false := rfl

/- 原文
第三十四条　卫生健康、生态环境、城市供水、水行政等主管部门应当向社会公布生活饮用水卫生安全投诉举报电话。
任何单位和个人发现违反生活饮用水卫生管理规定的行为或者生活饮用水水质疑似受到污染的，可以向卫生健康主管部门和其他有关部门投诉举报。受理部门应当根据职责权限及时处理。
-/

/- 单位与个人投诉举报的事由。发现违反生活饮用水卫生管理规定的行为，或者发现生活饮用水水质疑似受到污染，均可投诉举报。 -/
def complaintGround (foundViolation suspectedContamination : Bool) : Bool :=
  foundViolation || suspectedContamination

theorem complaintGroundEither (violation suspicion : Bool) :
    complaintGround violation suspicion = true ↔ violation = true ∨ suspicion = true := by
  simp [complaintGround]

example : complaintGround false true = true := rfl
example : complaintGround true false = true := rfl
example : complaintGround false false = false := rfl

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区生活饮用水卫生监督管理条例»
