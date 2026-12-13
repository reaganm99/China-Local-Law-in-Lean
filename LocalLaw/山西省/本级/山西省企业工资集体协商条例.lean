import Std

/- 《山西省企业工资集体协商条例》
山西省人民代表大会常务委员会 · 索引公布日 2014-09-20，施行日 2015-01-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
-/

namespace LocalLaw.«山西省».«本级».«山西省企业工资集体协商条例»

/- 原文
第六条　工资集体合同中本企业或者本区域、本行业的最低工资标准不得低于省人民政府规定的最低标准。
企业与职工订立的劳动合同中工资标准不得低于工资集体合同规定的标准。
区域或者行业已订立工资集体合同的，区域或者行业内各企业的职工方，可以与本企业协商签订补充协议。跨地区或者跨行业的企业已签订工资集体合同的，企业下属各单位的职工方，可以与本企业协商签订补充协议。补充协议中工资标准不得低于本企业或者本区域、本行业工资集体合同规定的标准。
-/

/- 工资标准的三项下限。集体合同不得低于省级最低标准，适用的劳动合同与补充协议均不得低于集体合同。 -/
def WageFloors (provincial collective individual supplemental : Nat) : Prop :=
  provincial ≤ collective ∧ collective ≤ individual ∧ collective ≤ supplemental

theorem underCollectiveFails (p c i s : Nat) (h : i < c ∨ s < c) :
    ¬ WageFloors p c i s := by
  intro floors
  rcases h with hi | hs
  · exact Nat.not_le_of_gt hi floors.2.1
  · exact Nat.not_le_of_gt hs floors.2.2

example : WageFloors 1800 2000 2200 2000 := by
  unfold WageFloors
  decide
example : ¬ WageFloors 1800 2000 2200 1999 := by
  unfold WageFloors
  decide

/- 原文
第二十九条　工资集体合同期限一般为一年。协商双方应当在合同期满前六十日内，按照本条例规定的程序协商续签或者重新签订工资集体合同。
-/

/- 期满前协商窗口。到期前六十日内按条例程序协商续签或重新签订。输入为距期满整日数，并假设已开始协商。 -/
def RenewalNegotiation (daysBeforeExpiry : Nat)
    (followsProcedure renew renegotiate : Bool) : Prop :=
  0 < daysBeforeExpiry ∧ daysBeforeExpiry ≤ 60 ∧
    followsProcedure = true ∧ (renew = true ∨ renegotiate = true)

theorem sixtyDaysQualifies (renew renegotiate : Bool)
    (h : renew = true ∨ renegotiate = true) :
    RenewalNegotiation 60 true renew renegotiate := by
  exact ⟨by decide, by decide, rfl, h⟩

example : RenewalNegotiation 60 true false true := by
  unfold RenewalNegotiation
  decide
example : ¬ RenewalNegotiation 61 true true false := by
  unfold RenewalNegotiation
  decide

end LocalLaw.«山西省».«本级».«山西省企业工资集体协商条例»
