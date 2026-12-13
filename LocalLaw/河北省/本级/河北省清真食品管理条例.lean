import Std

/- 《河北省清真食品管理条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612859af5a1911
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859af5a1911
-/

namespace LocalLaw.«河北省».«本级».«河北省清真食品管理条例»

/- 原文
第九条　清真食品准营证和清真标识牌由省人民政府民族事务行政主管部门统一制样，由县级以上人民政府民族事务行政主管部门负责监制，由核发部门年检。
禁止出租、转让、倒卖或私自制作清真食品准营证和清真标识牌。（注：该条设立的清真食品准营证和清真标识牌由县级以上人民政府民族事务行政主管部门进行年检的规定，已于2004年7月22日河北省第十届人民代表大会常务委员会第十次会议决定废止）
-/

/- 清真食品准营证和标识牌的禁止行为。对任一证牌，出租、转让、倒卖或私自制作均属于禁止行为 -/
inductive FoodCredential where
  | operatingPermit
  | identificationSign
  | other

inductive CredentialAction where
  | rentOut
  | transfer
  | resell
  | makeWithoutAuthorization
  | other

def credentialActionProhibited : FoodCredential → CredentialAction → Bool
  | .other, _ => false
  | _, .other => false
  | _, _ => true

theorem credentialActionProhibited_transfer :
    credentialActionProhibited .operatingPermit .transfer = true ∧
    credentialActionProhibited .identificationSign .transfer = true := by decide

example : credentialActionProhibited .identificationSign .resell = true := by decide
example : credentialActionProhibited .other .rentOut = false := by decide

/- 原文
第十二条　生产经营清真食品的单位和个人，应当在生产经营场所的显著位置悬挂清真标识牌。
-/

/- 经营场所悬挂标识牌的义务。从事清真食品生产经营的单位或个人须在生产经营场所显著位置悬挂标识牌 -/
def signDisplayViolation (operator postedAtOperatingSite conspicuous : Bool) : Bool :=
  operator && !(postedAtOperatingSite && conspicuous)

theorem signDisplayViolation_of_inconspicuous :
    signDisplayViolation true true false = true := by decide

example : signDisplayViolation true false true = true := by decide
example : signDisplayViolation true true true = false := by decide
example : signDisplayViolation false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省清真食品管理条例»
