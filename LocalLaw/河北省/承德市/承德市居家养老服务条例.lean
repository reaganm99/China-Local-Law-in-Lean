import Std

/- 《承德市居家养老服务条例》
承德市人民代表大会常务委员会 · 索引公布日 2024-06-05，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
-/

namespace LocalLaw.«河北省».«承德市».«承德市居家养老服务条例»

/- 原文
第十条　市、县（市、区）人民政府民政部门应当会同自然资源和规划等部门科学编制养老服务设施专项规划，专项规划经本级人民政府批准，纳入国土空间总体规划。
居家养老服务设施应当符合相关公共设施配套标准和设计规范，满足无障碍设施建设、环境保护、消防安全、卫生防疫、食品安全等要求。
-/

/- 养老服务设施专项规划。专项规划由民政部门会同有关部门编制，经本级政府批准后纳入国土空间总体规划。 -/
def planningProcess (jointlyPrepared approved included : Bool) : Bool :=
  jointlyPrepared && approved && included

theorem approvedPlanStillNeedsInclusion (jointlyPrepared : Bool) :
    planningProcess jointlyPrepared true false = false := by
  cases jointlyPrepared <;> decide

example : planningProcess true true true = true := by decide
example : planningProcess true false true = false := by decide

/- 原文
第十八条　卫生健康、医疗保障主管部门应当完善社区（村）用药、医保报销政策，保障基层医疗卫生服务机构药物供应，为老年人在社区（村）治疗常见病、慢性病用药、家庭医生配药及医疗费用结算提供方便。
医疗保障主管部门应当建立完善长期护理保险制度。鼓励保险机构开发商业性护理保险产品，为参保老年人长期照护提供服务保障。
-/

/- 长期护理保障的行政与商业安排。医保主管部门应当建立完善长期护理保险制度，并鼓励保险机构开发商业护理保险。 -/
def careInsuranceDutyMet (systemEstablished systemImproved _commercialProduct : Bool) : Bool :=
  systemEstablished && systemImproved

theorem commercialProductDoesNotReplaceSystem (commercialProduct : Bool) :
    careInsuranceDutyMet false true commercialProduct = false := by rfl

example : careInsuranceDutyMet true true false = true := by decide
example : careInsuranceDutyMet true false true = false := by decide

end LocalLaw.«河北省».«承德市».«承德市居家养老服务条例»
