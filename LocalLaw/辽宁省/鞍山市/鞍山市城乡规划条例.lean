import Std

/- 《鞍山市城乡规划条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2014-05-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市城乡规划条例»

/- 原文
第四十二条　未经规划条件核实或者经核实不符合规划条件的建设工程，建设单位（个人）不得组织竣工验收和投入使用，建设主管部门和其他有关部门不得办理竣工验收备案，房产管理部门不得办理房屋产权登记手续。
-/

/- 建设工程的规划核实。未经规划条件核实，或者经核实不符合规划条件，触发本条所列限制。 -/
inductive PlanningVerification where
  | unverified | nonconforming | conforming

def barsCompletionAndRegistration : PlanningVerification → Bool
  | .unverified | .nonconforming => true
  | .conforming => false

theorem conforming_verification_avoids_bar (status : PlanningVerification)
    (h : status = .conforming) : barsCompletionAndRegistration status = false := by
  subst status
  rfl

example : barsCompletionAndRegistration .unverified = true := by rfl
example : barsCompletionAndRegistration .nonconforming = true := by rfl
example : barsCompletionAndRegistration .conforming = false := by rfl

end LocalLaw.«辽宁省».«鞍山市».«鞍山市城乡规划条例»
