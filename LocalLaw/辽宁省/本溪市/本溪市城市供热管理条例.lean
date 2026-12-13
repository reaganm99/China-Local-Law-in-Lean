import Std

/- 《本溪市城市供热管理条例》
本溪市人民代表大会常务委员会 · 索引公布日 2019-01-02，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
-/

namespace LocalLaw.«辽宁省».«本溪市».«本溪市城市供热管理条例»

/- 原文
第十四条　在供热期内，除不可抗力和热用户原因外，供热单位应当保证热用户卧室、起居室（厅）温度全天不低于十八摄氏度，其他部位的温度，应当符合设计规范标准要求。
-/

/- 供热期住宅室温。以全天卧室及起居室最低温度判断十八摄氏度下限，其他部位按设计规范。供热期外、不可抗力或热用户原因排除本条义务。 -/
def heatingTemperatureRequirement
    (heatingPeriod forceMajeure causedByUser : Bool)
    (bedroomMinimum livingRoomMinimum : Rat) (otherPartsMeetDesignStandard : Bool) : Prop :=
  (heatingPeriod = true ∧ forceMajeure = false ∧ causedByUser = false) →
    (18 ≤ bedroomMinimum ∧ 18 ≤ livingRoomMinimum ∧ otherPartsMeetDesignStandard = true)

theorem bedroomBelowEighteen (bedroom livingRoom : Rat) (otherParts : Bool) (low : bedroom < 18) :
    ¬ heatingTemperatureRequirement true false false bedroom livingRoom otherParts := by
  intro compliance
  exact (Rat.not_le.mpr low) (compliance ⟨rfl, rfl, rfl⟩).1

example : heatingTemperatureRequirement true false false 18 18 true := by
  unfold heatingTemperatureRequirement
  decide
example : ¬ heatingTemperatureRequirement true false false 17 18 true := by
  unfold heatingTemperatureRequirement
  decide

end LocalLaw.«辽宁省».«本溪市».«本溪市城市供热管理条例»
