import Std

/- 《上海市乡村振兴促进条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-08-27，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818185c0be490185c447276a0f71
-/

namespace LocalLaw.«上海市».«上海市乡村振兴促进条例»

/- 原文
第五十六条　本市鼓励农村集体经济组织参与农村中小型项目。在同等条件下，可以优先安排具备条件的农村集体经济组织实施农村生产生活基础设施建设项目和乡村公益性服务项目，国家和本市另有规定的除外。
-/

/- 第二句，具备条件的农村集体经济组织的项目优先安排。在同等条件下，具备条件的农村集体经济组织实施所列两类项目之一，且国家和本市均无另行规定时，可以优先安排。 -/
def ruralProjectPriority (sameConditions qualified infrastructure publicService
    nationalOther localOther : Bool) : Bool :=
  sameConditions && qualified && (infrastructure || publicService) &&
    !(nationalOther || localOther)

theorem priorityBlockedByOtherRule (nationalOther localOther : Bool)
    (h : nationalOther || localOther = true) :
    ruralProjectPriority true true true false nationalOther localOther = false := by
  cases nationalOther <;> cases localOther <;> simp_all [ruralProjectPriority]

example : ruralProjectPriority true true false true false false = true := by decide
example : ruralProjectPriority false true true false false false = false := by decide
example : ruralProjectPriority true true false true false true = false := by decide

end LocalLaw.«上海市».«上海市乡村振兴促进条例»
