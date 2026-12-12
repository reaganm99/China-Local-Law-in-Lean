import Std

/- 《湖州市市容和环境卫生管理条例》
湖州市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市市容和环境卫生管理条例»

/- 原文
第八条　各级人民政府对在市容和环境卫生管理工作中取得突出成绩的单位和个人，应当给予表扬、奖励。
对违反市容和环境卫生管理法律、法规行为的举报，经查证属实的，市、区县人民政府相关主管部门应当给予举报人表扬或者奖励，并对其个人信息予以保密。
-/

/- 第二款举报人权益。查证属实触发表扬或奖励及个人信息保密义务。 -/
def verifiedReportHandled (verified commended rewarded confidential : Bool) : Bool :=
  !verified || ((commended || rewarded) && confidential)

theorem verifiedReportNeedsConfidentiality (commended rewarded : Bool) :
    verifiedReportHandled true commended rewarded false = false := by
  cases commended <;> cases rewarded <;> decide

example : verifiedReportHandled true false true true = true := by decide
example : verifiedReportHandled true false false true = false := by decide

/- 原文
第十三条　住宅小区内规划用于停放汽车的车库（位）应当首先满足业主的停车需要。车库（位）的归属，由当事人通过出售、附赠或者出租等方式约定。
新建住宅小区竣工交付满两年尚有未出售、附赠的车库（位）的，建设单位应当向本小区业主公布车库（位）的空置情况，本小区业主要求承租的，建设单位不得以只售（赠）不租为由拒绝出租。
-/

/- 第二款车库（位）承租权益。新建住宅小区竣工交付满两年且有未售赠车库（位），业主提出承租时，不得以只售赠不租为由拒租。 -/
def refusalBarApplies (yearsAfterDelivery : Nat)
    (newEstate unsoldOrUngiftedGarage ownerRequestedLease : Bool) : Bool :=
  decide (2 ≤ yearsAfterDelivery) && newEstate &&
    unsoldOrUngiftedGarage && ownerRequestedLease

theorem twoYearsTriggersRentalProtection :
    refusalBarApplies 2 true true true = true := by decide

example : refusalBarApplies 3 true true true = true := by decide
example : refusalBarApplies 1 true true true = false := by decide
example : refusalBarApplies 2 true true false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市市容和环境卫生管理条例»
