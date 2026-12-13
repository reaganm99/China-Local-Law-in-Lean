import Std

/- 《鞍山市城市房产管理条例》
鞍山市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127fa61f03b2a
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市城市房产管理条例»

/- 原文
第十六条　承租公有住宅房屋，承租人在租赁期限内外迁或死亡，其共同居住两年以上的家庭成员有本市常住户口，在不超过本人住房限额标准的情况下，根据相应的政策，可以申请办理更名手续。
-/

/- 公有住宅承租人更名申请。承租期内原承租人外迁或死亡时，共同居住满两年、有本市常住户口、未超过本人住房限额且符合相应政策的家庭成员可申请更名。 -/
def canRequestPublicHousingRename (publicHome withinLease movedOut deceased familyMember : Bool)
    (yearsTogether : Nat) (localRegistration withinHousingLimit policyAllows : Bool) : Bool :=
  publicHome && withinLease && (movedOut || deceased) && familyMember &&
    decide (2 ≤ yearsTogether) && localRegistration && withinHousingLimit && policyAllows

theorem less_than_two_years_blocks_renaming
    (years : Nat) (h : years < 2) (registration limit policy : Bool) :
    canRequestPublicHousingRename true true false true true years registration limit policy =
      false := by
  simp [canRequestPublicHousingRename, Nat.not_le.mpr h]

example : canRequestPublicHousingRename true true false true true 2 true true true = true := by decide
example : canRequestPublicHousingRename true true true false true 1 true true true = false := by decide

/- 原文
第二十一条　凡商品住房和公有住房出售后都应当建立"住宅共用部位、共用设施设备维修基金"。
"住宅共用部位、共用设施设备维修基金"专项用于住宅共用部位、共用设施设备保修期满后的大修、更新、改造。
-/

/- 住宅维修基金专项用途。商品住房和公有住房出售后建立维修基金，专项用于共用部位或共用设施设备保修期满后的大修、更新、改造。 -/
inductive CommonRepairWork where
  | majorOverhaul | renewal | renovation | routineRepair

def eligibleFundUse (sharedPart sharedEquipment warrantyExpired : Bool)
    (work : CommonRepairWork) : Bool :=
  (sharedPart || sharedEquipment) && warrantyExpired &&
    (match work with
     | .majorOverhaul | .renewal | .renovation => true
     | .routineRepair => false)

theorem warranty_must_expire_before_fund_use (part equipment : Bool) (work : CommonRepairWork) :
    eligibleFundUse part equipment false work = false := by
  simp [eligibleFundUse]

example : eligibleFundUse false true true .renewal = true := by decide
example : eligibleFundUse true false true .routineRepair = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市城市房产管理条例»
