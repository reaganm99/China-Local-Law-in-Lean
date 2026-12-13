import Std

/- 《大同市城市供水条例》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612813346053c2
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813346053c2
-/

namespace LocalLaw.«山西省».«大同市».«大同市城市供水条例»

/- 原文
第十条　新建、改建、扩建的住宅物业项目，应当按照“水表出户、一户一表、抄表到户”的规定配套建设给水系统。水表出户所需费用纳入主体工程建设项目总概算。
-/

/- 新建、改建、扩建住宅物业项目的配套给水和总概算。配套条件包括水表出户、一户一表、抄表到户及出户费用纳入主体工程建设项目总概算 -/
def residentialSupplyRequirements
    (meterOutside oneMeterPerHousehold householdReading costInMainEstimate : Bool) : Prop :=
  meterOutside = true ∧ oneMeterPerHousehold = true ∧
    householdReading = true ∧ costInMainEstimate = true

theorem residential_supply_requires_all_four_conditions
    (outside separate reading estimate : Bool)
    (h : residentialSupplyRequirements outside separate reading estimate) :
    (outside && separate && reading && estimate) = true := by
  obtain ⟨rfl, rfl, rfl, rfl⟩ := h
  rfl

example : residentialSupplyRequirements true true true true := by
  unfold residentialSupplyRequirements
  decide

example : ¬ residentialSupplyRequirements true true true false := by
  unfold residentialSupplyRequirements
  decide

/- 原文
第二十三条　使用城市供水应当根据不同用水性质类别分装水表计量，分别计收水费。分装水表计量确有困难的，城市供水企业根据其不同用水性质类别的用水量，确定用水比例，按比例计收水费；不分装水表计量，又不按城市供水企业确定的用水比例交费的，按其中最高类别水价计收水费。
计量水表应当经法定计量检测机构检测合格，方可安装使用。计量水表应当每两年进行一次周期检定。
-/

/- 城市供水未分装水表时的最高类别计价。分装计量和按供水企业确定比例交费两者均欠缺时适用最高类别水价 -/
def highestCategoryRateApplies (separateMeters paysBySetRatio : Bool) : Bool :=
  !separateMeters && !paysBySetRatio

theorem highest_rate_requires_both_omissions (meters ratio : Bool) :
    highestCategoryRateApplies meters ratio = true ↔
      meters = false ∧ ratio = false := by
  cases meters <;> cases ratio <;> decide

example : highestCategoryRateApplies false false = true := by decide
example : highestCategoryRateApplies false true = false := by decide
example : highestCategoryRateApplies true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市城市供水条例»
