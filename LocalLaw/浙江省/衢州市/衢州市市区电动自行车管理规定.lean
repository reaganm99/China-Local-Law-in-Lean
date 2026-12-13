import Std

/- 《衢州市市区电动自行车管理规定》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市市区电动自行车管理规定»

/- 原文
第十七条　已经登记上牌的电动自行车的所有权发生转移的，电动自行车的受让人应当向公安机关交通管理部门交验车辆，申请办理转移登记。
-/

/- 已登记上牌车辆的所有权转移。在触发转移登记义务时，受让人应当交验车辆并申请转移登记。 -/
def transferRequirementsMet (registered ownershipTransferred presented applied : Bool) : Bool :=
  !(registered && ownershipTransferred) || (presented && applied)

theorem transferRequiresBothSteps (presented applied : Bool) :
    transferRequirementsMet true true presented applied = (presented && applied) := by
  cases presented <;> cases applied <;> decide

example : transferRequirementsMet true true true true = true := by decide
example : transferRequirementsMet true true true false = false := by decide
example : transferRequirementsMet true false false false = true := by decide

/- 原文
第二十八条　电动自行车驾驶人违反道路通行规定，但自愿接受交通安全学习教育或者协助交通警察维护交通秩序的，可以从轻或者减轻处罚。
违法行为轻微并及时纠正，没有造成危害后果的，不予行政处罚。
-/

/- 轻微违法不予行政处罚。仅建模第二款。不予处罚条件是违法行为轻微、及时纠正且没有造成危害后果。 -/
def qualifiesForNoPenalty (minor correctedTimely harmOccurred : Bool) : Bool :=
  minor && correctedTimely && !harmOccurred

theorem minorViolationNeedsTimelyCorrection (correctedTimely : Bool) :
    qualifiesForNoPenalty true correctedTimely false = correctedTimely := by
  cases correctedTimely <;> decide

example : qualifiesForNoPenalty true true false = true := by decide
example : qualifiesForNoPenalty true false false = false := by decide
example : qualifiesForNoPenalty true true true = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市市区电动自行车管理规定»


/- 《衢州市市区电动自行车管理规定》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215ab9897557e
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市市区电动自行车管理规定».Extra27

/- 原文
第二十七条　公安机关交通管理部门可以根据道路和交通流量情况，在特定的区域、路段、时段对电动自行车采取临时限制、禁止通行等措施。
-/

/- 临时限制及禁止通行的权限。公安机关交通管理部门依道路和交通流量情况，在特定区域、路段或时段对电动自行车采取临时措施 -/
def temporaryElectricBicycleRestriction (policeTrafficAuthority roadAndTrafficConditionsConsidered specificArea specificRoadSection specificTime electricBicycle temporaryMeasure : Bool) : Bool :=
  policeTrafficAuthority && roadAndTrafficConditionsConsidered && (specificArea || specificRoadSection || specificTime) && electricBicycle && temporaryMeasure

theorem temporaryElectricBicycleRestrictionBoundary :
    temporaryElectricBicycleRestriction true true true true true true true = true ∧ temporaryElectricBicycleRestriction true true true true true true false = false := by decide

example : temporaryElectricBicycleRestriction true true true true true true true = true := by decide
example : temporaryElectricBicycleRestriction true true true true true true false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市市区电动自行车管理规定».Extra27
