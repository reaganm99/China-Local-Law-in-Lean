import Std

/- 《青岛市产业工人队伍建设促进条例》
青岛市人民代表大会常务委员会 · 索引公布日 2026-01-25，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fed162135bc
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市产业工人队伍建设促进条例»

/- 原文
第三十五条　产业工人依法参加和组织工会，通过职工代表大会、职工大会以及其他形式参与所在企业的民主选举、民主协商、民主决策、民主管理和民主监督。
-/

/- 全文。产业工人依法组织工会，通过职代会等参与企业民主管理。 -/
def industrialWorkerParticipation35 (industrialWorker lawfulParticipation union employeeCongress employeeAssembly alternateForm democraticCompanyAffair : Bool) : Bool := industrialWorker && lawfulParticipation && (union || employeeCongress || employeeAssembly || alternateForm) && democraticCompanyAffair
theorem industrialWorkerParticipation35Positive : industrialWorkerParticipation35 true true false true false false true = true := rfl
example : industrialWorkerParticipation35 true true false true false false true = true := rfl
example : industrialWorkerParticipation35 false true false true false false true = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市产业工人队伍建设促进条例»
