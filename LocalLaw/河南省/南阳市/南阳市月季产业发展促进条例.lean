import Std

/- 《南阳市月季产业发展促进条例》
南阳市人民代表大会常务委员会 · 索引公布日 2026-08-28，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d26633b573fd
-/

namespace LocalLaw.«河南省».«南阳市».«南阳市月季产业发展促进条例»

/- 原文
第七条　市、县（市）、区林业主管部门应当加强月季种质资源保护，做好种质资源的普查、整理、鉴定、保存和利用等工作。
市林业主管部门应当运用月季国家林业和草原局重点实验室、南阳市月季国家林木种质资源库等平台，创新月季种质资源利用，推动南阳月季产业升级。
-/

/- 市县区林业主管部门的月季种质资源管理。对普查、整理、鉴定、保存和利用工作建模 -/
def roseResourceDuties (survey catalog identify preserve use : Bool) : Bool :=
  survey && catalog && identify && preserve && use

theorem roseResourceSurveyAndPreservation (survey catalog identify preserve use : Bool)
    (h : roseResourceDuties survey catalog identify preserve use = true) :
    survey = true ∧ preserve = true := by
  cases survey <;> cases catalog <;> cases identify <;> cases preserve <;> cases use <;>
    simp_all [roseResourceDuties]

def municipalRosePlatformDuty (usesPlatforms promotesNewUses promotesUpgrade : Bool) : Bool :=
  usesPlatforms && promotesNewUses && promotesUpgrade

example : roseResourceDuties true true true true true = true := by decide
example : roseResourceDuties true true true false true = false := by decide
example : municipalRosePlatformDuty true true true = true := by decide
example : municipalRosePlatformDuty false true true = false := by decide

end LocalLaw.«河南省».«南阳市».«南阳市月季产业发展促进条例»
