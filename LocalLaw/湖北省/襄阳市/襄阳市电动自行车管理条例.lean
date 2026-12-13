import Std

/- 《襄阳市电动自行车管理条例》
襄阳市人民代表大会常务委员会 · 索引公布日 2020-12-30，施行日 2021-06-01
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd0c5770026
-/

namespace LocalLaw.«湖北省».«襄阳市».«襄阳市电动自行车管理条例»

/- 原文
第十条　本条例施行前购买的符合强制性国家标准的电动自行车，应当自本条例施行之日起六个月内按照本条例第九条第二款规定申请登记。
本条例施行前购买的不符合强制性国家标准的电动自行车，应当自本条例施行之日起六个月内向公安机关申请过渡期登记，由公安机关参照本条例第九条第二款的规定登记，并发放登记证书、过渡期号牌和行驶证。过渡期限为三年，自本条例施行之日起算，期满后不得上道路行驶。
-/

/- 条例施行前购买的电动自行车。施行前购买的合标车辆应在六个月内申请普通登记，不合标车辆应在同一期限内申请过渡期登记。 -/
inductive RegistrationRoute where
  | standard | transitional
  deriving DecidableEq

def registrationRoute (purchasedBefore effectiveStandard : Bool) :
    Option (RegistrationRoute × Nat) :=
  if purchasedBefore then
    some (if effectiveStandard then .standard else .transitional, 6)
  else none

def roadUseBarredByExpiredTransition (purchasedBefore meetsStandard : Bool)
    (elapsedYears : Nat) : Bool :=
  purchasedBefore && !meetsStandard && decide (3 ≤ elapsedYears)

theorem expiredTransitionBarsRoadUse (years : Nat) (h : 3 ≤ years) :
    roadUseBarredByExpiredTransition true false years = true := by
  simp [roadUseBarredByExpiredTransition, h]

example : registrationRoute true true = some (.standard, 6) := by decide
example : registrationRoute true false = some (.transitional, 6) := by decide
example : registrationRoute false false = none := by decide
example : roadUseBarredByExpiredTransition true false 2 = false := by decide

/- 原文
第十二条　已经登记的电动自行车的所有权发生转移的，当事人应当向公安机关申请办理转移登记。
-/

/- 登记后的电动自行车所有权转移。已登记且所有权发生转移时，当事人应向公安机关申请转移登记。 -/
def transferApplicationRequired (registered ownershipTransferred : Bool) : Bool :=
  registered && ownershipTransferred

theorem registeredOwnershipTransferRequiresApplication :
    transferApplicationRequired true true = true := by decide

example : transferApplicationRequired true false = false := by decide
example : transferApplicationRequired false true = false := by decide

/- 原文
第十三条　电动自行车号牌或者行驶证遗失、损毁的，车辆所有人应当携带身份证明，向公安机关申请补领或者换领。
-/

/- 号牌或行驶证的补领换领。号牌或行驶证遗失或损毁时，车辆所有人应携带身份证明向公安机关申请补领或换领。 -/
def credentialApplicationRequired (plateLost plateDamaged permitLost permitDamaged : Bool) :
    Bool :=
  plateLost || plateDamaged || permitLost || permitDamaged

theorem lostPermitRequiresApplication :
    credentialApplicationRequired false false true false = true := by decide

example : credentialApplicationRequired false true false false = true := by decide
example : credentialApplicationRequired false false false false = false := by decide

/- 原文
第三十四条　电动自行车驾驶人违反本条例规定，自愿接受交通安全学习教育或者协助维护交通秩序的，可以减轻或者免除罚款处罚。
-/

/- 电动自行车驾驶人的罚款减免。驾驶人违反条例且自愿接受交通安全学习教育或协助维护交通秩序的，可以减轻或者免除罚款处罚。 -/
def mayReduceOrWaiveFine (violation voluntaryStudy voluntaryOrderAssistance : Bool) :
    Bool :=
  violation && (voluntaryStudy || voluntaryOrderAssistance)

theorem voluntaryOrderAssistanceAllowsRelief :
    mayReduceOrWaiveFine true false true = true := by decide

example : mayReduceOrWaiveFine true true false = true := by decide
example : mayReduceOrWaiveFine true false false = false := by decide

end LocalLaw.«湖北省».«襄阳市».«襄阳市电动自行车管理条例»
