import Std

/- 《济宁市古树名木保护条例》
国家库镜像公布日 2019-06-05，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac552dbd2ab0
古树名木主管部门每年至少组织一次古树名木检查。
-/

namespace LocalLaw.«山东省».«济宁市».«古树名木检查»

/- 原文 · 第十六条（全文）
第十六条　古树名木主管部门应当加强对古树名木养护技术规范的宣传和培训，指导养护人按照养护技术规范对古树名木进行养护，无偿提供技术服务。
古树名木主管部门应当加强对日常养护工作的巡查和监督检查，实行定期监测，组织对古树名木的专业养护和管理，对古树名木每年至少组织一次检查，发现病虫害或者其他生长异常情况时，应当及时救治和复壮。
-/

/-- 以一年为周期，仅统计对同一适用对象符合本条要求的次数。 -/
def meetsMinimum (count : Nat) : Prop := 1 ≤ count

def shortfall (count : Nat) : Nat := 1 - count

theorem enough_after_adding (done extra : Nat) :
    meetsMinimum (done + extra) ↔ shortfall done ≤ extra := by
  unfold meetsMinimum shortfall
  omega

example : shortfall 0 = 1 := by decide
example : ¬ meetsMinimum 0 := by unfold meetsMinimum; decide
example : meetsMinimum 1 := by unfold meetsMinimum; decide
example : shortfall 2 = 0 := by decide

end LocalLaw.«山东省».«济宁市».«古树名木检查»
