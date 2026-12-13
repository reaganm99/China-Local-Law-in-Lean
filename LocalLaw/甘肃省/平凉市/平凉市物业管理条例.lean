import Std

/- 《平凉市物业管理条例》
平凉市人民代表大会常务委员会 · 索引公布日 2023-09-01，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ad969d2973a25
-/

namespace LocalLaw.«甘肃省».«平凉市».«平凉市物业管理条例»

/- 原文
第三十一条　物业服务人应当按照物业服务合同约定，制定安全事故应急预案，接受相关行政主管部门的监督指导，建立完善安全技术监控设施、设备，做好物业管理区域内的安全防范工作。
物业服务人应当对物业管理区域的人行道、消防设施、燃气管道、地下停车场、化粪池、窨井、电梯、楼道等重点部位进行经常性检查，及时处理隐患，发生突发事件时，应当立即启动应急预案进行处置，并向有关主管部门报告。
-/

/- 监督指导与突发事件报告义务。物业服务人应接受相关行政主管部门的监督指导。物业管理区域发生突发事件时，物业服务人应向有关主管部门报告。 -/
def compliesWithOversightAndReporting
    (acceptsOversightGuidance emergencyOccurred reportsToCompetentAuthority : Bool) : Bool :=
  acceptsOversightGuidance && (!emergencyOccurred || reportsToCompetentAuthority)

theorem compliesWithOversightAndReporting_duringEmergency
    (acceptsOversightGuidance reportsToCompetentAuthority : Bool) :
    compliesWithOversightAndReporting acceptsOversightGuidance true reportsToCompetentAuthority = true ↔
      acceptsOversightGuidance = true ∧ reportsToCompetentAuthority = true := by
  cases acceptsOversightGuidance <;> cases reportsToCompetentAuthority <;>
    simp [compliesWithOversightAndReporting]

example : compliesWithOversightAndReporting true true true = true := by decide
example : compliesWithOversightAndReporting true true false = false := by decide
example : compliesWithOversightAndReporting false false false = false := by decide
example : compliesWithOversightAndReporting true false false = true := by decide

end LocalLaw.«甘肃省».«平凉市».«平凉市物业管理条例»
