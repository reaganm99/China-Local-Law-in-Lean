import Std

/- 《晋中市电动自行车管理条例》
晋中市人民代表大会常务委员会 · 索引公布日 2023-04-06，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818187c2962001882caea9ef0dd1
-/

namespace LocalLaw.«山西省».«晋中市».«晋中市电动自行车管理条例»

/- 原文
第十三条　本条例施行前购买的不符合电动自行车强制性国家标准的车辆，实行过渡期备案登记管理。过渡期三年，自本条例施行之日起计算。
实行过渡期备案登记管理的车辆(以下简称备案车辆)，其所有人应当依照本条例第十一条的规定，向户籍所在地或者居住地公安机关交通管理部门申请办理备案登记。
备案车辆过渡期限届满的，其牌证自行作废。
-/

/- 备案登记的适用条件及牌证失效。施行前购买且不符合强制性国家标准的车辆实行过渡期备案登记。备案车辆过渡期届满后牌证自行作废。 -/
def transitionFiling (boughtBeforeEffect meetsStandard : Bool) : Bool :=
  boughtBeforeEffect && !meetsStandard

def filingPlateVoided (isFiled transitionEnded : Bool) : Bool :=
  isFiled && transitionEnded

theorem transitionFilingConditions (boughtBeforeEffect meetsStandard : Bool) :
    transitionFiling boughtBeforeEffect meetsStandard = true ↔
      boughtBeforeEffect = true ∧ meetsStandard = false := by
  cases boughtBeforeEffect <;> cases meetsStandard <;> decide

example : transitionFiling true false = true := by decide
example : transitionFiling false false = false := by decide
example : transitionFiling true true = false := by decide
example : filingPlateVoided true true = true := by decide
example : filingPlateVoided true false = false := by decide

/- 原文
第二十一条　新建住宅小区应当规划和配套建设电动自行车集中停放场所和集中充电设施。已建成的住宅小区，应当根据实际情况增建、改建电动自行车集中停放场所，完善集中充电等配套设施。
新建、改建、扩建的公共建筑、公共场所、商业街区等应当配建、增建电动自行车集中停放场所，有条件的应当提供充电等配套设施。
-/

/- 公共建筑等的集中停放与充电配套。公共建筑、公共场所、商业街区等在新改扩建时应配建或增建集中停放场所，有条件的还应提供充电等配套设施。 -/
def publicSiteParkingRequired (newRebuiltOrExpanded : Bool) : Bool :=
  newRebuiltOrExpanded

def publicSiteChargingRequired (newRebuiltOrExpanded chargingFeasible : Bool) : Bool :=
  newRebuiltOrExpanded && chargingFeasible

theorem parkingIndependentOfChargingConditions (chargingFeasible : Bool) :
    publicSiteParkingRequired true = true ∧
      publicSiteChargingRequired true chargingFeasible = chargingFeasible := by
  cases chargingFeasible <;> decide

example : publicSiteChargingRequired true true = true := by decide
example : publicSiteChargingRequired true false = false := by decide
example : publicSiteChargingRequired false true = false := by decide

end LocalLaw.«山西省».«晋中市».«晋中市电动自行车管理条例»
