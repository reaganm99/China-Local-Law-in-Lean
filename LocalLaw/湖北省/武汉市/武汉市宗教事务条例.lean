import Std

/- 《武汉市宗教事务条例》
武汉市人民代表大会常务委员会 · 索引公布日 2010-12-26
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市宗教事务条例»

/- 原文
第三十一条　宗教团体、宗教活动场所可以依法兴办社会公益事业，所获收益以及其他合法收入应当纳入财务、会计管理，用于与其宗旨相符的活动以及社会公益事业。
-/

/- 宗教公益事业收入管理用途。宗教团体和场所可依法兴办公益事业，合法收入纳入财会并用于宗旨活动或公益事业 -/
def religiousCharityRevenueRestrictions (religiousGroup religiousVenue lawfulRevenue includedInFinancialAccounting missionConsistentActivity charitableWork : Bool) : Bool :=
  (religiousGroup || religiousVenue) && lawfulRevenue && includedInFinancialAccounting && (missionConsistentActivity || charitableWork)

theorem religiousCharityRevenueRestrictionsBoundary :
    religiousCharityRevenueRestrictions true true true true true true = true ∧ religiousCharityRevenueRestrictions true true true false true true = false := by decide

example : religiousCharityRevenueRestrictions true true true true true true = true := by decide
example : religiousCharityRevenueRestrictions true true true false true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市宗教事务条例»
