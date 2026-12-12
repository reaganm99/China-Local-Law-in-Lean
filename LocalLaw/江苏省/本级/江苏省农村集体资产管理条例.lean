import Std

/- 《江苏省农村集体资产管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
-/

namespace LocalLaw.«江苏省».«本级».«江苏省农村集体资产管理条例»

/- 原文
第三十七条　农村集体经济组织只能开设一个基本存款账户，用于办理日常转账结算和现金收付；除土地补偿费专门账户外，不得开设其他专用或者临时账户，禁止多头开户。
乡镇有关机构代理两个以上农村集体经济组织会计业务的，应当以农村集体经济组织为独立会计核算主体，分设银行账户。
-/

/- 基本存款账户与其他账户。基本账户至多一个，专用或临时账户仅建模土地补偿费专门账户例外。 -/
def accountsWithinLimits (basic otherSpecialOrTemporary : Nat) : Bool :=
  decide (basic ≤ 1) && decide (otherSpecialOrTemporary = 0)

theorem accountLimitsUnderBasicCap {basic other : Nat} (h : basic ≤ 1) :
    accountsWithinLimits basic other = true ↔ other = 0 := by
  simp [accountsWithinLimits, h]

example : accountsWithinLimits 1 0 = true := by decide
example : accountsWithinLimits 1 1 = false := by decide
example : accountsWithinLimits 2 0 = false := by decide

/- 原文
第四十五条　折股量化到农村集体经济组织成员的农村集体资产股份，作为成员参与集体收益分配的依据。
农村集体资产股份可以在本集体经济组织成员之间转让，也可以由本集体经济组织赎回，但不得向本集体经济组织成员之外的人员转让。
农村集体资产股份可以依法继承。本集体经济组织成员之外的人员通过继承取得股份的，不享有表决权，但章程另有规定的除外。
-/

/- 组织外继承人表决权。已依法继承股份的组织外人员，表决权受章程例外支配。 -/
def outsideHeirHasVotingRight (lawfullyInherited charterException : Bool) : Bool :=
  lawfullyInherited && charterException

theorem outsideHeirVotingException (charterException : Bool) :
    outsideHeirHasVotingRight true charterException = charterException := by
  rfl

example : outsideHeirHasVotingRight true true = true := by decide
example : outsideHeirHasVotingRight true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省农村集体资产管理条例»
