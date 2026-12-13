import Std

/- 《宝鸡市城市公共交通条例》
宝鸡市人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
-/

namespace LocalLaw.«陕西省».«宝鸡市».«宝鸡市城市公共交通条例»

/- 原文
第七条　加强绿色出行宣传，鼓励、引导公众优先选择公共交通作为机动化出行方式。
-/

/- 绿色出行宣传的鼓励方向。鼓励公众优先选择公共交通作为机动化出行方式。 -/
inductive TravelMode where
  | publicTransit | privateMotorVehicle | walking
def encouragedPriority (motorized : Bool) (mode : TravelMode) : Bool :=
  motorized && (match mode with | .publicTransit => true | _ => false)
theorem transitPriorityForMotorizedTrips : encouragedPriority true .publicTransit = true := by decide
example : encouragedPriority true .privateMotorVehicle = false := by decide
example : encouragedPriority false .walking = false := by decide

/- 原文
第十二条　市自然资源和规划部门在审批应当进行交通影响评价的项目前，应当要求建设单位组织开展交通影响评价，并报公安交通管理部门进行审查，交通影响评价报告的审查意见作为规划管理决策的重要依据。
-/

/- 交通影响评价项目审批前程序。审批应评价项目之前，应要求建设单位组织评价并报公安交通管理部门审查。 -/
def trafficReviewProcedure (required organized submitted : Bool) : Bool :=
  !required || (organized && submitted)
theorem assessmentAloneIsInsufficient : trafficReviewProcedure true true false = false := by decide
example : trafficReviewProcedure true true true = true := by decide
example : trafficReviewProcedure false false false = true := by decide

/- 原文
第二十二条　城市公共交通企业不得擅自变更运营线路、停靠站点、运营时间或者中断运营服务；因特殊原因需要临时变更运营线路、停靠站点、运营时间或者暂时中断运营服务的，除发生突发事件或者为保障运营安全等采取紧急措施外，应当提前向社会公告，并向市交通运输主管部门报告。
-/

/- 临时运营调整的公告与报告。因特殊原因临时调整运营且不适用紧急例外，应当提前公告并报告。 -/
def temporaryChangeProcedure (special emergency advanceNotice reported : Bool) : Bool :=
  !(special && !emergency) || (advanceNotice && reported)
theorem noticeAloneIsInsufficient : temporaryChangeProcedure true false true false = false := by decide
example : temporaryChangeProcedure true false true true = true := by decide
example : temporaryChangeProcedure true true false false = true := by decide

/- 原文
第四十条　市交通运输、公安、教育、应急管理等部门，城市公共交通企业以及社区、学校、新闻媒体等相关单位，应当加强安全乘车和应急知识的宣传教育。
-/

/- 安全乘车与应急知识宣传教育。列举的部门、企业和相关单位应加强安全乘车和应急知识宣传教育。 -/
def educationCompliance (responsible safeRiding emergencyKnowledge : Bool) : Bool :=
  !responsible || (safeRiding && emergencyKnowledge)
theorem bothEducationTopicsRequired : educationCompliance true true false = false := by decide
example : educationCompliance true true true = true := by decide
example : educationCompliance false false false = true := by decide

end LocalLaw.«陕西省».«宝鸡市».«宝鸡市城市公共交通条例»
