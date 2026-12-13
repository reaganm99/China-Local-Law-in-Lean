import Std

/- 《杭州市征收集体所有土地房屋补偿条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-04-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市征收集体所有土地房屋补偿条例»

/- 原文
第十一条　被补偿房屋需要作价补偿的，由按照规定取得评估资格的单位在实施房屋补偿前进行房屋评估，但不得由补偿人、被补偿人进行房屋评估。
-/

/- 作价补偿的房屋评估。评估须由具备规定资格且非补偿当事人的单位在实施补偿前完成。 -/
def appraisalComplies (qualified beforeCompensation compensator compensated : Bool) : Bool :=
  qualified && beforeCompensation && !compensator && !compensated

theorem partyCannotAppraise (q b c d : Bool) (h : c = true ∨ d = true) :
    appraisalComplies q b c d = false := by
  rcases h with h | h <;> subst_vars <;> simp [appraisalComplies]

example : appraisalComplies true true false false = true := by decide
example : appraisalComplies true true false true = false := by decide

/- 原文
第十九条　私有住宅用房，实行产权调换的，新建房屋按照重置价格，原房按照重置价格结合成新进行结算；安置面积超原面积的部分，在安置标准范围内的，按照房屋成本价结算，高于安置标准的，按照商品房价格结算；原面积超过安置面积部分按照重置价格结合成新价的两倍结算。
安置用房因自然间不可分割而使总安置面积增加在五平方米以内的部分，按照房屋成本价结算。
-/

/- 产权调换中自然间不可分割造成的新增面积。自然间不可分割造成的总安置面积增加，在五平方米以内的部分按房屋成本价结算。 -/
def indivisibleCostArea (indivisible : Bool) (increase : Rat) : Rat :=
  if indivisible then (if max 0 increase ≤ 5 then max 0 increase else 5) else 0

theorem indivisibleCostAreaBound (increase : Rat) :
    indivisibleCostArea true increase ≤ 5 := by
  by_cases h : max 0 increase ≤ 5
  · simp [indivisibleCostArea, h]
  · simp only [indivisibleCostArea, if_neg h]
    decide

example : indivisibleCostArea true 5 = 5 := by decide
example : indivisibleCostArea true 6 ≠ 6 := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市征收集体所有土地房屋补偿条例»


/- 《杭州市征收集体所有土地房屋补偿条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-04-11
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed60342d20
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市征收集体所有土地房屋补偿条例».Extra22

/- 原文
第二十二条　拆除出租（借）的住宅用房，补偿人对租（借）用人不予安置和补偿。
-/

/- 承租借用人的拆迁安置排除。拆除出租或出借住宅，补偿人不对承租人或借用人安置和补偿 -/
def leasedResidenceTenantCompensationExclusion (residenceDemolished leased lent tenant borrower : Bool) : Bool :=
  residenceDemolished && (leased || lent) && (tenant || borrower)

theorem leasedResidenceTenantCompensationExclusionBoundary :
    leasedResidenceTenantCompensationExclusion true true true true true = true ∧ leasedResidenceTenantCompensationExclusion false true true true true = false := by decide

example : leasedResidenceTenantCompensationExclusion true true true true true = true := by decide
example : leasedResidenceTenantCompensationExclusion false true true true true = false := by decide

/- 原文
第二十六条　私有住宅用房附属的禽畜棚舍、室外厕所、门斗等，均不作原住宅用房建筑面积计算，由补偿人给予相应的折价补偿。
-/

/- 私房附属项目折价补偿。禽畜棚舍、室外厕所门斗等附属物不计原房建筑面积，由补偿人折价补偿 -/
def ancillaryStructureCompensation (privateResidence listedAccessoryStructure countedInOriginalFloorArea discountedCompensation : Bool) : Bool :=
  privateResidence && listedAccessoryStructure && !countedInOriginalFloorArea && discountedCompensation

theorem ancillaryStructureCompensationBoundary :
    ancillaryStructureCompensation true true false true = true ∧ ancillaryStructureCompensation true true true true = false := by decide

example : ancillaryStructureCompensation true true false true = true := by decide
example : ancillaryStructureCompensation true true true true = false := by decide

/- 原文
第三十二条　军队进行非军事设施建设需征地房屋补偿的，按照本条例执行。
-/

/- 军队非军事建设项目补偿适用。军队进行非军事设施建设而需要征地房屋补偿时适用本条例 -/
def militaryNonMilitaryProjectCompensation (militaryBuilder nonMilitaryFacility landAcquisitionCompensation : Bool) : Bool :=
  militaryBuilder && nonMilitaryFacility && landAcquisitionCompensation

theorem militaryNonMilitaryProjectCompensationBoundary :
    militaryNonMilitaryProjectCompensation true true true = true ∧ militaryNonMilitaryProjectCompensation true true false = false := by decide

example : militaryNonMilitaryProjectCompensation true true true = true := by decide
example : militaryNonMilitaryProjectCompensation true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市征收集体所有土地房屋补偿条例».Extra22
