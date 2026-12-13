import Std

/- 《南昌市城市地下管线管理条例》
南昌市人民代表大会常务委员会 · 索引公布日 2026-04-03，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市城市地下管线管理条例»

/- 原文
第二十一条　地下管线工程开工前，建设单位应当在开工之日七日前向沿线居民公告施工计划、工期、绕行路线和临时供水、供气方案等，并要求施工单位合理安排作业时间，降低施工对居民生活的影响，因发生灾害或者紧急事故除外。
-/

/- 开工公告提前量与突发例外。地下管线工程开工至少七日前公告沿线居民，灾害或紧急事故除外 -/
def pipelineNoticeDue (pipelineProject disaster emergency : Bool) : Bool :=
  pipelineProject && !(disaster || emergency)

def pipelineNoticeTimely (daysBeforeStart : Nat) : Bool := decide (7 ≤ daysBeforeStart)

theorem pipelineNoticeSevenDays :
    pipelineNoticeTimely 7 = true ∧ pipelineNoticeTimely 6 = false := by decide

example : pipelineNoticeDue true false false = true := by decide
example : pipelineNoticeDue true true false = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市城市地下管线管理条例»
