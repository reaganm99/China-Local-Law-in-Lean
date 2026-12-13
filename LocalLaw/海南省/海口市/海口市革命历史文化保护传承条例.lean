import Std

/- 《海口市革命历史文化保护传承条例》
海口市人民代表大会常务委员会 · 索引公布日 2025-04-07，施行日 2025-05-10
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
-/

namespace LocalLaw.«海南省».«海口市».«海口市革命历史文化保护传承条例»

/- 原文
第九条　市、区人民政府可以根据革命历史文化遗存保护利用需要，在自愿、平等协商的基础上通过接受捐赠、划转、购买、交换、租赁等方式取得非国有革命历史文化遗存所有权或者使用权。
-/

/- 市、区人民政府取得非国有革命历史文化遗存权利。以保护利用需要及自愿、平等协商为条件，可以取得所有权或使用权。取得方式的例示不作穷尽。 -/
inductive AcquisitionAuthority where
  | cityGovernment | districtGovernment | other

def canAcquireRemnant (authority : AcquisitionAuthority)
    (nonStateOwned protectionOrUseNeed voluntary equalNegotiation : Bool) : Bool :=
  match authority with
  | .cityGovernment | .districtGovernment =>
    nonStateOwned && protectionOrUseNeed && voluntary && equalNegotiation
  | .other => false

theorem acquisition_blocked_without_equal_negotiation
    (authority : AcquisitionAuthority) (need voluntary : Bool) :
    canAcquireRemnant authority true need voluntary false = false := by
  cases authority <;> simp [canAcquireRemnant]

example : canAcquireRemnant .districtGovernment true true true true = true := rfl
example : canAcquireRemnant .cityGovernment true true false true = false := rfl

end LocalLaw.«海南省».«海口市».«海口市革命历史文化保护传承条例»
