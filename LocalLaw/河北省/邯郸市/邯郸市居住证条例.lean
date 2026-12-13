import Std

/- 《邯郸市居住证条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d9081a9ed6948
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市居住证条例»

/- 原文
第十条　在本市市区居住，具有下列情形之一的，本人及其共同居住生活的配偶、子女、夫妻双方父母等，可以在居住地申请登记常住户口；不选择申请登记常住户口的，可以在居住地申领居住证。
（一）合法稳定就业；
（二）合法稳定住所；
（三）市人民政府规定的其他情况。
-/

/- 市区居民的户口登记与居住证选择。市区居住者满足三项之一时，本人及共同居住生活的相关家属可申请常住户口，未选择登记可申领居住证 -/
def urbanResidenceOptions (urban inCoveredHousehold stableJob stableHome
    otherCityCondition choosesRegistration : Bool) : Bool × Bool :=
  let eligible := urban && inCoveredHousehold && (stableJob || stableHome || otherCityCondition)
  (eligible, eligible && !choosesRegistration)

theorem choosingRegistrationClosesPermitBranch (urban household job home other : Bool) :
    (urbanResidenceOptions urban household job home other true).2 = false := by
  unfold urbanResidenceOptions
  simp

example : urbanResidenceOptions true true false true false false = (true, true) := rfl
example : urbanResidenceOptions true true true false false true = (true, false) := rfl
example : urbanResidenceOptions true true false false false false = (false, false) := rfl
example : urbanResidenceOptions true false true false false false = (false, false) := rfl

/- 原文
第二十九条　本市市区、县级市市区及下辖建制镇、县政府驻地镇及其他建制镇，应当以派出所或者社区为单位，在具有归属居委会的实体地址上，设立社区公共户口。
对符合申请登记常住户口条件，但无法在实际居住地址落户的迁入人员，可以在社区公共户口落户。
在社区公共户口落户的人员与其他具有本地常住户口人员享有同等权益。
-/

/- 社区公共户口的落户条件和同等权益。符合申请登记常住户口条件且无法在实际居住地址落户的迁入人员可在社区公共户口落户，落户人员享有同等权益 -/
def communityRegistrationOptions (movingIn qualifies actualAddressAvailable
    registeredInCommunity : Bool) : Bool × Bool :=
  (movingIn && qualifies && !actualAddressAvailable, registeredInCommunity)

theorem actualAddressLimitsCommunityRegistration (movingIn qualifies registered : Bool) :
    communityRegistrationOptions movingIn qualifies true registered = (false, registered) := by
  unfold communityRegistrationOptions
  simp

example : communityRegistrationOptions true true false false = (true, false) := rfl
example : communityRegistrationOptions true false false false = (false, false) := rfl
example : communityRegistrationOptions true true true false = (false, false) := rfl
example : communityRegistrationOptions true true false true = (true, true) := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市居住证条例»
