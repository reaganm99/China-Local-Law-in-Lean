import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第二十九条（节选）　在投票选举日前，由选民小组对选民进行一次复查，如有迁入、迁出、死亡等应予补登或除名；如原定的选举日推迟，新增加的十八周岁选民，应予补登。
选举日推迟时补登
-/
-- 选举日推迟时补登。仅核对新增年满十八周岁选民分支。
def newVoter_1e09e07284c3_29 (postponed newlyEligible : Bool) (age : Nat) : Bool :=
  postponed && newlyEligible && age == 18
theorem rule_1e09e07284c3_29 : newVoter_1e09e07284c3_29 true true 18 = true ∧ newVoter_1e09e07284c3_29 true true 17 = false := by decide
example : newVoter_1e09e07284c3_29 true true 18 = true := by decide
example : newVoter_1e09e07284c3_29 true true 17 = false := by decide
example : newVoter_1e09e07284c3_29 false true 18 = false := by decide
example : newVoter_1e09e07284c3_29 true false 18 = false := by decide

end LocalLaw.Supplement
