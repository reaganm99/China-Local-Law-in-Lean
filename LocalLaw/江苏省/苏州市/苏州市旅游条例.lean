import Std

/- 《苏州市旅游条例》
苏州市人民代表大会常务委员会 · 索引公布日 2018-11-28，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市旅游条例»

/- 原文
第二十五条　旅行社组织、接待旅游者，不得指定具体购物场所，不得诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目。
-/

/- 旅行社组织、接待旅游者。旅行社在组织或接待旅游者时不得指定具体购物场所，也不得用诱导、欺骗、强迫或变相强迫方式使旅游者购物或参加另行付费旅游项目 -/
inductive TouristActivity where
  | shopping | separatelyPaidTourism | other

inductive TouristInfluence where
  | inducement | deception | coercion | disguisedCoercion | other

def travelAgencyConductProhibited (organizingOrReceiving specifiedShop : Bool)
    (activity : TouristActivity) (influence : TouristInfluence) : Bool :=
  organizingOrReceiving &&
    (specifiedShop ||
      ((match activity with
        | .shopping | .separatelyPaidTourism => true
        | .other => false) &&
       (match influence with
        | .inducement | .deception | .coercion | .disguisedCoercion => true
        | .other => false)))

theorem specifiedShopTriggersProhibition (activity : TouristActivity) (influence : TouristInfluence) :
    travelAgencyConductProhibited true true activity influence = true := rfl

example : travelAgencyConductProhibited true false .separatelyPaidTourism .deception = true := rfl
example : travelAgencyConductProhibited true false .shopping .other = false := rfl

/- 原文
第二十八条　未取得旅行社业务经营许可的单位和个人，不得利用网络社交工具、行业组织、学会、车友会、驴友会、俱乐部等形式，从事旅游经营业务。
-/

/- 无经营许可利用列举形式经营。未取得旅行社业务经营许可的单位和个人不得利用条文列举等形式从事旅游经营业务 -/
inductive TourismBusinessChannel where
  | socialNetworkingTool | industryOrganization | academicSociety | motoristsClub
  | hikingClub | club | otherComparableForm

def unlicensedTourismBusinessProhibited (hasLicense conductsTourismBusiness : Bool)
    (channel : Option TourismBusinessChannel) : Bool :=
  !hasLicense && conductsTourismBusiness && channel.isSome

theorem unlicensedSocialNetworkTourism_iff (licensed operating : Bool) :
    unlicensedTourismBusinessProhibited licensed operating (some .socialNetworkingTool) = true ↔
      licensed = false ∧ operating = true := by
  cases licensed <;> cases operating <;> decide

example : unlicensedTourismBusinessProhibited false true (some .hikingClub) = true := rfl
example : unlicensedTourismBusinessProhibited true true (some .club) = false := rfl
example : unlicensedTourismBusinessProhibited false false (some .socialNetworkingTool) = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市旅游条例»
