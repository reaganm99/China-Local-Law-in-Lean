import Std

/- 《江门市海上丝绸之路史迹保护条例》
江门市人民代表大会常务委员会 · 索引公布日 2019-02-11，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
-/

namespace LocalLaw.«广东省».«江门市».«江门市海上丝绸之路史迹保护条例»

/- 原文
第十四条　在已核定公布为文物保护单位的海丝史迹遗产区或者保护范围内，不得进行与海丝史迹保护无关的建设工程或者爆破、钻探、挖掘等作业，因特殊情况需要进行前述作业的，应当依法报请批准。
-/

/- 核定公布为文物保护单位的海丝史迹遗产区或保护范围内的特殊情况报批。因特殊情况需要实施本条所限制的活动的，应依法报请批准。 -/
def heritageApprovalRequired
    (publishedProtectedArea restrictedActivity specialNeed : Bool) : Bool :=
  publishedProtectedArea && restrictedActivity && specialNeed

theorem specialNeedRequiresApproval (publishedProtectedArea restrictedActivity : Bool) :
    heritageApprovalRequired publishedProtectedArea restrictedActivity true =
      (publishedProtectedArea && restrictedActivity) := by
  cases publishedProtectedArea <;> cases restrictedActivity <;> decide

example : heritageApprovalRequired true true true = true := by decide
example : heritageApprovalRequired false true true = false := by decide
example : heritageApprovalRequired true false true = false := by decide

end LocalLaw.«广东省».«江门市».«江门市海上丝绸之路史迹保护条例»
