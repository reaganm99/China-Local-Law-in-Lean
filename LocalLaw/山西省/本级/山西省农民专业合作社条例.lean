import Std

/- 《山西省农民专业合作社条例》
山西省人民代表大会常务委员会 · 索引公布日 2020-09-30，施行日 2020-09-30
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
-/

namespace LocalLaw.«山西省».«本级».«山西省农民专业合作社条例»

/- 原文
第六条　农民专业合作社成员中，农民至少应当占成员总数的百分之八十。
国有农场、牧场、林场、渔场等企业、事业单位中实行承包经营从事农业生产经营服务的职工，依法取得农村土地承包经营权直接从事农业生产经营服务的城镇居民，以及到农村任职的高等院校毕业生，创办或者加入农民专业合作社，可以农民成员计算比例。
-/

/- 农民成员比例。实际农民及依法可按农民成员计算的其他成员合计应至少达到成员总数的百分之八十。两类计数互不重叠 -/
def farmerShareSatisfied (farmers eligibleOther total : Nat) : Prop :=
  4 * total ≤ 5 * (farmers + eligibleOther)

theorem tenMemberFarmerThreshold (eligibleOther : Nat) :
    farmerShareSatisfied 6 eligibleOther 10 ↔ 2 ≤ eligibleOther := by
  unfold farmerShareSatisfied
  omega

example : farmerShareSatisfied 6 2 10 := by
  unfold farmerShareSatisfied
  decide

example : ¬ farmerShareSatisfied 6 1 10 := by
  unfold farmerShareSatisfied
  decide

/- 原文
第三十一条　三个以上农民专业合作社在自愿的基础上，可以出资设立农民专业合作社联合社，领取农民专业合作社联合社法人营业执照。农民专业合作社联合社的登记、生产经营以及对其指导、扶持、服务等活动，依照本条例的有关规定执行。
-/

/- 联合社出资设立。三个及以上农民专业合作社可在自愿基础上出资设立联合社 -/
def mayFundFederation (cooperatives : Nat) (voluntary : Bool) : Prop :=
  3 ≤ cooperatives ∧ voluntary = true

theorem threeCooperativesStillNeedVoluntaryConsent (voluntary : Bool) :
    mayFundFederation 3 voluntary ↔ voluntary = true := by
  simp [mayFundFederation]

example : mayFundFederation 3 true := by
  unfold mayFundFederation
  decide

example : ¬ mayFundFederation 2 true := by
  unfold mayFundFederation
  decide

example : ¬ mayFundFederation 4 false := by
  unfold mayFundFederation
  decide

end LocalLaw.«山西省».«本级».«山西省农民专业合作社条例»
