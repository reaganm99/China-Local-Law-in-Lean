import Std

/- 《鄂尔多斯市养老服务条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-10-14
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市养老服务条例»

/- 原文
第三十四条　养老机构暂停或者终止服务的，应当于暂停或者终止服务六十日前，向备案的民政部门提交老年人安置方案，书面告知老年人及其代理人，并向社会公告。
-/

/- 养老机构暂停、终止服务。暂停或终止服务时，须至少提前六十日提交安置方案、书面告知并公告。 -/
def serviceChangeComplies (changesService : Bool) (daysBefore : Nat)
    (filedPlan notifiedSenior notifiedRepresentative announced : Bool) : Bool :=
  !changesService || (decide (60 ≤ daysBefore) && filedPlan && notifiedSenior && notifiedRepresentative && announced)

theorem noticeTooLate (daysBefore : Nat) (late : daysBefore < 60)
    (filedPlan notifiedSenior notifiedRepresentative announced : Bool) :
    serviceChangeComplies true daysBefore filedPlan notifiedSenior notifiedRepresentative announced = false := by
  simp [serviceChangeComplies, Nat.not_le_of_lt late]

example : serviceChangeComplies true 60 true true true true = true := by decide
example : serviceChangeComplies true 60 true true false true = false := by decide

/- 原文
第五十五条　市、旗区人民政府有关部门应当监测和分析养老服务领域非法集资、诈骗、非法泄露老年人信息等违法行为的有关情况，加强风险提示。
-/

/- 养老服务领域违法风险。有关部门对相关违法情况进行监测、分析，并加强风险提示。 -/
def riskDutiesMet (monitored analyzed warned : Bool) : Bool :=
  monitored && analyzed && warned

theorem analysisRequired (monitored warned : Bool) :
    riskDutiesMet monitored false warned = false := by
  simp [riskDutiesMet]

example : riskDutiesMet true true true = true := by decide
example : riskDutiesMet true true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市养老服务条例»
