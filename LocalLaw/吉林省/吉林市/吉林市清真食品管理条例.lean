import Std

/- 《吉林市清真食品管理条例》
吉林市人民代表大会常务委员会 · 索引公布日 2002-06-11
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826028d6879
-/

namespace LocalLaw.«吉林省».«吉林市».«吉林市清真食品管理条例»

/- 原文
第七条　申请开办清真饮食服务企业和食品生产、经营企业， 应到当地民族事务主管部门核准资格，领取民族事务主管部门统一核发的清真标识，并到工商、税务等行政管理部门办理有关证照后，方可营业。
-/

/- 开办清真食品企业。须取得当地民族事务主管部门资格核准和统一标识，并办理有关证照后营业。 -/
def mayOpenHalalBusiness (qualified officialMark relevantLicenses : Bool) : Bool :=
  qualified && officialMark && relevantLicenses

theorem requiresUnifiedMark (qualified licenses : Bool) :
    mayOpenHalalBusiness qualified false licenses = false := by
  cases qualified <;> cases licenses <;> rfl

example : mayOpenHalalBusiness true true true = true := by decide
example : mayOpenHalalBusiness true true false = false := by decide

/- 原文
第八条　已经开办的清真饮食服务企业和食品生产、经营企业，在出租、出兑、出售或者发生其他形式转让 时，未改变清真性质的应重新核准资格，改变清真性质的必须交回清真标识。
禁止出租、伪造、买卖、借用清真标识，经营非清真食品的不得使用清真标识。
-/

/- 转让及标识管理。已开办企业转让时，清真性质未改变须重新核准，改变须交回标识。禁止出租、伪造、买卖、借用标识和将其用于经营非清真食品。 -/
def halalTransferDuties (alreadyOpen transferred retainedHalal : Bool) : Bool × Bool :=
  (alreadyOpen && transferred && retainedHalal, alreadyOpen && transferred && !retainedHalal)

def prohibitedMarkConduct (rented forged traded borrowed usedForNonHalal : Bool) : Bool :=
  rented || forged || traded || borrowed || usedForNonHalal

theorem transferChangeRequiresReturn : halalTransferDuties true true false = (false, true) := by rfl

example : halalTransferDuties true true true = (true, false) := by decide
example : halalTransferDuties true false false = (false, false) := by decide
example : prohibitedMarkConduct false false false false true = true := by decide
example : prohibitedMarkConduct false false false false false = false := by decide

end LocalLaw.«吉林省».«吉林市».«吉林市清真食品管理条例»
