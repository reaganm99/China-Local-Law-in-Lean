import Std

/- 《池州市九华黄精产业发展条例》
池州市人民代表大会常务委员会 · 索引公布日 2025-07-23，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e5f116a30a8
-/

namespace LocalLaw.«安徽省».«池州市».«池州市九华黄精产业发展条例»

/- 原文
第七条　市和县区人民政府、九华山风景区管委会应当加强九华黄精种质资源的保护、开发和利用。
农业农村、林业等部门应当做好九华黄精优质种苗的培育、繁殖和推广等工作；定期组织开展九华黄精资源调查，根据实际情况建立天然生长的九华黄精保护点或者设立保护标志等进行保护。
-/

/- 九华黄精资源行政保护。市、县区政府及九华山风景区管委会加强种质资源保护、开发和利用。农业农村、林业等部门定期组织资源调查，并结合实际采取保护点、保护标志等措施。 -/
def resourceProtectionDutiesMet (protect develop use periodicSurvey measuresNeeded
    protectionSite protectionSign otherProtection : Bool) : Bool :=
  protect && develop && use && periodicSurvey &&
    (!measuresNeeded || protectionSite || protectionSign || otherProtection)

theorem resourceProtection_requiresSurvey (sign other : Bool) :
    resourceProtectionDutiesMet true true true false true true sign other = false := by
  rfl

example : resourceProtectionDutiesMet true true true true true false true false = true := by decide
example : resourceProtectionDutiesMet true true true true true false false false = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市九华黄精产业发展条例»
