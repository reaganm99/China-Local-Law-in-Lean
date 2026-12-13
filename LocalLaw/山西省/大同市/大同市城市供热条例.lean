import Std

/- 《大同市城市供热条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744cac2b5f0808
-/

namespace LocalLaw.«山西省».«大同市».«大同市城市供热条例»

/- 原文
第十七条　供热期内，除因不可抗力原因或者用户责任影响正常供热外，应当保证未实行分户计量的住宅物业室内温度保持在18±2℃，保证实行分户计量的住宅物业室内温度可以调控到18±2℃；非住宅物业的室内温度由供用热双方合同约定。
-/

/- 供热期住宅室内温度要求。不可抗力或用户责任影响正常供热时适用例外。其余情况下，未分户计量住宅应保持相应室内温度，分户计量住宅应能调到相应室内温度。示例以整数摄氏度检查区间端点。 -/
def inResidentialTemperatureBand (temperature : Int) : Prop :=
  16 ≤ temperature ∧ temperature ≤ 20

def meetsResidentialHeatingRule
    (duringHeating metered forceMajeureAffectsHeating userFaultAffectsHeating : Bool)
    (maintainedTemperature : Int) (canAdjustToBand : Prop) : Prop :=
  duringHeating = true →
    forceMajeureAffectsHeating = false →
    userFaultAffectsHeating = false →
    if metered then canAdjustToBand else inResidentialTemperatureBand maintainedTemperature

theorem unmeteredBelowMinimumFails (temperature : Int) (h : temperature < 16) :
    ¬ meetsResidentialHeatingRule true false false false temperature True := by
  intro meets
  have band := meets rfl rfl rfl
  exact (Int.not_le.mpr h) band.1

example : meetsResidentialHeatingRule true false false false 20 False := by
  unfold meetsResidentialHeatingRule inResidentialTemperatureBand
  decide
example : ¬ meetsResidentialHeatingRule true true false false 18 False := by
  simp [meetsResidentialHeatingRule]
example : meetsResidentialHeatingRule true false false true 15 False := by
  simp [meetsResidentialHeatingRule]

/- 原文
第三十六条　用户应当于供热前向供热单位足额交纳热费。逾期未交费的，供热单位可以采取暂缓供热、限热或者停止供热等措施，并自逾期之日起按照所欠热费总额的千分之三按日加收违约金，加收的违约金不得超过本金。
-/

/- 逾期热费违约金的日费率与本金上限。自逾期之日起按欠费本金的千分之三按日累计，最高为本金。以本金计量单位的千分之一表示结果，保留精确金额。 -/
def lateFeeInThousandths (principal daysOverdue : Nat) : Nat :=
  min (principal * 3 * daysOverdue) (principal * 1000)

theorem lateFeeEqualsPrincipalAtCap (principal daysOverdue : Nat)
    (h : principal * 1000 ≤ principal * 3 * daysOverdue) :
    lateFeeInThousandths principal daysOverdue = principal * 1000 := by
  unfold lateFeeInThousandths
  exact Nat.min_eq_right h

example : lateFeeInThousandths 100 10 = 3000 := by decide
example : lateFeeInThousandths 100 334 = 100000 := by decide
example : lateFeeInThousandths 100 0 = 0 := by decide

end LocalLaw.«山西省».«大同市».«大同市城市供热条例»
