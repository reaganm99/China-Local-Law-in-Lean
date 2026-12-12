import Std

/- 《广西壮族自治区实施《中华人民共和国妇女权益保障法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840dc5c0061
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国妇女权益保障法》办法»

/- 原文
第十一条　女性占多数的单位，应当有女性管理人员。
居民委员会、村民委员会成员中，妇女应当有适当的名额。村民委员会选举中可以单独设立妇女委员岗位，专职专选。
-/

/- 单位女性管理人员配置。女性占多数的单位应当有女性管理人员。 -/
def womenManagersRequired (women others : Nat) : Bool :=
  decide (others < women)

theorem oneMoreWomanTriggersRequirement (others : Nat) :
    womenManagersRequired (others + 1) others = true := by
  simp [womenManagersRequired]

example : womenManagersRequired 6 5 = true := rfl
example : womenManagersRequired 5 5 = false := rfl

/- 原文
第三十六条　离婚时，房屋居住使用权或者承租权归男方享有，女方无房居住又无经济能力另行租房的，应当准予女方暂时居住或者由有经济能力的男方租房供其暂时居住，暂时居住时间不超过两年。男方提供住所确有困难但经济上有负担能力的，应当给予女方一次性经济帮助。
-/

/- 离婚时女方暂时居住安排。离婚时男方享有房屋居住使用权或承租权，且女方无房居住又无力另行租房的，应安排暂时居住，期限不超过两年。 -/
def temporaryHousingRequired
    (divorcing hisUseRight hisLease herHousing herCanRent : Bool) : Bool :=
  divorcing && (hisUseRight || hisLease) && !herHousing && !herCanRent

def temporaryHousingTermFits (months : Nat) : Bool :=
  decide (months ≤ 24)

theorem twentyFourMonthsWithinLimit : temporaryHousingTermFits 24 = true := rfl

example : temporaryHousingRequired true false true false false = true := rfl
example : temporaryHousingRequired true true false false true = false := rfl
example : temporaryHousingTermFits 25 = false := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国妇女权益保障法》办法»
