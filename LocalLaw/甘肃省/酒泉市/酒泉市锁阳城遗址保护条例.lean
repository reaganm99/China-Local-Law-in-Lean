import Std

/- 《酒泉市锁阳城遗址保护条例》
酒泉市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
-/

namespace LocalLaw.«甘肃省».«酒泉市».«酒泉市锁阳城遗址保护条例»

/- 原文
第十一条　锁阳城遗址的抢险加固工程、修缮工程、保护性设施工程、安全技术防范工程和监测工程等重大保护工程，应当编制专项技术方案并经过专家论证后，由锁阳城遗址文物保护管理机构向上级文物行政部门申请，依照国家有关规定审核批准。
-/

/- 重大保护工程的申请程序。管理机构向上级文物行政部门申请前须已编制专项方案并完成专家论证 -/
def majorHeritageApplicationPrerequisites (specialPlan expertReview : Bool) : Bool :=
  specialPlan && expertReview

theorem heritageApplicationNeedsExpertReview (specialPlan : Bool) :
    majorHeritageApplicationPrerequisites specialPlan false = false := by
  cases specialPlan <;> rfl

example : majorHeritageApplicationPrerequisites true true = true := by decide
example : majorHeritageApplicationPrerequisites true false = false := by decide

/- 原文
第十八条　在锁阳城遗址保护范围内不得进行文物保护工程以外的其他建设工程或者爆破、钻探、挖掘等作业；因特殊情况需要进行的，必须保证锁阳城遗址的安全，并依法办理审批手续。
-/

/- 保护范围内文物保护工程以外的其他建设工程。特殊情形、遗址安全保障和依法审批是建设工程适用例外的条件 -/
def heritageConstructionException (inProtectedArea otherConstruction specialNeed siteSafety approved : Bool) : Bool :=
  inProtectedArea && otherConstruction && specialNeed && siteSafety && approved

theorem heritageConstructionExceptionNeedsApproval (area construction need safety : Bool) :
    heritageConstructionException area construction need safety false = false := by
  simp [heritageConstructionException]

example : heritageConstructionException true true true true true = true := by decide
example : heritageConstructionException true true false true true = false := by decide

end LocalLaw.«甘肃省».«酒泉市».«酒泉市锁阳城遗址保护条例»
