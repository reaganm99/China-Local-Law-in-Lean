import Std

/- 《三门峡市仰韶文化遗址保护条例》
三门峡市人民代表大会常务委员会 · 索引公布日 2023-10-18，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
-/

namespace LocalLaw.«河南省».«三门峡市».«三门峡市仰韶文化遗址保护条例»

/- 原文
第十八条　在仰韶文化遗址保护范围内禁止进行与遗址保护无关的建设工程或者爆破、钻探、挖掘等作业。因特殊情况确需开展上述作业的，应当依法履行报批手续。
-/

/- 保护范围内的相关工程及作业。以是否在保护范围内、是否属于条文所列作业及是否因特殊情况确需开展，区分一般禁止与依法报批的情形。 -/
inductive WorkRestriction where
  | outsideArticleRule
  | prohibited
  | approvalProcedureRequired
  deriving DecidableEq

def workRestriction (inProtectedArea listedWork speciallyNecessary : Bool) :
    WorkRestriction :=
  if inProtectedArea && listedWork then
    if speciallyNecessary then .approvalProcedureRequired else .prohibited
  else .outsideArticleRule

theorem necessarySpecialWorkRequiresApproval :
    workRestriction true true true = .approvalProcedureRequired := by decide

example : workRestriction true true false = .prohibited := by decide
example : workRestriction false true true = .outsideArticleRule := by decide

end LocalLaw.«河南省».«三门峡市».«三门峡市仰韶文化遗址保护条例»
