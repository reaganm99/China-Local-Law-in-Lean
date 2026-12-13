import Std

/- 《邯郸市文物保护管理规定》
邯郸市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286985eb281f
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市文物保护管理规定»

/- 原文
第十一条　对外开放的文物单位，按门票收入总额的一定比例上缴市文物行政管理部门，用于文物保护、维修、奖励等。占用文物保护单位或者利用文物受益的部门，向当地文物行政管理部门缴纳一定数量的文物使用补偿费。具体办法由市文物行政管理部门会同财政部门制定。
-/

/- 门票收入上缴与文物使用补偿费。对外开放的文物单位按门票收入总额的一定比例上缴市文物行政管理部门；占用文物保护单位或利用文物受益的部门向当地文物行政管理部门缴纳补偿费 -/
def culturalPaymentDuties (openToPublic occupiesProtectedSite benefitsFromUse : Bool) :
    Bool × Bool :=
  (openToPublic, occupiesProtectedSite || benefitsFromUse)

theorem occupationTriggersCompensationWithoutPublicAccess (benefitsFromUse : Bool) :
    culturalPaymentDuties false true benefitsFromUse = (false, true) := by
  simp [culturalPaymentDuties]

example : culturalPaymentDuties true false true = (true, true) := by decide
example : culturalPaymentDuties false false false = (false, false) := by decide

/- 原文
第二十四条　违反本规定第六条、第七条、第九条、第十三条规定，对文物造成损害的，由文物行政管理部门责令停止破坏行为，赔偿损失，并处一万元至五万元罚款。
-/

/- 列举条文违法致文物损害的罚款。违反第六、七、九、十三条之一并造成文物损害时，适用一万元至五万元的罚款区间 -/
def withinHeritageFineRule (article : Nat) (causesDamage : Bool) (yuan : Nat) : Prop :=
  article ∈ ([6, 7, 9, 13] : List Nat) ∧
    causesDamage = true ∧ 10000 ≤ yuan ∧ yuan ≤ 50000

theorem heritageFineNeedsDamageAndStatutoryAmount (article yuan : Nat)
    (causesDamage : Bool) (h : withinHeritageFineRule article causesDamage yuan) :
    causesDamage = true ∧ 10000 ≤ yuan ∧ yuan ≤ 50000 :=
  h.2

example : withinHeritageFineRule 7 true 10000 := by
  unfold withinHeritageFineRule
  decide
example : ¬ withinHeritageFineRule 8 true 10000 := by
  unfold withinHeritageFineRule
  decide
example : ¬ withinHeritageFineRule 13 true 50001 := by
  unfold withinHeritageFineRule
  decide

end LocalLaw.«河北省».«邯郸市».«邯郸市文物保护管理规定»
