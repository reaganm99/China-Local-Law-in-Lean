import Std

/- 《内蒙古自治区城镇供热条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-09-28，施行日 2022-10-15
https://flk.npc.gov.cn/detail?id=ff808181842c261c018534b7a0763d5d
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城镇供热条例»

/- 原文
第十五条　新建或者更新改造供热系统的，施工单位应当依法承担供热系统的保修责任。
供热系统的保修期为五个供热期。保修责任未履行或者拖延履行的，供热系统的保修期不受五个供热期的限制。
供热保障
-/

/- 新建或更新改造供热系统的五个供热期保修上限及其例外。施工单位的保修责任未履行或者拖延履行时，保修期不受五个供热期限制。 -/
def warrantyWithinPeriod (period : Nat) (unperformed delayed : Bool) : Bool :=
  decide (period ≤ 5) || unperformed || delayed

theorem fifth_heating_period_limit_exception (period : Nat)
    (unperformed delayed : Bool) (afterLimit : 5 < period) :
    warrantyWithinPeriod period unperformed delayed = true ↔
      unperformed = true ∨ delayed = true := by
  have aboveLimit : ¬ period ≤ 5 := Nat.not_le_of_lt afterLimit
  simp [warrantyWithinPeriod, aboveLimit]

example : warrantyWithinPeriod 5 false false = true := by decide
example : warrantyWithinPeriod 6 false false = false := by decide
example : warrantyWithinPeriod 6 true false = true := by decide
example : warrantyWithinPeriod 6 false true = true := by decide

/- 原文
第二十三条　供热期内，对符合国家建筑节能标准的居住建筑，供热单位应当保证热用户室内温度全天达到18℃以上。其他民用建筑的室内温度应当达到设计规范标准。
盟行政公署、设区的市人民政府可以在前款规定基础上，结合当地实际，决定本行政区域供热期室内温度标准。
-/

/- 供热期内符合国家建筑节能标准的居住建筑的法定基础温度标准。以摄氏温度全天最低值与18℃比较，18℃计入达标。 -/
def residentialHeatMeetsFloor (dailyMinimum : Int) : Prop :=
  18 ≤ dailyMinimum

theorem residential_below_floor_fails (dailyMinimum : Int)
    (belowFloor : dailyMinimum < 18) :
    ¬ residentialHeatMeetsFloor dailyMinimum := by
  exact Int.not_le.mpr belowFloor

example : residentialHeatMeetsFloor 18 := by
  unfold residentialHeatMeetsFloor
  decide

example : ¬ residentialHeatMeetsFloor 17 := by
  unfold residentialHeatMeetsFloor
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区城镇供热条例»
