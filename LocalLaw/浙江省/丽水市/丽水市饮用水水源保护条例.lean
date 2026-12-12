import Std

/- 《丽水市饮用水水源保护条例》
丽水市人民代表大会常务委员会 · 索引公布日 2026-10-19，施行日 2026-10-19
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
-/

namespace LocalLaw.«浙江省».«丽水市».«丽水市饮用水水源保护条例»

/- 原文
第十四条　市、县（市）人民政府应当自本条例实施之日起一年内制定饮用水水源生态保护补偿具体实施办法。
-/

/- 饮用水水源生态保护补偿实施办法的制定期限。市或县（市）人民政府须自施行之日起一年内制定具体实施办法，以相对于一周年的时序表示制定日期 -/
inductive CompensationPlanTiming where
  | beforeAnniversary | onAnniversary | afterAnniversary | unformulated
  deriving DecidableEq

def compensationPlanWithinYear (cityGovernment countyGovernment : Bool)
    (timing : CompensationPlanTiming) : Bool :=
  !(cityGovernment || countyGovernment) ||
    decide (timing = .beforeAnniversary ∨ timing = .onAnniversary)

theorem cityGovernmentLateAdoptionFails (countyGovernment : Bool) :
    compensationPlanWithinYear true countyGovernment .afterAnniversary = false := by
  cases countyGovernment <;> decide

example : compensationPlanWithinYear false true .onAnniversary = true := by decide
example : compensationPlanWithinYear false true .unformulated = false := by decide

/- 原文
第三十二条　本条例中下列用语的含义：
（一）城镇集中式饮用水水源，是指城镇日供水量一千吨以上或者服务人口一万人以上的地表水水源。
（二）原水输送管道，是指饮用水水源地取水口至供水单位进水口的输水管道和隧道。
-/

/- 第一项。城镇集中式饮用水水源须为城镇的地表水水源，且日供水不少于一千吨或服务人口不少于一万人 -/
def centralizedUrbanWaterSource (urban surfaceWater : Bool)
    (dailyTons peopleServed : Nat) : Bool :=
  urban && surfaceWater && decide (1000 ≤ dailyTons ∨ 10000 ≤ peopleServed)

theorem surfaceWaterRequiredAtEitherThreshold (urban : Bool) (dailyTons peopleServed : Nat) :
    centralizedUrbanWaterSource urban false dailyTons peopleServed = false := by
  simp [centralizedUrbanWaterSource]

example : centralizedUrbanWaterSource true true 1000 9999 = true := by decide
example : centralizedUrbanWaterSource true true 999 10000 = true := by decide
example : centralizedUrbanWaterSource true true 999 9999 = false := by decide
example : centralizedUrbanWaterSource true false 1000 10000 = false := by decide

end LocalLaw.«浙江省».«丽水市».«丽水市饮用水水源保护条例»
