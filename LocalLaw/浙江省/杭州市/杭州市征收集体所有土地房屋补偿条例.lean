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
